package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;

import com.cyril.codec.CylCodec;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** 把 3D/均衡器参数写进 CYL 的 Vorbis Comment（CYRILDSP=json），播放时再读出来。 */
public final class CyrDspTag {

    public static final String KEY = CyrTag.DSP_KEY;
    private static final String PREFS = "cyril_dsp";

    public interface Progress {
        void onStep(String msg, int pct);
    }

    private CyrDspTag() {
    }

    /** 剖析页显示：当前歌曲路径 + 内嵌 3D/动态 EQ 参数。 */
    public static String notesLine(com.multitrack.app.player.data.SongEntity s) {
        if (s == null) return "";
        String path = s.getPath();
        String base = path == null ? "" : path;
        if (path == null) return base;
        try {
            if (CyrTag.isCyr(path)) {
                return base + "\nCYR 容器：无内嵌 DSP（3D / 均衡器 参数只写入 CYL）";
            }
            if (!CyrTag.isCyl(path)) return base;
            String dsp = CyrTag.read(path).get(KEY);
            if (dsp == null || dsp.length() == 0) {
                return base + "\n内嵌 3D / 均衡器：未写入（打开 3D / 均衡器面板保存即可写入）";
            }
            CyrDspCfg c = CyrDspCfg.parse(dsp);
            StringBuilder sb = new StringBuilder();
            sb.append(base).append("\n内嵌 3D / 均衡器：").append(c.enabled ? "开" : "关")
              .append(" · 空间感 ").append(c.spatial).append("%")
              .append(" · 宽度 ").append(c.width).append("%")
              .append(" · 总强度 ").append(c.mix).append('%');
            if (c.hasSegments()) {
                sb.append("\n时间段动态 EQ：").append(c.segments.size()).append(" 段");
                for (int i = 0; i < c.segments.size(); i++) {
                    CyrDspCfg.Segment sg = c.segments.get(i);
                    if (sg == null) continue;
                    sb.append(String.format(java.util.Locale.US, "\n  %.2f–%.2f s · 空间 %d / 宽 %d / 混 %d",
                            sg.startSec, sg.endSec, sg.spatial, sg.width, sg.mix));
                }
            }
            CyrDspCfg.Band[] bs = c.bands;
            if (bs != null && bs.length > 0) {
                sb.append("\n频段：");
                for (int i = 0; i < bs.length; i++) {
                    if (i > 0) sb.append("  ");
                    CyrDspCfg.Band b = bs[i];
                    if (b == null) continue;
                    sb.append(freq(b.freq)).append(' ')
                      .append(signedDb(b.gain));
                }
            }
            return sb.toString();
        } catch (Throwable t) {
            return base;
        }
    }

    private static String signedDb(float db) {
        float v = Math.round(db * 10f) / 10f;
        if (Math.abs(v) < 0.05f) return "0 dB";
        return (v > 0 ? "+" : "") + String.format(java.util.Locale.US, "%.1f", v).replace(".0", "") + " dB";
    }

    private static String freq(float f) {
        if (f >= 1000f) {
            float k = f / 1000f;
            if (Math.abs(k - Math.round(k)) < 0.05f) return String.valueOf((int) Math.round(k)) + "k";
            return String.format(java.util.Locale.US, "%.1fk", k);
        }
        return String.valueOf((int) Math.round(f));
    }

    /** 轻量 CYL 编辑器预览/导出：对已解码的 16bit WAV 应用当前参数。 */
    public static void applyWav(File wav) {
        applyWav(wav, loadPrefs(AppCtxProvider.app()));
    }

    /** 对已解码 WAV 应用指定配置（可带时间段）；无配置或未启用则跳过。 */
    public static void applyWav(File wav, CyrDspCfg cfg) {
        if (wav == null || !wav.exists() || wav.length() <= 0) return;
        if (cfg == null || !cfg.enabled) return;
        try {
            Wav w = Wav.read(wav);
            if (w.channels != 2) return;
            CyrDsp.apply(w, cfg);
            Wav.write(wav, w.pcm, w.rate, w.channels);
        } catch (Throwable ignored) {
        }
    }

    /** 读取某个 CYL 内嵌的 CYRILDSP 配置；没有标签返回 null。 */
    public static CyrDspCfg loadForFile(File f) {
        if (f == null || !f.exists()) return null;
        try {
            String dsp = CyrTag.read(f.getAbsolutePath()).get(KEY);
            if (dsp != null && dsp.length() > 4) return CyrDspCfg.parse(dsp);
        } catch (Throwable ignored) {
        }
        return null;
    }

    /** 在编辑器中打开 / 导入 CYL 时，把文件内嵌参数同步为面板当前参数。 */
    public static void adoptFromFile(File f) {
        CyrDspCfg c = loadForFile(f);
        if (c == null) return;
        try {
            Context ctx = AppCtxProvider.app();
            if (ctx == null) return;
            ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit().putString("cfg", c.toJson()).apply();
        } catch (Throwable ignored) {
        }
    }

