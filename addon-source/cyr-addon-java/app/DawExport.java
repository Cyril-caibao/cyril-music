package com.cyril.app;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;

import com.cyril.codec.CylCodec;
import com.cyril.codec.NeuralCodec;
import com.cyril.codec.NeuralContainer;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * 原版专业多轨界面（DAW）的 CYL/CYR 导出补丁。
 *
 * <p>导出菜单里点 CYL/CYR 时不再走系统 SAF（有些 ROM 会把它显示成“导入”），
 * 直接编码到缓存、校验通过后落到 下载/CyrilMusic 下，并弹出完整路径。</p>
 */
public final class DawExport {
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static volatile boolean exporting = false;

    private DawExport() {}

    /** 顶部状态栏文案：导出时显示“导出中”，导入仍显示“导入中”。 */
    public static String statusPrefix() {
        return exporting ? "导出中 " : "导入中 ";
    }

    /** 这三个格式串由我们接管。 */
    public static boolean isCylFormat(String fmt) {
        return "cyl".equals(fmt) || "cyl6".equals(fmt) || "cyr".equals(fmt);
    }

    /** 菜单点选后直接开始导出（不再弹 SAF 选择器）。 */
    public static void startDirect(Object state, String fmt) {
        final Context ctx = AppCtxProvider.app();
        if (ctx == null) return;
        if ("cyr".equals(fmt)) exportCyrDirect(state, ctx);
        else exportCylDirect(state, ctx, "cyl6".equals(fmt) ? 6 : 4);
    }

    /* ================= CYL ================= */

    private static void exportCylDirect(final Object st, final Context ctx, final int profile) {
        List<TrackSpec> specs;
        int rate;
        try {
            rate = projectRate();
            specs = collect(rate);
        } catch (Throwable t) {
            toast(st, "导出失败：" + msg(t));
            return;
        }
        if (specs.isEmpty()) {
            toast(st, "工程是空的，先导入或加轨再导出");
            return;
        }
        normalize(specs);

        exporting = true;
        busy(st, true, 0f);
        new Thread(() -> {
            File tmp = new File(ctx.getCacheDir(), "export-" + System.nanoTime() + ".cyl");
            List<File> wavs = new ArrayList<>();
            Thread poll = null;
            String err = null;
            String path = null;
            long bytes = 0;
            boolean singleThread = false;
            try {
                String[] paths = new String[specs.size()];
                String[] names = new String[specs.size()];
                long[] starts = new long[specs.size()];
                long[] lens = new long[specs.size()];
                for (int i = 0; i < specs.size(); i++) {
                    TrackSpec s = specs.get(i);
                    File w = new File(ctx.getCacheDir(), "ex-" + System.nanoTime() + "-" + i + ".wav");
                    wavs.add(w);
                    writeWav(w, s, rate);
                    paths[i] = w.getAbsolutePath();
                    names[i] = s.name;
                    starts[i] = s.start;
                    lens[i] = s.frames;
                }
                busy(st, true, 0.02f);

                poll = progressPoller(st);
                int rc = CylCodec.nativeEncode(tmp.getAbsolutePath(), paths, names, starts, lens,
                        rate, 16, 0, profile, null, null, null, null);
                if (poll != null) { poll.interrupt(); poll = null; }
                if (rc != 0) throw new IOException("编码失败(" + rc + ")：" + CylCodec.lastError());

                busy(st, true, 0.92f);
                toast(st, "编码完成，正在校验文件…");
                Thread vp = verifyPoller(st, 0.92f, 0.955f);
                int vr = CylCodec.nativeVerify(tmp.getAbsolutePath());
                if (vp != null) vp.interrupt();
                if (vr != 0) {
                    // 保底：单线程重编一次（排除多线程偶发）
                    CylCodec.nativeSetThreads(1);
                    singleThread = true;
                    poll = progressPoller(st);
                    rc = CylCodec.nativeEncode(tmp.getAbsolutePath(), paths, names, starts, lens,
                            rate, 16, 0, profile, null, null, null, null);
                    if (poll != null) { poll.interrupt(); poll = null; }
                    CylCodec.nativeSetThreads(0);
                    if (rc != 0) throw new IOException("编码失败(" + rc + ")：" + CylCodec.lastError());
                    vp = verifyPoller(st, 0.92f, 0.955f);
                    vr = CylCodec.nativeVerify(tmp.getAbsolutePath());
                    if (vp != null) vp.interrupt();
                }
                if (vr != 0) throw new IOException("校验失败：" + CylCodec.lastError());
                busy(st, true, 0.96f);
                bytes = tmp.length();
                toast(st, "校验通过，正在写入下载目录…");
                path = saveToDownloads(ctx, tmp, stamp() + ".cyl", st);
            } catch (Throwable t) {
                err = msg(t);
            } finally {
                if (poll != null) poll.interrupt();
                for (File f : wavs) { /*noinspection ResultOfMethodCallIgnored*/ f.delete(); }
                /*noinspection ResultOfMethodCallIgnored*/ tmp.delete();
            }
            final String e = err, p2 = path;
            final long b = bytes;
            final boolean st1 = singleThread;
            UI.post(() -> {
                exporting = false;
                busy(st, false, 1f);
                if (e != null) toast(st, "导出 CYL 失败：" + e);
                else toast(st, String.format(Locale.US, "✔ 已导出 .cyl：%d 轨 · p%d · %.1f MB · MD5 校验通过%s\n%s",
                        specs.size(), profile, b / 1048576.0, st1 ? "（单线程保底）" : "", p2));
            });
        }, "cyl-export").start();
    }

