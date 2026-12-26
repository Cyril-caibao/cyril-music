package com.cyril.app;

import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import com.arthenica.ffmpegkit.FFmpegKit;
import com.arthenica.ffmpegkit.FFmpegSession;
import com.arthenica.ffmpegkit.ReturnCode;
import com.cyril.codec.CylCodec;
import com.multitrack.app.audio.AudioBufferStore;
import com.multitrack.app.audio.PcmBuffer;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * 多声道 .cyl 导出 / 导入桥接（原生 CYL 容器支持 1~8 声道，mode 6 多声道帧）。
 *
 * - 只有工程最大声道数 > 2 或 .cyl 头部声道数 > 2 时才接管；1/2 声道继续走原来的
 *   DawExport / DawImport，保持旧行为与兼容性。
 * - 导出按轨道写出 N 声道 16bit WAV，交给原生 CYL 编码为多个 N 声道 stem；
 *   导入逐轨解出 N 声道 WAV，经 FFmpeg 统一到工程采样率/16bit 后登记为 PcmBuffer
 *   的多声道 Source，保留轨名与时间线起止。
 */
public final class CyrCyl {
    private static final String TAG = "CyrCyl";
    private static final Handler UI = new Handler(Looper.getMainLooper());

    private CyrCyl() {
    }

    // ------------------------------------------------------------------ 导出

