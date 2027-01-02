package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Shader;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioTrack;
import android.os.Handler;
import android.os.Looper;
import android.view.View;

/**
 * 4.0.68：播放页底部实时音频可视化（全宽高饱和竖向渐变频谱墙）。
 *
 * 定位：由 PlayerApp 外层 Box 的公共区域（5 个底部 tab 共用）放在页面内容之后、
 *       NavigationBar 之前，Modifier.align(BottomCenter) + fillMaxWidth，高度 128dp（关闭时 0dp）。
 *       因此所有播放界面页面都会显示，并绘制在底部半透明导航栏的背后。
 *
 * 数据：只显示 CyrPcmTap 写入 CyrPcmBus 的当前播放 PCM（2048 点 Hann FFT → 64 个对数频段），
 *       不再有任何「待机假动画」：暂停/无声时所有柱条衰减到 0，绝不出现「没在放歌却还在跳」。
 *       4.0.68：延迟不再写死 70ms，而是模拟 Media3 DefaultAudioTrackBufferSizeProvider 的
 *       AudioTrack 缓冲（250~750ms）+ 设备输出延迟 + 25ms 写入余量动态计算，补偿整个播放管线，
 *       解决频谱比实际听到的音乐提前的问题。
 *       不需要任何权限，不录音、不保存声音。
 *
 * 配色：全不透明高饱和竖向渐变（从下到上）：
 *       - 绿到红：底部荧光绿 → 青柠 → 亮黄 → 橙 → 顶部正红
 *       - 浅蓝到深蓝：底部电光浅青蓝 → 天蓝 → 亮蓝 → 深蓝 → 顶部藏蓝
 *       4.0.68：可在设置 → 音频可视化里调节电平透明度（Paint alpha 0~100%）。
 */
public final class CyrVisualizerView extends View {
    private static final int BARS = 64;
    private static final int FFT_SIZE = 2048;
    private static final float FLOOR_DB = 56f;
    private static final long MIN_SYNC_DELAY_MS = 260L;
    private static final long MAX_SYNC_DELAY_MS = 1450L;
    private static final long DEFAULT_SYNC_DELAY_MS = 300L;
    private static final long LIVE_WINDOW_MS = 180L;
    private static final long FRAME_MS = 33L;

    private final float[] pcm = new float[FFT_SIZE];
    private final float[] re = new float[FFT_SIZE];
    private final float[] im = new float[FFT_SIZE];
    private final float[] hann = new float[FFT_SIZE];
    private final int[] edges = new int[BARS + 1];
    private final float[] targets = new float[BARS];
    private final float[] bars = new float[BARS];

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    private int mode = CyrVisualizerPrefs.MODE_GREEN_RED;
    private int alphaPercent = CyrVisualizerPrefs.DEFAULT_ALPHA;
    private int edgesRate = -1;
    private int syncDelayRate = -1;
    private long syncDelayMs = DEFAULT_SYNC_DELAY_MS;
    private boolean attached;
    private boolean windowVisible = true;
    private boolean tickerRunning;
    private boolean prefRegistered;

