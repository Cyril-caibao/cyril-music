package com.cyril.app;

import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Base64;
import android.widget.Toast;

import com.cyril.codec.Codec;
import com.cyril.codec.CylCodec;
import com.cyril.codec.NeuralCodec;
import com.cyril.codec.NeuralContainer;
import com.multitrack.app.player.data.SongEntity;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

/** 主播放器的 CYR / CYL 解码层：解到 cache 里的 WAV（或 HiFi 原媒体），再交给 ExoPlayer。 */
public final class CyrPlay {

    private static volatile NeuralCodec neural;
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static final ExecutorService DECODE_POOL = Executors.newFixedThreadPool(2, r -> {
        Thread t = new Thread(r, "cyr-decode");
        t.setPriority(Thread.NORM_PRIORITY);
        return t;
    });
    private static final ConcurrentHashMap<String, Future<?>> DECODE_JOBS = new ConcurrentHashMap<>();
    /** CYL 流式解码任务：cache 绝对路径 → DecodeJob。 */
    private static final ConcurrentHashMap<String, DecodeJob> CYL_JOBS = new ConcurrentHashMap<>();
    /** 解码实现变化时必须换缓存键，否则会复用旧版本生成的静音 WAV。 */
    private static final String CACHE_VERSION = "4.0.26";
    private static volatile long lastCylToastAt;

    private CyrPlay() {
    }

    /** 给 PlaybackManager.toMediaItem 用：返回真正可以播的 uri。 */
    public static String uri(SongEntity s) {
        try {
            String rawUri = s.getUri();
            if (rawUri != null && rawUri.startsWith("cylcue://")) {
                // 4.0.61：CUE 虚拟分轨 → 通过 content:// 按区间解码（SEEKTABLE 直接寻址）
                return cueUri(rawUri, s);
            }
            String path = s.getPath();
            if (path == null) return s.getUri();
            String low = path.toLowerCase(Locale.US);
            if (!low.endsWith(".cyr") && !low.endsWith(".cyl")) return s.getUri();
            if (low.endsWith(".cyl")) {
                File cache = cacheFile(s);
                if (cache != null && cache.exists() && cache.length() > 0) {
                    return contentUri(path, s.getMtime(), s.getSizeBytes(), s.getTitle());
                }
                // 未缓存：走本地流式 HTTP 服务，边解码边播放，首字节立刻可播。
                String url = CyrStreamServer.urlFor(path, s.getMtime(), s.getSizeBytes(), s.getTitle());
                if (url != null) return url;
            }
            // CYR 或流服务不可用：交给 ContentProvider 在 ExoPlayer 读取线程里按需解码。
            return contentUri(path, s.getMtime(), s.getSizeBytes(), s.getTitle());
        } catch (Throwable t) {
            return s.getUri();
        }
    }

    private static String contentUri(String path, long mtime, long size, String title) {
        return contentUriRange(path, mtime, size, title, -1L, -1L);
    }

