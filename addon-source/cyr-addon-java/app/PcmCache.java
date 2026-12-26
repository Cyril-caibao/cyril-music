package com.cyril.app;

import android.content.Context;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.security.MessageDigest;

/**
 * 解码结果的磁盘缓存。
 *
 * 每首歌第一次播放时边解边写，写完改名；之后同一条目直接读 PCM，不再跑模型。
 * 文件头 24 字节：'P''C''M''1' | int rate | int channels | long samples（大端），
 * 之后是连续的 int16 大端采样。
 */
public final class PcmCache {

    private static final long MAX_BYTES = 320L * 1024 * 1024;   // 320 MB 上限
    private static final int HEADER = 24;

    private final File dir;

    public PcmCache(Context ctx) {
        dir = new File(ctx.getCacheDir(), "pcm");
        if (!dir.exists()) dir.mkdirs();
    }

    public static String key(String name, long size, int crc) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] d = md.digest((name + "|" + size + "|" + crc + "|v4").getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 8; i++) sb.append(String.format("%02x", d[i]));
            return sb.toString();
        } catch (Exception e) {
            return Integer.toHexString((name + size + crc).hashCode());
        }
    }

    public File file(String key) {
        return new File(dir, key + ".pcm");
    }

    public File tmp(String key) {
        return new File(dir, key + ".tmp");
    }

    public boolean has(String key) {
        File f = file(key);
        return f.exists() && f.length() > HEADER;
    }

    public static void writeHeader(DataOutputStream out, int rate, int channels) throws Exception {
        out.write('P');
        out.write('C');
        out.write('M');
        out.write('1');
        out.writeInt(rate);
        out.writeInt(channels);
        out.writeLong(0);           // 采样数先占位，commit 时回填
    }

    /** 写入尾数并落盘改名。 */
    public void commit(String key, long samples) {
        File t = tmp(key);
        if (!t.exists()) return;
        File f = file(key);
        try (RandomAccessFile raf = new RandomAccessFile(t, "rw")) {
            raf.seek(16);
            raf.writeLong(samples);
        } catch (Exception ignored) {
        }
        if (f.exists()) f.delete();
        if (!t.renameTo(f)) {
            t.delete();
            return;
        }
        evict();
    }

    public void abort(String key) {
        tmp(key).delete();
    }

    public long[] header(String key) {
        File f = file(key);
        if (!f.exists()) return null;
        try (DataInputStream in = new DataInputStream(new java.io.BufferedInputStream(new FileInputStream(f)))) {
            byte[] m = new byte[4];
            in.readFully(m);
            if (m[0] != 'P' || m[1] != 'C' || m[2] != 'M' || m[3] != '1') return null;
            int rate = in.readInt();
            int ch = in.readInt();
            long n = in.readLong();
            return new long[]{rate, ch, n};
        } catch (Exception e) {
            return null;
        }
    }

    /** 把整条 PCM 读成 short[]（导出 WAV 用）。 */
    public short[] readAll(String key) {
        File f = file(key);
        if (!f.exists()) return null;
        long[] h = header(key);
        if (h == null || h[2] <= 0) return null;
        int n = (int) Math.min(Integer.MAX_VALUE - 8, h[2]);
        short[] out = new short[n];
        try (DataInputStream in = new DataInputStream(new java.io.BufferedInputStream(new FileInputStream(f), 1 << 16))) {
            in.skipBytes(HEADER);
            byte[] b = new byte[1 << 16];
            int got = 0;
            while (got < n) {
                int want = Math.min(b.length, (n - got) * 2);
                int r = in.read(b, 0, want);
                if (r <= 0) break;
                for (int i = 0; i + 1 < r; i += 2) {
                    out[got++] = (short) (((b[i] & 0xFF) << 8) | (b[i + 1] & 0xFF));
                }
            }
            return out;
        } catch (Exception e) {
            return null;
        }
    }

    /** 超上限时按最后修改时间删旧的。 */
    private void evict() {
        File[] fs = dir.listFiles();
        if (fs == null) return;
        long total = 0;
        for (File f : fs) {
            if (f.getName().endsWith(".tmp")) {
                f.delete();
                continue;
            }
            total += f.length();
        }
        if (total <= MAX_BYTES) return;
        java.util.Arrays.sort(fs, (a, b) -> Long.compare(a.lastModified(), b.lastModified()));
        for (File f : fs) {
            if (total <= MAX_BYTES) break;
            if (f.getName().endsWith(".tmp")) continue;
            long len = f.length();
            if (f.delete()) total -= len;
        }
    }
}
