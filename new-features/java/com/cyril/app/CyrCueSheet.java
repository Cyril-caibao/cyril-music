package com.cyril.app;

import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** FLAC CUESHEET 元数据块（与 CYL_META_CUESHEET 同构）的构建 / 解析。 */
public final class CyrCueSheet {
    public String catalog = "";
    public long leadInSamples = 0;
    public boolean isCd = false;
    public final List<Track> tracks = new ArrayList<>();

    public static final class Track {
        public long offsetSamples;
        public int number;
        public String isrc = "";
        public boolean isAudio = true;
        public boolean preEmphasis = false;
        public final List<Index> indices = new ArrayList<>();
    }

    public static final class Index {
        public long offsetSamples;
        public int number;
    }

    public byte[] toBytes() {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        byte[] cat = new byte[128];
        byte[] cb = catalog == null ? new byte[0] : catalog.getBytes(StandardCharsets.US_ASCII);
        System.arraycopy(cb, 0, cat, 0, Math.min(128, cb.length));
        o.write(cat, 0, 128);
        writeLe64(o, leadInSamples);
        o.write(isCd ? 0x80 : 0);
        o.write(new byte[258], 0, 258);
        int n = Math.min(255, tracks.size());
        o.write(n);
        for (int i = 0; i < n; i++) {
            Track t = tracks.get(i);
            writeLe64(o, t.offsetSamples);
            o.write(t.number & 0xff);
            byte[] isrc = new byte[12];
            byte[] ib = t.isrc == null ? new byte[0] : t.isrc.getBytes(StandardCharsets.US_ASCII);
            System.arraycopy(ib, 0, isrc, 0, Math.min(12, ib.length));
            o.write(isrc, 0, 12);
            int flags = (t.isAudio ? 0 : 0x80) | (t.preEmphasis ? 0x40 : 0);
            o.write(flags);
            o.write(new byte[13], 0, 13);
            int ni = Math.min(255, t.indices.size());
            o.write(ni);
            for (int k = 0; k < ni; k++) {
                Index ix = t.indices.get(k);
                writeLe64(o, ix.offsetSamples);
                o.write(ix.number & 0xff);
                o.write(new byte[3], 0, 3);
            }
        }
        return o.toByteArray();
    }

    public static CyrCueSheet parse(byte[] b) {
        if (b == null || b.length < 396) return null;
        try {
            CyrCueSheet c = new CyrCueSheet();
            int end = 128;
            while (end > 0 && b[end - 1] == 0) end--;
            c.catalog = new String(b, 0, end, StandardCharsets.US_ASCII);
            c.leadInSamples = le64(b, 128);
            c.isCd = (b[136] & 0x80) != 0;
            int nt = b[395] & 0xff;
            int p = 396;
            for (int i = 0; i < nt; i++) {
                if (p + 36 > b.length) return c;
                Track t = new Track();
                t.offsetSamples = le64(b, p); p += 8;
                t.number = b[p++] & 0xff;
                int ie = p + 12;
                while (ie > p && b[ie - 1] == 0) ie--;
                t.isrc = new String(b, p, ie - p, StandardCharsets.US_ASCII);
                p += 12;
                int fl = b[p++] & 0xff;
                t.isAudio = (fl & 0x80) == 0;
                t.preEmphasis = (fl & 0x40) != 0;
                p += 13;
                int ni = b[p++] & 0xff;
                for (int k = 0; k < ni; k++) {
                    if (p + 12 > b.length) break;
                    Index ix = new Index();
                    ix.offsetSamples = le64(b, p); p += 8;
                    ix.number = b[p++] & 0xff;
                    p += 3;
                    t.indices.add(ix);
                }
                c.tracks.add(t);
            }
            return c;
        } catch (Throwable t) {
            return null;
        }
    }

    /** 人类可读摘要：cue sheet 解析结果（时间单位秒，按采样率换算）。 */
    public String summary(int sampleRate) {
        int sr = Math.max(1, sampleRate);
        StringBuilder sb = new StringBuilder();
        sb.append(isCd ? "CD" : "非 CD");
        sb.append(String.format(Locale.US, " · lead-in %.2fs · %d 轨", leadInSamples / (double) sr, tracks.size()));
        int lim = Math.min(6, tracks.size());
        for (int i = 0; i < lim; i++) {
            Track t = tracks.get(i);
            sb.append(String.format(Locale.US, " · #%02d@%.2fs(%d idx)", t.number,
                    t.offsetSamples / (double) sr, t.indices.size()));
        }
        if (tracks.size() > lim) sb.append(" · …");
        return sb.toString();
    }

    private static void writeLe64(ByteArrayOutputStream o, long v) {
        for (int i = 0; i < 8; i++) o.write((int) ((v >>> (8 * i)) & 0xff));
    }

    private static long le64(byte[] b, int o) {
        long v = 0;
        for (int i = 0; i < 8; i++) v |= (b[o + i] & 0xffL) << (8 * i);
        return v;
    }
}
