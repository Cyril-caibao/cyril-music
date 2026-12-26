package com.cyril.app;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.ui.graphics.AndroidCanvas_androidKt;
import androidx.compose.ui.graphics.drawscope.DrawScope;

import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;
import com.multitrack.app.model.Track;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 轨道能量频谱（4.0.53 / 4.0.54）：
 * 点击顶部“能量频谱”按钮后，把多轨编辑器里所有片段上的波形原地切换成
 * “时间 × 对数频率”的彩色能量热图（类似 Audacity / RX 的频谱视图），
 * 轨道位置、片段矩形、选中/淡入淡出/文件名保持不变；再点一次恢复波形。
 *
 * 实现方式：在 WaveDrawKt.drawWaveform 入口尝试接管绘制。
 * 音频来自 PcmBuffer（左右声道混为单声道），每列做 2048 点汉宁窗 FFT，
 * 取 25Hz–20kHz（或奈奎斯特）对数频率的 160 行，映射到紫→红→橙→黄的亮度色带。
 * 位图按 clipId 缓存并在后台线程预计算，避免切换瞬间卡住主线程。
 */
public final class CyrSpectrogram {

    private static final String TAG = "CyrSpectrogram";
    private static final boolean DEBUG = false;

    // 频谱图位图分辨率（时间列 × 频率行）：按片段在屏幕上的实际像素宽度自适应，
    // 默认视图下约 1 列 = 1 像素，避免把 512 列位图横向拉伸十几倍造成马赛克/发糊。
    private static final int MIN_IMG_W = 1024;
    private static final int MAX_IMG_W = 8192;
    private static final int MIN_IMG_H = 160;
    private static final int MAX_IMG_H = 240;
    private static final int FFT_N = 2048;
    private static final float F_MIN = 25f;
    private static final float F_MAX_CAP = 20000f;
    private static final float DB_RANGE = 68f;
    private static final int MAX_CACHE = 16;
    private static final long MAX_CACHE_BYTES = 44L * 1024L * 1024L;

    private static volatile boolean sOn = false;

    // 运行诊断（4.0.55 临时显示在 Toast 中，便于无真机环境定位渲染链路）
    private static volatile int sDrawCalls = 0;
    private static volatile int sExplicitCalls = 0;
    private static volatile int sDrawnOk = 0;
    private static volatile String sStage = "未调用";
    private static volatile String sLastErr = "";

    /**
     * 当前正在绘制的片段。WaveClipView$4 在调用 drawWaveform 之前用 ThreadLocal
     * 把 Clip 直接传进来，避免在 Compose 绘制线程里遍历快照状态列表找 clip。
     */
    private static final ThreadLocal<Clip> CURRENT = new ThreadLocal<Clip>();

    /**
     * Compose 绘制重绘信号：drawForPeaks 每次都会读取 TICK.getValue()，
     * 这样 Canvas 的绘制节点会订阅这个 State；开关切换或后台位图算完时
     * 更新 TICK，所有片段就会立即重绘，而不用调用 Project.notifyChanged()
     * 触发整棵编辑器重组（后者可能导致片段 Canvas 被重建而暂时空白）。
     */
    private static final AtomicInteger TICK_COUNTER = new AtomicInteger(0);
    private static volatile int sTick = 0;
    private static final MutableState<Integer> TICK = createTickState();

    private static MutableState<Integer> createTickState() {
        try {
            return SnapshotStateKt.mutableStateOf(Integer.valueOf(0),
                    SnapshotStateKt.structuralEqualityPolicy());
        } catch (Throwable t) {
            return null;
        }
    }

    private static void observeTick() {
        MutableState<Integer> st = TICK;
        if (st != null) {
            try { st.getValue(); } catch (Throwable ignored) { }
        } else {
            int unused = sTick;
        }
    }

