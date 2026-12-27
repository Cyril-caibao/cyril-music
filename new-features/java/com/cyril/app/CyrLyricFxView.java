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
import android.graphics.SweepGradient;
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
 *     海浪 / 气泡 / 月光 / 光芒 / 夜空 / 风 / 雷电 / 梦幻 / 烟花 / 彩纸 / 落叶 / 彩虹 / 极光 / 萤火 /
 *     流星 / 蝴蝶 / 云朵 / 音符 / 霓虹）。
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
            0xFFFFF6D8, 0xFFFFE08A, 0xFFFFB36B, 0xFFFF8E7C, 0xFFFF9AD8,
            0xFFC7A0FF, 0xFF8FC7FF, 0xFF7FE6FF, 0xFF9CFFD2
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
    private static final int[] BUTTERFLY_COLORS = {
            0xFF6EC6FF, 0xFFFF8ADF, 0xFFFFD166, 0xFFB388FF, 0xFF7CFFCB, 0xFFFF9E80, 0xFF9BE7FF
    };
    private static final int[] MUSIC_COLORS = {
            0xFFFF6EC7, 0xFFFF9E5A, 0xFFFFE066, 0xFF5CE08A, 0xFF4DD8FF, 0xFF6B8CFF, 0xFFB47CFF
    };
    private static final int[] NEON_COLORS = {
            0xFFFF2BD6, 0xFF00F0FF, 0xFF9D4DFF, 0xFF39FF14, 0xFFFF6B00, 0xFF2B6BFF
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
    // 4.0.74：自然光效（彩虹 SweepGradient 拱弧 / 极光渐变光幕 / 萤火虫真实光点）
    private Shader rainbowSweep, auroraRibbon, auroraRibbon2, auroraHorizon;
    private Shader[] spectralGlow, auroraDust;
    private Shader fireflyGreen, fireflyWarm, fireflyCore;
    private int rainbowGradW, rainbowGradH;
    private float rainbowCx, rainbowCy, rainbowR;
    // 4.0.75：真实月光（球面月盘/月海/月光束/薄云）与彩色体积光芒（色散光束/镜头眩光）
    private Shader moonSkyGrad, moonHaloWide, moonHaloTight, moonDisc, moonMare, moonCloud, moonBeam;
    private Shader moonDust, moonDustBright;
    private Shader lightSunWarm, lightSunWhite, lightSunCyan, lightSunRose, lightSunViolet, lightBeamCore;
    private Shader[] lightBeams, lightDust;
    private Shader lightRingCyan, lightRingRose, lightRingWarm;
    // 4.0.87：云朵 / 音符 / 霓虹
    private Shader cloudPuff, cloudSkyGrad, neonGrad;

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
        if (fx == CyrLyricFxKeywords.FX_METEOR) {
            for (int i = 0; i < 3; i++) spawnMeteor(w, h);
            shootTimer = 0.30f;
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
            case CyrLyricFxKeywords.FX_MOON: return 44;
            case CyrLyricFxKeywords.FX_LIGHT: return 46;
            case CyrLyricFxKeywords.FX_NIGHT: return 86;
            case CyrLyricFxKeywords.FX_WIND: return 28;
            case CyrLyricFxKeywords.FX_THUNDER: return 12;
            case CyrLyricFxKeywords.FX_DREAM: return 46;
            case CyrLyricFxKeywords.FX_FIREWORK: return 1;
            case CyrLyricFxKeywords.FX_CONFETTI: return 68;
            case CyrLyricFxKeywords.FX_LEAF: return 38;
            case CyrLyricFxKeywords.FX_RAINBOW: return 36;
            case CyrLyricFxKeywords.FX_AURORA: return 42;
            case CyrLyricFxKeywords.FX_FIREFLY: return 40;
            case CyrLyricFxKeywords.FX_METEOR: return 42;
            case CyrLyricFxKeywords.FX_BUTTERFLY: return 16;
            case CyrLyricFxKeywords.FX_CLOUD: return 14;
            case CyrLyricFxKeywords.FX_MUSIC: return 22;
            case CyrLyricFxKeywords.FX_NEON: return 26;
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
                // 4.0.75：月尘 / 银色微光，柔和闪烁而非硬边圆点
                p.type = rnd.nextFloat() < 0.30f ? 1 : 0;
                p.x = r(0, W);
                p.y = scatter ? r(0, H) : r(0, H * 0.25f);
                p.vx = r(-7, 7) * d; p.vy = r(5, 22) * d;
                p.sway = r(8, 22) * d; p.swayFreq = r(0.5f, 1.3f); p.phase = r(0, 6.28f);
                p.size = (p.type == 1 ? r(1.5f, 3.0f) : r(1.0f, 3.2f)) * d;
                p.color = pick(MOON_COLORS);
                p.alpha = r(0.55f, 1.0f);
                p.maxLife = scatter ? r(2.5f, 7.0f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.45f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_LIGHT: {
                // 4.0.75：棱镜色散光尘（暖金/蜜桃/玫瑰/紫/蓝/青/薄荷）
                p.type = rnd.nextInt(LIGHT_COLORS.length);
                p.x = r(0, W);
                p.y = scatter ? r(H * 0.05f, H * 0.92f) : r(0, H * 0.88f);
                p.vx = r(-15, 15) * d; p.vy = -r(8, 38) * d;
                p.sway = r(10, 32) * d; p.swayFreq = r(0.6f, 1.7f); p.phase = r(0, 6.28f);
                p.size = r(1.2f, 4.2f) * d;
                p.color = pick(LIGHT_COLORS);
                p.alpha = r(0.55f, 1.0f);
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
            case CyrLyricFxKeywords.FX_RAINBOW: {
                // 彩虹：细碎七色光尘 / 露珠反光，柔和上升闪烁
                p.type = rnd.nextInt(7);
                p.x = r(0, W);
                p.y = scatter ? r(0.10f * H, H * 0.96f) : r(0.25f * H, H);
                p.vx = r(-12, 12) * d; p.vy = -r(10, 42) * d;
                p.sway = r(14, 36) * d; p.swayFreq = r(0.6f, 1.8f); p.phase = r(0, 6.28f);
                p.size = r(2.2f, 6.8f) * d;
                p.alpha = r(0.55f, 1.0f);
                p.maxLife = scatter ? r(2.6f, 6.5f) : 6.5f;
                p.life = scatter ? r(0, p.maxLife * 0.6f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_AURORA: {
                // 极光：从光幕飘落的冷色星尘，缓慢下沉
                p.type = rnd.nextInt(4);
                p.x = r(0, W);
                p.y = scatter ? r(-0.02f * H, H * 0.72f) : r(0, H * 0.35f);
                p.vx = r(-22, 14) * d; p.vy = r(18, 56) * d;
                p.sway = r(18, 48) * d; p.swayFreq = r(0.5f, 1.5f); p.phase = r(0, 6.28f);
                p.size = r(1.5f, 4.6f) * d;
                p.alpha = r(0.55f, 1.0f);
                p.maxLife = scatter ? r(3.0f, 7.5f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.55f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_FIREFLY: {
                // 萤火：暖黄绿真实光点，缓慢游走、呼吸闪烁
                p.type = rnd.nextFloat() < 0.38f ? 1 : 0;
                p.x = r(0, W);
                p.y = scatter ? r(0.18f * H, H * 0.97f) : r(0.45f * H, H);
                p.vx = r(-14, 14) * d; p.vy = r(-16, 6) * d;
                p.sway = r(18, 50) * d; p.swayFreq = r(0.5f, 1.5f); p.phase = r(0, 6.28f);
                p.size = r(3.2f, 8.2f) * d;
                p.alpha = r(0.62f, 1.0f);
                p.maxLife = scatter ? r(3.2f, 7.2f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.6f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_METEOR: {
                if (scatter) {
                    // 背景夜空星点
                    p.type = 0;
                    p.x = r(0, W); p.y = r(0, H * 0.86f);
                    p.vx = r(-4, 4) * d; p.vy = r(-7, 3) * d;
                    p.size = r(1.2f, 3.4f) * d;
                    p.phase = r(0, 6.28f);
                    p.color = pick(STAR_COLORS);
                    p.alpha = r(0.42f, 0.95f);
                    p.maxLife = r(2.0f, 5.0f);
                    p.life = r(0, p.maxLife * 0.7f);
                } else {
                    // 流星尾迹余尘
                    p.type = 2;
                    p.x = r(0.18f * W, 1.05f * W);
                    p.y = r(-0.02f * H, 0.62f * H);
                    p.vx = r(-30, -8) * d; p.vy = r(18, 48) * d;
                    p.sway = r(4, 12) * d; p.swayFreq = r(1.5f, 3.5f); p.phase = r(0, 6.28f);
                    p.size = r(1.1f, 3.0f) * d;
                    p.color = pick(STAR_COLORS);
                    p.alpha = r(0.45f, 0.95f);
                    p.maxLife = r(1.1f, 2.6f);
                    p.life = 0f;
                }
                break;
            }
            case CyrLyricFxKeywords.FX_BUTTERFLY: {
                // 蝴蝶：从下往上翩飞，翅膀扇动由 life 相位驱动
                p.type = rnd.nextInt(BUTTERFLY_COLORS.length);
                p.x = r(0.02f * W, 0.98f * W);
                p.y = scatter ? r(0.24f * H, 0.98f * H) : H + 22f * d;
                p.vx = r(-42, 42) * d;
                p.vy = -r(42, 98) * d;
                p.sway = r(34, 78) * d; p.swayFreq = r(1.2f, 2.6f); p.phase = r(0, 6.28f);
                p.grav = r(-10, -2) * d;
                p.size = r(8.5f, 18f) * d;
                p.rot = r(-0.28f, 0.28f); p.vr = r(-0.45f, 0.45f);
                p.color = pick(BUTTERFLY_COLORS);
                p.alpha = r(0.78f, 1.0f);
                p.maxLife = scatter ? r(4.0f, 8.5f) : 9.0f;
                p.life = scatter ? r(0, p.maxLife * 0.45f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_CLOUD: {
                if (rnd.nextFloat() < 0.82f) {
                    // 柔云团：大尺寸、慢速横移
                    p.type = 0;
                    p.x = scatter ? r(-0.08f * W, 1.05f * W) : -r(110, 190) * d;
                    p.y = r(0.05f * H, 0.74f * H);
                    p.vx = r(20, 46) * d; p.vy = r(-4, 4) * d;
                    p.size = r(52, 112) * d;
                    p.phase = r(0, 6.28f);
                    p.alpha = r(0.55f, 0.95f);
                    p.maxLife = scatter ? r(4.5f, 9.5f) : 10f;
                    p.life = scatter ? r(0, p.maxLife * 0.5f) : 0f;
                } else {
                    // 云隙微光尘
                    p.type = 1;
                    p.x = r(0, W); p.y = r(0.05f * H, 0.80f * H);
                    p.vx = r(-8, 8) * d; p.vy = r(-10, 6) * d;
                    p.size = r(1.4f, 3.6f) * d;
                    p.phase = r(0, 6.28f);
                    p.color = 0xFFEAF4FF;
                    p.alpha = r(0.45f, 0.9f);
                    p.maxLife = r(2.0f, 4.6f);
                    p.life = scatter ? r(0, p.maxLife * 0.6f) : 0f;
                }
                break;
            }
            case CyrLyricFxKeywords.FX_MUSIC: {
                // 音符：0=八分音符 1=双联音符 2=四分音符；颜色索引存在 extra
                p.type = rnd.nextInt(3);
                int ci = rnd.nextInt(MUSIC_COLORS.length);
                p.extra = ci;
                p.color = MUSIC_COLORS[ci];
                p.x = r(0.03f * W, 0.97f * W);
                p.y = scatter ? r(0.12f * H, 0.96f * H) : H + 26f * d;
                p.vx = r(-20, 20) * d; p.vy = -r(32, 74) * d;
                p.sway = r(18, 46) * d; p.swayFreq = r(0.6f, 1.5f); p.phase = r(0, 6.28f);
                p.size = r(9.5f, 20f) * d;
                p.rot = r(-0.30f, 0.30f); p.vr = r(-0.38f, 0.38f);
                p.alpha = r(0.72f, 1.0f);
                p.maxLife = scatter ? r(4.2f, 8.5f) : 9.5f;
                p.life = scatter ? r(0, p.maxLife * 0.5f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_NEON: {
                // 霓虹：0=光环 1=光条 2=霓虹三角；颜色索引存在 extra
                p.type = rnd.nextInt(3);
                int ci = rnd.nextInt(NEON_COLORS.length);
                p.extra = ci;
                p.color = NEON_COLORS[ci];
                p.x = r(0.02f * W, 0.98f * W);
                p.y = scatter ? r(0.10f * H, 0.96f * H) : H + 30f * d;
                p.vx = r(-26, 26) * d; p.vy = -r(12, 40) * d;
                p.sway = r(12, 30) * d; p.swayFreq = r(0.8f, 2.1f); p.phase = r(0, 6.28f);
                p.size = r(15f, 44f) * d;
                p.rot = r(0, 6.28f); p.vr = r(-0.45f, 0.45f);
                p.alpha = r(0.72f, 1.0f);
                p.maxLife = scatter ? r(2.6f, 5.8f) : 6.5f;
                p.life = scatter ? r(0, p.maxLife * 0.55f) : 0f;
                break;
            }
            default:
                p.on = false;
                break;
        }
    }

    /** 4.0.87：流星本体（发光头部 + 渐细尾迹，由 drawParticle 程序化绘制）。 */
    private void spawnMeteor(int w, int h) {
        P p = nextParticle();
        boolean rtl = rnd.nextFloat() < 0.74f;
        float spd = r(640, 1020) * density;
        float ang = r(0.46f, 0.66f);
        p.type = 1;
        p.vx = (rtl ? -1f : 1f) * (float) Math.cos(ang) * spd;
        p.vy = (float) Math.sin(ang) * spd;
        p.x = rtl ? r(0.34f * w, 1.14f * w) : r(-0.14f * w, 0.66f * w);
        p.y = r(-0.20f * h, 0.36f * h);
        p.size = r(3.6f, 6.6f) * density;
        p.extra = r(180f, 330f) * density;
        p.color = rnd.nextFloat() < 0.36f ? 0xFFBFE8FF
                : (rnd.nextFloat() < 0.5f ? 0xFFFFF3D0 : 0xFFFFE0A8);
        p.alpha = r(0.86f, 1.0f);
        p.phase = r(0, 6.28f);
        p.maxLife = r(0.85f, 1.38f);
        p.life = 0f;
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
            case CyrLyricFxKeywords.FX_RAINBOW:
                emit(11f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_AURORA:
                emit(13f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_FIREFLY:
                emit(7f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_METEOR:
                emit(7f, dt, w, h);
                shootTimer -= dt;
                if (shootTimer <= 0f) {
                    spawnMeteor(w, h);
                    shootTimer = 0.32f + rnd.nextFloat() * 0.30f;
                }
                break;
            case CyrLyricFxKeywords.FX_BUTTERFLY:
                emit(5.5f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_CLOUD:
                emit(1.2f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_MUSIC:
                emit(6f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_NEON:
                emit(8.5f, dt, w, h);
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
        // 4.0.87：云朵天空 / 霓虹夜色
        cloudSkyGrad = new LinearGradient(0f, 0f, 0f, h,
                new int[]{0x3D0B2450, 0x1C103A70, 0x00000000},
                new float[]{0f, 0.52f, 1f}, Shader.TileMode.CLAMP);
        neonGrad = new LinearGradient(0f, 0f, w, h,
                new int[]{0x45120528, 0x162B0A52, 0x2E001520},
                new float[]{0f, 0.48f, 1f}, Shader.TileMode.CLAMP);
        // 4.0.75：月光夜景渐变（右上深蓝夜空 → 左下透明）
        moonSkyGrad = new LinearGradient(w, 0f, w * 0.25f, h,
                new int[]{0x4A0A1330, 0x260A1330, 0x00000000},
                new float[]{0f, 0.50f, 1f}, Shader.TileMode.CLAMP);
        // 4.0.74：极光光幕渐变的纵向色带（在本地 0..1 坐标系，绘制时由 Canvas 缩放/平移）
        auroraRibbon = new LinearGradient(0f, 0f, 0f, 1f,
                new int[]{0x0019FF9E, 0xB048F5A0, 0x994DD0E1, 0x669B6BFF, 0x22A855F7, 0x00FFFFFF},
                new float[]{0f, 0.14f, 0.40f, 0.64f, 0.86f, 1f}, Shader.TileMode.CLAMP);
        auroraRibbon2 = new LinearGradient(0f, 0f, 0f, 1f,
                new int[]{0x0014FFD0, 0x8A5CE1FF, 0x887CFFB2, 0x668A7CFF, 0x22D16BFF, 0x0019FF9E},
                new float[]{0f, 0.14f, 0.38f, 0.62f, 0.86f, 1f}, Shader.TileMode.CLAMP);
        auroraHorizon = new LinearGradient(0f, h * 0.52f, 0f, h,
                new int[]{0x0019FF9E, 0x2246F0C8, 0x1A7C6BFF, 0x00000000},
                new float[]{0f, 0.48f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        if (rainbowGradW != w || rainbowGradH != h) {
            rainbowGradW = w;
            rainbowGradH = h;
            rainbowCx = w * 0.5f;
            rainbowCy = h * 0.74f;
            rainbowR = Math.min(w * 0.46f, h * 0.33f);
            // 角度 0° 在 3 点钟方向、顺时针；拱弧 198°..342° 对应色带位置 0.55..0.95
            int[] rc = new int[]{
                    0x00FF4D6D, 0x00FF4D6D, 0xE0FF5A5A, 0xE8FF9A3C, 0xF0FFE45C,
                    0xD84CE07A, 0xD04DD8FF, 0xD45B8CFF, 0xD49B6BFF, 0xC0E07CFF,
                    0x00E07CFF, 0x00E07CFF
            };
            float[] rp = new float[]{
                    0.50f, 0.545f, 0.562f, 0.605f, 0.648f,
                    0.691f, 0.734f, 0.777f, 0.820f, 0.855f,
                    0.878f, 1f
            };
            rainbowSweep = new SweepGradient(rainbowCx, rainbowCy, rc, rp);
        }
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
                ensureSoftShaders();
                float cx = w * 0.80f, cy = h * 0.17f;
                float R = 46f * d;
                // 夜空冷色调（深蓝紫渐变，正常混合轻压背景，像被月光照亮的夜）
                fill.setXfermode(null);
                fill.setShader(moonSkyGrad);
                fill.setAlpha(255);
                c.drawRect(0f, 0f, w, h, fill);
                fill.setShader(null);
                // 从月亮向左下方洒落的柔和月光束（径向渐变，Additive，无硬边）
                fill.setXfermode(xferAdd);
                float p1 = 0.82f + 0.18f * (float) Math.sin(t * 0.9f);
                float p2 = 0.78f + 0.22f * (float) Math.sin(t * 0.7f + 1.4f);
                c.save();
                c.rotate(142f, cx, cy);
                drawUnitGlow(c, moonBeam, cx + R * 5.4f, cy - R * 0.5f, R * 6.4f, R * 2.1f, 0.20f * p1);
                drawUnitGlow(c, moonBeam, cx + R * 5.0f, cy + R * 0.75f, R * 5.6f, R * 1.45f, 0.16f * p2);
                drawUnitGlow(c, moonBeam, cx + R * 4.2f, cy + R * 1.65f, R * 4.4f, R * 1.05f, 0.12f * p1);
                c.restore();
                // 月亮外圈大气光晕：广域冷蓝光 + 近月银白光
                drawUnitGlow(c, moonHaloWide, cx, cy, R * 5.6f, R * 5.6f, 0.50f + 0.05f * p1);
                drawUnitGlow(c, moonHaloTight, cx, cy, R * 2.55f, R * 2.55f, 0.60f + 0.06f * p2);
                fill.setXfermode(null);
                // 球面月盘：高光在左上，右下有明暗交界与暗缘
                c.save();
                c.translate(cx, cy);
                c.scale(R, R);
                path.reset();
                path.addCircle(0f, 0f, 1f, Path.Direction.CW);
                c.clipPath(path);
                fill.setShader(moonDisc);
                fill.setAlpha(252);
                c.drawCircle(0f, 0f, 1f, fill);
                fill.setShader(null);
                // 月海/月陆暗斑（软边径向渐变，不画硬边圆）
                drawMoonMare(c, moonMare, -0.23f, -0.27f, 0.34f, 0.25f, -18f, 0.82f);
                drawMoonMare(c, moonMare, 0.25f, -0.10f, 0.28f, 0.23f, 22f, 0.70f);
                drawMoonMare(c, moonMare, 0.03f, 0.30f, 0.27f, 0.19f, -8f, 0.62f);
                drawMoonMare(c, moonMare, -0.36f, 0.28f, 0.17f, 0.13f, 32f, 0.50f);
                drawMoonMare(c, moonMare, 0.38f, 0.30f, 0.13f, 0.10f, -25f, 0.42f);
                c.restore();
                fill.setAlpha(255);
                // 薄云掠过月面：横向柔边亮云（正常混合，半透明）
                fill.setXfermode(null);
                float drift = (float) Math.sin(t * 0.33f) * R * 1.5f;
                drawUnitGlow(c, moonCloud, cx - R * 0.55f + drift, cy + R * 0.14f, R * 5.6f, R * 0.76f, 0.40f);
                drawUnitGlow(c, moonCloud, cx + R * 1.05f - drift * 0.7f, cy + R * 0.55f, R * 4.4f, R * 0.52f, 0.26f);
                fill.setShader(null);
                fill.setAlpha(255);
                break;
            }
            case CyrLyricFxKeywords.FX_LIGHT: {
                ensureGradients(w, h);
                ensureSoftShaders();
                float ox = w * 0.5f, oy = h * 0.035f;
                float len = h * 1.22f;
                fill.setXfermode(xferAdd);
                // 大气中的暖金/冷青薄雾：给整个画面一层真实散射的光感
                drawUnitGlow(c, lightSunWarm, ox, oy + h * 0.05f, w * 0.90f, h * 0.42f, 0.34f);
                drawUnitGlow(c, lightSunCyan, ox - w * 0.14f, oy + h * 0.08f, w * 0.62f, h * 0.30f, 0.22f);
                drawUnitGlow(c, lightSunRose, ox + w * 0.14f, oy + h * 0.08f, w * 0.62f, h * 0.30f, 0.20f);
                // 18 道棱镜色散体积光束：从顶部光源向下呈扇形展开（径向渐变，无硬边）
                int n = 18;
                for (int i = 0; i < n; i++) {
                    float u = i / (float) (n - 1) * 2f - 1f;
                    float ang = 90f + u * 68f + 1.35f * (float) Math.sin(t * 0.7f + i * 1.63f);
                    float rad = (float) Math.toRadians(ang);
                    float L = len * (0.96f + 0.07f * (float) Math.sin(i * 2.3f));
                    float wd = (9f + 21f * Math.abs(u)) * d;
                    int ci = Math.max(0, Math.min(lightBeams.length - 1,
                            (int) ((u + 1f) * 0.5f * lightBeams.length)));
                    float shimmer = 0.68f + 0.32f * (float) Math.sin(t * 1.75f + i * 1.27f
                            + 0.55f * (float) Math.sin(t * 0.6f + i * 0.7f));
                    float alpha = (0.30f + 0.16f * (1f - Math.abs(u))) * shimmer;
                    c.save();
                    c.rotate(ang, ox, oy);
                    Shader bs = lightBeams[ci];
                    drawUnitGlow(c, bs, ox + L * 0.5f, oy, L * 0.5f, wd, alpha);
                    drawUnitGlow(c, bs, ox + L * 0.5f, oy, L * 0.5f, wd * 2.35f, alpha * 0.30f);
                    c.restore();
                }
                // 中央几道更亮的暖白光柱（真实光柱中心能量最高）
                for (int k = -2; k <= 2; k++) {
                    float ang = 90f + k * 6.5f + 0.9f * (float) Math.sin(t * 0.9f + k * 1.9f);
                    float L = len * (1.0f + 0.05f * (float) Math.sin(t * 1.3f + k));
                    float wd = (7f + 3.5f * Math.abs(k)) * d;
                    float a = (0.44f - 0.06f * Math.abs(k)) * (0.72f + 0.28f * (float) Math.sin(t * 1.6f + k * 1.4f));
                    c.save();
                    c.rotate(ang, ox, oy);
                    drawUnitGlow(c, lightBeamCore, ox + L * 0.5f, oy, L * 0.5f, wd, a);
                    drawUnitGlow(c, lightBeamCore, ox + L * 0.5f, oy, L * 0.5f, wd * 2.5f, a * 0.30f);
                    c.restore();
                }
                // 光源色散光晕：冷青在左、玫瑰在右、紫在下，叠加出真实的彩色高光
                drawUnitGlow(c, lightSunCyan, ox - w * 0.09f, oy + h * 0.006f, w * 0.34f, h * 0.15f, 0.48f);
                drawUnitGlow(c, lightSunRose, ox + w * 0.09f, oy + h * 0.006f, w * 0.34f, h * 0.15f, 0.44f);
                drawUnitGlow(c, lightSunViolet, ox, oy + h * 0.035f, w * 0.42f, h * 0.19f, 0.34f);
                drawUnitGlow(c, lightSunWarm, ox, oy, w * 0.50f, h * 0.27f, 0.72f * (0.85f + 0.15f * (float) Math.sin(t * 2.1f)));
                drawUnitGlow(c, lightSunWhite, ox, oy + 2f * d, w * 0.24f, h * 0.075f, 0.92f);
                // 镜头眩光：沿对角线分布的柔和彩色光环与散景光斑（真实镜头特征）
                float fl = 0.75f + 0.25f * (float) Math.sin(t * 1.2f);
                float fx = ox + w * 0.19f, fy = oy + h * 0.40f;
                drawUnitGlow(c, lightRingCyan, fx, fy, 36f * d, 36f * d, 0.58f * fl);
                drawUnitGlow(c, lightSunCyan, fx, fy, 26f * d, 26f * d, 0.20f * fl);
                fx = ox + w * 0.275f; fy = oy + h * 0.62f;
                drawUnitGlow(c, lightRingRose, fx, fy, 22f * d, 22f * d, 0.46f * fl);
                fx = ox + w * 0.34f; fy = oy + h * 0.80f;
                drawUnitGlow(c, lightRingWarm, fx, fy, 44f * d, 44f * d, 0.34f * fl);
                drawUnitGlow(c, lightSunViolet, fx - w * 0.10f, fy - h * 0.10f, 19f * d, 19f * d, 0.24f * fl);
                fill.setXfermode(null);
                fill.setShader(null);
                fill.setAlpha(255);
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
            case CyrLyricFxKeywords.FX_RAINBOW: {
                ensureGradients(w, h);
                float R = rainbowR * (0.985f + 0.015f * (float) Math.sin(t * 1.5f));
                stroke.setStyle(Paint.Style.STROKE);
                stroke.setStrokeCap(Paint.Cap.ROUND);
                stroke.setShader(rainbowSweep);
                stroke.setXfermode(xferAdd);
                // 主虹：宽柔光 + 中等色谱带 + 细亮芯，三层叠加模拟雨后水雾散射的真实彩虹
                stroke.setStrokeWidth(68f * d);
                stroke.setAlpha(74);
                c.drawArc(rainbowCx - R, rainbowCy - R, rainbowCx + R, rainbowCy + R, 198f, 144f, false, stroke);
                stroke.setStrokeWidth(34f * d);
                stroke.setAlpha(176);
                c.drawArc(rainbowCx - R, rainbowCy - R, rainbowCx + R, rainbowCy + R, 198f, 144f, false, stroke);
                stroke.setStrokeWidth(11f * d);
                stroke.setAlpha(110);
                c.drawArc(rainbowCx - R, rainbowCy - R, rainbowCx + R, rainbowCy + R, 198f, 144f, false, stroke);
                // 副虹（外侧半透明，半径略小，更淡）
                float R2 = R * 0.84f;
                stroke.setStrokeWidth(26f * d);
                stroke.setAlpha(38);
                c.drawArc(rainbowCx - R2, rainbowCy - R2, rainbowCx + R2, rainbowCy + R2, 200f, 140f, false, stroke);
                stroke.setStrokeWidth(10f * d);
                stroke.setAlpha(64);
                c.drawArc(rainbowCx - R2, rainbowCy - R2, rainbowCx + R2, rainbowCy + R2, 200f, 140f, false, stroke);
                stroke.setXfermode(null);
                stroke.setShader(null);
                stroke.setAlpha(255);
                break;
            }
            case CyrLyricFxKeywords.FX_AURORA: {
                ensureGradients(w, h);
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(xferAdd);
                // 4 层连续渐变光幕，使用正弦边界 + 纵向色带渐变（绿→青→蓝紫→透明），非硬边图形
                for (int b = 0; b < 4; b++) {
                    float top = h * (0.015f + 0.055f * b) + (float) Math.sin(t * 0.55f + b * 1.7f) * h * 0.028f;
                    float hh = h * (0.46f + 0.075f * (b % 2));
                    float ph = b * 1.9f + t * 0.34f;
                    float drift = (float) Math.sin(t * 0.24f + b * 1.3f) * w * 0.035f;
                    path.reset();
                    int segs = 20;
                    for (int i = 0; i <= segs; i++) {
                        float u = i / (float) segs;
                        float x = -0.10f * w + 1.20f * w * u + drift;
                        float yy = 0.10f + 0.095f * (float) Math.sin(i * 0.62f + ph * 2.1f)
                                + 0.045f * (float) Math.sin(i * 1.45f + b * 1.3f + t * 0.2f)
                                + 0.075f * u;
                        if (i == 0) path.moveTo(x, yy); else path.lineTo(x, yy);
                    }
                    for (int i = segs; i >= 0; i--) {
                        float u = i / (float) segs;
                        float x = -0.10f * w + 1.20f * w * u + drift;
                        float yy = 0.66f + 0.115f * (float) Math.sin(i * 0.48f - ph * 1.7f + 1.3f)
                                + 0.055f * (float) Math.sin(i * 1.21f + b * 1.9f)
                                + 0.11f * u;
                        path.lineTo(x, yy);
                    }
                    path.close();
                    c.save();
                    c.translate(0f, top);
                    c.scale(1f, hh);
                    fill.setShader((b & 1) == 0 ? auroraRibbon : auroraRibbon2);
                    float pulse = 0.78f + 0.22f * (float) Math.sin(t * 0.9f + b * 1.4f);
                    fill.setAlpha((int) (255f * (0.22f + 0.05f * b) * pulse));
                    c.drawPath(path, fill);
                    c.restore();
                }
                fill.setShader(auroraHorizon);
                fill.setAlpha(190);
                c.drawRect(0f, h * 0.45f, w, h, fill);
                fill.setShader(null);
                fill.setXfermode(null);
                fill.setAlpha(255);
                break;
            }
            case CyrLyricFxKeywords.FX_FIREFLY: {
                // 森林夜色底光：只做柔和的径向环境光，不画硬边
                ensureSoftShaders();
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, fireflyWarm, w * 0.5f, h * 0.86f,
                        w * 0.75f, h * 0.38f, 0.14f);
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_METEOR: {
                ensureGradients(w, h);
                fill.setStyle(Paint.Style.FILL);
                fill.setShader(nightGrad);
                c.drawRect(0f, 0f, w, h, fill);
                fill.setShader(null);
                break;
            }
            case CyrLyricFxKeywords.FX_BUTTERFLY: {
                ensureGradients(w, h);
                ensureSoftShaders();
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, spectralGlow[3], w * 0.2f, h * 0.86f, w * 0.72f, h * 0.42f, 0.13f);
                drawUnitGlow(c, spectralGlow[4], w * 0.84f, h * 0.30f, w * 0.62f, h * 0.36f, 0.11f);
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_CLOUD: {
                ensureGradients(w, h);
                fill.setStyle(Paint.Style.FILL);
                fill.setShader(cloudSkyGrad);
                c.drawRect(0f, 0f, w, h, fill);
                fill.setShader(null);
                break;
            }
            case CyrLyricFxKeywords.FX_MUSIC: {
                ensureGradients(w, h);
                ensureSoftShaders();
                fill.setStyle(Paint.Style.FILL);
                fill.setShader(dreamGrad);
                fill.setAlpha(110);
                c.drawRect(0f, 0f, w, h, fill);
                fill.setShader(null);
                fill.setAlpha(255);
                // 五线谱流光丝带（随音乐缓慢起伏）
                stroke.setStyle(Paint.Style.STROKE);
                stroke.setStrokeCap(Paint.Cap.ROUND);
                float baseY = h * 0.64f;
                float d2 = density;
                for (int line = 0; line < 5; line++) {
                    float off = (line - 2) * 13f * d2;
                    path.reset();
                    for (int i = 0; i <= 26; i++) {
                        float u = i / 26f;
                        float x = w * u;
                        float env = (float) Math.sin(Math.PI * u);
                        float y = baseY + off + env * (float) Math.sin(u * 9.5f - t * 1.6f + line * 0.55f) * 15f * d2;
                        if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
                    }
                    stroke.setStrokeWidth(1.25f * d2);
                    stroke.setColor(line == 2 ? 0x33C4B4FF : 0x2A6BD8FF);
                    c.drawPath(path, stroke);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_NEON: {
                ensureGradients(w, h);
                ensureSoftShaders();
                fill.setStyle(Paint.Style.FILL);
                fill.setShader(neonGrad);
                fill.setAlpha((int) (220f * (0.86f + 0.14f * (float) Math.sin(t * 6.0f))));
                c.drawRect(0f, 0f, w, h, fill);
                fill.setShader(null);
                fill.setAlpha(255);
                // 远处霓虹光晕 + 地平线光带
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, spectralGlow[0], w * 0.16f, h * 0.80f, w * 0.62f, 44f * d, 0.26f);
                drawUnitGlow(c, spectralGlow[4], w * 0.86f, h * 0.72f, w * 0.60f, 38f * d, 0.23f);
                drawUnitGlow(c, spectralGlow[6], w * 0.50f, h * 0.86f, w * 0.78f, 30f * d, 0.16f);
                fill.setXfermode(null);
                break;
            }
            default:
                break;
        }
        fill.setShader(null);
        stroke.setShader(null);
        fill.setXfermode(null);
        stroke.setXfermode(null);
        fill.setAlpha(255);
        stroke.setAlpha(255);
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
                ensureSoftShaders();
                ensureStarShaders();
                float tw = 0.52f + 0.48f * (float) Math.sin(t * 1.6f + p.phase);
                float a = p.alpha * (0.25f + 0.75f * fade) * (0.45f + 0.55f * tw);
                float sz = p.size * (0.86f + 0.22f * tw);
                fill.setXfermode(xferAdd);
                // 月尘：柔和银色冷光晕 + 小亮芯，少量带横向/纵向淡散光
                drawUnitGlow(c, p.type == 1 ? moonDustBright : moonDust,
                        p.x, p.y, sz * 5.0f, sz * 5.0f, a * 0.62f);
                drawUnitGlow(c, starWhite, p.x, p.y, sz * 1.15f, sz * 1.15f, a * 0.82f);
                if (p.type == 1) {
                    drawUnitGlow(c, moonDustBright, p.x, p.y, sz * 3.2f, sz * 0.34f, a * 0.44f);
                    drawUnitGlow(c, moonDustBright, p.x, p.y, sz * 0.34f, sz * 3.2f, a * 0.40f);
                }
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_LIGHT: {
                ensureSoftShaders();
                ensureStarShaders();
                float tw = 0.50f + 0.50f * (float) Math.sin(t * 2.0f + p.phase);
                float a = p.alpha * (0.25f + 0.75f * fade) * (0.42f + 0.58f * tw);
                float sz = p.size * (0.86f + 0.24f * tw);
                int di = Math.max(0, Math.min(lightDust.length - 1, p.type % lightDust.length));
                fill.setXfermode(xferAdd);
                // 棱镜光尘：真实彩色的柔和散射光点 + 白色高光芯
                drawUnitGlow(c, lightDust[di], p.x, p.y, sz * 5.2f, sz * 5.2f, a * 0.70f);
                drawUnitGlow(c, spectralGlow[di % spectralGlow.length],
                        p.x - p.vx * 0.06f, p.y - p.vy * 0.06f, sz * 3.0f, sz * 3.0f, a * 0.30f);
                drawUnitGlow(c, starWhite, p.x, p.y, sz * 1.05f, sz * 1.05f, a * 0.88f);
                if (p.size > 3.4f * d) {
                    drawUnitGlow(c, starStreak, p.x, p.y, sz * 1.85f, sz * 0.22f, a * 0.46f);
                }
                fill.setXfermode(null);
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
            case CyrLyricFxKeywords.FX_RAINBOW: {
                ensureSoftShaders();
                ensureStarShaders();
                float tw = 0.55f + 0.45f * (float) Math.sin(t * 2.6f + p.phase);
                float a = p.alpha * (0.25f + 0.75f * fade) * (0.55f + 0.45f * tw);
                int idx = Math.max(0, Math.min(6, p.type));
                float sz = p.size * (0.85f + 0.22f * tw);
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, spectralGlow[idx], p.x, p.y, sz * 3.0f, sz * 3.0f, a * 0.70f);
                drawUnitGlow(c, starWhite, p.x, p.y, sz * 0.72f, sz * 0.72f, a * 0.92f);
                // 细小的彩色十字高光，强化露珠在彩虹光下的折射感
                drawUnitGlow(c, spectralGlow[idx], p.x, p.y, sz * 2.6f, sz * 0.22f, a * 0.42f);
                drawUnitGlow(c, spectralGlow[idx], p.x, p.y, sz * 0.22f, sz * 2.6f, a * 0.42f);
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_AURORA: {
                ensureSoftShaders();
                float tw = 0.55f + 0.45f * (float) Math.sin(t * 1.9f + p.phase);
                float a = p.alpha * (0.20f + 0.80f * fade) * (0.5f + 0.5f * tw);
                int idx = Math.max(0, Math.min(3, p.type));
                float sz = p.size * (0.85f + 0.25f * tw);
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, auroraDust[idx], p.x, p.y, sz * 3.2f, sz * 3.2f, a * 0.78f);
                drawUnitGlow(c, fireflyCore, p.x, p.y, sz * 0.62f, sz * 0.62f, a * 0.65f);
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_FIREFLY: {
                ensureSoftShaders();
                float breath = 0.45f + 0.55f * (float) Math.sin(t * 2.4f + p.phase * 1.3f);
                float a = p.alpha * (0.25f + 0.75f * fade) * (0.35f + 0.65f * breath);
                float sz = p.size * (0.86f + 0.18f * breath);
                fill.setXfermode(xferAdd);
                Shader halo = p.type == 1 ? fireflyWarm : fireflyGreen;
                // 余晖拖影（柔光而非硬线）
                drawUnitGlow(c, halo, p.x - p.vx * 0.11f, p.y - p.vy * 0.11f,
                        sz * 4.2f, sz * 4.2f, a * 0.28f);
                drawUnitGlow(c, halo, p.x, p.y, sz * 5.6f, sz * 5.6f, a * 0.52f);
                drawUnitGlow(c, fireflyCore, p.x, p.y, sz * 1.45f, sz * 1.45f, a * 0.95f);
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_METEOR: {
                ensureStarShaders();
                if (p.type == 1) {
                    // 流星：发光头部 + 渐细渐淡的尾迹 + 十字星芒
                    float speed = (float) Math.sqrt(p.vx * p.vx + p.vy * p.vy);
                    if (speed > 0.01f) {
                        float ux = p.vx / speed, uy = p.vy / speed;
                        float len = p.extra * (0.35f + 0.65f * Math.min(1f, u * 1.7f));
                        int segs = 6;
                        stroke.setStyle(Paint.Style.STROKE);
                        stroke.setStrokeCap(Paint.Cap.ROUND);
                        for (int i = 0; i < segs; i++) {
                            float f0 = i / (float) segs, f1 = (i + 1) / (float) segs;
                            float x0 = p.x - ux * len * f0, y0 = p.y - uy * len * f0;
                            float x1 = p.x - ux * len * f1, y1 = p.y - uy * len * f1;
                            float aa = fade * p.alpha * (1f - f0) * (1f - f0) * 0.88f;
                            stroke.setStrokeWidth(p.size * (1.02f - 0.74f * f0));
                            stroke.setColor(withAlpha(p.color, aa));
                            c.drawLine(x0, y0, x1, y1, stroke);
                        }
                    }
                    fill.setStyle(Paint.Style.FILL);
                    fill.setXfermode(xferAdd);
                    boolean cool = colorIsCool(p.color);
                    drawUnitGlow(c, cool ? starCoolGlow : starWarmGlow,
                            p.x, p.y, p.size * 4.4f, p.size * 4.4f, fade * p.alpha * 0.78f);
                    drawUnitGlow(c, starWhite, p.x, p.y, p.size * 1.45f, p.size * 1.45f, fade * p.alpha);
                    fill.setXfermode(null);
                    drawSparkle(c, p.x, p.y, p.size * 2.2f, 0.34f,
                            withAlpha(0xFFFFFFFF, fade * p.alpha * 0.92f));
                } else if (p.type == 0) {
                    // 背景星点
                    float tw = 0.48f + 0.52f * (float) Math.sin(t * 2.1f + p.phase);
                    float a = p.alpha * (0.30f + 0.70f * tw) * fade;
                    boolean cool = colorIsCool(p.color);
                    fill.setXfermode(xferAdd);
                    drawUnitGlow(c, cool ? starCoolGlow : starWarmGlow,
                            p.x, p.y, p.size * 2.6f, p.size * 2.6f, a * 0.65f);
                    drawUnitGlow(c, starWhite, p.x, p.y, p.size * 0.52f, p.size * 0.52f, a * 0.9f);
                    fill.setXfermode(null);
                } else {
                    // 尾迹余尘
                    float a = fade * p.alpha;
                    fill.setXfermode(xferAdd);
                    drawUnitGlow(c, starGlowFor(p.color), p.x, p.y,
                            p.size * 3.2f, p.size * 3.2f, a * 0.70f);
                    fill.setXfermode(null);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_BUTTERFLY: {
                float flap = 0.20f + 0.80f * Math.abs((float) Math.sin(p.life * 10.5f + p.phase));
                float sz = p.size;
                float a = fade * p.alpha;
                int col = p.color;
                // 柔和彩色光晕（Additive）
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(xferAdd);
                fill.setColor((col & 0x00FFFFFF) | 0x24000000);
                c.drawCircle(p.x, p.y, sz * 1.25f, fill);
                fill.setColor((col & 0x00FFFFFF) | 0x12000000);
                c.drawCircle(p.x, p.y, sz * 1.9f, fill);
                fill.setXfermode(null);
                // 扇动的翅膀
                c.save();
                c.translate(p.x, p.y);
                c.rotate((float) Math.toDegrees(p.rot));
                c.scale(flap, 1f);
                for (int side = -1; side <= 1; side += 2) {
                    path.reset();
                    path.moveTo(0f, 0.10f * sz);
                    path.cubicTo(side * 0.34f * sz, -1.08f * sz, side * 1.22f * sz, -0.98f * sz, side * 1.02f * sz, -0.16f * sz);
                    path.cubicTo(side * 0.90f * sz, 0.14f * sz, side * 0.40f * sz, 0.22f * sz, 0f, 0.10f * sz);
                    path.close();
                    fill.setColor(withAlpha(col, a * 0.88f));
                    c.drawPath(path, fill);
                    path.reset();
                    path.moveTo(0f, 0.12f * sz);
                    path.cubicTo(side * 0.52f * sz, 0.22f * sz, side * 0.88f * sz, 0.58f * sz, side * 0.58f * sz, 0.96f * sz);
                    path.cubicTo(side * 0.34f * sz, 1.04f * sz, side * 0.10f * sz, 0.64f * sz, 0f, 0.12f * sz);
                    path.close();
                    fill.setColor(withAlpha(col, a * 0.70f));
                    c.drawPath(path, fill);
                    // 翅膀高光斑点与深色翅脉
                    fill.setColor(withAlpha(0xFFFFFFFF, a * 0.62f));
                    c.drawCircle(side * 0.70f * sz, -0.50f * sz, 0.115f * sz, fill);
                    c.drawCircle(side * 0.44f * sz, 0.56f * sz, 0.068f * sz, fill);
                    stroke.setStyle(Paint.Style.STROKE);
                    stroke.setStrokeCap(Paint.Cap.ROUND);
                    stroke.setStrokeWidth(0.05f * sz);
                    stroke.setColor(withAlpha(0xFF2A1840, a * 0.45f));
                    c.drawLine(0f, 0.02f * sz, side * 0.86f * sz, -0.48f * sz, stroke);
                }
                c.restore();
                // 身体与触角（不随翅膀缩放）
                c.save();
                c.translate(p.x, p.y);
                c.rotate((float) Math.toDegrees(p.rot));
                fill.setStyle(Paint.Style.FILL);
                fill.setColor(withAlpha(0xFF231433, a * 0.95f));
                path.reset();
                path.addOval(-0.10f * sz, -0.44f * sz, 0.10f * sz, 0.74f * sz, Path.Direction.CW);
                c.drawPath(path, fill);
                stroke.setStyle(Paint.Style.STROKE);
                stroke.setStrokeCap(Paint.Cap.ROUND);
                stroke.setStrokeWidth(0.045f * sz);
                stroke.setColor(withAlpha(0xFF231433, a * 0.85f));
                c.drawLine(-0.03f * sz, -0.40f * sz, -0.26f * sz, -0.78f * sz, stroke);
                c.drawLine(0.03f * sz, -0.40f * sz, 0.26f * sz, -0.78f * sz, stroke);
                c.restore();
                break;
            }
            case CyrLyricFxKeywords.FX_CLOUD: {
                ensureSoftShaders();
                if (p.type == 0) {
                    // 柔云团：三枚重叠的软边云瓣 + 缓慢生灭
                    float pulse = 0.92f + 0.08f * (float) Math.sin(t * 0.7f + p.phase);
                    float sz = p.size * pulse;
                    float a = fade * p.alpha;
                    fill.setStyle(Paint.Style.FILL);
                    fill.setXfermode(null);
                    drawUnitGlow(c, cloudPuff, p.x, p.y, sz * 1.08f, sz * 0.72f, a * 0.40f);
                    drawUnitGlow(c, cloudPuff, p.x - sz * 0.56f, p.y + sz * 0.12f, sz * 0.74f, sz * 0.54f, a * 0.32f);
                    drawUnitGlow(c, cloudPuff, p.x + sz * 0.62f, p.y + sz * 0.10f, sz * 0.80f, sz * 0.56f, a * 0.34f);
                    drawUnitGlow(c, cloudPuff, p.x + sz * 0.04f, p.y - sz * 0.16f, sz * 0.72f, sz * 0.48f, a * 0.30f);
                } else {
                    // 云隙微光
                    ensureStarShaders();
                    float tw = 0.5f + 0.5f * (float) Math.sin(t * 2.6f + p.phase);
                    float a = fade * p.alpha * (0.4f + 0.6f * tw);
                    fill.setXfermode(xferAdd);
                    drawUnitGlow(c, starWhite, p.x, p.y, p.size * 2.8f, p.size * 2.8f, a * 0.8f);
                    fill.setXfermode(null);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_MUSIC: {
                ensureSoftShaders();
                int ci = ((int) p.extra) % MUSIC_COLORS.length;
                if (ci < 0) ci = 0;
                float a = fade * p.alpha;
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, spectralGlow[ci], p.x, p.y,
                        p.size * 2.5f, p.size * 2.5f, a * 0.52f);
                fill.setXfermode(null);
                drawNote(c, p.x, p.y, p.size, p.rot, withAlpha(MUSIC_COLORS[ci], a * 0.96f), p.type);
                drawNote(c, p.x, p.y, p.size * 0.92f, p.rot, withAlpha(0xFFFFFFFF, a * 0.34f), p.type);
                break;
            }
            case CyrLyricFxKeywords.FX_NEON: {
                ensureSoftShaders();
                float a = fade * p.alpha;
                float flick = 0.80f + 0.20f * (float) Math.sin(t * 23f + p.phase);
                a *= flick;
                float sz = p.size;
                int col = p.color;
                stroke.setStyle(Paint.Style.STROKE);
                stroke.setStrokeCap(Paint.Cap.ROUND);
                stroke.setStrokeJoin(Paint.Join.ROUND);
                stroke.setXfermode(xferAdd);
                for (int pass = 0; pass < 3; pass++) {
                    float wmul = pass == 0 ? 0.42f : (pass == 1 ? 0.17f : 0.055f);
                    int cc = pass == 2 ? 0xFFFFFFFF : col;
                    float aa = pass == 0 ? a * 0.26f : (pass == 1 ? a * 0.78f : a * 0.70f);
                    stroke.setStrokeWidth(sz * wmul);
                    stroke.setColor(withAlpha(cc, aa));
                    c.save();
                    c.translate(p.x, p.y);
                    c.rotate((float) Math.toDegrees(p.rot));
                    if (p.type == 0) {
                        c.drawCircle(0f, 0f, sz * 0.5f, stroke);
                    } else if (p.type == 1) {
                        float stretch = 0.82f + 0.18f * (float) Math.sin(t * 3.0f + p.phase);
                        c.drawLine(-sz * 0.5f * stretch, 0f, sz * 0.5f * stretch, 0f, stroke);
                    } else {
                        path.reset();
                        path.moveTo(0f, -sz * 0.52f);
                        path.lineTo(sz * 0.47f, sz * 0.36f);
                        path.lineTo(-sz * 0.47f, sz * 0.36f);
                        path.close();
                        c.drawPath(path, stroke);
                    }
                    c.restore();
                }
                stroke.setXfermode(null);
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(xferAdd);
                int gi = ((int) p.extra) % spectralGlow.length;
                if (gi < 0) gi = 0;
                drawUnitGlow(c, spectralGlow[gi], p.x, p.y, sz * 1.9f, sz * 1.9f, a * 0.38f);
                fill.setXfermode(null);
                break;
            }
            default:
                break;
        }
    }

    /** 4.0.87：矢量音符（0=八分音符，1=双联音符，2=四分音符）。 */
    private void drawNote(Canvas c, float x, float y, float sz, float rot, int argb, int type) {
        c.save();
        c.translate(x, y);
        c.rotate((float) Math.toDegrees(rot));
        fill.setStyle(Paint.Style.FILL);
        fill.setXfermode(null);
        fill.setShader(null);
        fill.setColor(argb);
        if (type == 1) {
            drawNoteHead(c, -0.40f * sz, 0.52f * sz, 0.30f * sz, 0.225f * sz);
            drawNoteHead(c, 0.34f * sz, 0.36f * sz, 0.30f * sz, 0.225f * sz);
            c.drawRect(-0.165f * sz, -0.56f * sz, -0.082f * sz, 0.50f * sz, fill);
            c.drawRect(0.555f * sz, -0.74f * sz, 0.638f * sz, 0.34f * sz, fill);
            path.reset();
            path.moveTo(-0.165f * sz, -0.60f * sz);
            path.lineTo(0.638f * sz, -0.78f * sz);
            path.lineTo(0.638f * sz, -0.60f * sz);
            path.lineTo(-0.165f * sz, -0.42f * sz);
            path.close();
            c.drawPath(path, fill);
        } else {
            float hx = -0.12f * sz, hy = 0.54f * sz;
            drawNoteHead(c, hx, hy, 0.31f * sz, 0.23f * sz);
            float sx = hx + 0.255f * sz;
            c.drawRect(sx, -0.58f * sz, sx + 0.082f * sz, hy - 0.02f * sz, fill);
            if (type == 0) {
                path.reset();
                path.moveTo(sx + 0.082f * sz, -0.58f * sz);
                path.cubicTo(sx + 0.48f * sz, -0.46f * sz, sx + 0.56f * sz, -0.14f * sz, sx + 0.34f * sz, 0.10f * sz);
                path.cubicTo(sx + 0.42f * sz, -0.14f * sz, sx + 0.30f * sz, -0.34f * sz, sx + 0.082f * sz, -0.40f * sz);
                path.close();
                c.drawPath(path, fill);
            }
        }
        c.restore();
    }

    private void drawNoteHead(Canvas c, float cx, float cy, float rx, float ry) {
        c.save();
        c.translate(cx, cy);
        c.rotate(-20f);
        path.reset();
        path.addOval(-rx, -ry, rx, ry, Path.Direction.CW);
        c.drawPath(path, fill);
        c.restore();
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
        // 4.0.87：柔云团（白蓝径向渐变，软边）
        cloudPuff = new RadialGradient(0f, 0f, 1f,
                new int[]{0xD8F4F8FF, 0x93D6E8FF, 0x46EAF2FF, 0x00FFFFFF},
                new float[]{0f, 0.30f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        // 4.0.74：七色光谱折射光斑（彩虹光尘）
        int[] specCols = {
                0xFFFF5A6E, 0xFFFF9A42, 0xFFFFE55C, 0xFF5CE08A,
                0xFF55D8FF, 0xFF5B8CFF, 0xFFB47CFF
        };
        spectralGlow = new Shader[specCols.length];
        for (int i = 0; i < specCols.length; i++) {
            int c = specCols[i];
            spectralGlow[i] = new RadialGradient(0f, 0f, 1f,
                    new int[]{(c & 0x00FFFFFF) | 0xCC000000, (c & 0x00FFFFFF) | 0x66000000,
                            (c & 0x00FFFFFF) | 0x18000000, 0x00000000},
                    new float[]{0f, 0.30f, 0.70f, 1f}, Shader.TileMode.CLAMP);
        }
        // 极光冷色星尘（绿 / 青 / 蓝 / 紫）
        int[] auroraCols = {0xFF4CFFB0, 0xFF4DD8E6, 0xFF5B9CFF, 0xFFB07CFF};
        auroraDust = new Shader[auroraCols.length];
        for (int i = 0; i < auroraCols.length; i++) {
            int c = auroraCols[i];
            auroraDust[i] = new RadialGradient(0f, 0f, 1f,
                    new int[]{(c & 0x00FFFFFF) | 0xD8000000, (c & 0x00FFFFFF) | 0x66000000,
                            (c & 0x00FFFFFF) | 0x12000000, 0x00000000},
                    new float[]{0f, 0.30f, 0.70f, 1f}, Shader.TileMode.CLAMP);
        }
        // 萤火虫真实光点：暖黄 / 黄绿 / 白亮芯
        fireflyWarm = new RadialGradient(0f, 0f, 1f,
                new int[]{0xE6FFF6B0, 0x99FFE36A, 0x44FFC83D, 0x14FFB020, 0x00FFB020},
                new float[]{0f, 0.16f, 0.40f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        fireflyGreen = new RadialGradient(0f, 0f, 1f,
                new int[]{0xE6EAFFB8, 0x99C8FF6A, 0x4478F04A, 0x1450D830, 0x0050D830},
                new float[]{0f, 0.16f, 0.42f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        fireflyCore = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFFFFF, 0xF2FFFFE0, 0xAAFFF29A, 0x30FFE66A, 0x00FFE66A},
                new float[]{0f, 0.22f, 0.52f, 0.80f, 1f}, Shader.TileMode.CLAMP);
        // 4.0.75：真实月光着色器
        moonHaloWide = new RadialGradient(0f, 0f, 1f,
                new int[]{0x66A9D1FF, 0x3386B7F2, 0x144E79C8, 0x001F3F8A},
                new float[]{0f, 0.36f, 0.70f, 1f}, Shader.TileMode.CLAMP);
        moonHaloTight = new RadialGradient(0f, 0f, 1f,
                new int[]{0xB8E2F0FF, 0x66BEDCFF, 0x1F8FB8F0, 0x0080A8E0},
                new float[]{0f, 0.30f, 0.68f, 1f}, Shader.TileMode.CLAMP);
        moonBeam = new RadialGradient(-0.92f, 0f, 2.05f,
                new int[]{0x52D6ECFF, 0x3399C8FF, 0x145E92E0, 0x00325CA8, 0x00204080},
                new float[]{0f, 0.16f, 0.46f, 0.76f, 1f}, Shader.TileMode.CLAMP);
        moonCloud = new RadialGradient(0f, 0f, 1f,
                new int[]{0x00EAF4FF, 0x3CEAF4FF, 0x70E4F0FF, 0x3CEAF4FF, 0x00EAF4FF},
                new float[]{0f, 0.22f, 0.50f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        moonDust = new RadialGradient(0f, 0f, 1f,
                new int[]{0xD8E4F3FF, 0x66BEDCFF, 0x1A8FB8F0, 0x0080A8E0},
                new float[]{0f, 0.26f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        moonDustBright = new RadialGradient(0f, 0f, 1f,
                new int[]{0xF2FFFFFF, 0x99E8F4FF, 0x26B7D6FF, 0x00B7D6FF},
                new float[]{0f, 0.20f, 0.58f, 1f}, Shader.TileMode.CLAMP);
        // 月盘采用真实球面受光渐变（高光在左上，右下明暗交界 + 暗缘）
        moonDisc = new RadialGradient(-0.34f, -0.38f, 1.55f,
                new int[]{0xFFFFFFFF, 0xFFF7FAFF, 0xFFDCE7FB, 0xFFBACAE8,
                        0xFF8FA5CA, 0xFF6A82AB, 0xFF485B80},
                new float[]{0f, 0.28f, 0.52f, 0.72f, 0.86f, 0.95f, 1f}, Shader.TileMode.CLAMP);
        moonMare = new RadialGradient(0f, 0f, 1f,
                new int[]{0x80253657, 0x55253657, 0x20253657, 0x00253657},
                new float[]{0f, 0.36f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        // 4.0.75：光芒着色器 —— 8 色棱镜光束（白热芯 → 光谱色 → 透明）
        int[] beamHues = {
                0xFFB58CFF, 0xFF7FA8FF, 0xFF6FE6FF, 0xFF86F5C4,
                0xFFFFE08A, 0xFFFFB36B, 0xFFFF8E7C, 0xFFFF8AD0
        };
        lightBeams = new Shader[beamHues.length];
        lightDust = new Shader[beamHues.length];
        for (int i = 0; i < beamHues.length; i++) {
            int rgb = beamHues[i] & 0x00FFFFFF;
            lightBeams[i] = new RadialGradient(-0.92f, 0f, 2.05f,
                    new int[]{0xFFFFFFFF, (rgb | 0xD8000000), (rgb | 0xA0000000),
                            (rgb | 0x60000000), (rgb | 0x24000000), (rgb & 0x00FFFFFF)},
                    new float[]{0f, 0.10f, 0.32f, 0.55f, 0.78f, 1f}, Shader.TileMode.CLAMP);
            lightDust[i] = new RadialGradient(0f, 0f, 1f,
                    new int[]{(rgb | 0xE6000000), (rgb | 0x88000000), (rgb | 0x26000000),
                            (rgb & 0x00FFFFFF)},
                    new float[]{0f, 0.28f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        }
        lightBeamCore = new RadialGradient(-0.92f, 0f, 2.05f,
                new int[]{0xFFFFFFFF, 0xF2FFF6D8, 0xB8FFE3A0, 0x4DFFCB6B, 0x12FFB84D, 0x00FFB84D},
                new float[]{0f, 0.10f, 0.32f, 0.55f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        lightSunWarm = new RadialGradient(0f, 0f, 1f,
                new int[]{0xCCFFF6D8, 0x88FFD98A, 0x33FFB84D, 0x00FF9E2E},
                new float[]{0f, 0.28f, 0.62f, 1f}, Shader.TileMode.CLAMP);
        lightSunWhite = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFFFFF, 0xE6FFFFFF, 0x66FFFAE0, 0x00FFF0C0},
                new float[]{0f, 0.18f, 0.50f, 1f}, Shader.TileMode.CLAMP);
        lightSunCyan = new RadialGradient(0f, 0f, 1f,
                new int[]{0x66B8F4FF, 0x3390E0FF, 0x1080C8FF, 0x0080C8FF},
                new float[]{0f, 0.30f, 0.70f, 1f}, Shader.TileMode.CLAMP);
        lightSunRose = new RadialGradient(0f, 0f, 1f,
                new int[]{0x66FFC0E8, 0x33FF9AD8, 0x10FF7AC8, 0x00FF7AC8},
                new float[]{0f, 0.30f, 0.70f, 1f}, Shader.TileMode.CLAMP);
        lightSunViolet = new RadialGradient(0f, 0f, 1f,
                new int[]{0x66C8B0FF, 0x33A98CFF, 0x108A6BFF, 0x008A6BFF},
                new float[]{0f, 0.30f, 0.70f, 1f}, Shader.TileMode.CLAMP);
        lightRingCyan = new RadialGradient(0f, 0f, 1f,
                new int[]{0x00B8F4FF, 0x00B8F4FF, 0x55B8F4FF, 0x10B8F4FF, 0x00B8F4FF},
                new float[]{0f, 0.70f, 0.84f, 0.92f, 1f}, Shader.TileMode.CLAMP);
        lightRingRose = new RadialGradient(0f, 0f, 1f,
                new int[]{0x00FFB0E0, 0x00FFB0E0, 0x4DFFB0E0, 0x10FFB0E0, 0x00FFB0E0},
                new float[]{0f, 0.70f, 0.84f, 0.92f, 1f}, Shader.TileMode.CLAMP);
        lightRingWarm = new RadialGradient(0f, 0f, 1f,
                new int[]{0x00FFE0A0, 0x00FFE0A0, 0x3CFFE0A0, 0x0CFFE0A0, 0x00FFE0A0},
                new float[]{0f, 0.70f, 0.84f, 0.92f, 1f}, Shader.TileMode.CLAMP);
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

    /** 月海暗斑：在单位月盘坐标系内绘制软边暗斑（裁剪在 drawBackdrop 中完成）。 */
    private void drawMoonMare(Canvas c, Shader mare, float ux, float uy,
                              float rx, float ry, float rotDeg, float alpha) {
        c.save();
        c.translate(ux, uy);
        c.rotate(rotDeg);
        c.scale(Math.max(0.001f, rx), Math.max(0.001f, ry));
        fill.setShader(mare);
        fill.setColor(0xFFFFFFFF);
        fill.setAlpha((int) (alpha * 255f + 0.5f));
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