    /** EditorState.exportTo 钩子：format=cyl/cyl6 且工程有 >2 声道时接管。 */
    public static boolean exportProject(final Object editorState, final Uri destination, String format) {
        if (editorState == null || destination == null || format == null) return false;
        final String f = format.toLowerCase(Locale.ROOT);
        if (!f.equals("cyl") && !f.equals("cyl6")) return false;
        final Context ctx = AppCtxProvider.app();
        if (ctx == null) return false;
        try {
            final int ch = CyrFfmpeg.projectChannels();
            if (ch <= 2 || ch > 8) return false;
            final int projCh = ch;
            android.widget.Toast.makeText(ctx, "多声道 CYL 导出：正在准备 " + projCh + " 声道…",
                    android.widget.Toast.LENGTH_SHORT).show();
            new Thread(new Runnable() {
                @Override
                public void run() {
                    runExport(ctx, destination, f, projCh);
                }
            }, "cyr-cyl-export").start();
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "exportProject start failed", t);
            return false;
        }
    }

    private static void runExport(Context ctx, Uri destination, String f, int ch) {
        File dir = new File(ctx.getCacheDir(), "cyr_cyl_" + System.nanoTime());
        File encoded = new File(ctx.getCacheDir(), "cyr_cyl_" + System.nanoTime() + ".cyl");
        List<CyrFfmpeg.StemOut> stems = null;
        String msg = "多声道 CYL 导出失败";
        try {
            if (!dir.exists()) dir.mkdirs();
            int rate = projectRate(ctx);
            stems = CyrFfmpeg.writeProjectStems(dir, ch);
            if (stems == null || stems.isEmpty()) throw new Exception("工程里没有可导出的音轨");
            int n = stems.size();
            String[] paths = new String[n];
            String[] names = new String[n];
            long[] starts = new long[n];
            long[] lens = new long[n];
            for (int i = 0; i < n; i++) {
                CyrFfmpeg.StemOut s = stems.get(i);
                paths[i] = s.path;
                names[i] = s.name;
                starts[i] = s.start;
                lens[i] = s.length;
            }
            int profile = "cyl6".equals(f) ? 6 : 4;
            String outPath = encoded.getAbsolutePath();
            int rc = CylCodec.nativeEncode(outPath, paths, names, starts, lens,
                    rate, 16, 4096, profile, null, null, null, null);
            if (rc != 0) throw new Exception("CYL 编码失败(" + rc + ")：" + CylCodec.lastError());
            int vr = CylCodec.nativeVerify(outPath);
            if (vr != 0) {
                // 与旧导出相同的保底：多线程产物校验失败时切单线程重编
                CylCodec.nativeSetThreads(1);
                try {
                    rc = CylCodec.nativeEncode(outPath, paths, names, starts, lens,
                            rate, 16, 4096, profile, null, null, null, null);
                    if (rc != 0) throw new Exception("CYL 重编失败(" + rc + ")：" + CylCodec.lastError());
                    vr = CylCodec.nativeVerify(outPath);
                } finally {
                    CylCodec.nativeSetThreads(0);
                }
            }
            if (vr != 0) throw new Exception("CYL 校验失败(" + vr + ")：" + CylCodec.lastError());
            long h = CylCodec.nativeOpen(outPath);
            if (h == 0) throw new Exception("新 CYL 打不开：" + CylCodec.lastError());
            int[] info = new int[6];
            try {
                CylCodec.nativeInfo(h, info);
            } finally {
                CylCodec.nativeClose(h);
            }
            if (info[1] != ch) throw new Exception("声道数校验不一致（" + info[1] + " != " + ch + "）");
            copyTo(ctx, destination, encoded);
            msg = String.format(Locale.US, "✔ 已导出多声道 .cyl：%d 轨 · %d 声道 · %.2f MB",
                    n, ch, encoded.length() / 1048576.0);
            Log.i(TAG, "exported " + n + " stems x " + ch + "ch -> " + destination);
        } catch (Throwable t) {
            Log.w(TAG, "runExport failed", t);
            String m = t.getMessage();
            msg = "多声道 CYL 导出失败：" + (m == null || m.isEmpty() ? t.getClass().getSimpleName() : m);
        } finally {
            if (stems != null) {
                for (CyrFfmpeg.StemOut s : stems) safeDelete(new File(s.path));
            }
            safeDelete(encoded);
            safeDelete(dir);
        }
        android.widget.Toast.makeText(ctx, msg, android.widget.Toast.LENGTH_LONG).show();
    }

    // ------------------------------------------------------------------ 导入

    /**
     * EditorState.importUri 钩子：提前嗅探 CYL 头部，只有声道数 3~8 才接管；
     * 其余情况返回 false 交回 DawImport。
     */
    public static boolean importFile(final Object editorState, final Uri uri) {
        if (editorState == null || uri == null) return false;
        final Context ctx = AppCtxProvider.app();
        if (ctx == null) return false;
        try {
            byte[] h = readHeader(ctx, uri, 64);
            if (h == null || h.length < 12) return false;
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return false;
            int ch = h[9] & 0xff;
            if (ch <= 2 || ch > 8) return false;
            final String name = queryName(ctx, uri);
            setImporting(editorState, true);
            setProgress(editorState, 0f);
            new Thread(new Runnable() {
                @Override
                public void run() {
                    runImport(ctx, editorState, uri, name);
                }
            }, "cyr-cyl-import").start();
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "importFile sniff failed", t);
            return false;
        }
    }

    private static final class Pending {
        PcmBuffer pcm;
        String name;
        int frames;
        int start;
    }

    private static void runImport(Context ctx, final Object state, Uri uri, String displayName) {
        File cyl = null;
        List<File> keep = new ArrayList<>();
        final List<Pending> out = new ArrayList<>();
        String err = null;
        int ch = 0;
        int projRate = 44100;
        long timelineEnd = 0;
        try {
            cyl = new File(ctx.getCacheDir(), "cyr_cyl_imp_" + System.nanoTime() + ".cyl");
            copyUri(ctx, uri, cyl);
            long handle = CylCodec.nativeOpen(cyl.getAbsolutePath());
            if (handle == 0) throw new IOException("打不开 CYL：" + CylCodec.lastError());
            try {
                int[] info = new int[6];
                if (CylCodec.nativeInfo(handle, info) != 0) throw new IOException("读不到容器信息");
                int rate = info[0];
                ch = info[1];
                int bits = info[2];
                int nstems = info[3];
                if (ch <= 2 || ch > 8) throw new IOException("不是多声道 CYL（ch=" + ch + "）");
                int targetRate = projectRate(ctx);
                projRate = targetRate;
                long total = CylCodec.nativeFrames(handle);
                for (int i = 0; i < nstems; i++) {
                    setProgress(state, (i + 0.5f) / Math.max(1, nstems));
                    long[] rg = new long[2];
                    if (CylCodec.nativeStemRange(handle, i, rg) != 0) continue;
                    File raw = new File(ctx.getCacheDir(), "cyr_cyl_raw_" + System.nanoTime() + "_" + i + ".wav");
                    int rc = CylCodec.nativeDecodeRangeToWav(handle, raw.getAbsolutePath(), null, i, rg[0], rg[1]);
                    if (rc != 0) {
                        safeDelete(raw);
                        throw new IOException("解码第 " + (i + 1) + " 轨失败(" + rc + ")：" + CylCodec.lastError());
                    }
                    File loadWav;
                    if (rate == targetRate && bits == 16) {
                        loadWav = raw;
                    } else {
                        loadWav = new File(ctx.getCacheDir(), "cyr_cyl_pcm_" + System.nanoTime() + "_" + i + ".wav");
                        boolean ok = transcodeWav(raw, loadWav, targetRate, ch);
                        safeDelete(raw);
                        if (!ok || !loadWav.exists()) {
                            safeDelete(loadWav);
                            throw new IOException("转换第 " + (i + 1) + " 轨到工程采样率失败");
                        }
                    }
                    keep.add(loadWav);
                    PcmBuffer pcm = CyrFfmpeg.loadWavFile(loadWav, targetRate, ch);
                    if (pcm == null || pcm.getFrames() <= 0) {
                        safeDelete(loadWav);
                        keep.remove(loadWav);
                        throw new IOException("读取第 " + (i + 1) + " 轨多声道 PCM 失败");
                    }
                    String nm = CylCodec.nativeStemName(handle, i);
                    if (nm == null || nm.isEmpty()) nm = "轨 " + (i + 1);
                    Pending p = new Pending();
                    p.pcm = pcm;
                    p.name = nm;
                    p.frames = pcm.getFrames();
                    long st = rate > 0 ? Math.round(rg[0] * (double) targetRate / rate) : 0;
                    p.start = (int) Math.max(0, st);
                    out.add(p);
                    long end = st + p.frames;
                    if (rg[1] <= 0) end = Math.max(end, Math.round(total * (double) targetRate / rate));
                    timelineEnd = Math.max(timelineEnd, end);
                }
            } finally {
                CylCodec.nativeClose(handle);
            }
        } catch (Throwable t) {
            err = t.getMessage() == null ? t.toString() : t.getMessage();
            Log.w(TAG, "runImport failed", t);
        } finally {
            safeDelete(cyl);
        }
        final String fail = err;
        final String label = (displayName == null || displayName.isEmpty()) ? "多声道 CYL" : displayName;
        final int fch = ch;
        final int frate = projRate;
        final long tl = timelineEnd;
        UI.post(new Runnable() {
            @Override
            public void run() {
                if (fail != null || out.isEmpty()) {
                    setImporting(state, false);
                    showToast(state, "导入失败：" + (fail == null ? "没有可用的音轨" : fail));
                    return;
                }
                try {
                    applyToProject(out, fch);
                    setProgress(state, 1.0f);
                    showToast(state, String.format(Locale.US, "已导入 %s：%d 轨 · %d 声道 · %.2f s",
                            label, out.size(), fch, tl / (double) Math.max(1, frate)));
                } catch (Throwable t) {
                    showToast(state, "写入工程失败：" + t);
                } finally {
                    setImporting(state, false);
                }
            }
        });
    }

    private static void applyToProject(List<Pending> list, int ch) throws Exception {
        Class<?> pcls = Class.forName("com.multitrack.app.model.Project");
        Object project = pcls.getField("INSTANCE").get(null);
        Method addTrack = pcls.getMethod("addTrack");
        Method addClip = pcls.getMethod("addClip",
                Class.forName("com.multitrack.app.model.Track"),
                String.class, String.class, int.class, int.class, String.class);
        Method genId = null;
        try {
            genId = Class.forName("com.multitrack.app.audio.ConstantsKt").getDeclaredMethod("genId", String.class);
            genId.setAccessible(true);
        } catch (Throwable ignored) {
        }
        for (int i = 0; i < list.size(); i++) {
            Pending p = list.get(i);
            Object track = addTrack.invoke(project);
            String color = "";
            try {
                Object cv = call(track, "getColor");
                if (cv != null) color = cv.toString();
            } catch (Throwable ignored) {
            }
            String bid;
            try {
                bid = genId != null ? (String) genId.invoke(null, "buf")
                        : "cyl_mch_" + System.nanoTime() + "_" + i;
            } catch (Throwable t) {
                bid = "cyl_mch_" + System.nanoTime() + "_" + i;
            }
            AudioBufferStore.INSTANCE.put(bid, p.pcm);
            addClip.invoke(project, track, bid, p.name, p.frames, p.start, color);
        }
        try {
            call(project, "notifyChanged");
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ helpers

    private static boolean transcodeWav(File in, File out, int rate, int ch) {
        try {
            String[] args = new String[]{
                    "-y", "-v", "error",
                    "-i", in.getAbsolutePath(),
                    "-map", "0:a:0", "-vn",
                    "-c:a", "pcm_s16le",
                    "-ar", String.valueOf(rate),
                    "-ac", String.valueOf(ch),
                    out.getAbsolutePath()
            };
            FFmpegSession session = FFmpegKit.executeWithArguments(args);
            boolean ok = session != null && ReturnCode.isSuccess(session.getReturnCode());
            if (!ok) Log.w(TAG, "ffmpeg transcode failed: " + (session == null ? "null" : session.getFailStackTrace()));
            return ok;
        } catch (Throwable t) {
            Log.w(TAG, "transcodeWav failed", t);
            return false;
        }
    }

    private static int projectRate(Context ctx) {
        try {
            Object project = Class.forName("com.multitrack.app.model.Project").getField("INSTANCE").get(null);
            Object v = call(project, "getSampleRate");
            if (v instanceof Number) return ((Number) v).intValue();
        } catch (Throwable ignored) {
        }
        return 44100;
    }

    private static Object call(Object target, String method) throws Exception {
        Method m = target.getClass().getMethod(method);
        m.setAccessible(true);
        return m.invoke(target);
    }

    private static void setImporting(Object state, boolean v) {
        try {
            Method m = state.getClass().getDeclaredMethod("setImporting", boolean.class);
            m.setAccessible(true);
            m.invoke(state, v);
        } catch (Throwable ignored) {
        }
    }

    private static void setProgress(final Object state, final float p) {
        UI.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Method m = state.getClass().getDeclaredMethod("setImportProgress", float.class);
                    m.setAccessible(true);
                    m.invoke(state, p);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void showToast(Object state, String msg) {
        try {
            Method m = state.getClass().getDeclaredMethod("showToast", String.class);
            m.setAccessible(true);
            m.invoke(state, msg);
        } catch (Throwable ignored) {
        }
    }

    private static byte[] readHeader(Context ctx, Uri uri, int max) throws Exception {
        InputStream in = ctx.getContentResolver().openInputStream(uri);
        if (in == null) return null;
        try {
            byte[] buf = new byte[max];
            int got = 0;
            while (got < max) {
                int n = in.read(buf, got, max - got);
                if (n <= 0) break;
                got += n;
            }
            if (got == max) return buf;
            byte[] out = new byte[got];
            System.arraycopy(buf, 0, out, 0, got);
            return out;
        } finally {
            try { in.close(); } catch (Throwable ignored) { }
        }
    }

    private static void copyUri(Context ctx, Uri uri, File dst) throws IOException {
        InputStream in = ctx.getContentResolver().openInputStream(uri);
        if (in == null) throw new IOException("打不开文件");
        try (FileOutputStream out = new FileOutputStream(dst)) {
            byte[] b = new byte[8192];
            int n;
            while ((n = in.read(b)) > 0) out.write(b, 0, n);
        } finally {
            try { in.close(); } catch (Throwable ignored) { }
        }
    }

    private static void copyTo(Context ctx, Uri destination, File src) throws IOException {
        OutputStream out;
        if ("file".equalsIgnoreCase(destination.getScheme())) {
            File f = new File(destination.getPath());
            File parent = f.getParentFile();
            if (parent != null && !parent.exists()) parent.mkdirs();
            out = new FileOutputStream(f);
        } else {
            out = ctx.getContentResolver().openOutputStream(destination);
            if (out == null) throw new IOException("无法写入目标位置");
        }
        try (FileInputStream in = new FileInputStream(src)) {
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = in.read(b)) > 0) out.write(b, 0, n);
        } finally {
            try { out.close(); } catch (Throwable ignored) { }
        }
    }

    private static String queryName(Context ctx, Uri uri) {
        try {
            android.database.Cursor c = ctx.getContentResolver()
                    .query(uri, new String[]{"_display_name"}, null, null, null);
            if (c != null) {
                try {
                    if (c.moveToFirst()) {
                        String s = c.getString(0);
                        if (s != null && !s.isEmpty()) return s;
                    }
                } finally {
                    c.close();
                }
            }
        } catch (Throwable ignored) {
        }
        String seg = uri.getLastPathSegment();
        return seg == null ? "" : seg;
    }

    private static void safeDelete(File f) {
        if (f == null) return;
        try {
            if (f.isDirectory()) {
                File[] ls = f.listFiles();
                if (ls != null) for (File x : ls) safeDelete(x);
            }
            f.delete();
        } catch (Throwable ignored) {
        }
    }
}
