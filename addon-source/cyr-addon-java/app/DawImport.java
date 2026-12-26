package com.cyril.app;

import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import com.cyril.codec.AudioImport;
import com.cyril.codec.CylCodec;
import com.cyril.codec.NeuralCodec;
import com.cyril.codec.NeuralContainer;
import com.cyril.codec.Resampler;
import com.cyril.codec.WavIo;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * 原版专业多轨界面（com.multitrack.app 的 DAW）的 .cyr/.cyl 导入补丁。
 *
 * <p>原版 ImportAudio 只认 wav 与 MediaCodec，遇到 CYR/CYL 直接返回 null，
 * 于是弹「无法解码该音频文件」。这里挂在 EditorState.importUri 入口，
 * 用我们自己的 C 内核（libcylcodec.so）解出每条 stem，再反射调用原版
 * Project/AudioBufferStore 摆回时间线，其余编辑能力保持原样。</p>
 */
public final class DawImport {
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static int projectRate = 48000;

    private DawImport() {}

    static final class Stem {
        String name;
        float[] left;
        float[] right;
        long startFrame;
        int frames;
    }

    /** 返回 true 表示本方法已经接管（文件是 .cyr/.cyl）；false 交回原版逻辑。 */
    public static boolean importFile(Object state, Uri uri) {
        final Context ctx = AppCtxProvider.app();
        if (ctx == null || uri == null) return false;
        String name = queryName(ctx, uri);
        String lower = name == null ? "" : name.toLowerCase(Locale.ROOT);
        boolean byName = lower.endsWith(".cyr") || lower.endsWith(".cyl");
        String magic = sniff(ctx, uri);
        if (!byName && !"CYL1".equals(magic) && !"CYR1".equals(magic)) return false;

        final String nm = (name == null || name.isEmpty()) ? "音频工程" : name;
        setImporting(state, true);
        setProgress(state, 0f);
        new Thread(() -> {
            List<Stem> stems = null;
            String err = null;
            try {
                File copy = new File(ctx.getCacheDir(), "daw-" + System.nanoTime()
                        + (lower.endsWith(".cyr") ? ".cyr" : ".cyl"));
                copyUri(ctx, uri, copy);
                byte[] head = new byte[4];
                try (InputStream in = new FileInputStream(copy)) {
                    if (in.read(head) != 4) throw new IOException("文件过短");
                }
                String m = new String(head, "ISO-8859-1");
                if ("CYL1".equals(m)) stems = decodeCyl(ctx, copy, state);
                else if ("CYR1".equals(m)) stems = decodeCyr(ctx, copy, state);
                else err = "不是 .cyl / .cyr（头部 " + m + "）";
            } catch (Throwable t) {
                err = t.getMessage() == null ? t.toString() : t.getMessage();
            }
            final List<Stem> fs = stems;
            final String fe = err;
            UI.post(() -> {
                setImporting(state, false);
                if (fs == null || fs.isEmpty()) {
                    showToast(state, "导入失败：" + (fe == null ? "没有可用的音轨" : fe));
                    return;
                }
                try {
                    applyToProject(fs, nm);
                    long end = 0;
                    for (Stem s : fs) end = Math.max(end, s.startFrame + s.frames);
                    setProgress(state, 1f);
                    showToast(state, "已导入 " + nm + "：" + fs.size() + " 轨 · "
                            + String.format(Locale.US, "%.2f", end / (double) projectRate) + " s");
                } catch (Throwable t) {
                    showToast(state, "写入工程失败：" + t);
                }
            });
        }, "daw-import").start();
        return true;
    }

    /* ---------------- 解码 ---------------- */