    private final SharedPreferences.OnSharedPreferenceChangeListener prefListener =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override public void onSharedPreferenceChanged(SharedPreferences sp, String key) {
                    if (CyrVisualizerPrefs.KEY_MODE.equals(key)
                            || CyrVisualizerPrefs.KEY_ALPHA.equals(key)) {
                        refreshMode();
                    }
                }
            };

    private final Runnable tick = new Runnable() {
        @Override public void run() {
            if (!attached || !windowVisible || mode == CyrVisualizerPrefs.MODE_OFF) {
                tickerRunning = false;
                return;
            }
            updateSpectrum(System.currentTimeMillis());
            invalidate();
            handler.postDelayed(this, FRAME_MS);
        }
    };

    public CyrVisualizerView(Context context) {
        super(context);
        setWillNotDraw(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        setClickable(false);
        setFocusable(false);
        for (int i = 0; i < FFT_SIZE; i++) {
            hann[i] = (float) (0.5 - 0.5 * Math.cos(2.0 * Math.PI * i / (FFT_SIZE - 1)));
        }
        mode = CyrVisualizerPrefs.getMode(context);
        alphaPercent = CyrVisualizerPrefs.getAlpha(context);
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        CyrGlassEmbed.registerVisualizer(this);
        attached = true;
        windowVisible = true;
        SharedPreferences p = CyrVisualizerPrefs.prefs(getContext());
        if (p != null && !prefRegistered) {
            try {
                p.registerOnSharedPreferenceChangeListener(prefListener);
                prefRegistered = true;
            } catch (Throwable ignored) { }
        }
        refreshMode();
    }

    @Override
    protected void onDetachedFromWindow() {
        CyrGlassEmbed.unregister(this);
        attached = false;
        stopTicker();
        if (prefRegistered) {
            try {
                SharedPreferences p = CyrVisualizerPrefs.prefs(getContext());
                if (p != null) p.unregisterOnSharedPreferenceChangeListener(prefListener);
            } catch (Throwable ignored) { }
            prefRegistered = false;
        }
        super.onDetachedFromWindow();
    }

    @Override
    protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        windowVisible = visibility == VISIBLE;
        if (!attached) return;
        if (windowVisible) refreshMode();
        else stopTicker();
    }

    @Override
    protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (!attached) return;
        if (visibility == VISIBLE && windowVisible) refreshMode();
        else if (visibility != VISIBLE) stopTicker();
    }

    private void refreshMode() {
        mode = CyrVisualizerPrefs.getMode(getContext());
        alphaPercent = CyrVisualizerPrefs.getAlpha(getContext());
        if (mode == CyrVisualizerPrefs.MODE_OFF) {
            stopTicker();
            for (int i = 0; i < BARS; i++) {
                bars[i] = 0f;
                targets[i] = 0f;
            }
            requestLayout();
            invalidate();
            return;
        }
        requestLayout();
        if (attached && windowVisible) startTicker();
        invalidate();
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int width = MeasureSpec.getSize(widthMeasureSpec);
        if (width <= 0) width = getSuggestedMinimumWidth();
        if (mode == CyrVisualizerPrefs.MODE_OFF) {
            setMeasuredDimension(width, 0);
            return;
        }
        int h = Math.round(dp(128f));
        int modeH = MeasureSpec.getMode(heightMeasureSpec);
        int sizeH = MeasureSpec.getSize(heightMeasureSpec);
        if (modeH == MeasureSpec.EXACTLY && sizeH > 0) {
            h = sizeH;
        } else if (modeH == MeasureSpec.AT_MOST && sizeH > 0 && sizeH < h) {
            h = sizeH;
        }
        setMeasuredDimension(width, h);
    }

    private void startTicker() {
        if (!attached || !windowVisible || mode == CyrVisualizerPrefs.MODE_OFF) return;
        if (tickerRunning) return;
        tickerRunning = true;
        CyrPcmBus.setConsumerActive(true);
        handler.removeCallbacks(tick);
        handler.post(tick);
    }

    private void stopTicker() {
        tickerRunning = false;
        CyrPcmBus.setConsumerActive(false);
        handler.removeCallbacks(tick);
    }

    private void updateSpectrum(long now) {
        boolean live = CyrPcmBus.isLive(now, LIVE_WINDOW_MS) && CyrPcmBus.totalFrames() > FFT_SIZE;
        boolean hasEnergy = false;
        if (live) {
            int sr = CyrPcmBus.sampleRate();
            ensureEdges(sr);
            CyrPcmBus.fillLatestDelayed(pcm, FFT_SIZE, syncDelayMs(sr));
            analyze();
            for (int i = 0; i < BARS; i++) {
                float goal = targets[i];
                if (goal > 1f) goal = 1f;
                if (goal < 0f) goal = 0f;
                // 0.78 次幂抬高中低能量段，让柱条更有层次，避免只有最响的几根突出
                goal = (float) Math.pow(goal, 0.78) * 1.06f;
                if (goal > 1f) goal = 1f;
                float cur = bars[i];
                bars[i] = cur + (goal - cur) * (goal > cur ? 0.62f : 0.22f);
                if (bars[i] > 0.012f) hasEnergy = true;
            }
        } else {
            // 没有当前播放 PCM（暂停/停止/切歌间隙）：只衰减到 0，不做任何假动画
            for (int i = 0; i < BARS; i++) {
                float cur = bars[i];
                bars[i] = cur * 0.72f;
                if (bars[i] < 0.004f) bars[i] = 0f;
                if (bars[i] > 0.012f) hasEnergy = true;
            }
            if (!hasEnergy) {
                for (int i = 0; i < BARS; i++) bars[i] = 0f;
            }
        }
    }

    /** 4.0.68：按当前输出采样率计算音画同步延迟（只在采样率变化时重算）。 */
    private long syncDelayMs(int sr) {
        if (sr <= 0) sr = 44100;
        if (sr != syncDelayRate) {
            syncDelayRate = sr;
            syncDelayMs = computeSyncDelayMs(sr);
        }
        return syncDelayMs;
    }

    /**
     * 4.0.68：Media3 DefaultAudioTrackBufferSizeProvider 给 PCM 的 AudioTrack 缓冲大小为
     * clamp(4 * minBufferSize, 250ms, 750ms)（DefaultAudioTrackBufferSizeProvider.java），
     * ExoPlayer 会提前把缓冲写满，CyrPcmTap 又位于 AudioTrack 之前，因此 4.0.66 的 70ms
     * 远远不够，频谱会明显领先于实际听到的声音。这里复算同一公式，再加上设备输出延迟和
     * 25ms 写入余量，作为读取 PCM 的延迟。
     */
    private long computeSyncDelayMs(int sr) {
        long bufferMs = 250L;
        try {
            int minBytes = AudioTrack.getMinBufferSize(
                    sr, AudioFormat.CHANNEL_OUT_STEREO, AudioFormat.ENCODING_PCM_16BIT);
            if (minBytes > 0) {
                long bytesPerMs = Math.max(1L, (long) sr * 4L / 1000L); // 双声道 PCM16：4 字节/帧
                long minBytes250 = bytesPerMs * 250L;
                long maxBytes750 = bytesPerMs * 750L;
                long targetBytes = (long) minBytes * 4L;
                long bufBytes = Math.max(minBytes250, Math.min(maxBytes750, targetBytes));
                bufferMs = bufBytes / bytesPerMs;
            }
        } catch (Throwable ignored) { }
        // 4.1.7：CyrAudioBufferProvider 把后台抗卡顿的 PCM 缓冲下限提高到 1200ms，频谱同步延迟同步对齐
        if (bufferMs < 1200L) bufferMs = 1200L;
        long outputMs = 0L;
        try {
            AudioManager am = (AudioManager) getContext().getApplicationContext()
                    .getSystemService(Context.AUDIO_SERVICE);
            if (am != null) {
                String prop = am.getProperty("android.media.property.OUTPUT_LATENCY");
                if (prop != null) outputMs = Long.parseLong(prop);
            }
        } catch (Throwable ignored) { }
        if (outputMs < 0L || outputMs > 200L) outputMs = 0L;
        long delay = bufferMs + outputMs + 25L;
        if (delay < MIN_SYNC_DELAY_MS) delay = MIN_SYNC_DELAY_MS;
        if (delay > MAX_SYNC_DELAY_MS) delay = MAX_SYNC_DELAY_MS;
        return delay;
    }

    /** 对数频段边界：64 段覆盖约 40Hz → 16kHz（不超过奈奎斯特），只要求不递减。 */
    private void ensureEdges(int sr) {
        if (sr <= 0) sr = 44100;
        if (sr == edgesRate) return;
        edgesRate = sr;
        int usable = FFT_SIZE / 2;
        double fMin = 40.0;
        double fMax = Math.min(16000.0, sr * 0.45);
        if (fMax < fMin * 4.0) fMax = sr * 0.45;
        if (fMax <= fMin) fMax = fMin * 4.0;
        double span = Math.log(fMax / fMin);
        edges[0] = 1;
        int prev = 1;
        for (int b = 1; b <= BARS; b++) {
            double f = fMin * Math.exp(span * b / BARS);
            int bin = (int) Math.round(f * FFT_SIZE / (double) sr);
            if (bin < prev) bin = prev;
            if (bin < 1) bin = 1;
            if (bin > usable) bin = usable;
            edges[b] = bin;
            prev = bin;
        }
    }

    private void analyze() {
        for (int i = 0; i < FFT_SIZE; i++) {
            re[i] = pcm[i] * hann[i];
            im[i] = 0f;
        }
        fft(re, im);
        int usable = FFT_SIZE / 2;
        float fullScale = FFT_SIZE / 4f;
        for (int band = 0; band < BARS; band++) {
            int from = edges[band];
            int to = edges[band + 1];
            if (from < 1) from = 1;
            if (to > usable) to = usable;
            float peak = 0f;
            if (to > from) {
                for (int bin = from; bin < to; bin++) {
                    float mag = (float) Math.hypot(re[bin], im[bin]);
                    if (mag > peak) peak = mag;
                }
            } else if (from < usable) {
                peak = (float) Math.hypot(re[from], im[from]);
            }
            float normalized = peak / fullScale;
            float db = 20f * (float) Math.log10(Math.max(normalized, 1e-6f));
            float level = (db + FLOOR_DB) / FLOOR_DB;
            // 高频轻微抬升（约 +0.16），让 64 段在音乐频谱倾斜下整体更均衡
            level += (band / (float) (BARS - 1)) * 0.16f;
            if (level < 0f) level = 0f;
            if (level > 1f) level = 1f;
            targets[band] = level;
        }
    }

    /** 原地基 2 Cooley-Tukey FFT（与 Koda VisualizerMath 同一写法）。 */
    private static void fft(float[] re, float[] im) {
        int n = re.length;
        if (n < 2 || (n & (n - 1)) != 0 || im.length != n) return;
        int j = 0;
        for (int i = 1; i < n; i++) {
            int bit = n >> 1;
            while ((j & bit) != 0) {
                j ^= bit;
                bit >>= 1;
            }
            j |= bit;
            if (i < j) {
                float t = re[i]; re[i] = re[j]; re[j] = t;
                t = im[i]; im[i] = im[j]; im[j] = t;
            }
        }
        int length = 2;
        while (length <= n) {
            double angle = -2.0 * Math.PI / length;
            float wRealStep = (float) Math.cos(angle);
            float wImagStep = (float) Math.sin(angle);
            int half = length / 2;
            for (int start = 0; start < n; start += length) {
                float wReal = 1f;
                float wImag = 0f;
                for (int k = 0; k < half; k++) {
                    int a = start + k;
                    int b = a + half;
                    float tReal = re[b] * wReal - im[b] * wImag;
                    float tImag = re[b] * wImag + im[b] * wReal;
                    re[b] = re[a] - tReal;
                    im[b] = im[a] - tImag;
                    re[a] += tReal;
                    im[a] += tImag;
                    float nextReal = wReal * wRealStep - wImag * wImagStep;
                    wImag = wReal * wImagStep + wImag * wRealStep;
                    wReal = nextReal;
                }
            }
            length <<= 1;
        }
    }

    @Override
    public void invalidate() {
        super.invalidate();
        // 4.1.2: 让底栏玻璃 RenderNode 每帧重录，采样到最新的频谱柱子
        CyrGlassEmbed.requestRedraw(this);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        // 4.1.2: 由玻璃 RenderNode 统一绘制（含折射/色散），独立 View 不再叠画
        if (CyrGlassEmbed.shouldSkipStandalone()) return;
        if (mode == CyrVisualizerPrefs.MODE_OFF) return;
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;

        // 4.1.4：底行栏为 Clear 玻璃样式时，频谱直接绘制在玻璃胶囊内部（裁切到胶囊圆角内、
        // 高度铺满胶囊内部），再由渲染底栏玻璃的同一个 RenderEffect 做实时折射与色散；
        // 关闭玻璃（旧版底部渐变）时保持原来的全宽 128dp 频谱带。
        boolean glassBar = false;
        try { glassBar = CyrGlassPrefs.isNavClear(getContext()); } catch (Throwable ignored) { }
        float areaL = dp(4f);
        float areaR = w - dp(4f);
        float bottom;
        float maxBarH;
        int clipSave = -1;
        if (glassBar) {
            float d = getResources().getDisplayMetrics().density;
            float bh = navBarHeightPx(d);
            float barTop = Math.max(0f, h - bh);
            float sideGap = 10f * d;
            float l = sideGap, r = w - sideGap;
            float t = barTop + 2f * d, b = h - 6f * d;
            if (r - l < 40f * d) { l = 0f; r = w; }
            if (b - t < 24f * d) { t = barTop; b = h; }
            if (b - t > 8f * d && r - l > 8f * d) {
                float rad = Math.min((b - t) * 0.5f, (r - l) * 0.5f);
                Path clip = new Path();
                clip.addRoundRect(l, t, r, b, rad, rad, Path.Direction.CW);
                clipSave = canvas.save();
                canvas.clipPath(clip);
                float padX = Math.min(dp(18f), (r - l) * 0.12f);
                areaL = l + padX;
                areaR = r - padX;
                bottom = b - dp(2.5f);
                maxBarH = Math.max(dp(12f), (b - t) - dp(5f));
            } else {
                glassBar = false;
                bottom = h - dp(1f);
                maxBarH = Math.max(dp(16f), h - dp(8f));
            }
        } else {
            bottom = h - dp(1f);
            maxBarH = Math.max(dp(16f), h - dp(8f));
        }
        float gap = dp(2.2f);
        float usableW = Math.max(dp(8f), areaR - areaL);
        float bw = Math.max(dp(2.0f), (usableW - gap * (BARS - 1)) / BARS);
        float total = bw * BARS + gap * (BARS - 1);
        float startX = areaL + (usableW - total) / 2f;

        int[] colors;
        float[] stops;
        if (mode == CyrVisualizerPrefs.MODE_BLUE_DEEP) {
            colors = new int[]{0xFF7DF4FF, 0xFF00C6FF, 0xFF0070FF, 0xFF0033FF, 0xFF0A18C8};
            stops = new float[]{0f, 0.26f, 0.55f, 0.80f, 1f};
        } else {
            colors = new int[]{0xFF00FF66, 0xFF7CFF00, 0xFFFFE600, 0xFFFF8A00, 0xFFFF1A00};
            stops = new float[]{0f, 0.25f, 0.50f, 0.75f, 1f};
        }
        // 关键：先重置为不透明纯白，再挂 shader；4.0.68 再按设置里的电平透明度乘以 alpha（0~255）
        paint.setColor(0xFFFFFFFF);
        int alpha255 = Math.round(alphaPercent * 255f / 100f);
        if (alpha255 < 0) alpha255 = 0;
        if (alpha255 > 255) alpha255 = 255;
        paint.setAlpha(alpha255);
        // 4.0.67：竖向渐变，从柱条底部（colors[0]）到最高柱顶（colors[last]），不再按左右横向铺色
        float gradientTop = bottom - maxBarH;
        paint.setShader(new LinearGradient(startX, bottom, startX, gradientTop,
                colors, stops, Shader.TileMode.CLAMP));

        float r = Math.min(bw * 0.5f, dp(5f));
        for (int i = 0; i < BARS; i++) {
            float norm = bars[i];
            if (norm <= 0.004f) continue;
            if (norm > 1f) norm = 1f;
            float bh = dp(2f) + norm * maxBarH;
            if (bh > maxBarH) bh = maxBarH;
            float left = startX + i * (bw + gap);
            float top = bottom - bh;
            if (top < 0f) top = 0f;
            canvas.drawRoundRect(left, top, left + bw, bottom, r, r, paint);
        }
        paint.setShader(null);
        if (clipSave >= 0) {
            try { canvas.restoreToCount(clipSave); } catch (Throwable ignored) { }
        }
    }

    /** 与 CyrNavClearView 相同的底栏高度来源：BottomBarSize.getInset-D9Ej5fM（dp，默认 80dp）。 */
    private float navBarHeightPx(float density) {
        float dp = 80f;
        try {
            Class<?> c = Class.forName("com.multitrack.app.player.ui.BottomBarSize");
            Object inst = c.getField("INSTANCE").get(null);
            Object v = c.getMethod("getInset-D9Ej5fM").invoke(inst);
            if (v instanceof Float) dp = ((Float) v).floatValue();
        } catch (Throwable ignored) { }
        if (dp <= 1f) dp = 80f;
        return dp * density;
    }

    private float dp(float v) {
        return v * getResources().getDisplayMetrics().density;
    }
}