    /* ================= CYR（神经档） ================= */

    private static void exportCyrDirect(final Object st, final Context ctx) {
        List<TrackSpec> specs;
        int rate;
        try {
            rate = projectRate();
            specs = collect(rate);
        } catch (Throwable t) {
            toast(st, "导出失败：" + msg(t));
            return;
        }
        if (specs.isEmpty()) {
            toast(st, "工程是空的，先导入或加轨再导出");
            return;
        }
        normalize(specs);

        exporting = true;
        busy(st, true, 0f);
        new Thread(() -> {
            File tmp = new File(ctx.getCacheDir(), "export-" + System.nanoTime() + ".cyr");
            String err = null, path = null;
            long bytes = 0;
            try {
                final int outRate = NeuralCodec.SR;
                long end = 0;
                for (TrackSpec s : specs) end = Math.max(end, s.start + s.frames);
                int n = (int) (end * (long) outRate / rate + 1);
                float[] mixL = new float[n], mixR = new float[n];
                busy(st, true, 0.02f);
                mix(mixL, mixR, specs, rate, outRate);
                busy(st, true, 0.10f);

                float gain = Math.min(NeuralCodec.gainFor(mixL), NeuralCodec.gainFor(mixR));
                for (int i = 0; i < n; i++) { mixL[i] *= gain; mixR[i] *= gain; }

                NeuralCodec neural = new NeuralCodec(ctx);
                if (!neural.isLoaded()) neural.load(null);
                final int total = n;
                final int[] tick = {0};
                NeuralCodec.Progress cb = m -> {
                    tick[0]++;
                    busy(st, true, Math.min(0.95f, 0.10f + 0.01f * tick[0]));
                };

                int[][] codesL = neural.encode(mixL, cb);
                int[][] codesR = neural.encode(mixR, cb);
                int frames = codesL[0].length;
                int k = Math.min(NeuralCodec.NQ, codesL.length);
                int[] flatL = new int[k * frames];
                int[] flatR = new int[k * frames];
                for (int c = 0; c < k; c++) {
                    System.arraycopy(codesL[c], 0, flatL, c * frames, frames);
                    System.arraycopy(codesR[c], 0, flatR, c * frames, frames);
                }

                NeuralContainer.Header h = new NeuralContainer.Header();
                h.preset = 0;
                h.sampleRate = outRate;
                h.channels = 2;
                h.hop = NeuralCodec.HOP;
                h.codebooks = k;
                h.codebookSize = NeuralCodec.BINS;
                h.frameCount = frames;
                h.pcmSamples = total;
                h.modelId = NeuralContainer.MODEL_ENCODEC24K;
                h.gain = gain;
                h.gated = false;
                busy(st, true, 0.92f);
                byte[] cyr = NeuralContainer.write(h, flatL, flatR, null, 1f);
                try (FileOutputStream os = new FileOutputStream(tmp)) { os.write(cyr); }
                busy(st, true, 0.96f);
                bytes = tmp.length();
                path = saveToDownloads(ctx, tmp, stamp() + ".cyr", st);
            } catch (Throwable t) {
                err = msg(t);
            } finally {
                /*noinspection ResultOfMethodCallIgnored*/ tmp.delete();
            }
            final String e = err, p2 = path;
            final long b = bytes;
            UI.post(() -> {
                exporting = false;
                busy(st, false, 1f);
                if (e != null) toast(st, "导出 CYR 失败：" + e);
                else toast(st, String.format(Locale.US, "✔ 已导出 .cyr：神经档 24 kHz 立体声 · %.1f MB\n%s",
                        b / 1048576.0, p2));
            });
        }, "cyr-export").start();
    }

