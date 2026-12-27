package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * 4.0.79：离线歌词识别模型管理。
 * 只保留唯一且最好的 Whisper small 多语言模型（约 392MB，12 层），不再提供 tiny / base 档位，
 * 也不再区分中文/英文两份模型文件：同一份 small 权重同时服务中英文歌曲，按歌名语言自动选择解码语言。
 * 模型放在 App 私有目录 files/cyr_whisper_model/small/；旧版本的 zh|en/tiny|base 目录会自动迁移/清理。
 */
public final class CyrWhisperModel {
    public static final String PREFS = "cyr_whisper_model";
    public static final String[] LANG_KEYS = {"zh", "en"};
    public static final String[] LANG_NAMES = {"中文", "英文"};
    public static final int[] LANG_IDS = {50260, 50259};
    /** 只保留一个档位：small。 */
    public static final String[] SIZE_KEYS = {"small"};
    public static final String[] SIZE_NAMES = {"small（约 392MB，最准）"};
    public static final int[] SIZE_LAYERS = {12};
    public static final String[] NAMES = {
            CyrWhisperEngine.ENCODER_FILE,
            CyrWhisperEngine.DECODER_FILE,
            CyrWhisperEngine.DECODER_PAST_FILE,
            CyrWhisperEngine.TOKENIZER_FILE
    };
    private static final String[] REMOTE_PATHS = {
            "onnx/encoder_model_quantized.onnx",
            "onnx/decoder_model_quantized.onnx",
            "onnx/decoder_with_past_model_quantized.onnx",
            "tokenizer.json"
    };
    private static final long[][] EXPECTED = {
            {92324809L, 155991279L, 141679457L, 2480466L}
    };
    private static final String[] MIRRORS = {
            "https://hf-mirror.com/Xenova/whisper-%s/resolve/main/",
            "https://huggingface.co/Xenova/whisper-%s/resolve/main/"
    };

    public static volatile boolean downloading = false;
    public static volatile int dlLang = 0;
    public static volatile int dlSize = 0;
    public static volatile int currentFile = 0;
    public static volatile long doneBytes = 0L;
    public static volatile long fileDoneBytes = 0L;
    public static volatile String error = "";
    public static volatile String message = "";
    private static volatile Thread worker;
    private static volatile float[] melCache;
    private static volatile boolean legacyChecked = false;

    private CyrWhisperModel() { }

    private static int sizeIdx(int sizeIdx) {
        return Math.max(0, Math.min(SIZE_KEYS.length - 1, sizeIdx));
    }

    public static long totalBytes(int sizeIdx) {
        long t = 0;
        for (long v : EXPECTED[sizeIdx(sizeIdx)]) t += v;
        return t;
    }

    public static long expectedLen(int sizeIdx, int fileIdx) {
        return EXPECTED[sizeIdx(sizeIdx)][fileIdx];
    }

    public static File rootDir(Context c) {
        File d = new File(c.getFilesDir(), "cyr_whisper_model");
        if (!d.exists()) d.mkdirs();
        migrateLegacy(c, d);
        return d;
    }

    /** 4.0.79：旧版按语言/档位分目录；把已有的 small 权重搬到共享 small 目录，并删除 tiny/base 等旧目录释放空间。 */
    private static void migrateLegacy(Context c, File root) {
        if (legacyChecked) return;
        synchronized (CyrWhisperModel.class) {
            if (legacyChecked) return;
            try {
                File shared = new File(root, SIZE_KEYS[0]);
                if (!dirReady(shared, 0)) {
                    // 旧版 zh/small 或 en/small 可直接复用
                    File legacy = null;
                    File zh = new File(new File(root, "zh"), SIZE_KEYS[0]);
                    File en = new File(new File(root, "en"), SIZE_KEYS[0]);
                    if (dirReady(zh, 0)) legacy = zh;
                    else if (dirReady(en, 0)) legacy = en;
                    if (legacy != null) {
                        if (!shared.exists()) shared.mkdirs();
                        for (int i = 0; i < NAMES.length; i++) {
                            File src = new File(legacy, NAMES[i]);
                            File dst = new File(shared, NAMES[i]);
                            if (!src.isFile()) continue;
                            if (dst.exists()) dst.delete();
                            if (!src.renameTo(dst)) copyFile(src, dst);
                        }
                    }
                }
                // 清理旧版本目录（tiny/base/旧 small 副本），只保留共享 small
                deleteTree(new File(root, "zh"));
                deleteTree(new File(root, "en"));
                deleteTree(new File(root, "tiny"));
                deleteTree(new File(root, "base"));
            } catch (Throwable ignored) { }
            legacyChecked = true;
        }
    }

