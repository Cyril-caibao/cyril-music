package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;

import java.util.Collections;
import java.util.List;
import java.util.Random;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * 4.0.69：歌词触发特效全屏透明叠层。
 *
 * 数据来源：
 *   - CyrLyricFxBus：PlaybackManager.publish 每 50ms 写入当前显示歌曲的 songId / 路径 / 标题 /
 *     播放位置 / 是否播放；只读，不改变播放器行为。
 *   - CyrLyricFxLyrics：后台线程读取同目录同名 .lrc 或内嵌歌词并解析时间轴；只用带时间轴的歌词。
 *   - CyrLyricFxKeywords：当前歌词句命中触发词时返回特效类型（星光 / 雨 / 雪 / 爱心 / 火焰 / 花瓣 /
 *     海浪 / 气泡 / 月光 / 光芒 / 夜空 / 风 / 雷电 / 梦幻 / 烟花 / 彩纸 / 落叶）。
 *
 * 显示规则（严格跟随当前歌词句）：
 *   - 只在 isPlaying 且当前歌词句（atMs <= position < 下一句 atMs）命中的那一刻显示；
 *   - 换到不含触发词的下一句 / 间奏 / 暂停 / 切歌时立刻清空粒子，不在别的歌词句残留；
 *   - 不申请任何权限，不录音，不修改播放器；全屏但不拦截触摸。
 *
 * 挂载点：PlayerApp 外层 Box，频谱之后、NavigationBar 之前，5 个底部 Tab 都可见。
 */
public final class CyrLyricFxView extends View {
    private static final int MAX_P = 280;
    private static final long FRAME_ACTIVE_MS = 16L;
    private static final long FRAME_IDLE_MS = 24L;
    // 4.0.72：提前 70ms 启动淡入，抵消 50ms 进度刷新与淡入时间，解决特效比歌词慢半拍
    private static final long EFFECT_LEAD_MS = 70L;
    // 4.0.72：每个特效统一淡进 / 淡出；每轮完整显示 2.5 秒（2.30s 喷射 + 0.20s 淡出）
    private static final float FADE_IN_SEC = 0.14f;
    private static final float FADE_OUT_SEC = 0.20f;

    private static final int[] STAR_COLORS = {
            0xFFFFFFFF, 0xFFFFF4B0, 0xFFFFE066, 0xFF9FE8FF, 0xFFFFB8E8, 0xFFFFD27A
    };
    private static final int[] RAIN_COLORS = {
            0xFF9BDCFF, 0xFF6EC6FF, 0xFFFFFFFF, 0xFFB3E5FC
    };
    private static final int[] SNOW_COLORS = {
            0xFFFFFFFF, 0xFFE8F4FF, 0xFFD6ECFF, 0xFFFFFFFF
    };
    private static final int[] HEART_COLORS = {
            0xFFFF4D7A, 0xFFFF7EB3, 0xFFFF2D55, 0xFFFF9EC4, 0xFFFFC1D9
    };
    private static final int[] FIRE_COLORS = {
            0xFFFFE066, 0xFFFFB02E, 0xFFFF6B1A, 0xFFFF3D00, 0xFFFFF2B0
    };
    private static final int[] PETAL_COLORS = {
            0xFFFFC1D9, 0xFFFFE0EC, 0xFFFF9EC4, 0xFFE8D7FF, 0xFFFFF3E0, 0xFFFFB7C5
    };
    private static final int[] LEAF_COLORS = {
            0xFFE67E22, 0xFFD35400, 0xFFC0392B, 0xFFF39C12, 0xFFB8860B, 0xFF8E9E3B
    };
    private static final int[] CONFETTI_COLORS = {
            0xFFFF3B30, 0xFFFFCC00, 0xFF34C759, 0xFF007AFF, 0xFFAF52DE,
            0xFFFF2D55, 0xFF5AC8FA, 0xFFFF9500
    };
    private static final int[] DREAM_COLORS = {
            0xFF9B5CFF, 0xFF4DD0E1, 0xFFFF7AD9, 0xFF7C4DFF, 0xFF80D8FF
    };
    private static final int[] BUBBLE_COLORS = {
            0xFF7FE7FF, 0xFF6BB8FF, 0xFFB8ECFF, 0xFFA78BFA, 0xFFFFFFFF
    };
    private static final int[] FW_COLORS = {
            0xFFFF5A7A, 0xFFFFD54F, 0xFF5CE1E6, 0xFF9B7BFF, 0xFF7CFF8A,
            0xFFFF8A3D, 0xFFFFFFFF, 0xFFFF7AD9
    };
    private static final int[] MOON_COLORS = {
            0xFFE8F4FF, 0xFFBFD9FF, 0xFFDCEBFF, 0xFFFFFFFF
    };
    private static final int[] LIGHT_COLORS = {
            0xFFFFF3C4, 0xFFFFE08A, 0xFFFFFFFF, 0xFFFFD27A
    };
    private static final int[] NIGHT_COLORS = {
            0xFFFFFFFF, 0xFFBFD9FF, 0xFF9B7BFF, 0xFF7FE7FF
    };
    private static final int[] WIND_COLORS = {
            0xFFD6F4FF, 0xFF9BE3FF, 0xFFFFFFFF, 0xFFB8F0FF
    };
    private static final int[] THUNDER_COLORS = {
            0xFFD9D4FF, 0xFFFFFFFF, 0xFFB39DFF
    };

    private static final class P {
        boolean on;
        int type;          // 特效内部子类型（如流星/烟花火箭/爆炸火花/光斑）
        float x, y, vx, vy, grav, sway, swayFreq, phase;
        float size, rot, vr, life, maxLife, alpha, extra;
        int color;
    }

    private final P[] parts = new P[MAX_P];
    private int cursor;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final Path path2 = new Path();
    private final Path boltMain = new Path();
    private final Path boltBranch = new Path();
    private final Random rnd = new Random();
    private final float density;

    private boolean attached;
    private boolean windowVisible;
    private boolean tickerRunning;
    private boolean prefRegistered;
    private boolean enabled = true;
    private long lastTick;
    private int effect;
    private float effectTime;
    private float emitAcc;
    private float shootTimer;
    private float fireworkTimer;
    private float boltTimer;
    private float boltLife;
    private float flash;

    // 4.0.72：整体淡进 / 淡出（View alpha）
    private float viewAlpha;
    private int fadeDir;          // +1 淡进，-1 淡出，0 保持
    private boolean fadeClear;    // 本句结束/暂停：淡出后清掉特效
    private boolean burstFaded;   // 本轮 1.3s 喷射结束后的自然淡出

    // 4.0.72：真实镜头散光（Additive 渐变光照，不再手绘四角星）
    private final PorterDuffXfermode xferAdd =
            new PorterDuffXfermode(PorterDuff.Mode.ADD);
    private boolean starShadersReady;
    private Shader starCore, starWhite, starStreak, starWarmGlow, starCoolGlow,
            starRingWarm, starRingCool;
    // 4.0.73：爱心 / 火焰的真实光晕与高光（Additive 径向渐变，替代手绘实心圆晕）
    private boolean softShadersReady;
    private Shader heartGlowPink, heartShine, fireGlow, fireCore;

    // 4.0.70：同一时刻只命中优先级第一个特效；4.0.72 起每个特效持续 2.5 秒
    private static final long TRIGGER_INTERVAL_MS = 2500L;
    private static final float BURST_SEC = 2.30f;
    private long lastTriggerElapsed;
    private int lineIdxNow = -1;

    private Shader fireGrad, oceanGrad, moonGrad, dreamGrad, nightGrad;
    private int gradW, gradH;

    // 歌词（主线程读写；后台加载完成通过 Handler 投递回来）
    private List<CyrLyricFxLyrics.Line> lines = Collections.emptyList();
    private String loadedKey = "";
    private String loadingKey = "";
    private int loadGen;
    private long lastLoadAt;
    // 4.0.71：歌词文件/内嵌标签变化检测（大小 + 修改时间）
    private String fileSig = "";
    private long sigCheckedAt;
    private String songKeyNow = "";
    private boolean forceFile;