    /** 以 24 kHz 网格把各轨按时间线混成一条立体声。 */
    private static void mix(float[] outL, float[] outR, List<TrackSpec> specs, int rate, int outRate) {
        int n = outL.length;
        for (TrackSpec t : specs) {
            long startOut = Math.round(t.start * (double) outRate / rate);
            for (int g = Math.max(0, (int) startOut); g < n; g++) {
                double srcFrame = (g * (double) rate / outRate) - t.start;
                long si = (long) Math.floor(srcFrame);
                if (si < 0) continue;
                if (si >= t.frames) break;
                int i0 = (int) si;
                float frac = (float) (srcFrame - i0);
                float l, r;
                if (i0 + 1 < t.frames) {
                    l = t.sampleL(i0) * (1 - frac) + t.sampleL(i0 + 1) * frac;
                    r = t.sampleR(i0) * (1 - frac) + t.sampleR(i0 + 1) * frac;
                } else {
                    l = t.sampleL(i0);
                    r = t.sampleR(i0);
                }
                outL[g] += l;
                outR[g] += r;
            }
        }
    }

    /* ---------------- 工程 → 轨道快照 ---------------- */

    static final class Seg {
        float[] l, r;
        int len;
        long start;
        float gain = 1f;
    }

    static final class TrackSpec {
        String name;
        long start;   // 时间线起点（采样）
        long frames;  // 长度
        long base;    // 片段相对基准（= start）
        final List<Seg> segs = new ArrayList<>();

        float sampleL(int i) {
            long g = base + i;
            for (Seg s : segs) {
                long from = s.start, to = s.start + s.len;
                if (g >= from && g < to) return s.l[(int) (g - from)] * s.gain;
            }
            return 0f;
        }

        float sampleR(int i) {
            long g = base + i;
            for (Seg s : segs) {
                long from = s.start, to = s.start + s.len;
                if (g >= from && g < to) return s.r[(int) (g - from)] * s.gain;
            }
            return 0f;
        }
    }

    /** 把所有轨对齐到同一条时间线（0..end），保证多轨 CYL 长度一致、MD5 可校验。 */
    private static void normalize(List<TrackSpec> specs) {
        long end = 0;
        for (TrackSpec t : specs) end = Math.max(end, t.start + t.frames);
        for (TrackSpec t : specs) {
            t.base = t.start;
            t.frames = end - t.start;
        }
    }

    private static int projectRate() throws Exception {
        Object p = project();
        return (Integer) call(p, "getSampleRate");
    }

    private static Object project() throws Exception {
        return Class.forName("com.multitrack.app.model.Project").getField("INSTANCE").get(null);
    }

