package com.cyril.app;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * CYL 内嵌的 3D 空间声场 / 均衡器参数（标准增益 / 衰减，±12 dB）。
 * 除全局默认参数外，还支持按时间线分段：每段可保存一组完全不同的参数，
 * 播放 / 解码到对应时间段时自动切换。
 */
public final class CyrDspCfg {

    public boolean enabled = true;
    public int spatial = 30;      // 0-100 空间感
    public int width = 40;        // 0-100 立体声宽度
    public int mix = 100;         // 0-100 总强度
    public Band[] bands = defaults();
    public List<Segment> segments = new ArrayList<>();

    public static final class Band {
        public float freq;
        public float gain;        // dB, -12..+12（正数为增益，负数为衰减）

        public Band(float f, float g) {
            freq = f;
            gain = clampGain(g);
        }
    }

    public static float clampGain(float g) {
        if (g < -12f) return -12f;
        if (g > 12f) return 12f;
        return g;
    }

    /** 一个时间段的独立参数（秒为单位，[startSec, endSec)）。 */
    public static final class Segment {
        public float startSec;
        public float endSec;
        public int spatial = 30;
        public int width = 40;
        public int mix = 100;
        public Band[] bands = defaults();

        public Segment() {
        }

        public Segment(float start, float end, CyrDspCfg cfg) {
            startSec = start;
            endSec = end;
            spatial = cfg.spatial;
            width = cfg.width;
            mix = cfg.mix;
            bands = copyBands(cfg.bands);
        }

        /** 把本段参数转成一个不带时间段的普通配置，供 DSP 引擎直接使用。 */
        public CyrDspCfg toCfg() {
            CyrDspCfg c = new CyrDspCfg();
            c.enabled = true;
            c.spatial = spatial;
            c.width = width;
            c.mix = mix;
            c.bands = copyBands(bands);
            c.segments = new ArrayList<>();
            return c;
        }
    }

    /** 时间线分片：原生 / Java DSP 按帧区间切换参数。 */
    public static final class Piece {
        public final long startFrame;
        public final long endFrame;
        public final CyrDspCfg cfg;

        Piece(long s, long e, CyrDspCfg c) {
            startFrame = s;
            endFrame = e;
            cfg = c;
        }
    }

    public static Band[] defaults() {
        return new Band[]{
                new Band(80, 0f),
                new Band(250, 0f),
                new Band(800, 0f),
                new Band(2500, 0f),
                new Band(8000, 0f)
        };
    }

    public static Band[] copyBands(Band[] src) {
        if (src == null || src.length == 0) return defaults();
        Band[] out = new Band[src.length];
        for (int i = 0; i < src.length; i++) {
            Band b = src[i];
            if (b == null) {
                out[i] = defaults()[Math.min(i, 4)];
            } else {
                out[i] = new Band(b.freq, b.gain);
            }
        }
        return out;
    }

    public boolean hasSegments() {
        return segments != null && !segments.isEmpty();
    }

    /** 返回不含分段的全局参数副本。 */
    public CyrDspCfg withoutSegments() {
        CyrDspCfg c = new CyrDspCfg();
        c.enabled = enabled;
        c.spatial = spatial;
        c.width = width;
        c.mix = mix;
        c.bands = copyBands(bands);
        c.segments = new ArrayList<>();
        return c;
    }

    /** 把参数从另一份配置复制过来（保留对象引用，供界面刷新）。 */
    public void copyFrom(CyrDspCfg other) {
        if (other == null) return;
        enabled = other.enabled;
        spatial = other.spatial;
        width = other.width;
        mix = other.mix;
        bands = copyBands(other.bands);
        segments = new ArrayList<>();
        if (other.segments != null) {
            for (Segment s : other.segments) {
                if (s == null) continue;
                segments.add(new Segment(s.startSec, s.endSec, s.toCfg()));
            }
        }
        normalizeSegments();
    }

    /** 按开始时间排序、丢弃非法段，并把重叠部分裁成前一段提前结束。 */
    public void normalizeSegments() {
        if (segments == null) {
            segments = new ArrayList<>();
            return;
        }
        List<Segment> clean = new ArrayList<>();
        for (Segment s : segments) {
            if (s == null) continue;
            if (!(s.endSec > s.startSec)) continue;
            if (s.startSec < 0f) {
                s.startSec = 0f;
                if (!(s.endSec > s.startSec)) continue;
            }
            clean.add(s);
        }
        Collections.sort(clean, new Comparator<Segment>() {
            @Override
            public int compare(Segment a, Segment b) {
                return Float.compare(a.startSec, b.startSec);
            }
        });
        List<Segment> out = new ArrayList<>();
        for (Segment s : clean) {
            if (!out.isEmpty()) {
                Segment prev = out.get(out.size() - 1);
                if (s.startSec < prev.endSec) {
                    prev.endSec = s.startSec;
                    if (!(prev.endSec > prev.startSec)) out.remove(out.size() - 1);
                }
            }
            out.add(s);
        }
        segments = out;
    }