    private static void copyFile(File src, File dst) {
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            in = new FileInputStream(src);
            out = new FileOutputStream(dst);
            byte[] buf = new byte[65536];
            int r;
            while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
            out.flush();
        } catch (Throwable ignored) {
        } finally {
            try { if (in != null) in.close(); } catch (Throwable ignored) { }
            try { if (out != null) out.close(); } catch (Throwable ignored) { }
        }
    }

    private static void deleteTree(File f) {
        try {
            if (f == null || !f.exists()) return;
            if (f.isDirectory()) {
                File[] cs = f.listFiles();
                if (cs != null) for (File c : cs) deleteTree(c);
            }
            f.delete();
        } catch (Throwable ignored) { }
    }

    private static boolean dirReady(File dir, int sizeIdx) {
        try {
            if (dir == null || !dir.isDirectory()) return false;
            for (int i = 0; i < NAMES.length; i++) {
                File f = new File(dir, NAMES[i]);
                if (!f.isFile() || f.length() < (EXPECTED[sizeIdx(sizeIdx)][i] * 95L / 100L)) return false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** 唯一模型目录：files/cyr_whisper_model/small/（中英文共用同一份权重）。 */
    public static File modelDir(Context c, int langIdx, int sizeIdx) {
        File d = new File(rootDir(c), SIZE_KEYS[0]);
        if (!d.exists()) d.mkdirs();
        return d;
    }

    public static File file(Context c, int langIdx, int sizeIdx, int fileIdx) {
        return new File(modelDir(c, langIdx, sizeIdx), NAMES[fileIdx]);
    }

    public static boolean isReady(Context c, int langIdx, int sizeIdx) {
        if (c == null) return false;
        try { return dirReady(modelDir(c, langIdx, 0), 0); }
        catch (Throwable t) { return false; }
    }

    public static boolean hasAnyReady(Context c) {
        return isReady(c, 0, 0);
    }

    public static int readyCount(Context c, int langIdx, int sizeIdx) {
        int n = 0;
        try {
            File d = modelDir(c, langIdx, 0);
            for (int i = 0; i < NAMES.length; i++) {
                File f = new File(d, NAMES[i]);
                if (f.isFile() && f.length() >= (EXPECTED[0][i] * 95L / 100L)) n++;
            }
        } catch (Throwable ignored) { }
        return n;
    }

    /** 已下载的唯一模型配置：返回 {langIdx, sizeIdx=0, layers=12}；未下载返回 null。 */
    public static int[] pickProfile(Context c) {
        if (c == null || !isReady(c, 0, 0)) return null;
        int preferLang = 0;
        try { preferLang = prefs(c).getInt("sel_lang", 0); } catch (Throwable ignored) { }
        preferLang = Math.max(0, Math.min(LANG_KEYS.length - 1, preferLang));
        return new int[]{preferLang, 0, SIZE_LAYERS[0]};
    }

    /** 某一语言的最佳模型配置：只有一个 small 档位，已下载即返回该语言配置。 */
    public static int[] bestProfile(Context c, int langIdx) {
        if (c == null || !isReady(c, 0, 0)) return null;
        int l = Math.max(0, Math.min(LANG_KEYS.length - 1, langIdx));
        return new int[]{l, 0, SIZE_LAYERS[0]};
    }

    public static boolean bothLanguagesReady(Context c) {
        return hasAnyReady(c);
    }

    public static void setSelected(Context c, int langIdx, int sizeIdx) {
        int l = Math.max(0, Math.min(LANG_KEYS.length - 1, langIdx));
        prefs(c).edit().putInt("sel_lang", l).putInt("sel_size", 0).apply();
    }

    public static synchronized float[] loadMelFilters(Context c) throws Exception {
        if (melCache != null) return melCache;
        InputStream in = c.getAssets().open("cyr_mel80.bin");
        ByteArrayOutputStream bo = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int r;
        while ((r = in.read(buf)) > 0) bo.write(buf, 0, r);
        in.close();
        melCache = CyrWhisperMel.parseMelFilters(bo.toByteArray());
        return melCache;
    }

    public static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** 启动唯一 small 模型下载；下载完成后自动触发后台解析。 */
    public static synchronized void startDownload(final Context ctx) {
        startDownload(ctx, 0, 0);
    }

    /** 下载 small 模型；langIdx 仅决定后台解析默认语言偏好，模型文件中英文共用。 */
    public static synchronized void startDownload(final Context ctx, final int langIdx, final int sizeIdx) {
        if (ctx == null) return;
        final Context c = ctx.getApplicationContext();
        final int l = Math.max(0, Math.min(LANG_KEYS.length - 1, langIdx));
        setSelected(c, l, 0);
        if (isReady(c, l, 0)) {
            message = "模型已下载";
            error = "";
            downloading = false;
            dlLang = l;
            dlSize = 0;
            doneBytes = totalBytes(0);
            CyrLyricsAiEngine.ensureStarted(c);
            return;
        }
        if (downloading) return;
        downloading = true;
        dlLang = l;
        dlSize = 0;
        error = "";
        message = "准备下载最好歌词模型（Whisper small · 约 392MB）...";
        final long total = totalBytes(0);
        long base = 0;
        int first = 0;
        for (int i = 0; i < NAMES.length; i++) {
            if (fileOk(file(c, l, 0, i), 0, i)) base += EXPECTED[0][i];
            else { first = i; break; }
        }
        doneBytes = base;
        fileDoneBytes = 0L;
        currentFile = first;
        worker = new Thread(new Runnable() {
            @Override public void run() {
                try {
                    android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
                    File d = modelDir(c, l, 0);
                    for (int i = 0; i < NAMES.length; i++) {
                        if (fileOk(file(c, l, 0, i), 0, i)) continue;
                        currentFile = i;
                        fileDoneBytes = 0;
                        message = "正在下载最好歌词模型 " + (i + 1) + "/4：" + NAMES[i];
                        downloadOne(c, l, 0, i, d);
                    }
                    doneBytes = total;
                    message = "最好歌词模型（small · 约 392MB）下载完成，开始解析歌曲歌词";
                    prefs(c).edit().putBoolean("ready", true).putLong("time", System.currentTimeMillis()).apply();
                    downloading = false;
                    CyrLyricsAiEngine.ensureStarted(c);
                } catch (Throwable t) {
                    error = "下载失败：" + shortErr(t);
                    message = error;
                    downloading = false;
                }
            }
        }, "cyr-whisper-download");
        worker.start();
    }

    private static String shortErr(Throwable t) {
        String m = t.getMessage();
        if (m == null || m.length() == 0) m = t.getClass().getSimpleName();
        return m.length() > 80 ? m.substring(0, 80) : m;
    }

    private static boolean fileOk(File f, int sizeIdx, int fileIdx) {
        try {
            int s = sizeIdx(sizeIdx);
            return f.isFile() && f.length() >= (EXPECTED[s][fileIdx] * 95L / 100L);
        } catch (Throwable t) {
            return false;
        }
    }

    private static void downloadOne(Context c, int lang, int size, int idx, File dir) throws Exception {
        int s = sizeIdx(size);
        File out = new File(dir, NAMES[idx]);
        File part = new File(dir, NAMES[idx] + ".part");
        if (part.exists()) part.delete();
        Throwable last = null;
        for (int mi = 0; mi < MIRRORS.length; mi++) {
            String url = String.format(MIRRORS[mi], SIZE_KEYS[s]) + REMOTE_PATHS[idx];
            for (int attempt = 0; attempt < 2; attempt++) {
                try {
                    fetch(url, part, s, idx);
                    if (!fileOk(part, s, idx)) throw new Exception("文件大小不完整");
                    if (out.exists()) out.delete();
                    if (!part.renameTo(out)) throw new Exception("保存模型失败");
                    doneBytes += Math.min(EXPECTED[s][idx], out.length());
                    fileDoneBytes = 0L;
                    return;
                } catch (Throwable t) {
                    last = t;
                    try { if (part.exists()) part.delete(); } catch (Throwable ignored) { }
                }
            }
        }
        if (last != null) throw new Exception(shortErr(last), last instanceof Exception ? (Exception) last : null);
        throw new Exception("所有下载源均失败");
    }

    private static void fetch(String urlStr, File out, int size, int idx) throws Exception {
        int s = sizeIdx(size);
        HttpURLConnection conn = null;
        String cur = urlStr;
        for (int redirect = 0; redirect < 6; redirect++) {
            URL u = new URL(cur);
            conn = (HttpURLConnection) u.openConnection();
            conn.setConnectTimeout(15000);
            conn.setReadTimeout(30000);
            conn.setInstanceFollowRedirects(false);
            conn.setRequestProperty("User-Agent", "CyrilMusic/4.0");
            conn.connect();
            int code = conn.getResponseCode();
            if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                String loc = conn.getHeaderField("Location");
                conn.disconnect();
                if (loc == null || loc.length() == 0) throw new Exception("重定向地址为空");
                if (loc.startsWith("/")) {
                    URL base = new URL(cur);
                    loc = base.getProtocol() + "://" + base.getHost() + loc;
                }
                cur = loc;
                continue;
            }
            if (code != 200) {
                conn.disconnect();
                throw new Exception("HTTP " + code);
            }
            InputStream in = conn.getInputStream();
            OutputStream os = new FileOutputStream(out);
            byte[] buf = new byte[65536];
            long got = 0;
            long limit = EXPECTED[s][idx] + 1024 * 1024;
            int r;
            while ((r = in.read(buf)) > 0) {
                os.write(buf, 0, r);
                got += r;
                fileDoneBytes = got;
                if (got > limit) throw new Exception("下载数据异常");
            }
            os.flush();
            os.close();
            in.close();
            conn.disconnect();
            return;
        }
        throw new Exception("重定向过多");
    }

    public static boolean isDownloadingSelected(Context c, int langIdx, int sizeIdx) {
        return downloading;
    }

    public static String profileLabel(int langIdx, int sizeIdx) {
        return "Whisper small 多语言模型";
    }

    public static String statusText(Context c, int langIdx, int sizeIdx) {
        if (downloading) {
            long total = totalBytes(0);
            long done = Math.max(0, doneBytes) + Math.min(fileDoneBytes,
                    currentFile >= 0 && currentFile < EXPECTED[0].length ? EXPECTED[0][currentFile] : 0);
            if (done > total) done = total;
            int pct = (int) (done * 100L / Math.max(1L, total));
            return "正在下载最好歌词模型（small · 约 392MB）" + pct + "%\n" + message;
        }
        if (error != null && error.length() > 0) return error;
        if (isReady(c, 0, 0)) {
            return "最好歌词模型（Whisper small · 约 392MB）已下载\n" + CyrLyricsAiEngine.statusText(c);
        }
        int rc = readyCount(c, 0, 0);
        return rc > 0 ? "最好歌词模型（Whisper small）下载未完成（" + rc + "/4），点击继续下载"
                : "尚未下载最好歌词模型（Whisper small · 约 392MB）";
    }

    public static int progressPercent(Context c, int langIdx, int sizeIdx) {
        if (!downloading) {
            return isReady(c, 0, 0) ? 100 : (readyCount(c, 0, 0) * 25);
        }
        long done = Math.max(0, doneBytes) + Math.min(fileDoneBytes,
                currentFile >= 0 && currentFile < EXPECTED[0].length ? EXPECTED[0][currentFile] : 0);
        if (done > totalBytes(0)) done = totalBytes(0);
        return (int) (done * 100L / Math.max(1L, totalBytes(0)));
    }
}