    /** 在主线程上抓一份轨道/片段引用，避免后台线程读 Compose 快照列表。 */
    private static List<TrackSpec> collect(int rate) throws Exception {
        Object project = project();
        Object store = Class.forName("com.multitrack.app.audio.AudioBufferStore")
                .getField("INSTANCE").get(null);
        Method getBuf = Class.forName("com.multitrack.app.audio.AudioBufferStore")
                .getMethod("get", String.class);
        List<?> tracks = (List<?>) call(project, "getTracks");
        List<TrackSpec> out = new ArrayList<>();
        int idx = 0;
        for (Object track : tracks) {
            idx++;
            Object muted = tryCall(track, "getMuted");
            if (muted instanceof Boolean && (Boolean) muted) continue;
            List<?> clips = (List<?>) call(track, "getClips");
            TrackSpec spec = new TrackSpec();
            long min = Long.MAX_VALUE, max = Long.MIN_VALUE;
            for (Object clip : clips) {
                long s = ((Number) call(clip, "getTimelineStart")).longValue();
                long len = ((Number) call(clip, "getLength")).longValue();
                Object buf = getBuf.invoke(store, (String) call(clip, "getBufferId"));
                if (buf == null) continue;
                Seg seg = new Seg();
                seg.l = (float[]) call(buf, "getLeft");
                seg.r = (float[]) call(buf, "getRight");
                seg.len = (int) Math.min(len, seg.l.length);
                if (seg.len <= 0) continue;
                Object g = tryCall(clip, "getGain");
                if (g instanceof Number) seg.gain = ((Number) g).floatValue();
                seg.start = s;
                spec.segs.add(seg);
                min = Math.min(min, s);
                max = Math.max(max, s + seg.len);
            }
            if (spec.segs.isEmpty() || max <= min) continue;
            Object nm = call(track, "getName");
            spec.name = (nm == null || nm.toString().isEmpty()) ? ("轨 " + idx) : nm.toString();
            spec.start = min;
            spec.frames = max - min;
            out.add(spec);
        }
        return out;
    }

    private static void writeWav(File dst, TrackSpec t, int rate) throws IOException {
        long dataLen = t.frames * 2L * 2L;
        try (FileOutputStream out = new FileOutputStream(dst)) {
            byte[] h = new byte[44];
            le32(h, 0, "RIFF"); le32(h, 4, (int) (36 + dataLen)); le32(h, 8, "WAVE");
            le32(h, 12, "fmt "); le32(h, 16, 16); h[20] = 1; h[21] = 0;
            h[22] = 2; h[23] = 0; le32(h, 24, rate); le32(h, 28, rate * 4);
            h[32] = 4; h[33] = 0; h[34] = 16; h[35] = 0;
            le32(h, 36, "data"); le32(h, 40, (int) dataLen);
            out.write(h);

            final int CH = 8192;
            short[] buf = new short[CH * 2];
            long total = t.frames;
            for (long pos = 0; pos < total; pos += CH) {
                int n = (int) Math.min(CH, total - pos);
                java.util.Arrays.fill(buf, 0, n * 2, (short) 0);
                for (Seg s : t.segs) {
                    long segStart = s.start - t.base;
                    long from = Math.max(pos, segStart);
                    long to = Math.min(pos + n, segStart + s.len);
                    for (long i = from; i < to; i++) {
                        int di = (int) (i - pos);
                        int si = (int) (i - segStart);
                        float l = s.l[si] * s.gain, r = s.r[si] * s.gain;
                        buf[di * 2] = clip16(l);
                        buf[di * 2 + 1] = clip16(r);
                    }
                }
                byte[] bytes = new byte[n * 4];
                for (int i = 0; i < n * 2; i++) {
                    bytes[i * 2] = (byte) (buf[i] & 0xFF);
                    bytes[i * 2 + 1] = (byte) ((buf[i] >> 8) & 0xFF);
                }
                out.write(bytes);
            }
        }
    }

    private static short clip16(float v) {
        if (v > 1f) v = 1f;
        if (v < -1f) v = -1f;
        return (short) Math.round(v * 32767f);
    }

    private static void le32(byte[] b, int off, String s) {
        for (int i = 0; i < 4; i++) b[off + i] = (byte) s.charAt(i);
    }

    private static void le32(byte[] b, int off, int v) {
        b[off] = (byte) v; b[off + 1] = (byte) (v >> 8);
        b[off + 2] = (byte) (v >> 16); b[off + 3] = (byte) (v >> 24);
    }

    /* ---------------- 保存到 下载/CyrilMusic ---------------- */