    /** 查找某一时刻生效的时间段；不在任何时间段则返回 null（使用全局参数）。 */
    public Segment segmentAt(double sec) {
        if (segments == null || segments.isEmpty()) return null;
        for (int i = segments.size() - 1; i >= 0; i--) {
            Segment s = segments.get(i);
            if (s != null && sec >= s.startSec && sec < s.endSec) return s;
        }
        return null;
    }

    /** 生成覆盖 [0,totalFrames) 的参数分片，供解码器按帧切换 DSP 参数。 */
    public List<Piece> buildPieces(int rate, long totalFrames) {
        normalizeSegments();
        List<Piece> out = new ArrayList<>();
        if (rate <= 0 || totalFrames <= 0) {
            out.add(new Piece(0, Math.max(0L, totalFrames), withoutSegments()));
            return out;
        }
        long cursor = 0;
        for (Segment s : segments) {
            long sf = Math.round((double) s.startSec * rate);
            long ef = Math.round((double) s.endSec * rate);
            if (sf < 0) sf = 0;
            if (ef > totalFrames) ef = totalFrames;
            if (sf >= ef || sf >= totalFrames) continue;
            if (sf > cursor) out.add(new Piece(cursor, sf, withoutSegments()));
            long from = Math.max(cursor, sf);
            if (from < ef) {
                out.add(new Piece(from, ef, s.toCfg()));
                cursor = ef;
            }
        }
        if (cursor < totalFrames) out.add(new Piece(cursor, totalFrames, withoutSegments()));
        if (out.isEmpty()) out.add(new Piece(0, totalFrames, withoutSegments()));
        return out;
    }

    public String toJson() {
        try {
            JSONObject o = new JSONObject();
            o.put("v", 3);
            o.put("enabled", enabled);
            o.put("spatial", spatial);
            o.put("width", width);
            o.put("mix", mix);
            o.put("bands", bandsJson(bands));
            JSONArray sa = new JSONArray();
            if (segments != null) {
                for (Segment s : segments) {
                    if (s == null) continue;
                    JSONObject j = new JSONObject();
                    j.put("start", (double) s.startSec);
                    j.put("end", (double) s.endSec);
                    j.put("spatial", s.spatial);
                    j.put("width", s.width);
                    j.put("mix", s.mix);
                    j.put("bands", bandsJson(s.bands));
                    sa.put(j);
                }
            }
            o.put("segments", sa);
            return o.toString();
        } catch (Throwable t) {
            return "{}";
        }
    }

    private static JSONArray bandsJson(Band[] bands) throws Exception {
        JSONArray a = new JSONArray();
        if (bands != null) {
            for (Band b : bands) {
                if (b == null) continue;
                JSONObject j = new JSONObject();
                j.put("f", b.freq);
                j.put("gain", b.gain);
                a.put(j);
            }
        }
        return a;
    }

    private static Band[] parseBands(JSONArray a) {
        if (a == null || a.length() == 0) return defaults();
        Band[] bs = new Band[a.length()];
        Band[] def = defaults();
        for (int i = 0; i < a.length(); i++) {
            JSONObject j = a.optJSONObject(i);
            if (j == null) {
                bs[i] = def[Math.min(i, 4)];
                continue;
            }
            float f = (float) j.optDouble("f", def[Math.min(i, def.length - 1)].freq);
            float g;
            if (j.has("gain")) g = (float) j.optDouble("gain", 0);
            else if (j.has("g")) g = (float) j.optDouble("g", 0);
            else g = 0f; // 旧版动态压缩参数不是增益，迁移时按平直 EQ 处理
            bs[i] = new Band(f, g);
        }
        return bs;
    }

    public static CyrDspCfg parse(String json) {
        CyrDspCfg c = new CyrDspCfg();
        if (json == null || json.length() == 0) return c;
        try {
            JSONObject o = new JSONObject(json);
            c.enabled = o.optBoolean("enabled", true);
            c.spatial = o.optInt("spatial", 30);
            c.width = o.optInt("width", 40);
            c.mix = o.optInt("mix", 100);
            c.bands = parseBands(o.optJSONArray("bands"));
            JSONArray sa = o.optJSONArray("segments");
            if (sa != null) {
                for (int i = 0; i < sa.length(); i++) {
                    JSONObject j = sa.optJSONObject(i);
                    if (j == null) continue;
                    Segment s = new Segment();
                    s.startSec = (float) j.optDouble("start", 0);
                    s.endSec = (float) j.optDouble("end", 0);
                    s.spatial = j.optInt("spatial", c.spatial);
                    s.width = j.optInt("width", c.width);
                    s.mix = j.optInt("mix", c.mix);
                    s.bands = j.has("bands") ? parseBands(j.optJSONArray("bands")) : copyBands(c.bands);
                    if (s.endSec > s.startSec) c.segments.add(s);
                }
            }
            c.normalizeSegments();
        } catch (Throwable ignored) {
        }
        return c;
    }
}