    private static String contentUriRange(String path, long mtime, long size, String title,
                                          long cs, long ce) {
        String p64 = Base64.encodeToString(path.getBytes(StandardCharsets.UTF_8),
                Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
        Uri.Builder b = new Uri.Builder().scheme("content").authority(CyrAudioProvider.AUTHORITY)
                .appendPath("play")
                .appendQueryParameter("p", p64)
                .appendQueryParameter("m", String.valueOf(mtime))
                .appendQueryParameter("s", String.valueOf(size))
                .appendQueryParameter("t", title == null ? "" : title);
        if (ce > cs && cs >= 0) {
            b.appendQueryParameter("cs", String.valueOf(cs));
            b.appendQueryParameter("ce", String.valueOf(ce));
        }
        return b.build().toString();
    }

    /** CUE 虚拟分轨的 SongEntity.uri 形如 cylcue://track?p=..&m=..&s=..&cs=..&ce=..&t=.. */
    private static String cueUri(String rawUri, SongEntity s) throws Exception {
        Uri u = Uri.parse(rawUri);
        String p64 = u.getQueryParameter("p");
        if (p64 == null || p64.length() == 0) return s.getUri();
        byte[] raw = Base64.decode(p64, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
        String path = new String(raw, StandardCharsets.UTF_8);
        long mtime = parseQ(u.getQueryParameter("m"), s.getMtime());
        long size = parseQ(u.getQueryParameter("s"), s.getSizeBytes());
        long cs = parseQ(u.getQueryParameter("cs"), -1L);
        long ce = parseQ(u.getQueryParameter("ce"), -1L);
        String title = u.getQueryParameter("t");
        if (title == null || title.length() == 0) title = s.getTitle();
        return contentUriRange(path, mtime, size, title, cs, ce);
    }

    private static long parseQ(String v, long def) {
        try { return v == null ? def : Long.parseLong(v); } catch (Throwable t) { return def; }
    }

    public static boolean isCyrFile(String path) {
        if (path == null) return false;
        String l = path.toLowerCase(Locale.US);
        return l.endsWith(".cyr") || l.endsWith(".cyl");
    }

    /** 3D/EQ 参数改变后清掉解码缓存，下一次播放重新生成并应用新参数。 */
    public static void invalidateDspCache() {
        try {
            Context c = AppCtxProvider.app();
            if (c == null) return;
            File dir = new File(c.getFilesDir(), "cyr_cache");
            File[] fs = dir.listFiles();
            if (fs == null) return;
            for (File f : fs) {
                if (f != null && f.isFile()) {
                    //noinspection ResultOfMethodCallIgnored
                    f.delete();
                }
            }
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------ cache 命名

    static File cacheFile(SongEntity s) {
        if (s == null) return null;
        return cacheFile(s.getPath(), s.getMtime(), s.getSizeBytes());
    }

    static File cacheFile(String path, long mtime, long size) {
        return cacheFileKey(path, mtime, size, null);
    }

    /** 4.0.61：CUE 分轨的区间解码缓存，key 含起止采样，避免与整曲缓存混用。 */
    static File cueCacheFile(String path, long mtime, long size, long cs, long ce) {
        return cacheFileKey(path, mtime, size, cs + "-" + ce);
    }

    private static File cacheFileKey(String path, long mtime, long size, String extra) {
        Context c = AppCtxProvider.app();
        if (c == null || path == null) return null;
        String suffix = suffixOf(path);
        String key = Integer.toHexString((CACHE_VERSION + ":" + path + ":" + mtime + ":" + size
                + (extra == null ? "" : ":cue:" + extra)).hashCode());
        File dir = new File(c.getFilesDir(), "cyr_cache");
        if (!dir.exists()) dir.mkdirs();
        return new File(dir, "c" + key + suffix);
    }

    /** 4.0.61：CUE 分轨/区间缓存。优先用 SEEKTABLE 定位点直接寻址解码，输出 16bit 立体声 WAV。 */
    static void decodeCylRangeToCache(String path, File out, long cs, long ce, String title) throws Exception {
        if (out == null) throw new Exception("缓存路径为空");
        if (out.exists() && out.length() > 0) return;
        File tmp = new File(out.getParentFile(), out.getName() + ".part" + System.nanoTime());
        long fh = CylCodec.nativeOpen(path);
        if (fh == 0) throw new Exception("CYL 打不开：" + CylCodec.lastError());
        try {
            long total = CylCodec.nativeFrames(fh);
            if (cs < 0) cs = 0;
            if (total > 0 && cs > total) cs = total;
            if (ce > total && total > 0) ce = total;
            if (ce <= cs) throw new Exception("CUE 分轨区间为空");
            int rc = CylCodec.nativeDecodeSeekToWav(fh, tmp.getAbsolutePath(), null, cs, ce - cs);
            if (rc != 0) throw new Exception("CUE 分轨解码失败(" + rc + ")：" + CylCodec.lastError());
        } finally {
            try { CylCodec.nativeClose(fh); } catch (Throwable ignored) { }
        }
        if (!tmp.exists() || tmp.length() <= 0) {
            //noinspection ResultOfMethodCallIgnored
            tmp.delete();
            throw new Exception("CUE 分轨解码输出为空");
        }
        try { CyrDspTag.applyWav(tmp); } catch (Throwable ignored) { }
        if (!tmp.renameTo(out)) {
            replaceToCache(tmp, out);
            //noinspection ResultOfMethodCallIgnored
            tmp.delete();
        }
    }

    /** ContentProvider 用：阻塞解到缓存（在 ExoPlayer 读取线程执行）。 */
    static void decodeToCache(String path, File out, String title) throws Exception {
        if (out == null) throw new Exception("缓存路径为空");
        if (out.exists() && out.length() > 0) return;
        if (path.toLowerCase(Locale.US).endsWith(".cyl")) {
            DecodeJob job = getOrStartCylJob(path, out, title);
            job.awaitDone();
            if (job.state != DecodeJob.DONE) {
                throw new Exception(job.err != null ? job.err : "CYL 解码失败");
            }
            if (!out.exists() || out.length() == 0) throw new Exception("写入缓存失败");
            return;
        }
        lastProgressAt = 0L;
        toast("正在解码 CYR，首次播放请稍候…");
        final boolean[] done = {false};
        Thread heartbeat = new Thread(() -> {
            while (!done[0]) {
                try { Thread.sleep(2000L); } catch (InterruptedException e) { return; }
                if (!done[0]) progress("解码中，请稍候…");
            }
        }, "cyr-heartbeat");
        heartbeat.setDaemon(true);
        heartbeat.start();
        try {
            decodeCyrToCache(path, out);
        } catch (Throwable t) {
            String msg = t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage();
            toast("解码失败：" + msg);
            if (t instanceof Exception) throw (Exception) t;
            throw new Exception(t);
        } finally {
            done[0] = true;
            heartbeat.interrupt();
        }
        toast("CYR 解码完成");
    }

    /** 提前把缓存解出来（续播 / 列表预热用），不阻塞；同一文件不会重复解码。 */
    public static void prefetch(final SongEntity s) {
        ensureDecode(s);
    }

    private static Future<?> ensureDecode(final SongEntity s) {
        if (s == null || !isCyrFile(s.getPath())) return null;
        final File cache = cacheFile(s);
        if (cache == null) return null;
        if (cache.exists() && cache.length() > 0) return null;
        final String path = s.getPath();
        if (path.toLowerCase(Locale.US).endsWith(".cyl")) {
            getOrStartCylJob(path, cache, s.getTitle());
            return null;
        }
        String key = path + ":" + s.getMtime() + ":" + s.getSizeBytes();
        Future<?> old = DECODE_JOBS.get(key);
        if (old != null && !old.isDone()) return old;
        final String title = s.getTitle();
        Future<?> f = DECODE_POOL.submit(() -> {
            try {
                decodeCyrToCache(path, cache);
            } catch (Throwable ignored) {
            } finally {
                DECODE_JOBS.remove(key, DECODE_JOBS.get(key));
            }
        });
        DECODE_JOBS.put(key, f);
        return f;
    }

    private static String suffixOf(String path) {
        if (path.toLowerCase(Locale.US).endsWith(".cyl")) return ".wav";
        try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
            byte[] h = new byte[48];
            if (r.read(h) == 48 && h[0] == 'C' && h[1] == 'Y' && h[2] == 'R' && h[3] == '1') {
                int ver = CyrFmt.le16(h, 4), flags = CyrFmt.le16(h, 6);
                if (ver == 2 && (flags & 2) != 0) {
                    byte[] e = new byte[8];
                    r.seek(48);
                    if (r.read(e) == 8) {
                        String ext = new String(e, StandardCharsets.US_ASCII).trim();
                        ext = ext.replace("\u0000", "");
                        if (ext.matches("[A-Za-z0-9]{1,8}")) return "." + ext.toLowerCase(Locale.US);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return ".wav";
    }

    // ---------------------------------------------------------------- 解码

    private static synchronized void decodeCyrToCache(String path, File out) throws Exception {
        File part = new File(out.getParentFile(), out.getName() + ".part2");
        decodeCyr(path, part);
        if (!part.exists() || part.length() == 0) throw new Exception("解码输出为空");
        replaceToCache(part, out);
    }

    private static void replaceToCache(File src, File out) throws Exception {
        if (out.exists()) //noinspection ResultOfMethodCallIgnored
            out.delete();
        if (!src.renameTo(out)) {
            copyFile(src, out);
            //noinspection ResultOfMethodCallIgnored
            src.delete();
        }
        if (!out.exists() || out.length() == 0) throw new Exception("写入缓存失败");
    }

    private static void copyFile(File src, File dst) throws Exception {
        try (java.io.InputStream in = new java.io.FileInputStream(src);
             java.io.FileOutputStream o = new java.io.FileOutputStream(dst)) {
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = in.read(b)) > 0) o.write(b, 0, n);
        }
    }

    // ------------------------------------------------------------ CYL 流式解码

    static synchronized DecodeJob getOrStartCylJob(String path, File cache, String title) {
        if (cache == null) return null;
        String key = cache.getAbsolutePath();
        DecodeJob job = CYL_JOBS.get(key);
        if (job != null && job.state == DecodeJob.RUN) return job;
        job = new DecodeJob(path, cache, title);
        CYL_JOBS.put(key, job);
        job.start();
        return job;
    }

    static final class DecodeJob {
        static final int RUN = 0, DONE = 1, FAIL = 2;
        final String path;
        final String title;
        final String key;
        final File cache;
        final File raw;
        final File dsp;

        volatile int state = RUN;
        volatile String err;
        volatile boolean dspActive;
        volatile File serveFile;
        volatile long totalBytes;
        volatile long pcmBytes;
        volatile long dspWritten;
        volatile boolean decDone;
        volatile int decRc = -1;
        volatile String decErr;

        private final Object lock = new Object();

        DecodeJob(String path, File cache, String title) {
            this.path = path;
            this.cache = cache;
            this.title = title == null ? "" : title;
            this.key = cache.getAbsolutePath();
            File dir = cache.getParentFile();
            this.raw = new File(dir, cache.getName() + ".raw");
            this.dsp = new File(dir, cache.getName() + ".dsp");
        }

        void start() {
            Thread fb = new Thread(this::progressLoop, "cyl-feedback");
            fb.setDaemon(true);
            fb.start();
            Thread t = new Thread(this::execute, "cyl-decode");
            t.setDaemon(true);
            t.start();
        }

        void awaitDone() {
            synchronized (lock) {
                while (state == RUN) {
                    try { lock.wait(200L); } catch (InterruptedException e) { break; }
                }
            }
        }

        File awaitServeFile(long timeoutMs) {
            long t0 = SystemClock.uptimeMillis();
            synchronized (lock) {
                while (serveFile == null && state == RUN) {
                    long left = timeoutMs - (SystemClock.uptimeMillis() - t0);
                    if (left <= 0) break;
                    try { lock.wait(Math.min(left, 100L)); } catch (InterruptedException e) { break; }
                }
                if (serveFile != null) return serveFile;
                if (state == DONE && cache.exists() && cache.length() > 0) return cache;
                return null;
            }
        }

        private void setServeFile(File f) {
            synchronized (lock) {
                serveFile = f;
                lock.notifyAll();
            }
        }

        private int progressPct() {
            if (state == DONE) return 100;
            if (pcmBytes <= 0) return 0;
            long done = dspActive ? dspWritten : Math.max(0L, raw.length() - 44L);
            int pct = (int) (done * 100L / pcmBytes);
            if (pct > 99) pct = 99;
            if (pct < 0) pct = 0;
            return pct;
        }

        private void progressLoop() {
            Context c = AppCtxProvider.app();
            while (true) {
                int st = state;
                if (st == RUN) {
                    if (c != null) {
                        int pct = progressPct();
                        CyrDecodeNotify.update(c, title, "CYL 解码中 " + pct + "% · 边播边解码", pct);
                        long now = SystemClock.uptimeMillis();
                        if (now - lastCylToastAt >= 800L) {
                            lastCylToastAt = now;
                            toast("CYL 解码中 " + pct + "% · 边播边解码");
                        }
                    }
                    try { Thread.sleep(250L); } catch (InterruptedException e) { return; }
                } else {
                    if (c != null) {
                        boolean otherRunning = false;
                        for (DecodeJob j : CYL_JOBS.values()) {
                            if (j != this && j.state == RUN) {
                                otherRunning = true;
                                break;
                            }
                        }
                        if (!otherRunning) {
                            CyrDecodeNotify.cancel(c);
                            if (st == DONE) toast("CYL 解码完成（已缓存，之后秒播）");
                            else toast("CYL 解码失败：" + (err == null ? "未知错误" : err));
                        }
                    }
                    return;
                }
            }
        }

        private void execute() {
            long h = 0;
            boolean decStarted = false;
            try {
                File dir = cache.getParentFile();
                if (dir != null && !dir.exists()) dir.mkdirs();
                if (raw.exists()) //noinspection ResultOfMethodCallIgnored
                    raw.delete();
                if (dsp.exists()) //noinspection ResultOfMethodCallIgnored
                    dsp.delete();

                int nStems;
                try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
                    byte[] hb = new byte[64];
                    if (r.read(hb) < 64) throw new Exception("CYL 文件过短");
                    nStems = CyrFmt.le16(hb, 30);
                    if (nStems <= 0) throw new Exception("CYL 轨道数异常");
                }
                final float[] gains = new float[nStems];
                for (int i = 0; i < nStems; i++) gains[i] = 1f;

                final long fh = CylCodec.nativeOpen(path);
                if (fh == 0) throw new Exception("CYL 打不开：" + CylCodec.lastError());
                h = fh;
                final String rawPath = raw.getAbsolutePath();
                Thread dec = new Thread(() -> {
                    int rc = -1;
                    String em = null;
                    try {
                        rc = CylCodec.nativeDecodeToWav(fh, rawPath, gains, -1);
                        if (rc != 0) em = CylCodec.lastError();
                    } catch (Throwable t) {
                        em = t.toString();
                        rc = -1;
                    } finally {
                        try { CylCodec.nativeClose(fh); } catch (Throwable ignored) {
                        }
                        decRc = rc;
                        decErr = em;
                        decDone = true;
                        synchronized (lock) { lock.notifyAll(); }
                    }
                }, "cyl-native-decode");
                dec.setDaemon(true);
                dec.start();
                decStarted = true;

                // 等 native 写出 44 字节 WAV 头
                long t0 = SystemClock.uptimeMillis();
                while (raw.length() < 44) {
                    if (decDone) {
                        if (decRc != 0 || raw.length() < 44) {
                            throw new Exception("CYL 解码失败：" + (decErr != null ? decErr : ("rc=" + decRc)));
                        }
                        break;
                    }
                    if (SystemClock.uptimeMillis() - t0 > 10000L) throw new Exception("等待解码超时");
                    Thread.sleep(3L);
                }
                byte[] wh = new byte[44];
                try (RandomAccessFile r = new RandomAccessFile(raw, "r")) {
                    r.readFully(wh);
                }
                if (!(wh[0] == 'R' && wh[1] == 'I' && wh[2] == 'F' && wh[3] == 'F')) {
                    throw new Exception("解码输出不是 WAV");
                }
                int ch = CyrFmt.le16(wh, 22);
                int rate = CyrFmt.le32(wh, 24);
                int bits = CyrFmt.le16(wh, 34);
                long dataBytes = CyrFmt.le32(wh, 40) & 0xFFFFFFFFL;
                if (dataBytes <= 0 || ch <= 0 || rate <= 0) throw new Exception("WAV 头异常");
                pcmBytes = dataBytes;
                totalBytes = 44L + dataBytes;

                CyrDspCfg cfg = resolveDspCfg(path);
                boolean useDsp = cfg != null && cfg.enabled && ch == 2 && bits == 16;
                dspActive = useDsp;

                if (!useDsp) {
                    setServeFile(raw);
                    while (!decDone) Thread.sleep(5L);
                    if (decRc != 0) {
                        throw new Exception("CYL 解码失败：" + (decErr != null ? decErr : ("rc=" + decRc)));
                    }
                    if (raw.length() < totalBytes) throw new Exception("CYL 解码输出不完整");
                    replaceToCache(raw, cache);
                    state = DONE;
                } else {
                    writeWavHeader(dsp, rate, 2, 16, dataBytes);
                    long dspH = CyrDspNative.nativeCreate(rate, cfg.mix / 100f, cfg.spatial, cfg.width,
                            bandParams(cfg));
                    if (dspH == 0) throw new Exception("DSP 初始化失败");
                    // 按时间线分片：全局参数与各时间段参数在帧边界切换。
                    final long totalFrames = dataBytes / 4L;
                    final java.util.List<CyrDspCfg.Piece> pieces = cfg.buildPieces(rate, totalFrames);
                    int pieceIdx = 0;
                    int appliedPiece = -1;
                    long framePos = 0L;
                    try (FileOutputStream fo = new FileOutputStream(dsp, true);
                         RandomAccessFile ri = new RandomAccessFile(raw, "r")) {
                        setServeFile(dsp);
                        long pos = 44;
                        byte[] buf = new byte[32768]; // 8192 帧立体声 16bit
                        while (true) {
                            long avail = -1;
                            try { avail = ri.length(); } catch (IOException ignored) {
                            }
                            long nAvail = avail > pos ? avail - pos : 0;
                            long remain = totalBytes - pos;
                            if (nAvail > remain) nAvail = remain;
                            if (nAvail >= 4) {
                                long whole = nAvail - (nAvail % 4L);
                                int want = (int) Math.min(whole, (long) buf.length);
                                if (want > 0) {
                                    ri.seek(pos);
                                    int rd = 0;
                                    while (rd < want) {
                                        int r = ri.read(buf, rd, want - rd);
                                        if (r <= 0) break;
                                        rd += r;
                                    }
                                    if (rd < want) {
                                        Thread.sleep(2L);
                                        continue;
                                    }
                                    pos += want;
                                    int off = 0;
                                    while (off < want) {
                                        while (pieceIdx < pieces.size() - 1
                                                && framePos >= pieces.get(pieceIdx).endFrame) {
                                            pieceIdx++;
                                        }
                                        CyrDspCfg.Piece pc = pieces.get(pieceIdx);
                                        if (pieceIdx != appliedPiece) {
                                            CyrDspNative.nativeSetParams(dspH, pc.cfg.mix / 100f,
                                                    pc.cfg.spatial, pc.cfg.width, bandParams(pc.cfg));
                                            appliedPiece = pieceIdx;
                                        }
                                        long leftFrames = pc.endFrame - framePos;
                                        if (leftFrames <= 0) {
                                            // 防御：时间片边界异常时不要卡死
                                            break;
                                        }
                                        int chunkBytes = (int) Math.min((long) (want - off), leftFrames * 4L);
                                        if (chunkBytes < 4) break;
                                        chunkBytes -= chunkBytes % 4;
                                        CyrDspNative.nativeProcess(dspH, buf, off, chunkBytes);
                                        fo.write(buf, off, chunkBytes);
                                        dspWritten += chunkBytes;
                                        int doneFrames = chunkBytes / 4;
                                        framePos += doneFrames;
                                        off += chunkBytes;
                                    }
                                    fo.flush();
                                    continue;
                                }
                            }
                            if (decDone) {
                                long rawLen = raw.length();
                                if (rawLen <= pos) break;
                                if (rawLen - pos < 4) throw new Exception("CYL 解码输出截断");
                                continue;
                            }
                            Thread.sleep(4L);
                        }
                    } finally {
                        CyrDspNative.nativeDestroy(dspH);
                    }
                    if (decRc != 0) {
                        throw new Exception("CYL 解码失败：" + (decErr != null ? decErr : ("rc=" + decRc)));
                    }
                    if (dspWritten < dataBytes) throw new Exception("DSP 输出不完整");
                    replaceToCache(dsp, cache);
                    //noinspection ResultOfMethodCallIgnored
                    raw.delete();
                    state = DONE;
                }
            } catch (Throwable t) {
                err = t.getMessage() == null ? t.toString() : t.getMessage();
                state = FAIL;
            } finally {
                if (h != 0 && !decStarted) {
                    try { CylCodec.nativeClose(h); } catch (Throwable ignored) {
                    }
                }
                if (state == FAIL) {
                    try { if (raw.exists()) raw.delete(); } catch (Throwable ignored) {
                    }
                    try { if (dsp.exists()) dsp.delete(); } catch (Throwable ignored) {
                    }
                }
                synchronized (lock) { lock.notifyAll(); }
                CYL_JOBS.remove(key, this);
            }
        }

        private static CyrDspCfg resolveDspCfg(String path) {
            try {
                Map<String, String> tags = CyrTag.read(path);
                String dsp = tags.get(CyrTag.DSP_KEY);
                CyrDspCfg cfg;
                if (dsp != null && dsp.length() > 4) {
                    cfg = CyrDspCfg.parse(dsp);
                } else {
                    // 面板里点“保存参数”时还没写进 CYL：先用全局参数，下一次解码也能听到变化。
                    cfg = CyrDspTag.loadPrefs(AppCtxProvider.app());
                }
                return cfg;
            } catch (Throwable t) {
                return null;
            }
        }

        private static float[] bandParams(CyrDspCfg cfg) {
            if (cfg == null || cfg.bands == null || cfg.bands.length == 0) return new float[0];
            int nb = cfg.bands.length;
            float[] p = new float[nb * 6];
            for (int i = 0; i < nb; i++) {
                CyrDspCfg.Band b = cfg.bands[i];
                int o = i * 6;
                p[o] = b.freq;
                p[o + 1] = b.gain;   // dB，正增益 / 负衰减
                p[o + 2] = 0f;
                p[o + 3] = 0f;
                p[o + 4] = 0f;
                p[o + 5] = 0f;
            }
            return p;
        }

        private static void writeWavHeader(File f, int rate, int ch, int bits, long dataBytes) throws Exception {
            byte[] h = new byte[44];
            h[0] = 'R'; h[1] = 'I'; h[2] = 'F'; h[3] = 'F';
            long riffSize = 36L + dataBytes;
            h[4] = (byte) riffSize; h[5] = (byte) (riffSize >> 8); h[6] = (byte) (riffSize >> 16); h[7] = (byte) (riffSize >> 24);
            h[8] = 'W'; h[9] = 'A'; h[10] = 'V'; h[11] = 'E';
            h[12] = 'f'; h[13] = 'm'; h[14] = 't'; h[15] = ' ';
            int fmtSize = 16;
            h[16] = (byte) fmtSize; h[17] = 0; h[18] = 0; h[19] = 0;
            int fmt = 1;
            h[20] = (byte) fmt; h[21] = 0;
            h[22] = (byte) ch; h[23] = (byte) (ch >> 8);
            h[24] = (byte) rate; h[25] = (byte) (rate >> 8); h[26] = (byte) (rate >> 16); h[27] = (byte) (rate >> 24);
            int byteRate = rate * ch * (bits / 8);
            h[28] = (byte) byteRate; h[29] = (byte) (byteRate >> 8); h[30] = (byte) (byteRate >> 16); h[31] = (byte) (byteRate >> 24);
            int align = ch * (bits / 8);
            h[32] = (byte) align; h[33] = (byte) (align >> 8);
            h[34] = (byte) bits; h[35] = (byte) (bits >> 8);
            h[36] = 'd'; h[37] = 'a'; h[38] = 't'; h[39] = 'a';
            h[40] = (byte) dataBytes; h[41] = (byte) (dataBytes >> 8); h[42] = (byte) (dataBytes >> 16); h[43] = (byte) (dataBytes >> 24);
            try (FileOutputStream fo = new FileOutputStream(f)) {
                fo.write(h);
                fo.flush();
            }
        }
    }

    private static void decodeCyr(String path, File out) throws Exception {
        byte[] head = new byte[48];
        try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
            if (r.read(head) < 48) throw new Exception("CYR 文件过短");
        }
        int ver = CyrFmt.le16(head, 4);
        int flags = CyrFmt.le16(head, 6);
        int payloadLen = CyrFmt.le32(head, 30);

        if (ver == 2 && (flags & NeuralContainer.FLAG_HIFI) != 0) {
            try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
                r.seek(48);
                byte[] e = new byte[8];
                r.readFully(e);
                byte[] l = new byte[4];
                r.readFully(l);
                int len = CyrFmt.le32(l, 0);
                if (len <= 0) throw new Exception("CYR 内嵌媒体为空");
                byte[] buf = new byte[1 << 16];
                try (FileOutputStream o = new FileOutputStream(out)) {
                    int left = len;
                    while (left > 0) {
                        int n = r.read(buf, 0, Math.min(buf.length, left));
                        if (n <= 0) break;
                        o.write(buf, 0, n);
                        left -= n;
                    }
                }
                if (out.length() == 0) throw new Exception("CYR 内嵌媒体解包失败");
            }
            return;
        }

        byte[] all = new byte[(int) new File(path).length()];
        try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
            r.readFully(all);
        }

        if (ver == 2) {
            NeuralContainer.Parsed p = NeuralContainer.read(all);
            if (neural == null) neural = new NeuralCodec(AppCtxProvider.app());
            NeuralCodec nc = neural;
            NeuralCodec.Progress cb = msg -> progress(msg);
            if (!nc.isLoaded()) nc.load(cb);
            int k = p.header.codebooks;
            int nf = p.header.frameCount;
            float[] l = nc.decode(p.codes, k, nf, cb);
            float[] rr = p.codesR != null ? nc.decode(p.codesR, k, nf, cb) : null;
            float g = p.header.gain > 0 ? p.header.gain : 1f;
            int n = l.length;
            short[] pcm = new short[n * 2];
            for (int i = 0; i < n; i++) {
                pcm[2 * i] = clip(l[i] * g);
                pcm[2 * i + 1] = clip((rr != null ? rr[i] : l[i]) * g);
            }
            Wav.write(out, pcm, NeuralCodec.SR, 2);
            return;
        }

        Codec.Decoded d = Codec.decode(all, null);
        Wav.write(out, d.pcm, d.sampleRate, Math.max(1, d.channels));
    }

    private static short clip(float v) {
        if (v > 1f) v = 1f;
        if (v < -1f) v = -1f;
        return (short) Math.round(v * 32767f);
    }

    private static volatile long lastProgressAt;

    /** 神经解码按“第 N/M 窗”回报，限制 Toast 频率，避免刷屏。 */
    private static void progress(String msg) {
        long now = SystemClock.uptimeMillis();
        if (now - lastProgressAt < 1200L) return;
        lastProgressAt = now;
        toast(msg);
    }

    private static void toast(final String s) {
        UI.post(() -> {
            try {
                Context c = AppCtxProvider.app();
                if (c != null) Toast.makeText(c, s, Toast.LENGTH_SHORT).show();
            } catch (Throwable ignored) {
            }
        });
    }
}