    private static void bumpTick() {
        final int n = TICK_COUNTER.incrementAndGet();
        sTick = n;
        Runnable apply = new Runnable() {
            @Override public void run() {
                MutableState<Integer> st = TICK;
                if (st != null) {
                    try { st.setValue(Integer.valueOf(n)); } catch (Throwable ignored) { }
                }
            }
        };
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) apply.run();
            else MAIN.post(apply);
        } catch (Throwable ignored) { }
    }

    public static void setCurrentClip(Clip c) {
        try {
            if (c == null) CURRENT.remove();
            else CURRENT.set(c);
        } catch (Throwable ignored) { }
    }

    private static final Object LOCK = new Object();
    private static long sCacheBytes = 0L;
    private static final LinkedHashMap<String, CacheEntry> CACHE =
            new LinkedHashMap<String, CacheEntry>(16, 0.75f, true) {
                @Override protected boolean removeEldestEntry(Map.Entry<String, CacheEntry> eldest) {
                    boolean evict = size() > MAX_CACHE || sCacheBytes > MAX_CACHE_BYTES;
                    if (evict) sCacheBytes -= entryBytes(eldest.getValue());
                    return evict;
                }
            };

    private static long entryBytes(CacheEntry e) {
        if (e == null || e.bmp == null) return 0L;
        try { return e.bmp.getAllocationByteCount(); } catch (Throwable t) { return 0L; }
    }

    private static void putCache(String key, CacheEntry e) {
        CacheEntry old = CACHE.put(key, e);
        if (old != null) sCacheBytes -= entryBytes(old);
        sCacheBytes += entryBytes(e);
        // 主动淘汰超预算的最老项（LinkedHashMap 在 put 时已按 accessOrder 调整过 eldest）
        java.util.Iterator<Map.Entry<String, CacheEntry>> it = CACHE.entrySet().iterator();
        while ((CACHE.size() > MAX_CACHE || sCacheBytes > MAX_CACHE_BYTES) && it.hasNext()) {
            Map.Entry<String, CacheEntry> en = it.next();
            if (en.getKey().equals(key) && CACHE.size() == 1) break;
            sCacheBytes -= entryBytes(en.getValue());
            it.remove();
        }
    }
    private static final Set<String> PENDING = new HashSet<String>();
    private static final AtomicBoolean NOTIFY_PENDING = new AtomicBoolean(false);

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService POOL = Executors.newFixedThreadPool(2, new ThreadFactory() {
        private int n = 0;
        @Override public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "cyr-spectrum-" + (++n));
            t.setDaemon(true);
            t.setPriority(Thread.NORM_PRIORITY - 1);
            return t;
        }
    });

    private static final int[] PALETTE = new int[256];

    private static final Paint P_BG = new Paint();
    private static final Paint P_BMP = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private static final Paint P_GRID = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_AXIS = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_AXIS_BG = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_LABEL_BG = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_NAME = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_FADE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_BORDER = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_HINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF RECT = new RectF();
    private static final Path PATH = new Path();

    static {
        // 类似 Audacity 的频谱配色：暗紫 → 紫红 → 红 → 橙 → 亮黄/白
        int[] stops = {
                0xFF0E071F, 0xFF24104A, 0xFF4A146B, 0xFF7C1D72, 0xFFB22D55,
                0xFFE0492E, 0xFFF4701F, 0xFFFFA51F, 0xFFFFD84A, 0xFFFFFBD6
        };
        float[] pos = {0f, 0.12f, 0.25f, 0.38f, 0.50f, 0.62f, 0.74f, 0.85f, 0.94f, 1f};
        for (int i = 0; i < 256; i++) {
            float t = i / 255f;
            int seg = 0;
            while (seg < pos.length - 2 && t > pos[seg + 1]) seg++;
            float local = (t - pos[seg]) / Math.max(0.0001f, pos[seg + 1] - pos[seg]);
            local = Math.max(0f, Math.min(1f, local));
            int c0 = stops[seg], c1 = stops[seg + 1];
            int a = 0xFF;
            int r = (int) (((c0 >> 16) & 0xFF) + (((c1 >> 16) & 0xFF) - ((c0 >> 16) & 0xFF)) * local + 0.5f);
            int g = (int) (((c0 >> 8) & 0xFF) + (((c1 >> 8) & 0xFF) - ((c0 >> 8) & 0xFF)) * local + 0.5f);
            int b = (int) ((c0 & 0xFF) + ((c1 & 0xFF) - (c0 & 0xFF)) * local + 0.5f);
            PALETTE[i] = (a << 24) | (r << 16) | (g << 8) | b;
        }

        P_BG.setStyle(Paint.Style.FILL);
        P_BG.setColor(0xFF090B16);
        P_BMP.setFilterBitmap(true);
        P_GRID.setStyle(Paint.Style.STROKE);
        P_GRID.setStrokeWidth(0.7f);
        P_GRID.setColor(0x18FFFFFF);
        P_AXIS.setColor(0xE6EEF7FF);
        P_AXIS.setTextAlign(Paint.Align.RIGHT);
        P_AXIS_BG.setColor(0xA60B1220);
        P_LABEL_BG.setColor(0x88101A2C);
        P_NAME.setColor(0xFFEAF2FF);
        P_NAME.setTypeface(Typeface.DEFAULT_BOLD);
        P_FADE.setColor(0x30FFFFFF);
        P_BORDER.setStyle(Paint.Style.STROKE);
        P_HINT.setColor(0xAAB8CAE6);
        P_HINT.setTextAlign(Paint.Align.CENTER);
    }

    private CyrSpectrogram() {
    }

    public static boolean isEnabled() {
        return sOn;
    }

    public static String diagnostic() {
        int cache;
        synchronized (LOCK) { cache = CACHE.size(); }
        return "绘制=" + sDrawCalls + " 显式=" + sExplicitCalls + " 成功=" + sDrawnOk
                + " 阶段=" + sStage + " 缓存=" + cache
                + " Tick=" + (TICK != null ? "✓" : "×")
                + (sLastErr.length() > 0 ? " 错误=" + sLastErr : "");
    }

    /** 点击顶部“能量频谱”按钮：开/关轨道频谱显示。需在主线程调用。 */
    public static boolean toggle(Activity a) {
        boolean now = !sOn;
        sOn = now;
        if (now) prewarm(a);
        // 只通知 Canvas 绘制节点重绘，不触发整棵编辑器重组
        bumpTick();
        return now;
    }

    /** 兼容旧调用：只开/关，不弹旧版频谱窗口。 */
    public static void setEnabled(boolean on) {
        if (sOn != on) {
            sOn = on;
            if (on) prewarm(null);
            bumpTick();
        }
    }

    private static void prewarm(Activity a) {
        final List<Clip> clips = new ArrayList<Clip>();
        final List<PcmBuffer> pcms = new ArrayList<PcmBuffer>();
        try {
            for (Track t : Project.INSTANCE.getTracks()) {
                if (t == null) continue;
                List<Clip> cs = t.getClips();
                if (cs == null) continue;
                for (Clip c : cs) {
                    if (c == null) continue;
                    if (getStale(c) != null) continue;
                    PcmBuffer pcm = null;
                    try { pcm = Project.INSTANCE.getClipPcm(c); } catch (Throwable ignored) { }
                    clips.add(c);
                    pcms.add(pcm);
                }
            }
        } catch (Throwable t) {
            if (DEBUG) Log.w(TAG, "prewarm scan failed", t);
        }
        for (int i = 0; i < clips.size(); i++) {
            final Clip c = clips.get(i);
            final PcmBuffer p = pcms.get(i);
            requestCompute(c, p, 1024, 160);
        }
    }

    private static String cacheKey(Clip c) {
        String id = null;
        try { id = c.getId(); } catch (Throwable ignored) { }
        return id == null ? ("@" + System.identityHashCode(c)) : id;
    }

    private static CacheEntry getStale(Clip c) {
        if (c == null) return null;
        final String key = cacheKey(c);
        synchronized (LOCK) {
            CacheEntry e = CACHE.get(key);
            if (e == null) return null;
            String bid = c.getBufferId();
            boolean ok = e.peaksRef == c.getPeaks()
                    && e.peaksRRef == c.getPeaksR()
                    && e.length == c.getLength()
                    && (bid == null ? e.bufferId == null : bid.equals(e.bufferId));
            if (ok) return e;
            CacheEntry rm = CACHE.remove(key);
            if (rm != null) sCacheBytes -= entryBytes(rm);
            return null;
        }
    }

    /** 仅在分辨率足够时返回；旧的低分辨率位图仍保留在缓存里作为过渡画面。 */
    private static CacheEntry getValid(Clip c, int wantW, int wantH) {
        CacheEntry e = getStale(c);
        if (e == null || e.bmp == null || e.bmp.isRecycled()) return null;
        int bw = e.bmp.getWidth(), bh = e.bmp.getHeight();
        if (bw + 16 < (int) (wantW * 0.82f) || bh + 8 < (int) (wantH * 0.82f)) return null;
        return e;
    }

    private static int wantWidth(float clipPxWidth) {
        int w = Math.round(clipPxWidth);
        if (w < MIN_IMG_W) w = MIN_IMG_W;
        if (w > MAX_IMG_W) w = MAX_IMG_W;
        return w;
    }

    private static int wantHeight(float clipPxHeight) {
        int h = Math.round(clipPxHeight);
        if (h < MIN_IMG_H) h = MIN_IMG_H;
        if (h > MAX_IMG_H) h = MAX_IMG_H;
        return h;
    }

    private static void requestCompute(final Clip c, final PcmBuffer pcm,
                                       final int wantW, final int wantH) {
        if (c == null || pcm == null) return;
        final String key = cacheKey(c);
        final float[] peaksRef = c.getPeaks();
        final float[] peaksRRef = c.getPeaksR();
        final int length = c.getLength();
        final String bufferId = c.getBufferId();
        final String pendingKey = key + ":" + System.identityHashCode(peaksRef) + ":" + length
                + ":" + wantW + "x" + wantH;
        synchronized (LOCK) {
            if (PENDING.contains(pendingKey)) return;
            PENDING.add(pendingKey);
        }
        final int fallbackRate;
        try { fallbackRate = Project.INSTANCE.getSampleRate(); } catch (Throwable t) { return; }
        POOL.execute(new Runnable() {
            @Override public void run() {
                BuildResult br = null;
                try {
                    br = buildBitmap(pcm, length, fallbackRate, wantW, wantH);
                } catch (Throwable t) {
                    if (DEBUG) Log.w(TAG, "build spectrum failed", t);
                }
                boolean ready = false;
                synchronized (LOCK) {
                    PENDING.remove(pendingKey);
                    if (br != null && br.bmp != null) {
                        // 如果缓存里已有更高分辨率的同版本位图，不要让旧请求的结果覆盖它
                        CacheEntry old = CACHE.get(key);
                        boolean keepOld = old != null
                                && old.peaksRef == peaksRef && old.peaksRRef == peaksRRef
                                && old.length == length
                                && (bufferId == null ? old.bufferId == null : bufferId.equals(old.bufferId))
                                && old.bmp != null
                                && old.bmp.getWidth() >= br.bmp.getWidth()
                                && old.bmp.getHeight() >= br.bmp.getHeight();
                        if (keepOld) {
                            try { br.bmp.recycle(); } catch (Throwable ignored) { }
                            br = null;
                        } else {
                            CacheEntry e = new CacheEntry();
                            e.bmp = br.bmp;
                            e.fMax = br.fMax;
                            e.peaksRef = peaksRef;
                            e.peaksRRef = peaksRRef;
                            e.length = length;
                            e.bufferId = bufferId;
                            putCache(key, e);
                            ready = true;
                        }
                    }
                }
                if (ready) scheduleNotify();
            }
        });
    }

    private static void scheduleNotify() {
        if (!NOTIFY_PENDING.compareAndSet(false, true)) return;
        MAIN.postDelayed(new Runnable() {
            @Override public void run() {
                NOTIFY_PENDING.set(false);
                bumpTick();
            }
        }, 35L);
    }

    private static BuildResult buildBitmap(PcmBuffer pcm, int clipLength, int fallbackRate,
                                           int cols, int rows) {
        float[] left = pcm.getLeft();
        if (left == null || left.length < 256) return null;
        float[] right = pcm.getRight();
        int frames = pcm.getFrames();
        if (frames <= 0 || frames > left.length) frames = left.length;
        if (clipLength > 0 && clipLength < frames) frames = clipLength;
        if (frames < 256) return null;
        int sr = pcm.getSampleRate();
        if (sr <= 0) sr = fallbackRate > 0 ? fallbackRate : 44100;

        // 4.0.59：多声道 CYL/FLAC 片段（>2 声道）把第 3 声道起也混入频谱；立体声路径完全不变。
        ExtraSource extra = null;
        try {
            if (CyrFfmpeg.channels(pcm) > 2) extra = ExtraSource.of(pcm);
        } catch (Throwable ignored) {
            extra = null;
        }

        if (cols < 256) cols = 256;
        if (cols > MAX_IMG_W) cols = MAX_IMG_W;
        if (rows < 64) rows = 64;
        if (rows > MAX_IMG_H) rows = MAX_IMG_H;

        int fftN = FFT_N;
        while (fftN > frames) fftN >>= 1;
        if (fftN < 128) return null;

        float fMax = Math.min(F_MAX_CAP, sr * 0.5f);
        if (fMax < F_MIN * 4f) fMax = F_MIN * 4f;
        double logSpan = Math.log(fMax / F_MIN);

        int half = fftN / 2;
        int[] rowLo = new int[rows];
        int[] rowHi = new int[rows];
        for (int y = 0; y < rows; y++) {
            double fHigh = F_MIN * Math.exp(logSpan * (1.0 - (double) y / rows));
            double fLow = F_MIN * Math.exp(logSpan * (1.0 - (double) (y + 1) / rows));
            int lo = (int) Math.floor(fLow * fftN / sr);
            int hi = (int) Math.ceil(fHigh * fftN / sr);
            if (lo < 1) lo = 1;
            if (hi > half) hi = half;
            if (hi < lo) hi = lo;
            rowLo[y] = lo;
            rowHi[y] = hi;
        }

        float[] win = new float[fftN];
        for (int i = 0; i < fftN; i++) {
            win[i] = (float) (0.5 - 0.5 * Math.cos(2.0 * Math.PI * i / (fftN - 1)));
        }
        // 预计算位反转表与旋转因子（每列复用，8192 列时才跑得动）
        int[] rev = new int[fftN];
        int bits = Integer.numberOfTrailingZeros(fftN);
        for (int i = 0; i < fftN; i++) {
            rev[i] = Integer.reverse(i) >>> (32 - bits);
        }
        float[] cosT = new float[Math.max(1, half)];
        float[] negSinT = new float[Math.max(1, half)];
        for (int k = 0; k < half; k++) {
            double a = 2.0 * Math.PI * k / fftN;
            cosT[k] = (float) Math.cos(a);
            negSinT[k] = (float) -Math.sin(a);
        }

        // 0.01dB 精度存成 short：8192×240 也只占 ~3.9MB，避免 OOM
        short[] q = new short[cols * rows];
        float[] colMax = new float[cols];
        int parts = (cols >= 2048 && Runtime.getRuntime().availableProcessors() >= 4) ? 2 : 1;
        Thread[] threads = new Thread[parts];
        final Throwable[] errs = new Throwable[parts];
        for (int pi = 0; pi < parts; pi++) {
            final int idx = pi;
            final int x0 = (int) ((long) cols * pi / parts);
            final int x1 = (int) ((long) cols * (pi + 1) / parts);
            ColumnTask task = new ColumnTask(idx, left, right, frames, sr, fftN,
                    win, rev, cosT, negSinT, rowLo, rowHi, cols, rows, x0, x1,
                    q, colMax, errs, extra);
            Thread th = new Thread(task, "cyr-spec-col-" + pi);
            th.setDaemon(true);
            th.setPriority(Thread.NORM_PRIORITY - 1);
            threads[pi] = th;
            th.start();
        }
        for (int pi = 0; pi < parts; pi++) {
            try { threads[pi].join(); } catch (InterruptedException ie) {
                Thread.currentThread().interrupt();
                return null;
            }
            if (errs[pi] != null) {
                if (DEBUG) Log.w(TAG, "spectrum column task failed", errs[pi]);
                return null;
            }
        }

        float maxDb = -200f;
        for (int x = 0; x < cols; x++) {
            if (colMax[x] > maxDb) maxDb = colMax[x];
        }
        float floor = maxDb - DB_RANGE;
        float invRange = 1f / DB_RANGE;
        int[] pixels = new int[cols * rows];
        for (int x = 0; x < cols; x++) {
            int qb = x * rows;
            int pb = x;
            for (int y = 0; y < rows; y++) {
                float v = (q[qb + y] * 0.01f - 200f - floor) * invRange;
                if (v < 0f) v = 0f;
                if (v > 1f) v = 1f;
                v = (float) Math.pow(v, 0.86);
                int ci = (int) (v * 255f + 0.5f);
                if (ci < 0) ci = 0;
                if (ci > 255) ci = 255;
                pixels[pb + y * cols] = PALETTE[ci];
            }
        }
        BuildResult br = new BuildResult();
        br.bmp = Bitmap.createBitmap(pixels, cols, rows, Bitmap.Config.ARGB_8888);
        br.fMax = fMax;
        return br;
    }

    /** 多声道源 WAV 的第 3 声道起读取器；只在 >2 声道片段使用，保持立体声路径零改动。 */
    private static final class ExtraSource {
        final java.io.File file;
        final long dataOffset;
        final int channels;
        final int extraCount;
        final int frames;

        private ExtraSource(java.io.File file, long dataOffset, int channels, int frames) {
            this.file = file;
            this.dataOffset = dataOffset;
            this.channels = channels;
            this.extraCount = channels - 2;
            this.frames = frames;
        }

        static ExtraSource of(PcmBuffer pcm) {
            if (pcm == null) return null;
            int ch = CyrFfmpeg.pcmSourceChannels(pcm);
            if (ch <= 2) return null;
            java.io.File f = CyrFfmpeg.pcmSourceFile(pcm);
            if (f == null) return null;
            int fr = CyrFfmpeg.pcmSourceFrames(pcm);
            if (fr <= 0) fr = pcm.getFrames();
            if (fr <= 0) return null;
            long off = CyrFfmpeg.pcmSourceOffset(pcm);
            if (off < 0) return null;
            return new ExtraSource(f, off, ch, fr);
        }

        /** 读 start 起 n 帧的第 3..N 声道之和，写入 outSum[0..n)。短读部分补 0。 */
        void readWindow(java.io.RandomAccessFile raf, int start, int n, byte[] buf, float[] outSum) throws java.io.IOException {
            for (int i = 0; i < n; i++) outSum[i] = 0f;
            if (start < 0) start = 0;
            if (start >= frames) return;
            if (start + n > frames) n = frames - start;
            if (n <= 0) return;
            int bpf = channels * 2;
            long pos = dataOffset + (long) start * bpf;
            raf.seek(pos);
            int need = n * bpf;
            int got = 0;
            while (got < need) {
                int k = raf.read(buf, got, need - got);
                if (k <= 0) break;
                got += k;
            }
            int gotFrames = got / bpf;
            for (int i = 0; i < gotFrames; i++) {
                int base = i * bpf + 4; // 跳过 L/R 两个声道（L/R 使用 PcmBuffer 内存数组，含编辑结果）
                float sum = 0f;
                for (int c = 2; c < channels; c++) {
                    int q = base + (c - 2) * 2;
                    short v = (short) ((buf[q] & 0xff) | ((buf[q + 1] & 0xff) << 8));
                    sum += v / 32768f;
                }
                outSum[i] = sum;
            }
        }
    }

    private static final class ColumnTask implements Runnable {
        private final int idx;
        private final float[] left, right;
        private final int frames, sr, fftN;
        private final float[] win, cosT, negSinT;
        private final int[] rev, rowLo, rowHi;
        private final int cols, rows, x0, x1;
        private final short[] q;
        private final float[] colMax;
        private final Throwable[] errs;
        private final ExtraSource extra;

        ColumnTask(int idx, float[] left, float[] right, int frames, int sr, int fftN,
                   float[] win, int[] rev, float[] cosT, float[] negSinT,
                   int[] rowLo, int[] rowHi, int cols, int rows, int x0, int x1,
                   short[] q, float[] colMax, Throwable[] errs, ExtraSource extra) {
            this.idx = idx; this.left = left; this.right = right;
            this.frames = frames; this.sr = sr; this.fftN = fftN;
            this.win = win; this.rev = rev; this.cosT = cosT; this.negSinT = negSinT;
            this.rowLo = rowLo; this.rowHi = rowHi;
            this.cols = cols; this.rows = rows; this.x0 = x0; this.x1 = x1;
            this.q = q; this.colMax = colMax; this.errs = errs;
            this.extra = extra;
        }

        @Override public void run() {
            java.io.RandomAccessFile exRaf = null;
            byte[] exBuf = null;
            float[] exSum = null;
            int exCount = 0;
            try {
                int n = fftN;
                if (extra != null) {
                    try {
                        exRaf = new java.io.RandomAccessFile(extra.file, "r");
                        exBuf = new byte[n * extra.channels * 2];
                        exSum = new float[n];
                        exCount = extra.extraCount;
                    } catch (Throwable ignored) {
                        exRaf = null;
                    }
                }
                float[] re = new float[n];
                float[] im = new float[n];
                int[] revL = rev;
                float[] winL = win;
                for (int x = x0; x < x1; x++) {
                    int center = (int) ((x + 0.5f) * frames / cols);
                    int start = center - n / 2;
                    if (start < 0) start = 0;
                    if (start + n > frames) start = frames - n;
                    if (start < 0) start = 0;
                    if (exRaf != null) {
                        try {
                            extra.readWindow(exRaf, start, n, exBuf, exSum);
                        } catch (Throwable ignored) {
                            java.util.Arrays.fill(exSum, 0f);
                        }
                    }
                    for (int i = 0; i < n; i++) {
                        int idx2 = start + i;
                        float s = left[idx2];
                        int cnt = 1;
                        if (right != null && idx2 < right.length) {
                            s += right[idx2];
                            cnt++;
                        }
                        if (exRaf != null) {
                            s += exSum[i];
                            cnt += exCount;
                        }
                        s /= cnt;
                        int r = revL[i];
                        re[r] = s * winL[i];
                        im[r] = 0f;
                    }
                    fftInPlace(re, im, n, cosT, negSinT);
                    int qb = x * rows;
                    float m = -200f;
                    for (int y = 0; y < rows; y++) {
                        int lo = rowLo[y], hi = rowHi[y];
                        float maxPow = 1e-12f;
                        for (int k = lo; k <= hi; k++) {
                            float a = re[k], b = im[k];
                            float p = a * a + b * b;
                            if (p > maxPow) maxPow = p;
                        }
                        float v = (float) (10.0 * Math.log10(maxPow + 1e-12));
                        int qv = (int) ((v + 200f) * 100f + 0.5f);
                        if (qv < 0) qv = 0;
                        if (qv > 30000) qv = 30000;
                        q[qb + y] = (short) qv;
                        if (v > m) m = v;
                    }
                    colMax[x] = m;
                }
            } catch (Throwable t) {
                errs[idx] = t;
            } finally {
                if (exRaf != null) {
                    try { exRaf.close(); } catch (Throwable ignored) { }
                }
            }
        }
    }

    /** 输入已按位反转顺序排好的原地 radix-2 FFT，旋转因子预计算。 */
    private static void fftInPlace(float[] re, float[] im, int n,
                                   float[] cosT, float[] negSinT) {
        for (int len = 2; len <= n; len <<= 1) {
            int halfLen = len >> 1;
            int step = n / len;
            for (int i = 0; i < n; i += len) {
                int k = 0;
                for (int j = 0; j < halfLen; j++, k += step) {
                    float wr = cosT[k];
                    float wi = negSinT[k];
                    int u = i + j;
                    int v = u + halfLen;
                    float tr = re[v] * wr - im[v] * wi;
                    float ti = re[v] * wi + im[v] * wr;
                    re[v] = re[u] - tr;
                    im[v] = im[u] - ti;
                    re[u] += tr;
                    im[u] += ti;
                }
            }
        }
    }

    // ====================================================== 绘制入口（由 WaveDrawKt.smali 调用）

    /**
     * 尝试把片段绘制成能量频谱。返回 true 表示已接管并完成绘制，调用方应直接 return；
     * 返回 false 表示未开启或找不到对应片段，继续走原始波形绘制。
     */
    public static boolean drawForPeaks(DrawScope drawScope, float[] peaks, int totalFrames,
                                       float cWidth, float cHeight, long color,
                                       float fadeInPx, float fadeOutPx, boolean selected,
                                       String name, float density, float[] peaksRight,
                                       boolean stacked) {
        sDrawCalls++;
        // 必须先读取 Compose State，让当前 Canvas 绘制节点订阅重绘信号（即使当前是关闭状态）
        observeTick();
        // 取出 WaveClipView 直接传入的片段，并清空 ThreadLocal，避免影响拖动残影等其它调用
        Clip explicit = null;
        try {
            explicit = CURRENT.get();
            CURRENT.remove();
        } catch (Throwable ignored) { }
        if (explicit != null) sExplicitCalls++;

        if (!sOn) { sStage = "关闭"; return false; }
        if (drawScope == null || cWidth <= 0f || cHeight <= 0f) {
            sStage = "无效尺寸";
            return false;
        }
        final Clip clip;
        try {
            clip = explicit != null ? explicit : findClip(peaks, peaksRight);
        } catch (Throwable t) {
            sStage = "查Clip异常:" + t.getClass().getSimpleName();
            return false;
        }
        if (clip == null) { sStage = "无Clip"; return false; }
        final Canvas nativeCanvas;
        try {
            nativeCanvas = AndroidCanvas_androidKt.getNativeCanvas(
                    drawScope.getDrawContext().getCanvas());
        } catch (Throwable t) {
            sStage = "取Canvas异常:" + t.getClass().getSimpleName();
            return false;
        }
        if (nativeCanvas == null) { sStage = "Canvas为空"; return false; }
        try {
            drawClip(nativeCanvas, clip, peaks, cWidth, cHeight, selected, name, density,
                    fadeInPx, fadeOutPx);
            sStage = "已绘制";
            sDrawnOk++;
            sLastErr = "";
            return true;
        } catch (Throwable t) {
            if (DEBUG) Log.w(TAG, "draw failed", t);
            sLastErr = t.getClass().getSimpleName() + ":" + t.getMessage();
            // 开启频谱时不要回退到波形（否则看起来像开关无效）；把异常原因画出来便于定位
            try {
                drawError(nativeCanvas, cWidth, cHeight, density, t);
                sStage = "已绘制错误提示";
                return true;
            } catch (Throwable ignored) {
                sStage = "错误提示也失败";
                return false;
            }
        }
    }

    private static void drawError(Canvas canvas, float w, float h, float density, Throwable t) {
        float d = density > 0.1f ? density : 2f;
        canvas.save();
        try {
            canvas.clipRect(0f, 0f, w, h);
            canvas.drawRect(0f, 0f, w, h, P_BG);
            P_HINT.setTextSize(9f * d);
            P_HINT.setColor(0xFFFF8A80);
            String msg = "频谱绘制异常: " + t.getClass().getSimpleName()
                    + (t.getMessage() != null ? " " + t.getMessage() : "");
            if (msg.length() > 80) msg = msg.substring(0, 80) + "…";
            canvas.drawText(msg, w / 2f, h / 2f + 3f * d, P_HINT);
            P_HINT.setColor(0xAAB8CAE6);
        } finally {
            canvas.restore();
        }
    }

    private static Clip findClip(float[] peaksL, float[] peaksR) {
        for (Track t : Project.INSTANCE.getTracks()) {
            if (t == null) continue;
            List<Clip> cs = t.getClips();
            if (cs == null) continue;
            for (Clip c : cs) {
                if (c == null) continue;
                if (c.getPeaks() == peaksL || (peaksR != null && c.getPeaksR() == peaksR)) {
                    return c;
                }
            }
        }
        return null;
    }

    private static void drawClip(Canvas canvas, Clip clip, float[] peaks, float w, float h,
                                 boolean selected, String name, float density,
                                 float fadeInPx, float fadeOutPx) {
        float d = density > 0.1f ? density : 2f;
        // 查询父级滚动容器的裁剪区域，让频率刻度贴在当前可见区域的右缘（滚动时跟随）
        boolean hasVp = false;
        float vpLeft = 0f, vpRight = w;
        try {
            android.graphics.Rect vp = new android.graphics.Rect();
            canvas.getClipBounds(vp);
            if (vp.width() > 0 && vp.width() < w * 0.98f && vp.right > 0f) {
                hasVp = true;
                vpLeft = Math.max(0f, vp.left);
                vpRight = Math.min(w, vp.right);
                if (vpRight <= vpLeft) { hasVp = false; vpLeft = 0f; vpRight = w; }
            }
        } catch (Throwable ignored) { }

        canvas.save();
        try {
        canvas.clipRect(0f, 0f, w, h);

        // 1. 背景
        canvas.drawRect(0f, 0f, w, h, P_BG);

        // 2. 频谱位图：按当前片段像素宽高自适应分辨率；分辨率不够时先用旧图过渡并后台重算
        int wantW = wantWidth(w);
        int wantH = wantHeight(h);
        CacheEntry entry = getValid(clip, wantW, wantH);
        CacheEntry shown = entry;
        if (shown == null) {
            PcmBuffer pcm = null;
            try { pcm = Project.INSTANCE.getClipPcm(clip); } catch (Throwable ignored) { }
            requestCompute(clip, pcm, wantW, wantH);
            shown = getStale(clip); // 旧的低清位图先顶着，高清算完自动替换
        }
        if (shown != null && shown.bmp != null && !shown.bmp.isRecycled()) {
            RECT.set(0f, 0f, w, h);
            canvas.drawBitmap(shown.bmp, null, RECT, P_BMP);
            drawGridAndAxis(canvas, w, h, d, shown.fMax, vpLeft, vpRight, hasVp,
                    name != null && name.length() > 0);
        } else {
            PcmBuffer pcm = null;
            try { pcm = Project.INSTANCE.getClipPcm(clip); } catch (Throwable ignored) { }
            requestCompute(clip, pcm, wantW, wantH);
            drawPlaceholder(canvas, w, h, d, pcm == null && peaks.length == 0);
        }

        // 3. 淡入 / 淡出三角（与原波形一致的视觉语义）
        if (fadeInPx > 0f) {
            float fw = Math.min(fadeInPx, w);
            PATH.reset();
            PATH.moveTo(0f, h / 2f);
            PATH.lineTo(fw, 0f);
            PATH.lineTo(fw, h);
            PATH.close();
            canvas.drawPath(PATH, P_FADE);
        }
        if (fadeOutPx > 0f) {
            float fw = Math.min(fadeOutPx, w);
            PATH.reset();
            PATH.moveTo(w, h / 2f);
            PATH.lineTo(w - fw, 0f);
            PATH.lineTo(w - fw, h);
            PATH.close();
            canvas.drawPath(PATH, P_FADE);
        }

        // 4. 文件名标签（深色半透明底，保证压在频谱上也清晰）
        String label = name != null ? name : (clip.getName() != null ? clip.getName() : "");
        if (label.length() > 0 && h >= 24f * d) {
            P_NAME.setTextSize(11f * d);
            P_NAME.setColor(0xFFEAF2FF);
            float maxW = Math.max(10f * d, w - 12f * d);
            String show = label;
            float tw = P_NAME.measureText(show);
            if (tw > maxW) {
                int n = show.length();
                while (n > 1 && P_NAME.measureText(show.substring(0, n) + "…") > maxW) n--;
                show = show.substring(0, n) + "…";
                tw = P_NAME.measureText(show);
            }
            float left = 5f * d;
            float top = 4f * d;
            float bh = 16f * d;
            RECT.set(left, top, left + tw + 10f * d, top + bh);
            canvas.drawRoundRect(RECT, 4f * d, 4f * d, P_LABEL_BG);
            Paint.FontMetrics fm = P_NAME.getFontMetrics();
            float baseline = top + (bh - fm.descent - fm.ascent) / 2f - fm.top;
            canvas.drawText(show, left + 5f * d, baseline, P_NAME);
        }

        // 5. 选中/普通描边
        P_BORDER.setColor(selected ? 0xFFFF5252 : 0x36FFFFFF);
        P_BORDER.setStrokeWidth(selected ? 3f : 1.2f);
        float inset = P_BORDER.getStrokeWidth() / 2f;
        RECT.set(inset, inset, w - inset, h - inset);
        canvas.drawRoundRect(RECT, 4f * d, 4f * d, P_BORDER);
        } finally {
            canvas.restore();
        }
    }

    private static void drawGridAndAxis(Canvas canvas, float w, float h, float d, float fMax,
                                        float vpLeft, float vpRight, boolean hasVp,
                                        boolean hasName) {
        if (fMax < F_MIN * 4f) fMax = F_MIN * 4f;
        double span = Math.log(fMax / F_MIN);
        float[] freqs = {50f, 100f, 200f, 500f, 1000f, 2000f, 5000f, 10000f, 15000f, 20000f};
        String[] labels = {"50", "100", "200", "500", "1k", "2k", "5k", "10k", "15k", "20k"};
        float textSize = 7.4f * d;
        boolean showAxis = h / d >= 62f;
        P_AXIS.setTextSize(textSize);
        Paint.FontMetrics fm = P_AXIS.getFontMetrics();
        float labelGap = textSize * 1.25f;

        float axisLeft = hasVp ? Math.min(vpLeft, vpRight) : 0f;
        float axisRight = hasVp ? vpRight : w;
        if (axisRight - axisLeft < 30f * d) {
            // 可见区域太窄时退回到片段左端
            hasVp = false;
            axisLeft = 0f;
            axisRight = w;
        }

        float lastY = -1e9f;
        for (int i = 0; i < freqs.length; i++) {
            float f = freqs[i];
            if (f < F_MIN || f > fMax) continue;
            float t = (float) (Math.log(f / F_MIN) / span);
            float y = h * (1f - t);
            if (y <= 2f * d || y >= h - 2f * d) continue;
            canvas.drawLine(0f, y, w, y, P_GRID);
            if (!showAxis) continue;
            // 顶部文件名标签会压住左侧刻度，放在右侧（可见区域右缘）最干净
            float baseline = y - (fm.ascent + fm.descent) / 2f;
            float minBase = -fm.ascent + 1.5f * d;
            float maxBase = h - 2f * d;
            if (baseline < minBase) baseline = minBase;
            if (baseline > maxBase) baseline = maxBase;
            if (Math.abs(baseline - lastY) < labelGap) continue;

            String txt = labels[i];
            float tw = P_AXIS.measureText(txt);
            float tx = hasVp ? (axisRight - 4f * d) : (axisLeft + 4f * d);
            float padX = 3f * d;
            float padTop = 1.2f * d, padBot = 1.2f * d;
            float bx0, bx1;
            if (hasVp) {
                P_AXIS.setTextAlign(Paint.Align.RIGHT);
                bx1 = tx + padX;
                bx0 = tx - tw - padX;
            } else {
                // 没有拿到可见区域信息时画在片段左端；文件名标签下方才开始显示刻度
                if (hasName && baseline < 25f * d) { lastY = baseline; continue; }
                P_AXIS.setTextAlign(Paint.Align.LEFT);
                bx0 = tx - padX;
                bx1 = tx + tw + padX;
            }
            if (bx0 < 2f * d) bx0 = 2f * d;
            if (bx1 > w - 2f * d) bx1 = w - 2f * d;
            RECT.set(bx0, baseline + fm.ascent - padTop, bx1, baseline + fm.descent + padBot);
            canvas.drawRoundRect(RECT, 2.2f * d, 2.2f * d, P_AXIS_BG);
            canvas.drawText(txt, tx, baseline, P_AXIS);
            lastY = baseline;
        }
        P_AXIS.setTextAlign(Paint.Align.RIGHT);
    }

    private static void drawPlaceholder(Canvas canvas, float w, float h, float d, boolean noAudio) {
        P_HINT.setTextSize(9.5f * d);
        P_HINT.setColor(0x99B8CAE6);
        String msg = noAudio ? "该片段暂无可分析的采样" : "正在计算能量频谱…";
        canvas.drawText(msg, w / 2f, h / 2f + 3.5f * d, P_HINT);
    }

    private static final class CacheEntry {
        Bitmap bmp;
        float fMax;
        float[] peaksRef;
        float[] peaksRRef;
        int length;
        String bufferId;
    }

    private static final class BuildResult {
        Bitmap bmp;
        float fMax;
    }
}