    private static List<Stem> decodeCyl(Context ctx, File f, Object state) throws Exception {
        long h = CylCodec.nativeOpen(f.getAbsolutePath());
        if (h == 0) throw new IOException("打不开 CYL：" + CylCodec.lastError());
        try {
            int[] info = new int[6];
            if (CylCodec.nativeInfo(h, info) != 0) throw new IOException("读不到容器信息");
            int sr = info[0], ch = info[1], n = info[3];
            int pRate = projectRate(ctx);
            List<Stem> out = new ArrayList<>();
            for (int i = 0; i < n; i++) {
                File wav = new File(ctx.getCacheDir(), "daw-stem-" + System.nanoTime() + "-" + i + ".wav");
                long[] rg = new long[2];
                if (CylCodec.nativeStemRange(h, i, rg) != 0) continue;
                if (CylCodec.nativeDecodeRangeToWav(h, wav.getAbsolutePath(), null, i, rg[0], rg[1]) != 0) {
                    //noinspection ResultOfMethodCallIgnored
                    wav.delete();
                    continue;
                }
                WavIo.Wav w = WavIo.read(readAll(wav));
                float[] l = toFloat(w.pcm, 0, w.channels);
                float[] r = w.channels > 1 ? toFloat(w.pcm, 1, w.channels) : l;
                if (sr != pRate) {
                    l = Resampler.resample(l, sr, pRate);
                    r = (r == l) ? l : Resampler.resample(r, sr, pRate);
                }
                Stem s = new Stem();
                String sn = CylCodec.nativeStemName(h, i);
                s.name = (sn == null || sn.isEmpty()) ? ("轨 " + (i + 1)) : sn;
                s.left = l;
                s.right = r;
                s.frames = l.length;
                s.startFrame = Math.round(rg[0] * (double) pRate / sr);
                out.add(s);
                //noinspection ResultOfMethodCallIgnored
                wav.delete();
                setProgress(state, (i + 1f) / Math.max(1, n));
            }
            return out;
        } finally {
            CylCodec.nativeClose(h);
        }
    }


    private static List<Stem> decodeCyr(Context ctx, File f, Object state) throws Exception {
        byte[] all = readAll(f);
        NeuralContainer.Parsed p = NeuralContainer.read(all);
        int pRate = projectRate(ctx);
        float[] l, r;
        if (p.media != null && p.media.length > 0) {
            String ext = (p.header.mediaExt == null || p.header.mediaExt.isEmpty()) ? "m4a" : p.header.mediaExt;
            File tmp = new File(ctx.getCacheDir(), "daw-cyrmedia-" + System.nanoTime() + "." + ext);
            try (FileOutputStream os = new FileOutputStream(tmp)) { os.write(p.media); }
            File wav = new File(ctx.getCacheDir(), "daw-cyr-" + System.nanoTime() + ".wav");
            try {
                int[] rf = AudioImport.decodeStereoToWav(ctx, Uri.fromFile(tmp), pRate, wav, "cyr");
                WavIo.Wav w = WavIo.read(readAll(wav));
                l = toFloat(w.pcm, 0, w.channels);
                r = w.channels > 1 ? toFloat(w.pcm, 1, w.channels) : l;
                if (rf.length > 0 && rf[0] < l.length) {
                    // 以实际帧数为准
                }
            } finally {
                //noinspection ResultOfMethodCallIgnored
                tmp.delete();
                //noinspection ResultOfMethodCallIgnored
                wav.delete();
            }
        } else {
            NeuralCodec neural = new NeuralCodec(ctx);
            if (!neural.isLoaded()) neural.load(null);
            int k = p.header.codebooks, nf = p.header.frameCount;
            l = neural.decode(p.codes, k, nf, null);
            r = p.codesR != null ? neural.decode(p.codesR, k, nf, null) : l;
            float g = p.header.gain > 0 ? p.header.gain : 1f;
            l = Resampler.resample(l, NeuralCodec.SR, pRate);
            r = (r == l) ? l : Resampler.resample(r, NeuralCodec.SR, pRate);
            if (g != 1f) {
                float[] l2 = l.clone(), r2 = r.clone();
                for (int i = 0; i < l2.length; i++) { l2[i] *= g; r2[i] *= g; }
                l = l2; r = r2;
            }
        }
        Stem s = new Stem();
        s.name = "CYR";
        s.left = l;
        s.right = r;
        s.frames = l.length;
        s.startFrame = 0;
        List<Stem> out = new ArrayList<>();
        out.add(s);
        setProgress(state, 1f);
        return out;
    }

    private static float[] toFloat(short[] pcm, int ch, int channels) {
        int n = pcm.length / channels;
        float[] f = new float[n];
        for (int i = 0; i < n; i++) f[i] = pcm[i * channels + ch] / 32768f;
        return f;
    }

    /* ---------------- 写回原版工程（反射） ---------------- */