    private static final ExecutorService LOADER = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "cyr-lyric-fx-load");
        t.setDaemon(true);
        t.setPriority(Thread.MIN_PRIORITY);
        return t;
    });

    private final SharedPreferences.OnSharedPreferenceChangeListener prefListener =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override public void onSharedPreferenceChanged(SharedPreferences sp, String key) {
                    if (CyrLyricFxPrefs.KEY_ENABLED.equals(key)) refreshEnabled();
                }
            };

    private final Runnable tick = new Runnable() {
        @Override public void run() {
            if (!attached || !windowVisible || !enabled) {
                tickerRunning = false;
                return;
            }
            long now = SystemClock.elapsedRealtime();
            float dt;
            if (lastTick <= 0) dt = 0.016f;
            else dt = (now - lastTick) / 1000f;
            lastTick = now;
            if (dt < 0.001f) dt = 0.008f;
            if (dt > 0.06f) dt = 0.06f;
            step(now, dt);
            long delay = effect != 0 ? FRAME_ACTIVE_MS : FRAME_IDLE_MS;
            handler.postDelayed(this, delay);
        }
    };

    public CyrLyricFxView(Context context) {
        super(context);
        density = context.getResources().getDisplayMetrics().density;
        for (int i = 0; i < MAX_P; i++) parts[i] = new P();
        setWillNotDraw(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        setClickable(false);
        setFocusable(false);
        setFocusableInTouchMode(false);
        fill.setStyle(Paint.Style.FILL);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeCap(Paint.Cap.ROUND);
        stroke.setStrokeJoin(Paint.Join.ROUND);
        enabled = CyrLyricFxPrefs.isEnabled(context);
    }

    @Override public boolean onTouchEvent(android.view.MotionEvent event) {
        return false;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        windowVisible = true;
        SharedPreferences p = CyrLyricFxPrefs.prefs(getContext());
        if (p != null && !prefRegistered) {
            try {
                p.registerOnSharedPreferenceChangeListener(prefListener);
                prefRegistered = true;
            } catch (Throwable ignored) { }
        }
        enabled = CyrLyricFxPrefs.isEnabled(getContext());
        if (enabled) startTicker();
    }

    @Override protected void onDetachedFromWindow() {
        attached = false;
        stopTicker();
        if (prefRegistered) {
            try {
                SharedPreferences p = CyrLyricFxPrefs.prefs(getContext());
                if (p != null) p.unregisterOnSharedPreferenceChangeListener(prefListener);
            } catch (Throwable ignored) { }
            prefRegistered = false;
        }
        clearParticles();
        effect = 0;
        resetFade();
        super.onDetachedFromWindow();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        windowVisible = visibility == VISIBLE;
        if (!attached) return;
        if (windowVisible && enabled) startTicker();
        else stopTicker();
    }

    @Override protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (!attached) return;
        if (visibility == VISIBLE && windowVisible && enabled) startTicker();
        else if (visibility != VISIBLE) stopTicker();
    }

    @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        gradW = 0;
        gradH = 0;
        if (effect != 0) {
            clearParticles();
            int n = prefillCount(effect);
            for (int i = 0; i < n; i++) spawnOne(effect, true, w, h);
            if (effect == CyrLyricFxKeywords.FX_STAR) {
                for (int i = 0; i < 4; i++) spawnFlare(w, h);
            }
        }
    }

    private void resetFade() {
        viewAlpha = 0f;
        fadeDir = 0;
        fadeClear = false;
        burstFaded = false;
        setAlpha(0f);
    }

    private void clearEffectNow() {
        setEffect(CyrLyricFxKeywords.FX_NONE);
        resetFade();
    }

    private void refreshEnabled() {
        enabled = CyrLyricFxPrefs.isEnabled(getContext());
        if (!enabled) {
            clearEffectNow();
            stopTicker();
            invalidate();
        } else if (attached && windowVisible) {
            startTicker();
        }
    }

    private void startTicker() {
        if (!attached || !windowVisible || !enabled) return;
        if (tickerRunning) return;
        tickerRunning = true;
        lastTick = 0;
        handler.removeCallbacks(tick);
        handler.post(tick);
    }

    private void stopTicker() {
        tickerRunning = false;
        handler.removeCallbacks(tick);
    }

    // ------------------------------------------------------------ 状态与歌词

    private void step(long now, float dt) {
        if (!enabled) {
            if (effect != 0) clearEffectNow();
            return;
        }
        boolean fresh = CyrLyricFxBus.isFresh(1500L);

        int want = CyrLyricFxKeywords.FX_NONE;
        int curIdx = -1;
        if (fresh) {
            syncLyrics(CyrLyricFxBus.songId(), CyrLyricFxBus.path(), CyrLyricFxBus.title());
            if (CyrLyricFxBus.isPlaying() && !lines.isEmpty()) {
                // 4.0.72：用外推进度 + 70ms 预触发，消除比歌词慢半拍的问题
                long pos = CyrLyricFxBus.estimatedPositionMs() + EFFECT_LEAD_MS;
                int idx = findLine(lines, pos);
                if (idx >= 0) {
                    CyrLyricFxLyrics.Line ln = lines.get(idx);
                    long end = idx + 1 < lines.size() ? lines.get(idx + 1).atMs : Long.MAX_VALUE;
                    long cap = ln.atMs + 9000L;
                    if (end > cap) end = cap;
                    if (pos >= ln.atMs && pos < end) {
                        curIdx = idx;
                        want = CyrLyricFxKeywords.detect(ln.text);
                    }
                }
            }
        }
        boolean lineChanged = curIdx != lineIdxNow;
        if (curIdx >= 0) lineIdxNow = curIdx;

        long since = now - lastTriggerElapsed;

        if (want == CyrLyricFxKeywords.FX_NONE) {
            // 无触发词 / 间奏 / 暂停 / 切歌：0.20s 淡出后立即清空，不残留到下一句
            if (effect != 0 && !fadeClear) {
                fadeClear = true;
                fadeDir = -1;
            }
        } else if (effect == 0) {
            // 新进入一句命中的歌词：立即触发，不再被上一句的冷却拖慢
            trigger(want, now);
        } else if (want != effect || lineChanged) {
            // 换到另一句特效（或同一特效的新一句）：立即交叉淡进新特效，不等待旧特效淡出
            trigger(want, now);
        } else {
            // 同一句 + 同一特效持续：每 2.5 秒重新触发一轮（重新淡进）
            if (fadeClear) {
                fadeClear = false;
                fadeDir = 1;
            }
            if (since >= TRIGGER_INTERVAL_MS) {
                trigger(want, now);
            } else if (!burstFaded && fadeDir == 0 && effectTime >= BURST_SEC) {
                // 本轮喷射结束：先淡出，等 2.5 秒到再淡进下一轮
                burstFaded = true;
                fadeDir = -1;
            }
        }

        if (effect != 0) {
            if (fadeDir > 0) {
                viewAlpha += dt / FADE_IN_SEC;
                if (viewAlpha >= 1f) {
                    viewAlpha = 1f;
                    fadeDir = 0;
                }
            } else if (fadeDir < 0) {
                viewAlpha -= dt / FADE_OUT_SEC;
                if (viewAlpha <= 0f) {
                    viewAlpha = 0f;
                    fadeDir = 0;
                    if (fadeClear) {
                        fadeClear = false;
                        burstFaded = false;
                        setEffect(CyrLyricFxKeywords.FX_NONE);
                        setAlpha(0f);
                        invalidate();
                        return;
                    }
                }
            }
            setAlpha(viewAlpha);
            int w = getWidth(), h = getHeight();
            if (w > 0 && h > 0) {
                updateEffect(now, dt, w, h);
                invalidate();
            }
        } else {
            setAlpha(0f);
        }
    }

    private void trigger(int fx, long now) {
        lastTriggerElapsed = now;
        setEffect(fx);
        viewAlpha = 0f;
        fadeDir = 1;
        fadeClear = false;
        burstFaded = false;
        setAlpha(0f);
        invalidate();
    }

    /**
     * 歌词来源优先级（4.0.71）：
     *   1) 本机歌曲文件/同目录 .lrc 可读时优先用刚解析出的文件歌词；
     *      每 500ms 检查歌曲文件与 .lrc 的大小/修改时间，一旦变化立即丢弃旧歌词重新解析；
     *   2) 文件读不到时回退 App 歌词页同源（LyricsRepository.lines 结果）；
     *   3) 两者都没有时文件解析每 2 秒重试。
     */
    private void syncLyrics(long songId, String path, String title) {
        String p = path == null ? "" : path;
        String t = title == null ? "" : title;
        long now = SystemClock.elapsedRealtime();
        String sk = songId + "|" + p + "|" + t;
        if (!sk.equals(songKeyNow)) {
            songKeyNow = sk;
            lineIdxNow = -1;
            fileSig = "";
            sigCheckedAt = 0;
            forceFile = false;
            loadedKey = "";
            loadingKey = "";
            loadGen++;
            lines = Collections.emptyList();
            lastLoadAt = 0;
        }
        if (now - sigCheckedAt >= 500L) {
            sigCheckedAt = now;
            String sig = CyrLyricFxLyrics.signature(p, t);
            if (!sig.equals(fileSig)) {
                fileSig = sig;
                forceFile = sig.length() > 0;
                // 新增/修改 .lrc 或歌曲内嵌歌词被改写：作废旧解析与旧特效句
                loadedKey = "";
                loadingKey = "";
                loadGen++;
                lines = Collections.emptyList();
                lastLoadAt = 0;
                lineIdxNow = -1;
            }
        }

        List<CyrLyricFxLyrics.Line> app = CyrLyricFxBus.appLyricsFor(songId, p);
        if (!forceFile && app != null && !app.isEmpty()) {
            int av = CyrLyricFxBus.appLyricsVersion();
            String akey = "app:" + songId + ":" + av;
            if (!akey.equals(loadedKey)) {
                loadGen++;
                loadingKey = "";
                loadedKey = akey;
                lines = app;
            }
            return;
        }

        String key = "file:" + p + "|" + t + "|" + fileSig;
        if (key.equals(loadingKey)) return;
        if (key.equals(loadedKey)) {
            if (forceFile) {
                if (!lines.isEmpty()) return;
                // 本机文件没有可用的带时间轴歌词：回退 App 歌词页同源歌词
                forceFile = false;
                if (app != null && !app.isEmpty()) {
                    loadedKey = "app:" + songId + ":" + CyrLyricFxBus.appLyricsVersion();
                    lines = app;
                    return;
                }
                if (now - lastLoadAt < TRIGGER_INTERVAL_MS) return;
            } else {
                if (!lines.isEmpty()) return;
                if (now - lastLoadAt < TRIGGER_INTERVAL_MS) return;
            }
        }
        lines = Collections.emptyList();
        loadingKey = key;
        lastLoadAt = now;
        final int gen = ++loadGen;
        if (p.length() == 0) {
            loadedKey = key;
            loadingKey = "";
            forceFile = false;
            return;
        }
        final String fp = p, ft = t;
        try {
            LOADER.execute(new Runnable() {
                @Override public void run() {
                    final List<CyrLyricFxLyrics.Line> out = CyrLyricFxLyrics.load(fp, ft);
                    handler.post(new Runnable() {
                        @Override public void run() {
                            if (gen == loadGen) {
                                loadedKey = key;
                                loadingKey = "";
                                lines = out;
                                if (out.isEmpty()) forceFile = false;
                            }
                        }
                    });
                }
            });
        } catch (Throwable ignored) {
            loadingKey = "";
        }
    }

    private static int findLine(List<CyrLyricFxLyrics.Line> list, long pos) {
        if (list.isEmpty() || pos < list.get(0).atMs) return -1;
        int lo = 0, hi = list.size() - 1, ans = -1;
        while (lo <= hi) {
            int mid = (lo + hi) >>> 1;
            if (list.get(mid).atMs <= pos) {
                ans = mid;
                lo = mid + 1;
            } else {
                hi = mid - 1;
            }
        }
        return ans;
    }

    private void setEffect(int fx) {
        effect = fx;
        effectTime = 0f;
        emitAcc = 0f;
        shootTimer = 0.22f;
        fireworkTimer = 0.30f;
        boltTimer = 0f;
        boltLife = 0f;
        flash = 0f;
        clearParticles();
        int w = getWidth(), h = getHeight();
        if (fx == CyrLyricFxKeywords.FX_NONE || w <= 0 || h <= 0) {
            invalidate();
            return;
        }
        int n = prefillCount(fx);
        for (int i = 0; i < n; i++) spawnOne(fx, true, w, h);
        if (fx == CyrLyricFxKeywords.FX_STAR) {
            for (int i = 0; i < 4; i++) spawnFlare(w, h);
        }
        if (fx == CyrLyricFxKeywords.FX_THUNDER) {
            newBolt(w, h);
            boltLife = 0.18f;
            flash = 1f;
            boltTimer = 0.55f;
        }
        invalidate();
    }

    private static int prefillCount(int fx) {
        switch (fx) {
            case CyrLyricFxKeywords.FX_STAR: return 52;
            case CyrLyricFxKeywords.FX_RAIN: return 90;
            case CyrLyricFxKeywords.FX_SNOW: return 82;
            case CyrLyricFxKeywords.FX_HEART: return 44;
            case CyrLyricFxKeywords.FX_FIRE: return 78;
            case CyrLyricFxKeywords.FX_FLOWER: return 42;
            case CyrLyricFxKeywords.FX_OCEAN: return 44;
            case CyrLyricFxKeywords.FX_BUBBLE: return 46;
            case CyrLyricFxKeywords.FX_MOON: return 58;
            case CyrLyricFxKeywords.FX_LIGHT: return 58;
            case CyrLyricFxKeywords.FX_NIGHT: return 86;
            case CyrLyricFxKeywords.FX_WIND: return 28;
            case CyrLyricFxKeywords.FX_THUNDER: return 12;
            case CyrLyricFxKeywords.FX_DREAM: return 46;
            case CyrLyricFxKeywords.FX_FIREWORK: return 1;
            case CyrLyricFxKeywords.FX_CONFETTI: return 68;
            case CyrLyricFxKeywords.FX_LEAF: return 38;
            default: return 0;
        }
    }

    private P nextParticle() {
        for (int k = 0; k < MAX_P; k++) {
            int idx = cursor++;
            if (cursor >= MAX_P) cursor = 0;
            if (!parts[idx].on) return reset(parts[idx]);
        }
        int idx = cursor++;
        if (cursor >= MAX_P) cursor = 0;
        return reset(parts[idx]);
    }

    private P reset(P p) {
        p.on = true;
        p.type = 0;
        p.x = 0f; p.y = 0f; p.vx = 0f; p.vy = 0f; p.grav = 0f;
        p.sway = 0f; p.swayFreq = 0f; p.phase = 0f;
        p.size = 4f; p.rot = 0f; p.vr = 0f;
        p.life = 0f; p.maxLife = 1f; p.alpha = 1f; p.extra = 0f;
        p.color = 0xFFFFFFFF;
        return p;
    }

    private void clearParticles() {
        for (int i = 0; i < MAX_P; i++) parts[i].on = false;
    }

    private void emit(float rate, float dt, int w, int h) {
        emitAcc += rate * dt;
        if (emitAcc > 14f) emitAcc = 14f;
        int n = (int) emitAcc;
        emitAcc -= n;
        for (int i = 0; i < n; i++) spawnOne(effect, false, w, h);
    }

    private float r(float a, float b) {
        return a + rnd.nextFloat() * (b - a);
    }

    private int pick(int[] arr) {
        return arr[rnd.nextInt(arr.length)];
    }

    private static int withAlpha(int argb, float a) {
        if (a < 0f) a = 0f;
        if (a > 1f) a = 1f;
        int base = (argb >>> 24) & 0xFF;
        int aa = (int) (base * a + 0.5f);
        return (argb & 0x00FFFFFF) | (aa << 24);
    }

    // ------------------------------------------------------------ 粒子生成

    private void spawnOne(int fx, boolean scatter, int w, int h) {
        float W = w, H = h, d = density;
        P p = nextParticle();
        switch (fx) {
            case CyrLyricFxKeywords.FX_STAR: {
                // 4.0.72：散景光尘（近大远小的柔光圆斑 + 细小亮尘），真实镜头感由类型 1 的镜头散光承担
                p.type = rnd.nextFloat() < 0.38f ? 0 : 2;
                p.x = r(0, W); p.y = r(0, H);
                p.vx = r(-7, 7) * d; p.vy = r(-9, 5) * d;
                p.size = (p.type == 0 ? r(3f, 11f) : r(1.2f, 4.4f)) * d;
                p.color = pick(STAR_COLORS);
                p.rot = 0f; p.vr = 0f;
                p.phase = r(0, 6.28f);
                p.alpha = r(0.55f, 1.0f);
                p.maxLife = p.type == 0 ? r(2.2f, 4.8f) : r(1.6f, 3.8f);
                p.life = scatter ? r(0, p.maxLife * 0.65f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_RAIN: {
                p.x = r(-0.05f * W, 1.05f * W);
                p.y = scatter ? r(-0.05f * H, H) : r(-0.18f * H, -20f * d);
                p.vx = r(-130, -45) * d; p.vy = r(760, 1220) * d;
                p.size = r(14, 42) * d;
                p.color = pick(RAIN_COLORS);
                p.alpha = r(0.35f, 0.75f);
                p.maxLife = scatter ? r(0.55f, 1.7f) : 2.2f;
                p.life = 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_SNOW: {
                p.x = r(-20f * d, W + 20f * d);
                p.y = scatter ? r(-0.05f * H, H) : -20f * d;
                p.vx = r(-20, 20) * d; p.vy = r(38, 112) * d;
                p.sway = r(12, 36) * d; p.swayFreq = r(0.8f, 1.9f); p.phase = r(0, 6.28f);
                p.size = r(1.5f, 4.6f) * d;
                p.rot = r(0, 6.28f); p.vr = r(-1.2f, 1.2f);
                p.color = pick(SNOW_COLORS);
                p.maxLife = scatter ? r(3.0f, 9.0f) : 10f;
                p.life = 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_HEART: {
                p.x = r(0, W);
                p.y = scatter ? r(0.05f * H, H) : H + 20f * d;
                p.vx = r(-24, 24) * d; p.vy = -r(55, 125) * d;
                p.sway = r(22, 58) * d; p.swayFreq = r(0.8f, 2.0f); p.phase = r(0, 6.28f);
                p.size = r(8, 20) * d;
                p.rot = r(-0.35f, 0.35f); p.vr = r(-0.4f, 0.4f);
                p.color = pick(HEART_COLORS);
                p.maxLife = scatter ? r(3.0f, 7.0f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.45f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_FIRE: {
                p.x = r(0, W);
                p.y = scatter ? r(H * 0.25f, H) : H + 10f * d;
                p.vx = r(-26, 26) * d; p.vy = -r(62, 185) * d;
                p.sway = r(15, 46) * d; p.swayFreq = r(1.5f, 3.6f); p.phase = r(0, 6.28f);
                p.grav = -r(8, 38) * d;
                p.size = r(1.5f, 5.2f) * d;
                p.color = pick(FIRE_COLORS);
                p.type = rnd.nextFloat() < 0.22f ? 2 : 1;
                p.maxLife = scatter ? r(1.2f, 3.2f) : 4.0f;
                p.life = scatter ? r(0, p.maxLife * 0.4f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_FLOWER: {
                p.x = r(-0.05f * W, 1.02f * W);
                p.y = scatter ? r(-0.05f * H, H) : -20f * d;
                p.vx = r(24, 78) * d; p.vy = r(44, 98) * d;
                p.sway = r(22, 52) * d; p.swayFreq = r(0.8f, 2.2f); p.phase = r(0, 6.28f);
                p.size = r(6, 14) * d;
                p.rot = r(0, 6.28f); p.vr = r(-1.5f, 1.5f);
                p.color = pick(PETAL_COLORS);
                p.maxLife = scatter ? r(3.5f, 8.0f) : 10f;
                p.life = scatter ? r(0, p.maxLife * 0.45f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_OCEAN: {
                // 4.0.72：海浪拆出气泡后，这里只保留浪尖飞沫 / 水花
                p.type = 0;
                p.x = r(-0.05f * W, 1.05f * W);
                p.y = r(H * 0.70f, H * 0.99f);
                p.vx = r(-95, 95) * d; p.vy = -r(25, 130) * d;
                p.grav = r(70, 200) * d;
                p.size = r(1.5f, 5.0f) * d;
                p.color = rnd.nextFloat() < 0.5f ? 0xFFFFFFFF : 0xFFB8ECFF;
                p.alpha = r(0.35f, 0.82f);
                p.maxLife = r(0.65f, 1.55f);
                p.life = scatter ? r(0, p.maxLife * 0.55f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_BUBBLE: {
                // 4.0.72：独立气泡特效，只有上升气泡 + 高光，不再混入海浪
                p.type = rnd.nextFloat() < 0.18f ? 1 : 0;
                p.x = r(0, W);
                p.y = scatter ? r(H * 0.15f, H) : H + 24f * d;
                p.vx = r(-10, 10) * d; p.vy = -r(36, 102) * d;
                p.sway = r(10, 30) * d; p.swayFreq = r(1.3f, 3.1f); p.phase = r(0, 6.28f);
                p.size = (p.type == 1 ? r(1.6f, 3.4f) : r(4.2f, 14f)) * d;
                p.color = pick(BUBBLE_COLORS);
                p.alpha = r(0.55f, 1.0f);
                p.maxLife = scatter ? r(3.2f, 8.5f) : 10f;
                p.life = scatter ? r(0, p.maxLife * 0.5f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_MOON: {
                p.x = r(0, W);
                p.y = scatter ? r(0, H) : r(0, H * 0.2f);
                p.vx = r(-8, 8) * d; p.vy = r(6, 26) * d;
                p.sway = r(8, 22) * d; p.swayFreq = r(0.5f, 1.3f); p.phase = r(0, 6.28f);
                p.size = r(1.2f, 3.5f) * d;
                p.color = pick(MOON_COLORS);
                p.maxLife = scatter ? r(2.5f, 7.0f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.45f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_LIGHT: {
                p.x = r(0, W);
                p.y = scatter ? r(H * 0.05f, H * 0.92f) : r(0, H * 0.88f);
                p.vx = r(-15, 15) * d; p.vy = -r(8, 38) * d;
                p.sway = r(10, 32) * d; p.swayFreq = r(0.6f, 1.7f); p.phase = r(0, 6.28f);
                p.size = r(1.4f, 4.8f) * d;
                p.color = pick(LIGHT_COLORS);
                p.maxLife = scatter ? r(2.5f, 7.0f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.45f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_NIGHT: {
                p.x = r(0, W); p.y = r(0, H);
                boolean bokeh = rnd.nextFloat() < 0.10f;
                p.type = bokeh ? 1 : 0;
                p.size = bokeh ? r(8, 18) * d : r(0.8f, 2.5f) * d;
                p.vx = r(-4, 4) * d; p.vy = r(-4, 4) * d;
                p.phase = r(0, 6.28f);
                p.color = pick(NIGHT_COLORS);
                p.maxLife = scatter ? r(2.0f, 5.5f) : 6f;
                p.life = scatter ? r(0, p.maxLife * 0.6f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_WIND: {
                p.x = scatter ? r(-0.05f * W, W) : -r(50, 160) * d;
                p.y = r(0.05f * H, 0.95f * H);
                p.vx = r(380, 780) * d; p.vy = r(-18, 18) * d;
                p.sway = r(10, 28) * d; p.swayFreq = r(2.0f, 4.2f); p.phase = r(0, 6.28f);
                p.size = r(48, 135) * d;
                p.color = pick(WIND_COLORS);
                p.alpha = r(0.25f, 0.58f);
                p.maxLife = scatter ? r(0.5f, 1.6f) : 2.2f;
                p.life = 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_THUNDER: {
                p.x = r(0, W);
                p.y = scatter ? r(0, H * 0.75f) : r(0, H * 0.4f);
                p.vx = r(-22, 22) * d; p.vy = r(120, 320) * d;
                p.sway = r(6, 18) * d; p.swayFreq = r(2, 5); p.phase = r(0, 6.28f);
                p.size = r(1.0f, 2.5f) * d;
                p.color = pick(THUNDER_COLORS);
                p.maxLife = scatter ? r(0.3f, 1.1f) : 1.0f;
                p.life = scatter ? r(0, p.maxLife * 0.4f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_DREAM: {
                p.x = r(0, W);
                p.y = scatter ? r(0, H) : r(0, H);
                boolean bokeh = rnd.nextFloat() < 0.32f;
                p.type = bokeh ? 1 : 2;
                p.size = bokeh ? r(12, 42) * d : r(2.0f, 5.6f) * d;
                p.vx = r(-12, 12) * d; p.vy = bokeh ? -r(4, 20) * d : -r(8, 26) * d;
                p.sway = r(8, 24) * d; p.swayFreq = r(0.4f, 1.3f); p.phase = r(0, 6.28f);
                p.color = pick(DREAM_COLORS);
                p.rot = r(0, 6.28f); p.vr = r(-0.4f, 0.4f);
                p.maxLife = bokeh ? r(4.5f, 9.0f) : r(2.2f, 5.5f);
                p.life = scatter ? r(0, p.maxLife * 0.55f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_FIREWORK: {
                p.type = 1; // rocket
                p.x = r(W * 0.16f, W * 0.84f);
                p.y = H + 12f * d;
                p.vx = r(-45, 45) * d;
                p.vy = -r(0.78f, 1.10f) * H;
                p.extra = r(0.16f, 0.46f) * H; // target explode Y
                p.size = r(2.2f, 3.2f) * d;
                p.color = 0xFFFFF3D0;
                p.maxLife = 1.7f;
                p.life = 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_CONFETTI: {
                p.x = r(0, W);
                p.y = scatter ? r(-0.08f * H, H) : -20f * d;
                p.vx = r(-65, 65) * d; p.vy = r(80, 165) * d;
                p.sway = r(30, 82) * d; p.swayFreq = r(1.5f, 3.2f); p.phase = r(0, 6.28f);
                p.grav = r(55, 140) * d;
                p.size = r(6, 13) * d;
                p.rot = r(0, 6.28f); p.vr = r(-4.2f, 4.2f);
                p.color = pick(CONFETTI_COLORS);
                p.maxLife = scatter ? r(2.0f, 5.5f) : 6f;
                p.life = scatter ? r(0, p.maxLife * 0.4f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_LEAF: {
                p.x = r(0, W);
                p.y = scatter ? r(-0.05f * H, H) : -20f * d;
                p.vx = r(-32, 52) * d; p.vy = r(45, 112) * d;
                p.sway = r(30, 78) * d; p.swayFreq = r(1.0f, 2.4f); p.phase = r(0, 6.28f);
                p.size = r(6, 14) * d;
                p.rot = r(0, 6.28f); p.vr = r(-1.7f, 1.7f);
                p.color = pick(LEAF_COLORS);
                p.maxLife = scatter ? r(3.5f, 8.0f) : 10f;
                p.life = scatter ? r(0, p.maxLife * 0.45f) : 0f;
                break;
            }
            default:
                p.on = false;
                break;
        }
    }

    /** 4.0.72：真实镜头散光（anamorphic flare）光源，取代原来手绘四角星。 */
    private void spawnFlare(int w, int h) {
        P p = nextParticle();
        p.type = 1;
        p.x = r(0.12f * w, 0.88f * w);
        p.y = r(0.12f * h, 0.72f * h);
        p.vx = r(-3.5f, 3.5f) * density;
        p.vy = r(-2.5f, 2.5f) * density;
        // 4.0.73：散光光源整体缩小到约一半，散射不再铺满屏幕
        p.size = r(28f, 58f) * density;
        p.color = pick(STAR_COLORS);
        p.rot = r(-0.32f, 0.32f);
        p.vr = r(-0.04f, 0.04f);
        p.phase = r(0, 6.28f);
        p.alpha = r(0.72f, 1.0f);
        p.maxLife = r(0.95f, 1.85f);
        p.life = 0f;
    }

    private void explodeFirework(P rocket, int w, int h) {
        int n = 30 + rnd.nextInt(12);
        int baseIdx = rnd.nextInt(FW_COLORS.length);
        for (int i = 0; i < n; i++) {
            P sp = nextParticle();
            sp.type = 2;
            sp.x = rocket.x;
            sp.y = rocket.y;
            double ang = (Math.PI * 2.0 * i) / n + (rnd.nextDouble() - 0.5) * 0.20;
            float spd = r(0.38f, 1.0f) * r(105, 310) * density;
            sp.vx = (float) Math.cos(ang) * spd;
            sp.vy = (float) Math.sin(ang) * spd;
            sp.grav = 125f * density;
            sp.size = r(1.5f, 3.0f) * density;
            sp.color = (rnd.nextFloat() < 0.22f) ? 0xFFFFFFFF
                    : FW_COLORS[(baseIdx + i / 3) % FW_COLORS.length];
            sp.maxLife = r(0.75f, 1.35f);
            sp.life = 0f;
            sp.alpha = 1f;
        }
    }

    // ------------------------------------------------------------ 更新

    private void updateEffect(long now, float dt, int w, int h) {
        effectTime += dt;
        for (int i = 0; i < MAX_P; i++) {
            P p = parts[i];
            if (!p.on) continue;
            p.life += dt;
            if (effect == CyrLyricFxKeywords.FX_FIREWORK && p.type == 1) {
                p.x += p.vx * dt;
                p.y += p.vy * dt;
                if (p.y <= p.extra) {
                    p.on = false;
                    explodeFirework(p, w, h);
                    continue;
                }
                if (p.life >= p.maxLife || p.y < -h * 0.15f) p.on = false;
                continue;
            }
            p.phase += p.swayFreq * dt;
            p.x += (p.vx + (float) Math.sin(p.phase) * p.sway) * dt;
            p.y += p.vy * dt;
            p.vy += p.grav * dt;
            p.rot += p.vr * dt;
            if (p.life >= p.maxLife) {
                p.on = false;
                continue;
            }
            if (p.x < -w * 0.4f || p.x > w * 1.4f || p.y < -h * 0.4f || p.y > h * 1.4f) {
                p.on = false;
            }
        }

        if (effect == CyrLyricFxKeywords.FX_THUNDER) {
            if (boltLife > 0f) boltLife -= dt;
            if (flash > 0f) {
                flash -= dt * 3.4f;
                if (flash < 0f) flash = 0f;
            }
        }
        if (effectTime > BURST_SEC) return;
        switch (effect) {
            case CyrLyricFxKeywords.FX_STAR:
                emit(9f, dt, w, h);
                shootTimer -= dt;
                if (shootTimer <= 0f) {
                    spawnFlare(w, h);
                    shootTimer = 0.52f + rnd.nextFloat() * 0.40f;
                }
                break;
            case CyrLyricFxKeywords.FX_RAIN:
                emit(58f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_SNOW:
                emit(23f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_HEART:
                emit(10f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_FIRE:
                emit(27f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_FLOWER:
                emit(9f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_OCEAN:
                emit(20f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_BUBBLE:
                emit(12f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_MOON:
                emit(15f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_LIGHT:
                emit(14f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_NIGHT:
                emit(22f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_WIND:
                emit(17f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_THUNDER:
                boltTimer -= dt;
                if (boltTimer <= 0f) {
                    newBolt(w, h);
                    boltLife = 0.16f;
                    flash = 1f;
                    boltTimer = 0.44f + rnd.nextFloat() * 0.55f;
                }
                emit(8f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_DREAM:
                emit(15f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_FIREWORK:
                fireworkTimer -= dt;
                if (fireworkTimer <= 0f) {
                    spawnOne(CyrLyricFxKeywords.FX_FIREWORK, false, w, h);
                    fireworkTimer = 0.40f + rnd.nextFloat() * 0.32f;
                }
                break;
            case CyrLyricFxKeywords.FX_CONFETTI:
                emit(32f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_LEAF:
                emit(8f, dt, w, h);
                break;
            default:
                break;
        }
    }

    // ------------------------------------------------------------ 绘制

    @Override protected void onDraw(Canvas canvas) {
        if (!enabled || effect == CyrLyricFxKeywords.FX_NONE) return;
        int w = getWidth(), h = getHeight();
        if (w <= 0 || h <= 0) return;
        float t = effectTime;
        drawBackdrop(canvas, w, h, t);
        for (int i = 0; i < MAX_P; i++) {
            P p = parts[i];
            if (p.on) drawParticle(canvas, p, w, h, t);
        }
    }

    private void ensureGradients(int w, int h) {
        if (gradW == w && gradH == h) return;
        gradW = w;
        gradH = h;
        float d = density;
        fireGrad = new LinearGradient(0f, h, 0f, h * 0.46f,
                new int[]{0xB8FF4D00, 0x66FF7A1A, 0x00FFB000},
                new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP);
        oceanGrad = new LinearGradient(0f, h, 0f, h * 0.60f,
                new int[]{0x66AEEBFF, 0x2278D7FF, 0x0078D7FF},
                new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
        moonGrad = new RadialGradient(w * 0.82f, h * 0.16f, Math.max(1f, 118f * d),
                new int[]{0x88DCEBFF, 0x3FA9C7FF, 0x00A9C7FF},
                new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
        dreamGrad = new RadialGradient(w * 0.5f, h * 0.45f, Math.max(1f, h * 0.78f),
                new int[]{0x26A855F7, 0x124DD0E1, 0x00000000},
                new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
        nightGrad = new LinearGradient(0f, 0f, 0f, h,
                new int[]{0x330B1035, 0x150B1035, 0x00000000},
                new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP);
    }

    private void drawBackdrop(Canvas c, int w, int h, float t) {
        float d = density;
        fill.setStyle(Paint.Style.FILL);
        stroke.setStyle(Paint.Style.STROKE);
        fill.setShader(null);
        stroke.setShader(null);
        switch (effect) {
            case CyrLyricFxKeywords.FX_FIRE: {
                ensureGradients(w, h);
                float pulse = 0.82f + 0.18f * (float) Math.sin(t * 7.0f);
                fill.setShader(fireGrad);
                fill.setAlpha((int) (255f * pulse));
                c.drawRect(0f, h * 0.44f, w, h, fill);
                fill.setAlpha(255);
                fill.setShader(null);
                break;
            }
            case CyrLyricFxKeywords.FX_OCEAN: {
                ensureGradients(w, h);
                fill.setShader(oceanGrad);
                c.drawRect(0f, h * 0.56f, w, h, fill);
                fill.setShader(null);
                drawWave(c, w, h, t, 0.83f, 9f * d, 160f * d, 0x337FE7FF);
                drawWave(c, w, h, t + 1.3f, 0.895f, 7f * d, 118f * d, 0x2A7FE7FF);
                break;
            }
            case CyrLyricFxKeywords.FX_MOON: {
                ensureGradients(w, h);
                float cx = w * 0.82f, cy = h * 0.16f;
                fill.setShader(moonGrad);
                c.drawCircle(cx, cy, 118f * d, fill);
                fill.setShader(null);
                fill.setColor(0x30E8F4FF);
                c.drawCircle(cx, cy, 34f * d, fill);
                fill.setColor(0x14FFFFFF);
                c.drawCircle(cx - 11f * d, cy - 8f * d, 8f * d, fill);
                c.drawCircle(cx + 12f * d, cy + 7f * d, 6f * d, fill);
                c.drawCircle(cx + 2f * d, cy + 16f * d, 4.5f * d, fill);
                stroke.setStrokeWidth(1.4f * d);
                stroke.setColor(0x3FE8F4FF);
                c.drawCircle(cx, cy, 34f * d, stroke);
                break;
            }
            case CyrLyricFxKeywords.FX_LIGHT: {
                float ox = w * 0.5f, oy = -h * 0.10f, bottom = h * 1.12f;
                for (int i = 0; i < 10; i++) {
                    float u = (i - 4.5f) / 4.5f;
                    float ex = ox + u * w * 0.72f;
                    float wid = (14f + 20f * Math.abs(u)) * d;
                    path.reset();
                    path.moveTo(ox, oy);
                    path.lineTo(ex - wid, bottom);
                    path.lineTo(ex + wid, bottom);
                    path.close();
                    float a = 0.045f + 0.035f * (0.5f + 0.5f * (float) Math.sin(t * 1.7f + i * 1.3f));
                    fill.setColor(withAlpha(0xFFFFF2B8, a));
                    c.drawPath(path, fill);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_DREAM: {
                ensureGradients(w, h);
                fill.setShader(dreamGrad);
                c.drawRect(0f, 0f, w, h, fill);
                fill.setShader(null);
                break;
            }
            case CyrLyricFxKeywords.FX_NIGHT: {
                ensureGradients(w, h);
                fill.setShader(nightGrad);
                c.drawRect(0f, 0f, w, h, fill);
                fill.setShader(null);
                break;
            }
            case CyrLyricFxKeywords.FX_THUNDER: {
                fill.setColor(0xFF0A0F2A);
                fill.setAlpha(36);
                c.drawRect(0f, 0f, w, h, fill);
                fill.setAlpha(255);
                if (flash > 0f) {
                    fill.setColor(0xFFD9D4FF);
                    fill.setAlpha((int) (flash * 56f));
                    c.drawRect(0f, 0f, w, h, fill);
                    fill.setAlpha(255);
                }
                if (boltLife > 0f) {
                    float ba = boltLife / 0.16f;
                    if (ba > 1f) ba = 1f;
                    if (ba < 0f) ba = 0f;
                    stroke.setStrokeCap(Paint.Cap.ROUND);
                    stroke.setStrokeJoin(Paint.Join.ROUND);
                    stroke.setColor(withAlpha(0xFF9B7BFF, ba * 0.62f));
                    stroke.setStrokeWidth(9f * d);
                    c.drawPath(boltMain, stroke);
                    c.drawPath(boltBranch, stroke);
                    stroke.setColor(withAlpha(0xFFFFFFFF, ba * 0.96f));
                    stroke.setStrokeWidth(2.6f * d);
                    c.drawPath(boltMain, stroke);
                    c.drawPath(boltBranch, stroke);
                }
                break;
            }
            default:
                break;
        }
        fill.setShader(null);
        stroke.setShader(null);
        fill.setAlpha(255);
    }

    private void drawWave(Canvas c, int w, int h, float t, float baseFrac,
                          float amp, float wavelength, int color) {
        float baseY = h * baseFrac;
        path2.reset();
        path2.moveTo(0f, baseY + (float) Math.sin(t * 1.8f) * amp);
        float step = Math.max(4f * density, wavelength / 18f);
        for (float x = step; x <= w + step; x += step) {
            float y = baseY + (float) Math.sin((x / wavelength) * 6.2832f + t * 1.9f) * amp;
            path2.lineTo(x, y);
        }
        path2.lineTo(w, h);
        path2.lineTo(0f, h);
        path2.close();
        fill.setColor(withAlpha(color, 0.75f));
        fill.setStyle(Paint.Style.FILL);
        c.drawPath(path2, fill);
        stroke.setColor(withAlpha(0xFFFFFFFF, 0.22f));
        stroke.setStrokeWidth(1.4f * density);
        c.drawPath(path2, stroke);
        fill.setStyle(Paint.Style.FILL);
    }

    private void newBolt(int w, int h) {
        boltMain.reset();
        boltBranch.reset();
        float d = density;
        float x = w * r(0.15f, 0.85f);
        float y = -h * 0.05f;
        float endY = h * r(0.54f, 0.78f);
        boltMain.moveTo(x, y);
        int seg = 8;
        float midX = x, midY = y;
        for (int i = 1; i <= seg; i++) {
            float nx = x + r(-0.085f, 0.085f) * w;
            if (nx < w * 0.04f) nx = w * 0.04f;
            if (nx > w * 0.96f) nx = w * 0.96f;
            float ny = y + (endY - y) * (float) i / seg + r(-0.018f, 0.018f) * h;
            boltMain.lineTo(nx, ny);
            x = nx;
            y = ny;
            if (i == seg / 2) {
                midX = nx;
                midY = ny;
            }
        }
        float dir = rnd.nextBoolean() ? 1f : -1f;
        float bx = midX, by = midY;
        boltBranch.moveTo(bx, by);
        for (int j = 0; j < 4; j++) {
            bx += dir * r(0.025f, 0.065f) * w;
            by += h * r(0.025f, 0.05f) + r(-6f, 6f) * d;
            if (bx < w * 0.04f) bx = w * 0.04f;
            if (bx > w * 0.96f) bx = w * 0.96f;
            boltBranch.lineTo(bx, by);
        }
    }

    private void drawParticle(Canvas c, P p, int w, int h, float t) {
        float u = p.maxLife > 0f ? p.life / p.maxLife : 1f;
        if (u < 0f) u = 0f;
        if (u > 1f) u = 1f;
        float fade = (float) Math.sin(Math.PI * u);
        if (fade < 0f) fade = 0f;
        float d = density;
        fill.setStyle(Paint.Style.FILL);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeCap(Paint.Cap.ROUND);
        stroke.setStrokeJoin(Paint.Join.ROUND);

        switch (effect) {
            case CyrLyricFxKeywords.FX_STAR: {
                ensureStarShaders();
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(xferAdd);
                if (p.type == 1) {
                    // 真实镜头散光：柔光球 + 核心 + 横向 anamorphic 拉丝 + 衍射星芒 + 镜头鬼影
                    float env = Math.min(1f, fade * 1.7f) * p.alpha;
                    float pulse = 0.86f + 0.14f * (float) Math.sin(t * 5.2f + p.phase);
                    float R = p.size * (0.92f + 0.16f * pulse);
                    boolean cool = colorIsCool(p.color);
                    drawUnitGlow(c, cool ? starCoolGlow : starWarmGlow,
                            p.x, p.y, R * 1.85f, R * 1.85f, env * 0.56f);
                    drawUnitGlow(c, starCore, p.x, p.y, R * 0.76f, R * 0.76f, env);
                    c.save();
                    c.translate(p.x, p.y);
                    c.rotate((float) Math.toDegrees(p.rot));
                    drawUnitGlow(c, starStreak, 0f, 0f, R * 2.85f, R * 0.20f, env * 0.84f);
                    drawUnitGlow(c, starWhite, 0f, 0f, R * 1.55f, R * 0.085f, env * 0.68f);
                    drawUnitGlow(c, starStreak, 0f, 0f, R * 0.16f, R * 1.05f, env * 0.38f);
                    for (int k = 0; k < 3; k++) {
                        c.save();
                        c.rotate(28f + k * 31f);
                        drawUnitGlow(c, starStreak, 0f, 0f, R * 1.50f, R * 0.09f, env * 0.24f);
                        c.restore();
                    }
                    c.restore();
                    float cx = w * 0.5f, cy = h * 0.5f;
                    float vx = cx - p.x, vy = cy - p.y;
                    // 4.0.73：镜头鬼影改为无描边的柔和光斑，避免出现明显圆圈
                    drawUnitGlow(c, cool ? starCoolGlow : starWarmGlow,
                            cx + vx * 0.50f, cy + vy * 0.50f, R * 0.42f, R * 0.42f, env * 0.26f);
                    drawUnitGlow(c, cool ? starWarmGlow : starCoolGlow,
                            cx + vx * 1.12f, cy + vy * 1.12f, R * 0.46f, R * 0.46f, env * 0.12f);
                } else if (p.type == 0) {
                    // 4.0.73：去掉镜头光圈圆环（右上角圆圈），只留柔和光晕
                    float tw = 0.55f + 0.45f * (float) Math.sin(t * 1.8f + p.phase);
                    float a = p.alpha * (0.16f + 0.52f * tw) * (0.35f + 0.65f * fade);
                    boolean cool = colorIsCool(p.color);
                    drawUnitGlow(c, cool ? starCoolGlow : starWarmGlow,
                            p.x, p.y, p.size * 1.65f, p.size * 1.65f, a * 0.50f);
                } else {
                    // 细小亮尘：柔光点 + 白芯
                    float tw = 0.5f + 0.5f * (float) Math.sin(t * 3.3f + p.phase);
                    float a = (0.35f + 0.65f * tw) * (0.3f + 0.7f * fade) * p.alpha;
                    float sz = p.size * (0.8f + 0.35f * tw);
                    drawUnitGlow(c, starGlowFor(p.color),
                            p.x, p.y, sz * 2.4f, sz * 2.4f, a * 0.55f);
                    drawUnitGlow(c, starWhite, p.x, p.y, sz * 0.55f, sz * 0.55f, a);
                }
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_RAIN: {
                float a = p.alpha * (0.45f + 0.55f * fade);
                float len = p.size;
                stroke.setStrokeWidth(Math.max(1f * d, len * 0.055f));
                stroke.setColor(withAlpha(p.color, a));
                c.drawLine(p.x, p.y, p.x + len * 0.22f, p.y - len, stroke);
                break;
            }
            case CyrLyricFxKeywords.FX_SNOW: {
                float a = 0.88f * (0.35f + 0.65f * fade);
                fill.setColor(withAlpha(p.color, a));
                c.drawCircle(p.x, p.y, p.size, fill);
                if (p.size > 2.6f * d) {
                    stroke.setStrokeWidth(Math.max(0.8f * d, p.size * 0.16f));
                    stroke.setColor(withAlpha(0xFFFFFFFF, a * 0.55f));
                    float arm = p.size * 1.9f;
                    for (int k = 0; k < 3; k++) {
                        double ang = p.rot + k * Math.PI / 3.0;
                        float dx = (float) Math.cos(ang) * arm;
                        float dy = (float) Math.sin(ang) * arm;
                        c.drawLine(p.x - dx, p.y - dy, p.x + dx, p.y + dy, stroke);
                    }
                }
                break;
            }
            case CyrLyricFxKeywords.FX_HEART: {
                ensureSoftShaders();
                float a = 0.88f * (0.25f + 0.75f * fade);
                float sz = p.size * (0.85f + 0.20f * fade);
                // 4.0.73：外圈改为 Additive 径向渐变柔光，不再是手绘实心圆；内部加真实径向高光
                float pulse = 0.82f + 0.18f * (float) Math.sin(t * 4.4f + p.phase);
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, heartGlowPink, p.x, p.y,
                        sz * 2.75f * pulse, sz * 2.65f * pulse, a * 0.62f);
                fill.setXfermode(null);
                drawHeart(c, p.x, p.y, sz, p.rot, withAlpha(p.color, a));
                fill.setXfermode(xferAdd);
                float gl = 0.55f + 0.45f * (float) Math.sin(t * 5.6f + p.phase * 1.7f);
                float gx = p.x - (float) Math.cos(p.rot) * sz * 0.34f
                        + (float) Math.sin(p.rot) * sz * 0.30f;
                float gy = p.y - (float) Math.sin(p.rot) * sz * 0.34f
                        - (float) Math.cos(p.rot) * sz * 0.30f;
                drawUnitGlow(c, heartShine, gx, gy, sz * 0.58f, sz * 0.52f,
                        a * (0.42f + 0.42f * gl));
                drawUnitGlow(c, heartShine, p.x, p.y, sz * 1.05f, sz * 0.95f, a * 0.12f);
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_FIRE: {
                ensureSoftShaders();
                float flick = 0.55f + 0.45f * (float) Math.sin(t * 8f + p.phase);
                float a = (0.45f + 0.55f * fade) * (0.55f + 0.45f * flick);
                // 4.0.73：火焰光晕与焰心改为 Additive 径向渐变（真实热光辉光），不再手绘圆点
                fill.setXfermode(xferAdd);
                if (p.type == 2) {
                    stroke.setStrokeWidth(Math.max(1f * d, p.size * 0.55f));
                    stroke.setColor(withAlpha(p.color, a * 0.85f));
                    c.drawLine(p.x, p.y, p.x - p.vx * 0.05f, p.y - p.vy * 0.05f, stroke);
                    float gs = p.size * (4.6f + 1.2f * flick);
                    drawUnitGlow(c, fireGlow, p.x, p.y, gs, gs, a * 0.56f);
                    float cs = p.size * 2.0f;
                    drawUnitGlow(c, fireCore, p.x, p.y, cs, cs, a * 0.95f);
                } else {
                    float gs = p.size * (4.1f + 1.6f * flick);
                    drawUnitGlow(c, fireGlow, p.x, p.y, gs, gs, a * 0.62f);
                    float cs = p.size * (1.45f + 0.35f * flick);
                    drawUnitGlow(c, fireCore, p.x, p.y, cs, cs, a);
                }
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_FLOWER: {
                float a = 0.86f * (0.20f + 0.80f * fade);
                drawPetal(c, p.x, p.y, p.size, p.rot, withAlpha(p.color, a));
                break;
            }
            case CyrLyricFxKeywords.FX_OCEAN: {
                // 4.0.72：浪尖水花 / 飞沫（气泡已独立到 FX_BUBBLE）
                float a = p.alpha * (0.25f + 0.75f * fade);
                fill.setColor(withAlpha(p.color, a * 0.92f));
                c.drawCircle(p.x, p.y, Math.max(1f * d, p.size), fill);
                float sp = (float) Math.hypot(p.vx, p.vy);
                if (sp > 1f) {
                    float len = Math.max(4f * d, p.size * 2.2f);
                    stroke.setStrokeWidth(Math.max(0.8f * d, p.size * 0.45f));
                    stroke.setColor(withAlpha(0xFFFFFFFF, a * 0.62f));
                    c.drawLine(p.x, p.y, p.x - p.vx / sp * len, p.y - p.vy / sp * len, stroke);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_BUBBLE: {
                float a = p.alpha * (0.18f + 0.82f * fade);
                if (p.type == 1) {
                    fill.setColor(withAlpha(p.color, a * 0.78f));
                    c.drawCircle(p.x, p.y, p.size, fill);
                    fill.setColor(withAlpha(0xFFFFFFFF, a * 0.9f));
                    c.drawCircle(p.x - p.size * 0.25f, p.y - p.size * 0.25f,
                            Math.max(0.6f * d, p.size * 0.28f), fill);
                } else {
                    stroke.setStrokeWidth(Math.max(1f * d, p.size * 0.11f));
                    stroke.setColor(withAlpha(p.color, a));
                    c.drawCircle(p.x, p.y, p.size, stroke);
                    stroke.setStrokeWidth(Math.max(0.7f * d, p.size * 0.055f));
                    stroke.setColor(withAlpha(0xFFFFFFFF, a * 0.38f));
                    c.drawCircle(p.x, p.y, p.size * 0.82f, stroke);
                    fill.setColor(withAlpha(0xFFFFFFFF, a * 0.92f));
                    c.drawCircle(p.x - p.size * 0.36f, p.y - p.size * 0.36f,
                            Math.max(0.8f * d, p.size * 0.17f), fill);
                    fill.setColor(withAlpha(0xFFFFFFFF, a * 0.45f));
                    c.drawCircle(p.x - p.size * 0.16f, p.y - p.size * 0.48f,
                            Math.max(0.5f * d, p.size * 0.07f), fill);
                    stroke.setStrokeWidth(Math.max(0.7f * d, p.size * 0.06f));
                    stroke.setColor(withAlpha(0xFFFFFFFF, a * 0.32f));
                    c.drawArc(p.x - p.size * 0.72f, p.y - p.size * 0.72f,
                            p.x + p.size * 0.72f, p.y + p.size * 0.72f,
                            28f, 62f, false, stroke);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_MOON: {
                float tw = 0.5f + 0.5f * (float) Math.sin(t * 1.6f + p.phase);
                float a = (0.30f + 0.70f * tw) * fade;
                fill.setColor(withAlpha(p.color, a * 0.13f));
                c.drawCircle(p.x, p.y, p.size * 2.1f, fill);
                fill.setColor(withAlpha(p.color, a));
                c.drawCircle(p.x, p.y, p.size, fill);
                if (p.size > 2.3f * d) {
                    drawSparkle(c, p.x, p.y, p.size * 2.1f, p.phase, withAlpha(p.color, a * 0.85f));
                }
                break;
            }
            case CyrLyricFxKeywords.FX_LIGHT: {
                float tw = 0.5f + 0.5f * (float) Math.sin(t * 2.0f + p.phase);
                float a = (0.35f + 0.65f * tw) * fade;
                fill.setColor(withAlpha(p.color, a * 0.15f));
                c.drawCircle(p.x, p.y, p.size * 2.3f, fill);
                fill.setColor(withAlpha(p.color, a));
                c.drawCircle(p.x, p.y, p.size, fill);
                if (p.size > 3.0f * d) {
                    drawSparkle(c, p.x, p.y, p.size * 2.2f, p.phase, withAlpha(p.color, a * 0.82f));
                }
                break;
            }
            case CyrLyricFxKeywords.FX_NIGHT: {
                if (p.type == 1) {
                    float a = 0.9f * fade;
                    fill.setColor(withAlpha(p.color, a * 0.05f));
                    c.drawCircle(p.x, p.y, p.size, fill);
                    fill.setColor(withAlpha(p.color, a * 0.08f));
                    c.drawCircle(p.x, p.y, p.size * 0.62f, fill);
                    fill.setColor(withAlpha(p.color, a * 0.13f));
                    c.drawCircle(p.x, p.y, p.size * 0.30f, fill);
                } else {
                    float tw = 0.5f + 0.5f * (float) Math.sin(t * 2.8f + p.phase);
                    float a = (0.22f + 0.78f * tw) * fade;
                    fill.setColor(withAlpha(p.color, a));
                    c.drawCircle(p.x, p.y, p.size, fill);
                    if (p.size > 1.8f * d) {
                        drawSparkle(c, p.x, p.y, p.size * 2.6f, p.phase, withAlpha(p.color, a * 0.9f));
                    }
                }
                break;
            }
            case CyrLyricFxKeywords.FX_WIND: {
                float a = p.alpha * (0.15f + 0.85f * fade);
                stroke.setStrokeWidth(Math.max(1.2f * d, p.size * 0.013f));
                stroke.setColor(withAlpha(p.color, a));
                float tail = p.x - p.size;
                float ctrlX = p.x - p.size * 0.5f;
                float ctrlY = p.y + (float) Math.sin(p.phase + 1.2f) * p.size * 0.10f;
                path2.reset();
                path2.moveTo(tail, p.y);
                path2.quadTo(ctrlX, ctrlY, p.x, p.y);
                c.drawPath(path2, stroke);
                stroke.setColor(withAlpha(0xFFFFFFFF, a * 0.25f));
                stroke.setStrokeWidth(Math.max(1f * d, p.size * 0.008f));
                path2.reset();
                path2.moveTo(tail + p.size * 0.25f, p.y + 4f * d);
                path2.quadTo(ctrlX, ctrlY + 4f * d, p.x - p.size * 0.2f, p.y + 3f * d);
                c.drawPath(path2, stroke);
                break;
            }
            case CyrLyricFxKeywords.FX_THUNDER: {
                float a = fade * 0.85f;
                fill.setColor(withAlpha(p.color, a * 0.20f));
                c.drawCircle(p.x, p.y, p.size * 2.4f, fill);
                fill.setColor(withAlpha(p.color, a));
                c.drawCircle(p.x, p.y, p.size, fill);
                break;
            }
            case CyrLyricFxKeywords.FX_DREAM: {
                if (p.type == 1) {
                    float a = 0.9f * (0.25f + 0.75f * fade);
                    fill.setColor(withAlpha(p.color, a * 0.055f));
                    c.drawCircle(p.x, p.y, p.size, fill);
                    fill.setColor(withAlpha(p.color, a * 0.080f));
                    c.drawCircle(p.x, p.y, p.size * 0.62f, fill);
                    fill.setColor(withAlpha(p.color, a * 0.120f));
                    c.drawCircle(p.x, p.y, p.size * 0.30f, fill);
                } else {
                    float tw = 0.5f + 0.5f * (float) Math.sin(t * 2.6f + p.phase);
                    float a = (0.25f + 0.75f * tw) * fade;
                    fill.setColor(withAlpha(p.color, a * 0.16f));
                    c.drawCircle(p.x, p.y, p.size * 2.2f, fill);
                    drawSparkle(c, p.x, p.y, p.size * 2.4f, p.rot + t * 0.2f,
                            withAlpha(p.color, a));
                    fill.setColor(withAlpha(0xFFFFFFFF, a));
                    c.drawCircle(p.x, p.y, Math.max(0.8f * d, p.size * 0.35f), fill);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_FIREWORK: {
                if (p.type == 1) {
                    float a = 0.92f;
                    stroke.setStrokeWidth(p.size);
                    stroke.setColor(withAlpha(p.color, a * 0.75f));
                    c.drawLine(p.x, p.y, p.x - p.vx * 0.03f, p.y - p.vy * 0.045f, stroke);
                    fill.setColor(withAlpha(0xFFFFF3D0, a * 0.22f));
                    c.drawCircle(p.x, p.y, p.size * 3.2f, fill);
                    fill.setColor(withAlpha(0xFFFFF3D0, a));
                    c.drawCircle(p.x, p.y, p.size, fill);
                } else {
                    float a = Math.min(1f, (1f - u) * 1.35f);
                    stroke.setStrokeWidth(p.size);
                    stroke.setColor(withAlpha(p.color, a * 0.85f));
                    c.drawLine(p.x - p.vx * 0.045f, p.y - p.vy * 0.045f, p.x, p.y, stroke);
                    fill.setColor(withAlpha(p.color, a * 0.22f));
                    c.drawCircle(p.x, p.y, p.size * 2.6f, fill);
                    fill.setColor(withAlpha(0xFFFFFFFF, a * 0.85f));
                    c.drawCircle(p.x, p.y, p.size * 0.75f, fill);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_CONFETTI: {
                float a = 0.90f * (0.20f + 0.80f * fade);
                float flip = 0.35f + 0.65f * Math.abs((float) Math.cos(t * 3.2f + p.phase));
                c.save();
                c.translate(p.x, p.y);
                c.rotate((float) Math.toDegrees(p.rot));
                c.scale(1f, flip);
                fill.setColor(withAlpha(p.color, a));
                c.drawRect(-p.size * 0.55f, -p.size * 0.32f, p.size * 0.55f, p.size * 0.32f, fill);
                c.restore();
                break;
            }
            case CyrLyricFxKeywords.FX_LEAF: {
                float a = 0.86f * (0.20f + 0.80f * fade);
                drawLeaf(c, p.x, p.y, p.size, p.rot, withAlpha(p.color, a));
                break;
            }
            default:
                break;
        }
    }

    // ------------------------------------------------------------ 4.0.72 真实散光着色

    private static boolean colorIsCool(int argb) {
        int r = (argb >> 16) & 0xFF;
        int b = argb & 0xFF;
        return b > r + 8;
    }

    private Shader starGlowFor(int argb) {
        return colorIsCool(argb) ? starCoolGlow : starWarmGlow;
    }

    /** 4.0.73：爱心柔光/高光与火焰热辉光（径向渐变，Additive 混合）。 */
    private void ensureSoftShaders() {
        if (softShadersReady) return;
        softShadersReady = true;
        heartGlowPink = new RadialGradient(0f, 0f, 1f,
                new int[]{0x99FF9EC4, 0x66FF4D7A, 0x24FF2D55, 0x00FF2D55},
                new float[]{0f, 0.28f, 0.68f, 1f}, Shader.TileMode.CLAMP);
        heartShine = new RadialGradient(0f, 0f, 1f,
                new int[]{0xF2FFFFFF, 0xA8FFE0EE, 0x3CFFB8D6, 0x00FFB8D6},
                new float[]{0f, 0.22f, 0.58f, 1f}, Shader.TileMode.CLAMP);
        fireGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0x99FFF2B0, 0x66FFB02E, 0x2EFF6B1A, 0x00FF3D00},
                new float[]{0f, 0.26f, 0.64f, 1f}, Shader.TileMode.CLAMP);
        fireCore = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFFFFF, 0xF2FFF4C2, 0xA8FFC247, 0x38FF7A1A, 0x00FF3D00},
                new float[]{0f, 0.24f, 0.52f, 0.78f, 1f}, Shader.TileMode.CLAMP);
    }

    private void ensureStarShaders() {
        if (starShadersReady) return;
        starShadersReady = true;
        starCore = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFFFFF, 0xE8FFF4D0, 0x55FFD98A, 0x00FFD98A},
                new float[]{0f, 0.18f, 0.55f, 1f}, Shader.TileMode.CLAMP);
        starWhite = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFFFFF, 0xB8FFFFFF, 0x33FFFFFF, 0x00FFFFFF},
                new float[]{0f, 0.22f, 0.60f, 1f}, Shader.TileMode.CLAMP);
        starStreak = new RadialGradient(0f, 0f, 1f,
                new int[]{0xE0FFFFFF, 0x88FFF0C8, 0x22BFE7FF, 0x00FFFFFF},
                new float[]{0f, 0.16f, 0.52f, 1f}, Shader.TileMode.CLAMP);
        starWarmGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0x88FFF0C8, 0x44FFD27A, 0x14FFB46A, 0x00FFB46A},
                new float[]{0f, 0.35f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        starCoolGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0x77DFF3FF, 0x33BFE7FF, 0x12A78BFA, 0x00A78BFA},
                new float[]{0f, 0.35f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        starRingWarm = new RadialGradient(0f, 0f, 1f,
                new int[]{0x00FFE7C0, 0x10FFE7C0, 0x66FFD9A0, 0x18FFE7C0, 0x00FFE7C0},
                new float[]{0f, 0.62f, 0.83f, 0.94f, 1f}, Shader.TileMode.CLAMP);
        starRingCool = new RadialGradient(0f, 0f, 1f,
                new int[]{0x00DFF3FF, 0x10DFF3FF, 0x66BFE7FF, 0x18DFF3FF, 0x00DFF3FF},
                new float[]{0f, 0.62f, 0.83f, 0.94f, 1f}, Shader.TileMode.CLAMP);
    }

    /** 用单位径向渐变着色器绘制椭圆柔光（Additive 混合），rx / ry 为半径。 */
    private void drawUnitGlow(Canvas c, Shader shader, float x, float y,
                              float rx, float ry, float alpha) {
        if (shader == null || alpha <= 0.003f || rx <= 0.01f || ry <= 0.01f) return;
        c.save();
        c.translate(x, y);
        c.scale(rx, ry);
        fill.setShader(shader);
        fill.setColor(0xFFFFFFFF);
        fill.setAlpha((int) (Math.min(1f, alpha) * 255f + 0.5f));
        c.drawCircle(0f, 0f, 1f, fill);
        c.restore();
        fill.setShader(null);
        fill.setAlpha(255);
    }

    private void drawSparkle(Canvas c, float x, float y, float r, float rotRad, int argb) {
        if (r <= 0f) return;
        c.save();
        c.translate(x, y);
        c.rotate((float) Math.toDegrees(rotRad));
        c.scale(r, r);
        path.reset();
        path.moveTo(0f, -1f);
        path.quadTo(0.14f, -0.14f, 1f, 0f);
        path.quadTo(0.14f, 0.14f, 0f, 1f);
        path.quadTo(-0.14f, 0.14f, -1f, 0f);
        path.quadTo(-0.14f, -0.14f, 0f, -1f);
        path.close();
        fill.setStyle(Paint.Style.FILL);
        fill.setColor(argb);
        c.drawPath(path, fill);
        c.restore();
    }

    private void drawHeart(Canvas c, float x, float y, float size, float rotRad, int argb) {
        c.save();
        c.translate(x, y);
        c.rotate((float) Math.toDegrees(rotRad));
        c.scale(size, size);
        path.reset();
        path.moveTo(0f, 0.72f);
        path.cubicTo(-1.05f, 0.02f, -0.72f, -0.95f, 0f, -0.42f);
        path.cubicTo(0.72f, -0.95f, 1.05f, 0.02f, 0f, 0.72f);
        path.close();
        fill.setStyle(Paint.Style.FILL);
        fill.setColor(argb);
        c.drawPath(path, fill);
        c.restore();
    }

    private void drawPetal(Canvas c, float x, float y, float size, float rotRad, int argb) {
        c.save();
        c.translate(x, y);
        c.rotate((float) Math.toDegrees(rotRad));
        c.scale(size, size);
        path.reset();
        path.moveTo(0f, -1f);
        path.cubicTo(0.80f, -0.55f, 0.88f, 0.42f, 0f, 1f);
        path.cubicTo(-0.88f, 0.42f, -0.80f, -0.55f, 0f, -1f);
        path.close();
        fill.setStyle(Paint.Style.FILL);
        fill.setColor(argb);
        c.drawPath(path, fill);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeWidth(0.06f);
        stroke.setColor(withAlpha(0xFFFFFFFF, 0.32f));
        path.reset();
        path.moveTo(0f, -0.78f);
        path.lineTo(0f, 0.78f);
        c.drawPath(path, stroke);
        c.restore();
    }

    private void drawLeaf(Canvas c, float x, float y, float size, float rotRad, int argb) {
        c.save();
        c.translate(x, y);
        c.rotate((float) Math.toDegrees(rotRad));
        c.scale(size, size);
        path.reset();
        path.moveTo(0f, -1f);
        path.cubicTo(0.85f, -0.58f, 0.88f, 0.58f, 0f, 1f);
        path.cubicTo(-0.88f, 0.58f, -0.85f, -0.58f, 0f, -1f);
        path.close();
        fill.setStyle(Paint.Style.FILL);
        fill.setColor(argb);
        c.drawPath(path, fill);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeWidth(0.06f);
        stroke.setColor(withAlpha(0x33000000, 0.55f));
        path.reset();
        path.moveTo(0f, -0.82f);
        path.lineTo(0f, 0.82f);
        path.moveTo(0f, -0.15f);
        path.lineTo(0.48f, -0.45f);
        path.moveTo(0f, 0.15f);
        path.lineTo(-0.48f, 0.45f);
        c.drawPath(path, stroke);
        c.restore();
    }
}