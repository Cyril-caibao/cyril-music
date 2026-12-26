package com.cyril.app;

import android.content.Context;

import com.multitrack.app.player.data.SongEntity;

import java.io.File;
import java.io.FileInputStream;
import java.io.RandomAccessFile;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;

/** 歌曲行右侧的「时长 · 格式」文本，带进程内缓存。 */
public final class CyrFmt {

    private static final ConcurrentHashMap<String, String> CACHE = new ConcurrentHashMap<>();
    private static volatile Context ctx;

    private CyrFmt() {
    }

    public static void init(Context c) {
        if (c != null) ctx = c.getApplicationContext();
    }

    public static String rightText(SongEntity s) {
        String t = fmtTime(s.getDurationMs());
        String p = s.getPath();
        if (p == null || p.length() == 0) return t;
        String f = CACHE.get(p);
        if (f == null) {
            try {
                f = probe(p);
            } catch (Throwable ignored) {
                f = extOf(p);
            }
            if (f != null && f.length() > 0) CACHE.put(p, f);
        }
        return (f == null || f.length() == 0) ? t : t + " · " + f;
    }

    public static String fmtTime(long ms) {
        if (ms <= 0) return "0:00";
        long sec = ms / 1000;
        long h = sec / 3600, m = (sec % 3600) / 60, s = sec % 60;
        return h > 0 ? String.format(Locale.US, "%d:%02d:%02d", h, m, s)
                : String.format(Locale.US, "%d:%02d", m, s);
    }

    public static void put(String path, String spec) {
        if (path != null && spec != null) CACHE.put(path, spec);
    }

    public static String specOf(String path) {
        String f = CACHE.get(path);
        if (f != null) return f;
        try {
            f = probe(path);
        } catch (Throwable ignored) {
            f = extOf(path);
        }
        if (f != null) CACHE.put(path, f);
        return f;
    }

    static String extOf(String path) {
        int i = path.lastIndexOf('.');
        return i >= 0 ? path.substring(i + 1).toUpperCase(Locale.US) : "?";
    }

    private static String kfmt(long hz) {
        if (hz <= 0) return "";
        double k = hz / 1000.0;
        return String.format(Locale.US, k >= 100 ? "%.0fk" : "%.1fk", k).replace(".0k", "k");
    }