    /** 从 CYL 64 字节头读时长（秒），失败返回 0。 */
    public static double durationSec(File f) {
        if (f == null || !f.exists()) return 0;
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            byte[] h = new byte[64];
            if (r.read(h) < 64) return 0;
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return 0;
            int rate = CyrFmt.le32(h, 12);
            long total = CyrFmt.le64(h, 16);
            if (rate <= 0 || total <= 0) return 0;
            return total / (double) rate;
        } catch (Throwable t) {
            return 0;
        }
    }

    public static CyrDspCfg loadPrefs(Context c) {
        if (c == null) return new CyrDspCfg();
        SharedPreferences sp = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        return CyrDspCfg.parse(sp.getString("cfg", null));
    }

    public static void savePrefs(Context c, CyrDspCfg cfg) {
        if (c == null || cfg == null) return;
        // 4.2.9：同步 commit 落盘，避免调整均衡器后立刻划掉应用/进程被杀导致 SharedPreferences 没写完、
        // 重启后均衡器回到旧位置
        c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString("cfg", cfg.toJson()).commit();
        CyrPlay.invalidateDspCache();
    }

    /** 给 StemEditorActivity 编码时用：原标签里替换/追加 CYRILDSP。 */
    public static String[] merge(String[] tags) {
        List<String> out = new ArrayList<>();
        String dsp = loadPrefs(AppCtxProvider.app()).toJson();
        boolean replaced = false;
        if (tags != null) {
            for (String t : tags) {
                if (t == null) continue;
                if (t.regionMatches(true, 0, KEY + "=", 0, KEY.length() + 1)) {
                    out.add(KEY + "=" + dsp);
                    replaced = true;
                } else {
                    out.add(t);
                }
            }
        }
        if (!replaced) out.add(KEY + "=" + dsp);
        return out.toArray(new String[0]);
    }

    /** 给编辑器编码用：保持 key/value 对齐，返回 {keys, vals}。 */
    public static Object[] mergeKV(String[] keys, String[] vals) {
        String dsp = loadPrefs(AppCtxProvider.app()).toJson();
        int n = keys == null ? 0 : keys.length;
        int idx = -1;
        for (int i = 0; i < n; i++) {
            if (keys[i] != null && keys[i].equalsIgnoreCase(KEY)) { idx = i; break; }
        }
        if (idx >= 0) {
            if (vals != null && idx < vals.length) vals[idx] = dsp;
            return new Object[]{keys, vals};
        }
        String[] nk = new String[n + 1];
        String[] nv = new String[n + 1];
        for (int i = 0; i < n; i++) {
            nk[i] = keys[i];
            nv[i] = vals != null && i < vals.length ? vals[i] : "";
        }
        nk[n] = KEY;
        nv[n] = dsp;
        return new Object[]{nk, nv};
    }

    /**
     * 把参数无损写进已有 .cyl：逐轨解成 WAV，再按原参数重新封装，音频内容不变，只多一个标签。
     */
    public static void writeInto(File cyl, CyrDspCfg cfg, Progress cb) throws Exception {
        if (cyl == null || !cyl.exists()) throw new Exception("文件不存在");
        if (cb != null) cb.onStep("读取标签与元数据…", 10);
        Map<String, String> old = CyrTag.read(cyl.getAbsolutePath());
        Map<String, String> tags = new LinkedHashMap<>();
        for (Map.Entry<String, String> e : old.entrySet()) {
            if (e.getKey() == null || e.getKey().length() == 0) continue;
            if (KEY.equalsIgnoreCase(e.getKey())) continue;
            tags.put(e.getKey(), e.getValue() == null ? "" : e.getValue());
        }
        tags.put(KEY, cfg.toJson());
        if (cb != null) cb.onStep("原位写入标签（无重编码，保留全部元数据块）…", 60);
        // 与 FLAC 一样只改元数据区：音频帧/波形/多声道/24bit/封面/CUE/SEEKTABLE 全部原样保留，
        // 并自动利用 PADDING 保持文件大小，不会因重封装丢失信息或触发 PCM 校验失败。
        CyrTag.writeCyl(cyl.getAbsolutePath(), tags);
        CyrPlay.invalidateDspCache();
        if (cb != null) cb.onStep("已写入音频", 100);
    }

    /** 读 CYL 64 字节头：{sampleRate, bitDepth, block, profile, channels, stems}。 */
    private static int[] header(File f) throws Exception {
        byte[] b = new byte[64];
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            if (r.read(b) < 64) throw new Exception("CYL 文件过短");
        }
        int rate = CyrFmt.le32(b, 12);
        long total = CyrFmt.le64(b, 16);
        int block = CyrFmt.le32(b, 24);
        int profile = b[28] & 0xff;
        int bits = b[8] & 0xff;
        int ch = b[9] & 0xff;
        int stems = CyrFmt.le16(b, 30);
        if (rate <= 0 || stems <= 0) throw new Exception("CYL 头异常");
        return new int[]{rate, bits, block, profile, ch, stems};
    }

    private static int encodeAll(File out, File[] wavs, String[] names, long[] starts, long[] lens,
                                 int rate, int bits, int block, int profile,
                                 List<String> keys, List<String> vals, String lyr) {
        String[] wp = new String[wavs.length];
        for (int i = 0; i < wavs.length; i++) wp[i] = wavs[i].getAbsolutePath();
        float[] g = new float[wavs.length];
        for (int i = 0; i < g.length; i++) g[i] = 1f;
        return CylCodec.nativeEncode(out.getAbsolutePath(), wp, names, starts, lens,
                rate, bits, block, profile, keys.toArray(new String[0]), vals.toArray(new String[0]), lyr, g);
    }

    private static void copy(File src, File dst) throws Exception {
        try (InputStream in = new FileInputStream(src); FileOutputStream o = new FileOutputStream(dst)) {
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = in.read(b)) > 0) o.write(b, 0, n);
        }
    }
}