    private static void applyToProject(List<Stem> stems, String name) throws Exception {
        Class<?> projectCls = Class.forName("com.multitrack.app.model.Project");
        Object project = projectCls.getField("INSTANCE").get(null);
        int rate = (Integer) call(project, "getSampleRate");
        Class<?> bufCls = Class.forName("com.multitrack.app.audio.PcmBuffer");
        Class<?> storeCls = Class.forName("com.multitrack.app.audio.AudioBufferStore");
        Object store = storeCls.getField("INSTANCE").get(null);
        Class<?> tripleCls = Class.forName("kotlin.Triple");
        Constructor<?> bufCtor = bufCls.getDeclaredConstructor(int.class, int.class, float[].class,
                float[].class, int.class, tripleCls);
        Class<?> constCls = Class.forName("com.multitrack.app.audio.ConstantsKt");
        Method genId = constCls.getDeclaredMethod("genId", String.class);
        Method addTrack = projectCls.getMethod("addTrack");
        Method addClip = projectCls.getMethod("addClip", Class.forName("com.multitrack.app.model.Track"),
                String.class, String.class, int.class, int.class, String.class);
        Method put = storeCls.getMethod("put", String.class, bufCls);

        // 不清空工程：.cyr/.cyl 与已有的多轨可以叠加后再整体导出 .cyl
        for (Stem s : stems) {
            Object track = addTrack.invoke(project);
            String color = (String) call(track, "getColor");
            String id = (String) genId.invoke(null, "buf");
            Object pcm = bufCtor.newInstance(rate, 2, s.left, s.right, s.frames, null);
            put.invoke(store, id, pcm);
            addClip.invoke(project, track, id, s.name, s.frames, (int) Math.max(0, s.startFrame), color);
        }
        // 让界面重建一次
        try { call(project, "notifyChanged"); } catch (Throwable ignored) { }
    }

    private static Object call(Object target, String name) throws Exception {
        Method m = target.getClass().getMethod(name);
        m.setAccessible(true);
        return m.invoke(target);
    }

    private static int projectRate(Context ctx) {
        try {
            Class<?> c = Class.forName("com.multitrack.app.model.Project");
            Object p = c.getField("INSTANCE").get(null);
            projectRate = (Integer) call(p, "getSampleRate");
        } catch (Throwable ignored) { }
        return projectRate;
    }

    /* ---------------- EditorState 反射 ---------------- */

    private static void setImporting(Object state, boolean b) {
        try {
            Method m = state.getClass().getDeclaredMethod("setImporting", boolean.class);
            m.setAccessible(true);
            m.invoke(state, b);
        } catch (Throwable ignored) { }
    }

    private static void setProgress(Object state, float f) {
        UI.post(() -> {
            try {
                Method m = state.getClass().getDeclaredMethod("setImportProgress", float.class);
                m.setAccessible(true);
                m.invoke(state, f);
            } catch (Throwable ignored) { }
        });
    }

    private static void showToast(Object state, String msg) {
        try {
            Method m = state.getClass().getDeclaredMethod("showToast", String.class);
            m.setAccessible(true);
            m.invoke(state, msg);
        } catch (Throwable ignored) { }
    }

    /* ---------------- 工具 ---------------- */

    /** 只读文件头 4 字节判断魔数，避免整份拷贝再判断。 */
    private static String sniff(Context ctx, Uri uri) {
        try (InputStream in = ctx.getContentResolver().openInputStream(uri)) {
            if (in == null) return null;
            byte[] b = new byte[4];
            int n = in.read(b);
            return n == 4 ? new String(b, "ISO-8859-1") : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static String queryName(Context ctx, Uri uri) {
        try (android.database.Cursor c = ctx.getContentResolver()
                .query(uri, new String[]{android.provider.OpenableColumns.DISPLAY_NAME}, null, null, null)) {
            if (c != null && c.moveToFirst()) return c.getString(0);
        } catch (Throwable ignored) { }
        String s = uri.getLastPathSegment();
        return s == null ? "" : s;
    }

    private static void copyUri(Context ctx, Uri uri, File dst) throws IOException {
        try (InputStream in = ctx.getContentResolver().openInputStream(uri);
             FileOutputStream out = new FileOutputStream(dst)) {
            if (in == null) throw new IOException("打不开文件");
            byte[] b = new byte[8192];
            int n;
            while ((n = in.read(b)) > 0) out.write(b, 0, n);
        }
    }

    private static byte[] readAll(File f) throws IOException {
        try (FileInputStream in = new FileInputStream(f)) {
            byte[] all = new byte[(int) f.length()];
            int off = 0, n;
            while (off < all.length && (n = in.read(all, off, all.length - off)) > 0) off += n;
            return all;
        }
    }

    private static Field f(String cls, String name) throws Exception {
        Field x = Class.forName(cls).getDeclaredField(name);
        x.setAccessible(true);
        return x;
    }
}