    private static String saveToDownloads(Context ctx, File src, String name, Object st) throws IOException {
        long total = Math.max(1, src.length());
        if (Build.VERSION.SDK_INT >= 29) {
            ContentValues v = new ContentValues();
            v.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
            v.put(MediaStore.MediaColumns.MIME_TYPE, "application/octet-stream");
            v.put(MediaStore.MediaColumns.RELATIVE_PATH, "Download/CyrilMusic");
            ContentResolver cr = ctx.getContentResolver();
            Uri u = cr.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, v);
            if (u == null) throw new IOException("无法在下载目录建文件");
            try (InputStream in = new FileInputStream(src);
                 OutputStream out = cr.openOutputStream(u)) {
                if (out == null) throw new IOException("写入失败");
                copyProgress(in, out, st, total, 0.96f, 0.995f);
            }
            return "下载/CyrilMusic/" + name;
        }
        File dir = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), "CyrilMusic");
        //noinspection ResultOfMethodCallIgnored
        dir.mkdirs();
        File dst = new File(dir, name);
        try (InputStream in = new FileInputStream(src); OutputStream out = new FileOutputStream(dst)) {
            copyProgress(in, out, st, total, 0.96f, 0.995f);
        }
        return dst.getAbsolutePath();
    }

    private static void copyProgress(InputStream in, OutputStream out, Object st, long total, float from, float to) throws IOException, RuntimeException {
        byte[] b = new byte[1 << 20];
        long done = 0; int last = -1;
        int n;
        while ((n = in.read(b)) > 0) {
            out.write(b, 0, n);
            done += n;
            int pct = (int) (done * 100 / total);
            if (pct / 5 != last / 5) {
                last = pct;
                busy(st, true, from + (to - from) * Math.min(1f, done / (float) total));
            }
        }
        out.flush();
    }

    private static void copy(InputStream in, OutputStream out) throws IOException {
        byte[] b = new byte[1 << 16];
        int n;
        while ((n = in.read(b)) > 0) out.write(b, 0, n);
    }

    private static String stamp() {
        return "CyrilMusic-" + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
    }

    private static Thread verifyPoller(final Object st, final float from, final float to) {
        Thread t = new Thread(() -> {
            while (!Thread.currentThread().isInterrupted()) {
                long[] p = CylCodec.nativeVerifyProgress();
                if (p != null && p.length >= 2 && p[1] > 0) {
                    float f = from + (to - from) * Math.min(1f, p[0] / (float) p[1]);
                    busy(st, true, f);
                }
                try { Thread.sleep(200); } catch (InterruptedException e) { return; }
            }
        }, "cyl-verify");
        t.setDaemon(true);
        t.start();
        return t;
    }

    private static Thread progressPoller(final Object st) {
        Thread t = new Thread(() -> {
            float last = -1;
            while (!Thread.currentThread().isInterrupted()) {
                long[] p = CylCodec.nativeEncodeProgress();
                if (p != null && p.length >= 2 && p[1] > 0) {
                    float f = 0.02f + 0.88f * Math.min(1f, p[0] / (float) p[1]);
                    if (f - last > 0.01f) { last = f; busy(st, true, f); }
                }
                try { Thread.sleep(250); } catch (InterruptedException e) { return; }
            }
        }, "cyl-progress");
        t.setDaemon(true);
        t.start();
        return t;
    }

    /** 兼容旧 SAF 路径（现在不再使用）。 */
    public static boolean exportCyl(Object state, Object uriObj, String fmt) {
        if (!isCylFormat(fmt) || !(uriObj instanceof Uri)) return false;
        startDirect(state, fmt);
        return true;
    }

    /* ---------------- 反射 / UI ---------------- */

    private static Object call(Object o, String name) throws Exception {
        Method m = o.getClass().getMethod(name);
        m.setAccessible(true);
        return m.invoke(o);
    }

    private static Object tryCall(Object o, String name) {
        try { return call(o, name); } catch (Throwable t) { return null; }
    }

    private static void busy(Object state, boolean b, float p) {
        if (state == null) return;
        UI.post(() -> {
            try {
                Method m = state.getClass().getMethod("setImporting", boolean.class);
                m.invoke(state, b);
                Method p2 = state.getClass().getMethod("setImportProgress", float.class);
                p2.invoke(state, p);
            } catch (Throwable ignored) { }
        });
    }

    private static void toast(Object state, String s) {
        if (state == null) return;
        try {
            Method m = state.getClass().getMethod("showToast", String.class);
            m.invoke(state, s);
        } catch (Throwable ignored) { }
    }

    private static String msg(Throwable t) {
        String m = t.getMessage();
        return (m == null || m.isEmpty()) ? t.toString() : m;
    }
}