    /** 只读文件头，不依赖 MediaExtractor，行渲染时够快。 */
    public static String probe(String path) throws java.io.IOException {
        String ext = extOf(path);
        File f = new File(path);
        if (!f.exists()) return ext;
        if ("CYL".equals(ext)) return probeCyl(path);
        if ("CYR".equals(ext)) return probeCyr(path);
        if ("WAV".equals(ext)) {
            try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
                byte[] b = new byte[44];
                if (r.read(b) < 36) return "WAV";
                if (b[0] != 'R' || b[1] != 'I' || b[2] != 'F' || b[3] != 'F') return "WAV";
                int p = 12, rate = 0, bits = 0;
                while (p + 8 < b.length) {
                    String id = new String(b, p, 4);
                    int size = le32(b, p + 4);
                    int body = p + 8;
                    if ("fmt ".equals(id) && body + 16 <= b.length) {
                        rate = le32(b, body + 4);
                        bits = le16(b, body + 14);
                        break;
                    }
                    p = body + size + (size & 1);
                }
                return rate > 0 ? "WAV " + kfmt(rate) + "/" + bits : "WAV";
            }
        }
        if ("FLAC".equals(ext)) {
            try (FileInputStream in = new FileInputStream(f)) {
                byte[] h = new byte[42];
                int n = in.read(h);
                if (n < 42 || h[0] != 'f' || h[1] != 'L' || h[2] != 'a' || h[3] != 'C') return "FLAC";
                int p = 4;
                if ((h[p] & 0x7f) == 0 && h[p + 1] == 0 && h[p + 2] == 0 && h[p + 3] == 34) {
                    byte[] si = new byte[34];
                    System.arraycopy(h, p + 4, si, 0, Math.min(34, n - p - 4));
                    long v = ((long) (si[10] & 0xff) << 56) | ((long) (si[11] & 0xff) << 48)
                            | ((long) (si[12] & 0xff) << 40) | ((long) (si[13] & 0xff) << 32)
                            | ((long) (si[14] & 0xff) << 24) | ((long) (si[15] & 0xff) << 16)
                            | ((long) (si[16] & 0xff) << 8) | (si[17] & 0xff);
                    int rate = (int) ((v >> 44) & 0xfffff);
                    int ch = (int) ((v >> 41) & 0x7) + 1;
                    int bits = (int) ((v >> 36) & 0x1f) + 1;
                    return "FLAC " + kfmt(rate) + "/" + bits + (ch > 2 ? " " + ch + "ch" : "");
                }
                return "FLAC";
            }
        }
        if ("MP3".equals(ext)) return probeMp3(f);
        if ("M4A".equals(ext) || "MP4".equals(ext) || "AAC".equals(ext) || "M4B".equals(ext)) return "AAC";
        if ("OGG".equals(ext) || "OGA".equals(ext)) return "Vorbis";
        if ("OPUS".equals(ext)) return "Opus";
        if ("WMA".equals(ext)) return "WMA";
        if ("APE".equals(ext)) return "APE";
        if ("WV".equals(ext)) return "WavPack";
        if ("DSF".equals(ext) || "DFF".equals(ext)) return "DSD";
        if ("AIFF".equals(ext) || "AIF".equals(ext)) return "AIFF";
        if ("AMR".equals(ext)) return "AMR";
        if ("MID".equals(ext) || "MIDI".equals(ext)) return "MIDI";
        return ext;
    }

    private static String probeMp3(File f) {
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            long len = Math.min(r.length(), 65536);
            byte[] b = new byte[(int) len];
            r.readFully(b, 0, b.length);
            int p = 0;
            if (b.length > 10 && b[0] == 'I' && b[1] == 'D' && b[2] == '3') {
                int sz = ((b[6] & 0x7f) << 21) | ((b[7] & 0x7f) << 14) | ((b[8] & 0x7f) << 7) | (b[9] & 0x7f);
                p = 10 + sz;
            }
            while (p + 4 < b.length) {
                if ((b[p] & 0xff) == 0xff && (b[p + 1] & 0xe0) == 0xe0) {
                    int ver = (b[p + 1] >> 3) & 3;      // 3=MPEG1
                    int brIdx = (b[p + 2] >> 4) & 0xf;
                    int srIdx = (b[p + 2] >> 2) & 3;
                    int[] br1 = {0, 32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320, 0};
                    int[] br2 = {0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160, 0};
                    int[] sr1 = {44100, 48000, 32000, 0};
                    int[] sr2 = {22050, 24000, 16000, 0};
                    int br = (ver == 3 ? br1 : br2)[brIdx];
                    int sr = (ver == 3 ? sr1 : sr2)[srIdx];
                    if (br > 0 && sr > 0) {
                        return String.format(Locale.US, "MP3 %dk/%s", br, kfmt(sr));
                    }
                }
                p++;
            }
        } catch (Throwable ignored) {
        }
        return "MP3";
    }

    private static String probeCyl(String path) {
        try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
            byte[] h = new byte[64];
            if (r.read(h) < 36) return "CYL";
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return "CYL";
            int rate = le32(h, 12), bits = h[8] & 0xff, ch = h[9] & 0xff, stems = le16(h, 30);
            return "CYL " + kfmt(rate) + "/" + bits
                    + (ch > 2 ? " " + ch + "ch" : "")
                    + (stems > 1 ? "·" + stems + "轨" : "");
        } catch (Throwable t) {
            return "CYL";
        }
    }

    private static String probeCyr(String path) {
        try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
            byte[] h = new byte[48];
            if (r.read(h) < 48) return "CYR";
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'R' || h[3] != '1') return "CYR";
            int ver = le16(h, 4), flags = le16(h, 6);
            int rate = ver == 2 ? le32(h, 10) : le32(h, 8);
            if (ver == 2 && (flags & 2) != 0) return "CYR HiFi";
            return "CYR " + kfmt(rate);
        } catch (Throwable t) {
            return "CYR";
        }
    }

    static int le16(byte[] b, int o) {
        return (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8);
    }

    static int le32(byte[] b, int o) {
        return (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24);
    }

    static long le64(byte[] b, int o) {
        long v = 0;
        for (int i = 7; i >= 0; i--) v = (v << 8) | (b[o + i] & 0xffL);
        return v;
    }
}
