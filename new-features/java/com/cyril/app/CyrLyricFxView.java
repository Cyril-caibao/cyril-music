package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;

import java.io.InputStream;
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
 *     流星 / 蝴蝶 / 云朵 / 音符 / 霓虹 / 影子 / 日落 / 晚霞）。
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
    // 4.2.6：大海每次触发随机在 0=经典渐变正弦海浪 / 1=真实多峰水波之间切换
    private int oceanVariant;
    // 4.2.8：真实水波纹理（surface=无缝海面波纹，caustic=折射焦散网，foam=真实泡沫透明贴图）
    private Bitmap oceanSurfaceBmp, oceanFoamBmp, oceanCausticBmp;
    private BitmapShader oceanSurfaceShader, oceanFoamShader, oceanCausticShader;
    private final Matrix oceanTexMatrix = new Matrix();
    private boolean oceanTexTried;
    private final Path oceanWaveAux = new Path();
    private final Path oceanWaveDark = new Path();
    private final float[] oceanRowY = new float[200];
    private final float[] oceanRowH = new float[200];
    private final PorterDuffXfermode xferDstIn =
            new PorterDuffXfermode(PorterDuff.Mode.DST_IN);
    // 4.2.8：影子统一剪影（离屏模糊位图，避免多个虚焦椭圆叠出断块）
    private Bitmap shadowFigureBmp;
    private boolean shadowFigureTried;
    private Bitmap shadowCanopyLeft, shadowCanopyRight;
    private boolean shadowCanopyTried;
    private Object oceanGlShader;
    private boolean oceanGlTried;
    private final Paint shadowFigurePaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);

    // 4.0.72：整体淡进 / 淡出（View alpha）
    private float viewAlpha;
    private int fadeDir;          // +1 淡进，-1 淡出，0 保持
    private boolean fadeClear;    // 本句结束/暂停：淡出后清掉特效
    private boolean burstFaded;   // 本轮 1.3s 喷射结束后的自然淡出
    // 4.3.2：日落改为底层独立背景视图绘制（不再由本全屏叠层盖住歌词/控件）；这里只广播当前是否处于“日落”及其淡入淡出透明度。
    private static volatile int sunsetSceneEffect = 0;
    private static volatile float sunsetSceneAlpha = 0f;
    private float sunsetSceneSelfAlpha = 0f;

    public static int sunsetSceneEffect() { return sunsetSceneEffect; }
    public static float sunsetSceneAlpha() { return sunsetSceneAlpha; }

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
    // 4.4.0：蒲公英 / 晨雾 / 飞鸟 / 银河 新增特效着色器与银河星表
    private boolean natureShadersReady;
    private Shader dandelionMeadow, dandelionSun, dandelionGlow, dandelionBokeh;
    private Shader mistBank, mistBankCool, mistLight;
    private Shader birdSkyCool, birdSkyWarm, birdSun, birdCloud;
    private Shader milkyCore, milkyCoreCool, milkyNebulaRose, milkyNebulaBlue, milkyDust;
    private boolean mwStarsReady;
    private static final int MW_STAR_N = 128;
    private final float[] mwStarX = new float[MW_STAR_N];
    private final float[] mwStarY = new float[MW_STAR_N];
    private final float[] mwStarPhase = new float[MW_STAR_N];
    private final float[] mwStarSize = new float[MW_STAR_N];
    private final int[] mwStarColor = new int[MW_STAR_N];
    private final int[] mwStarKind = new int[MW_STAR_N];
    // 4.2.6：真实光影新特效（影子 / 日落 / 晚霞）与真实海浪
    private Shader shadowAmbient, shadowShaft, shadowDust, shadowDustCore, shadowLeafGrad, shadowFigureGrad;
    private Shader sunsetSky, sunsetSeaGrad, sunsetHaloWide, sunsetHaloTight, sunsetDisc, sunsetDiscHaze;
    private Shader sunsetCloudDark, sunsetCloudGlow, sunsetRay, sunsetHorizonGlow, sunsetGlint;
    private Shader sunsetDust, sunsetBokeh, sunsetHill;
    // 4.3.1：真实日落海景照片底图（assets/cyr_fx/sunset_plate.jpg）+ 缓慢呼吸缩放/海面碎金闪烁/上下压暗
    private Bitmap sunsetPlateBmp;
    private boolean sunsetPlateTried;
    private Shader sunsetPlateScrim;
    private int sunsetPlateScrimH;
    private final Paint sunsetPlatePaint =
            new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private Shader glowSky, glowHorizon, glowCloudRose, glowCloudGold, glowCloudViolet, glowCloudShadow;
    private Shader glowRay, glowDustRose, glowDustGold, glowBokeh, glowHill;
    private Shader oceanSkyGrad, oceanFarGrad, oceanMidGrad, oceanNearGrad, oceanForeGrad, oceanBodyGrad;
    private Shader oceanHorizonGlow, oceanGlint, oceanFoamGlow, oceanMaskFar, oceanMaskNear;
    private boolean lightFxShadersReady;
    // 日落/晚霞云带布局（x/y/宽/高/光源色索引），固定数组避免每帧分配
    private static final float[] SUN_CLOUD_X = {0.16f, 0.60f, 0.33f, 0.78f, 0.10f, 0.88f, 0.52f};
    private static final float[] SUN_CLOUD_Y = {0.27f, 0.34f, 0.42f, 0.48f, 0.52f, 0.39f, 0.56f};
    private static final float[] SUN_CLOUD_W = {0.26f, 0.21f, 0.29f, 0.20f, 0.24f, 0.22f, 0.33f};
    private static final float[] EVE_CLOUD_X = {0.18f, 0.62f, 0.38f, 0.84f, 0.08f, 0.52f, 0.30f, 0.74f};
    private static final float[] EVE_CLOUD_Y = {0.30f, 0.38f, 0.48f, 0.44f, 0.56f, 0.62f, 0.68f, 0.56f};
    private static final float[] EVE_CLOUD_W = {0.30f, 0.24f, 0.34f, 0.22f, 0.26f, 0.36f, 0.28f, 0.25f};
    private static final int[] EVE_CLOUD_C = {2, 2, 1, 1, 0, 0, 0, 1};
    private static final float[] SHADOW_LEAF_X = {0.055f, 0.115f, 0.175f, 0.235f, 0.135f, 0.915f, 0.855f, 0.945f, 0.800f};
    private static final float[] SHADOW_LEAF_Y = {0.060f, 0.100f, 0.145f, 0.190f, 0.175f, 0.075f, 0.125f, 0.165f, 0.200f};
    private static final float[] SHADOW_LEAF_S = {25f, 21f, 23f, 18f, 17f, 26f, 20f, 22f, 17f};
    private static final float[] SHADOW_LEAF_R = {24f, 46f, 12f, 38f, 62f, -28f, -54f, -15f, 28f};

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
            long delay = effect == CyrLyricFxKeywords.FX_SUNSET
                    ? 50L
                    : (effect != 0 ? FRAME_ACTIVE_MS : FRAME_IDLE_MS);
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
        CyrGlassEmbed.registerLyricFx(this);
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
        CyrGlassEmbed.unregister(this);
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
        sunsetSceneSelfAlpha = 0f;
        sunsetSceneEffect = 0;
        sunsetSceneAlpha = 0f;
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
            if (effect != CyrLyricFxKeywords.FX_SUNSET) {
                int w = getWidth(), h = getHeight();
                if (w > 0 && h > 0) {
                    updateEffect(now, dt, w, h);
                    invalidate();
                }
            }
        } else {
            setAlpha(0f);
        }
        // 4.3.2：底层日落背景独立淡入淡出（同一句歌词持续期间保持常亮，不随 2.5 秒粒子轮次闪烁）
        if (effect == CyrLyricFxKeywords.FX_SUNSET && !fadeClear) {
            sunsetSceneSelfAlpha += dt / 0.28f;
            if (sunsetSceneSelfAlpha > 1f) sunsetSceneSelfAlpha = 1f;
        } else {
            sunsetSceneSelfAlpha -= dt / 0.30f;
            if (sunsetSceneSelfAlpha < 0f) sunsetSceneSelfAlpha = 0f;
        }
        if (effect == CyrLyricFxKeywords.FX_SUNSET && sunsetSceneSelfAlpha > 0f) {
            sunsetSceneEffect = CyrLyricFxKeywords.FX_SUNSET;
            sunsetSceneAlpha = sunsetSceneSelfAlpha;
        } else {
            sunsetSceneEffect = 0;
            sunsetSceneAlpha = 0f;
        }
    }

    private void trigger(int fx, long now) {
        lastTriggerElapsed = now;
        if (fx == CyrLyricFxKeywords.FX_SUNSET && effect != CyrLyricFxKeywords.FX_SUNSET) {
            sunsetSceneSelfAlpha = 0f;
        }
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
        // 4.2.6：大海每次进入/每轮重触发随机选择经典海浪或真实多峰水波（旧新随机播放）
        if (fx == CyrLyricFxKeywords.FX_OCEAN) oceanVariant = rnd.nextInt(2);
        if (fx != CyrLyricFxKeywords.FX_SUNSET) {
            sunsetSceneSelfAlpha = 0f;
            sunsetSceneEffect = 0;
            sunsetSceneAlpha = 0f;
        }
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
            case CyrLyricFxKeywords.FX_SHADOW: return 0;
            case CyrLyricFxKeywords.FX_SUNSET: return 0;
            case CyrLyricFxKeywords.FX_EVENING_GLOW: return 46;
            case CyrLyricFxKeywords.FX_DANDELION: return 22;
            case CyrLyricFxKeywords.FX_MIST: return 20;
            case CyrLyricFxKeywords.FX_BIRD: return 0;
            case CyrLyricFxKeywords.FX_MILKYWAY: return 0;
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
            case CyrLyricFxKeywords.FX_SHADOW: {
                // 影子：0=左上暖光束里的浮尘（集中在光源到画面中部的斜带），1=偶尔从角落飘下的叶影
                if (rnd.nextFloat() < 0.84f) {
                    p.type = 0;
                    p.x = r(0.04f * W, 0.72f * W);
                    p.y = scatter ? r(0.10f * H, H * 0.62f) : r(0.30f * H, H * 0.66f);
                    p.vx = r(4, 16) * d; p.vy = -r(2, 10) * d;
                    p.sway = r(8, 20) * d; p.swayFreq = r(0.4f, 1.2f); p.phase = r(0, 6.28f);
                    p.size = r(1.2f, 3.8f) * d;
                    p.color = rnd.nextFloat() < 0.55f ? 0xFFFFE8B8 : 0xFFFFCF8A;
                    p.alpha = r(0.34f, 0.78f);
                    p.maxLife = scatter ? r(3.0f, 7.0f) : 7.5f;
                    p.life = scatter ? r(0, p.maxLife * 0.55f) : 0f;
                } else {
                    p.type = 1;
                    p.x = r(0.06f * W, 0.44f * W);
                    p.y = scatter ? r(0.06f * H, H * 0.45f) : -18f * d;
                    p.vx = r(6, 20) * d; p.vy = r(14, 30) * d;
                    p.sway = r(12, 30) * d; p.swayFreq = r(0.5f, 1.3f); p.phase = r(0, 6.28f);
                    p.size = r(8f, 15f) * d;
                    p.rot = r(0, 6.28f); p.vr = r(-0.35f, 0.35f);
                    p.color = 0xFF24160F;
                    p.alpha = r(0.22f, 0.38f);
                    p.maxLife = scatter ? r(2.8f, 5.8f) : 6.5f;
                    p.life = scatter ? r(0, p.maxLife * 0.38f) : 0f;
                }
                break;
            }
            case CyrLyricFxKeywords.FX_SUNSET: {
                // 日落：暖金/玫瑰光尘 + 柔和镜头散景
                boolean bokeh = rnd.nextFloat() < 0.26f;
                p.type = bokeh ? 1 : 0;
                p.x = r(0.02f * W, 0.98f * W);
                p.y = scatter ? r(0.08f * H, H * 0.86f) : r(0.25f * H, H * 0.68f);
                p.vx = r(-10, 10) * d; p.vy = -r(4, 20) * d;
                p.sway = r(8, 24) * d; p.swayFreq = r(0.4f, 1.2f); p.phase = r(0, 6.28f);
                p.size = bokeh ? r(5f, 12f) * d : r(1.2f, 4.0f) * d;
                p.color = rnd.nextFloat() < 0.5f ? 0xFFFFE0A0 : 0xFFFFB07A;
                p.alpha = r(0.45f, 0.95f);
                p.maxLife = scatter ? r(2.8f, 7.0f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.50f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_EVENING_GLOW: {
                // 晚霞：玫瑰/暖金浮尘 + 大颗柔焦散景，缓慢上浮
                boolean bokeh = rnd.nextFloat() < 0.30f;
                p.type = bokeh ? 1 : 0;
                p.x = r(0.02f * W, 0.98f * W);
                p.y = scatter ? r(0.10f * H, H * 0.90f) : r(0.35f * H, H * 0.84f);
                p.vx = r(-12, 12) * d; p.vy = -r(4, 22) * d;
                p.sway = r(10, 28) * d; p.swayFreq = r(0.4f, 1.3f); p.phase = r(0, 6.28f);
                p.size = bokeh ? r(5.5f, 13f) * d : r(1.2f, 4.2f) * d;
                p.color = rnd.nextFloat() < 0.52f ? 0xFFFFC2D2 : 0xFFFFD9A0;
                p.alpha = r(0.45f, 0.95f);
                p.maxLife = scatter ? r(3.0f, 7.2f) : 8f;
                p.life = scatter ? r(0, p.maxLife * 0.50f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_DANDELION: {
                // 蒲公英：type 0=带冠毛的完整种子（近景清晰），1=远处小绒絮/逆光光点
                p.type = rnd.nextFloat() < 0.72f ? 0 : 1;
                p.x = scatter ? r(0.02f * W, 1.02f * W) : -r(24, 120) * d;
                p.y = scatter ? r(0.16f * H, 0.94f * H) : r(0.24f * H, 0.92f * H);
                p.vx = r(20, 56) * d; p.vy = -r(3, 26) * d;
                p.sway = r(16, 44) * d; p.swayFreq = r(0.45f, 1.25f); p.phase = r(0, 6.28f);
                p.grav = r(-5, 2) * d;
                p.size = (p.type == 0 ? r(15f, 27f) : r(6f, 11f)) * d;
                p.rot = r(-0.45f, 0.45f); p.vr = r(-0.22f, 0.22f);
                p.alpha = r(0.62f, 0.98f);
                p.maxLife = scatter ? r(4.6f, 9.6f) : 8.4f;
                p.life = scatter ? r(0, p.maxLife * 0.55f) : 0f;
                break;
            }
            case CyrLyricFxKeywords.FX_MIST: {
                // 晨雾：悬浮的细小微雾珠/水汽，近乎静止，仅随雾气缓慢横移
                p.type = rnd.nextFloat() < 0.25f ? 1 : 0;
                p.x = r(0, W);
                p.y = scatter ? r(0.10f * H, 0.95f * H) : r(0.32f * H, 0.92f * H);
                p.vx = r(6, 24) * d; p.vy = r(-8, 5) * d;
                p.sway = r(12, 30) * d; p.swayFreq = r(0.28f, 0.85f); p.phase = r(0, 6.28f);
                p.size = (p.type == 1 ? r(1.2f, 2.8f) : r(3.0f, 8.5f)) * d;
                p.alpha = p.type == 1 ? r(0.18f, 0.38f) : r(0.10f, 0.26f);
                p.maxLife = scatter ? r(4.0f, 9.5f) : 9.0f;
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
            case CyrLyricFxKeywords.FX_SHADOW:
                // 4.2.9：改为整片树冠叶影摇曳，不再发射零散飘落叶/浮尘
                break;
            case CyrLyricFxKeywords.FX_SUNSET:
                // 4.3.2：日落的写实动态背景由底层 CyrSunsetBackdropView 绘制；叠层不发射粒子，避免盖住歌词与控件
                break;
            case CyrLyricFxKeywords.FX_EVENING_GLOW:
                emit(7.0f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_DANDELION:
                emit(4.6f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_MIST:
                emit(5.2f, dt, w, h);
                break;
            case CyrLyricFxKeywords.FX_BIRD:
            case CyrLyricFxKeywords.FX_MILKYWAY:
                break;
            default:
                break;
        }
    }

    // ------------------------------------------------------------ 绘制

    @Override public void invalidate() {
        super.invalidate();
        // 4.1.2: 驱动底栏玻璃 RenderNode 每帧重录，使特效进入折射/色散采样
        CyrGlassEmbed.requestRedraw(this);
    }

    @Override protected void onDraw(Canvas canvas) {
        if (CyrGlassEmbed.shouldSkipStandalone()) return;
        // 4.4.0：日落由底层 CyrSunsetBackdropView 独立绘制，本叠层不再做空重绘/空 invalidate，减少玻璃 RenderNode 重录
        if (!enabled || effect == CyrLyricFxKeywords.FX_NONE || effect == CyrLyricFxKeywords.FX_SUNSET) return;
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
        // 4.2.6：真实大海（天空薄雾 + 远/中/近/前景四层水色渐变）
        oceanSkyGrad = new LinearGradient(0f, 0f, 0f, h,
                new int[]{0x0A0B2440, 0x204A9BC4, 0x2E63BCE0, 0x00000000},
                new float[]{0f, 0.42f, 0.56f, 0.78f}, Shader.TileMode.CLAMP);
        oceanFarGrad = new LinearGradient(0f, h * 0.54f, 0f, h,
                new int[]{0x8C2E80B0, 0xB01B6898, 0xCC0D3A66},
                new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP);
        oceanMidGrad = new LinearGradient(0f, h * 0.58f, 0f, h,
                new int[]{0x9E2174A6, 0xC8155688, 0xD8092C54},
                new float[]{0f, 0.48f, 1f}, Shader.TileMode.CLAMP);
        oceanNearGrad = new LinearGradient(0f, h * 0.68f, 0f, h,
                new int[]{0xB0185E90, 0xCE104874, 0xDE072848},
                new float[]{0f, 0.50f, 1f}, Shader.TileMode.CLAMP);
        oceanForeGrad = new LinearGradient(0f, h * 0.80f, 0f, h,
                new int[]{0xC00E3E68, 0xDE082B4E, 0xEC041A34},
                new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
        // 4.2.8：半透明水体（地平线几乎全透，向近处渐深但不遮死背景）
        oceanBodyGrad = new LinearGradient(0f, h * 0.585f, 0f, h,
                new int[]{0x0874D2EA, 0x2A2FA6C8, 0x552080A8, 0x8E14547C, 0xB80B3154},
                new float[]{0f, 0.12f, 0.42f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        // 纹理分区纵向蒙版（DST_IN）：远区在地平线处淡入、在中段淡出；近区从中段淡入、铺到底
        oceanMaskFar = new LinearGradient(0f, h * 0.585f, 0f, h,
                new int[]{0x00FFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0x00FFFFFF},
                new float[]{0f, 0.055f, 0.28f, 0.58f}, Shader.TileMode.CLAMP);
        oceanMaskNear = new LinearGradient(0f, h * 0.585f, 0f, h,
                new int[]{0x00FFFFFF, 0x00FFFFFF, 0xFFFFFFFF, 0xFFFFFFFF},
                new float[]{0f, 0.20f, 0.55f, 1f}, Shader.TileMode.CLAMP);
        // 4.2.6：日落天空（靛紫 → 玫红 → 橙金 → 地平线暖光）与暗色海面
        sunsetSky = new LinearGradient(0f, 0f, 0f, h,
                new int[]{0x5C14123A, 0x66501C62, 0x72B23A64, 0x7AEC6A4E, 0x66FF9A4A, 0x00FFC27A},
                new float[]{0f, 0.24f, 0.42f, 0.54f, 0.63f, 0.70f}, Shader.TileMode.CLAMP);
        sunsetSeaGrad = new LinearGradient(0f, h * 0.63f, 0f, h,
                new int[]{0xB03A1A3E, 0xCC1E1230, 0xE60A0A1E},
                new float[]{0f, 0.42f, 1f}, Shader.TileMode.CLAMP);
        // 4.2.6：晚霞天空（深靛紫 → 紫罗兰 → 玫红 → 珊瑚 → 暖金余晖）
        glowSky = new LinearGradient(0f, 0f, 0f, h,
                new int[]{0x62120F3A, 0x70501A66, 0x80B23A72, 0x82FF5E7C, 0x66FF9E7A, 0x55FFC48A, 0x00FFD0A0},
                new float[]{0f, 0.24f, 0.44f, 0.58f, 0.69f, 0.77f, 0.86f}, Shader.TileMode.CLAMP);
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
                ensureLightFxShaders();
                if (oceanVariant == 1) {
                    // 4.2.6：真实多峰海浪（Gerstner 波形 + 浪脊碎光 + 白色浪花）
                    drawOceanRealistic(c, w, h, t);
                    break;
                }
                // 旧版：保持原样——经典浅蓝渐变 + 两层正弦海浪（与新版随机交替播放，互不混合）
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
            case CyrLyricFxKeywords.FX_SHADOW: {
                drawShadowBackdrop(c, w, h, t);
                break;
            }
            case CyrLyricFxKeywords.FX_SUNSET: {
                // 4.3.2：不再在本全屏叠层画整幅日落底图，否则会盖住歌词和播放控件；交给底层背景视图
                break;
            }
            case CyrLyricFxKeywords.FX_EVENING_GLOW: {
                drawEveningGlowBackdrop(c, w, h, t);
                break;
            }
            case CyrLyricFxKeywords.FX_DANDELION: {
                drawDandelionBackdrop(c, w, h, t);
                break;
            }
            case CyrLyricFxKeywords.FX_MIST: {
                drawMistBackdrop(c, w, h, t);
                break;
            }
            case CyrLyricFxKeywords.FX_BIRD: {
                drawBirdBackdrop(c, w, h, t);
                break;
            }
            case CyrLyricFxKeywords.FX_MILKYWAY: {
                drawMilkyWayBackdrop(c, w, h, t);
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

    // ------------------------------------------------------------ 4.4.0 新增自然特效：蒲公英 / 晨雾 / 飞鸟 / 银河

    /** 4.4.0：新特效共用的一组单位径向渐变（只创建一次，不随每帧分配）。 */
    private void ensureNatureShaders() {
        if (natureShadersReady) return;
        natureShadersReady = true;
        dandelionSun = new RadialGradient(0f, 0f, 1f,
                new int[]{0x78FFF4C4, 0x42FFE08A, 0x18FFD060, 0x00FFD060},
                new float[]{0f, 0.38f, 0.74f, 1f}, Shader.TileMode.CLAMP);
        dandelionMeadow = new RadialGradient(0f, 0f, 1f,
                new int[]{0x5A76B45C, 0x3659964E, 0x16508A46, 0x00508A46},
                new float[]{0f, 0.42f, 0.76f, 1f}, Shader.TileMode.CLAMP);
        dandelionGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0x7CFFFDF2, 0x34FFFFFF, 0x00FFFFFF},
                new float[]{0f, 0.40f, 1f}, Shader.TileMode.CLAMP);
        dandelionBokeh = new RadialGradient(0f, 0f, 1f,
                new int[]{0x72FFE9A8, 0x34FFD870, 0x00FFD870},
                new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP);
        mistBank = new RadialGradient(0f, 0f, 1f,
                new int[]{0x78E8EEF4, 0x42D8E2EC, 0x18D0DCE8, 0x00D0DCE8},
                new float[]{0f, 0.40f, 0.76f, 1f}, Shader.TileMode.CLAMP);
        mistBankCool = new RadialGradient(0f, 0f, 1f,
                new int[]{0x6CCAD8E6, 0x3AB6C8DC, 0x14A8BCD4, 0x00A8BCD4},
                new float[]{0f, 0.40f, 0.76f, 1f}, Shader.TileMode.CLAMP);
        mistLight = new RadialGradient(0f, 0f, 1f,
                new int[]{0x8CF2F8FF, 0x38E0ECF8, 0x00E0ECF8},
                new float[]{0f, 0.44f, 1f}, Shader.TileMode.CLAMP);
        birdSkyCool = new RadialGradient(0f, 0f, 1f,
                new int[]{0x3E7FB6D8, 0x2876A8CC, 0x1270A0C0, 0x0070A0C0},
                new float[]{0f, 0.42f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        birdSkyWarm = new RadialGradient(0f, 0f, 1f,
                new int[]{0x4CFFD9A8, 0x34FFC08A, 0x18FFAE78, 0x00FFAE78},
                new float[]{0f, 0.42f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        birdSun = new RadialGradient(0f, 0f, 1f,
                new int[]{0x92FFF8E0, 0x48FFE2A8, 0x18FFD080, 0x00FFD080},
                new float[]{0f, 0.34f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        birdCloud = new RadialGradient(0f, 0f, 1f,
                new int[]{0x44FFFFFF, 0x24F8F4EE, 0x10F8F4EE, 0x00F8F4EE},
                new float[]{0f, 0.42f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        milkyCore = new RadialGradient(0f, 0f, 1f,
                new int[]{0x76E8E0FF, 0x46B9A8FF, 0x1E7E74D8, 0x007E74D8},
                new float[]{0f, 0.36f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        milkyCoreCool = new RadialGradient(0f, 0f, 1f,
                new int[]{0x629AD4FF, 0x3476A8F0, 0x165070C8, 0x005070C8},
                new float[]{0f, 0.38f, 0.74f, 1f}, Shader.TileMode.CLAMP);
        milkyNebulaRose = new RadialGradient(0f, 0f, 1f,
                new int[]{0x44FF8AC8, 0x1EFF6EB0, 0x00FF6EB0},
                new float[]{0f, 0.46f, 1f}, Shader.TileMode.CLAMP);
        milkyNebulaBlue = new RadialGradient(0f, 0f, 1f,
                new int[]{0x426AA8FF, 0x1E4C88E8, 0x004C88E8},
                new float[]{0f, 0.46f, 1f}, Shader.TileMode.CLAMP);
        milkyDust = new RadialGradient(0f, 0f, 1f,
                new int[]{0xB8040614, 0x74040614, 0x28040614, 0x00040614},
                new float[]{0f, 0.42f, 0.76f, 1f}, Shader.TileMode.CLAMP);
    }

    /** 银河：固定种子的 128 颗星（沿银道带分布，含少量暖金/蓝白亮星），位置不变只随 t 闪烁。 */
    private void ensureMilkyWayStars() {
        if (mwStarsReady) return;
        mwStarsReady = true;
        Random r = new Random(20270102L);
        for (int i = 0; i < MW_STAR_N; i++) {
            float u = r.nextFloat() * 1.46f - 0.23f;
            // 三个均匀随机数相加近似高斯，让星点集中在银道带中线附近
            float g = (r.nextFloat() + r.nextFloat() + r.nextFloat() - 1.5f);
            float spread = g * 0.105f;
            float bx = u;
            float by = 0.86f - 0.70f * u;
            // 银道方向 (1, -0.70)，法线方向 (0.70, 1) 归一化后近似 (0.573, 0.819)
            float x = bx + 0.573f * spread;
            float y = by + 0.819f * spread;
            x = x - (float) Math.floor(x);
            y = y - (float) Math.floor(y);
            mwStarX[i] = x;
            mwStarY[i] = y;
            mwStarPhase[i] = r.nextFloat() * 6.2832f;
            mwStarSize[i] = 0.65f + (float) Math.pow(r.nextFloat(), 3.0) * 3.15f;
            int kind = r.nextInt(3);
            mwStarKind[i] = kind;
            mwStarColor[i] = kind == 1 ? 0xFFFFE2B4 : (kind == 2 ? 0xFFB9C8FF : 0xFFEAF2FF);
        }
    }

    /** 蒲公英：逆光金绿草甸 + 柔和太阳光 + 底部草叶剪影（粒子层再画带冠毛的蒲公英种子）。 */
    private void drawDandelionBackdrop(Canvas c, int w, int h, float t) {
        ensureNatureShaders();
        float d = density;
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setXfermode(null);
        fill.setColor(0x10FFF0B8);
        c.drawRect(0f, 0f, w, h, fill);
        fill.setColor(0xFFFFFFFF);
        fill.setXfermode(xferAdd);
        float breath = 0.78f + 0.08f * (float) Math.sin(t * 0.72f);
        drawUnitGlow(c, dandelionSun, w * 0.17f, h * 0.10f, w * 0.70f, h * 0.36f, breath);
        drawUnitGlow(c, dandelionSun, w * 0.86f, h * 0.20f, w * 0.40f, h * 0.22f, 0.34f);
        fill.setXfermode(null);
        drawUnitGlow(c, dandelionMeadow, w * 0.50f, h * 1.04f, w * 0.98f, h * 0.42f, 0.68f);
        drawUnitGlow(c, dandelionMeadow, w * 0.08f, h * 0.98f, w * 0.56f, h * 0.30f, 0.36f);
        // 草丛间漏出的逆光圆斑
        for (int i = 0; i < 8; i++) {
            float x = w * (0.11f + 0.108f * i) + (float) Math.sin(t * 0.55f + i * 1.7f) * w * 0.012f;
            float y = h * (0.22f + 0.085f * (i % 4)) + (float) Math.cos(t * 0.47f + i * 1.1f) * h * 0.010f;
            float r = (18f + 5.5f * (i % 4)) * d;
            float a = 0.18f + 0.10f * (float) Math.sin(t * 0.8f + i * 1.3f);
            drawUnitGlow(c, dandelionBokeh, x, y, r, r, a);
        }
        // 底部两侧草叶剪影（只占底部边缘，不遮控制按钮）
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeCap(Paint.Cap.ROUND);
        stroke.setStrokeJoin(Paint.Join.ROUND);
        for (int i = 0; i < 14; i++) {
            boolean leftSide = i < 7;
            int k = leftSide ? i : i - 7;
            float x = leftSide ? w * (0.01f + 0.026f * k) : w * (0.99f - 0.026f * k);
            float len = h * (0.070f + 0.015f * (k % 4));
            float sway = (float) Math.sin(t * 1.15f + i * 0.8f) * len * 0.10f;
            stroke.setColor(withAlpha(0xFF3E7A45, 0.20f + 0.05f * (k % 3)));
            stroke.setStrokeWidth(Math.max(1.2f * d, 2.0f * d));
            path.reset();
            path.moveTo(x, h * 1.01f);
            path.quadTo(x + sway * 0.35f, h * 1.01f - len * 0.55f, x + sway, h * 1.01f - len);
            c.drawPath(path, stroke);
        }
    }

    /** 晨雾：多层半透明雾气团沿水平缓慢漂移，冷灰蓝为主、顶部带一点清晨天光。 */
    private void drawMistBackdrop(Canvas c, int w, int h, float t) {
        ensureNatureShaders();
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setXfermode(null);
        fill.setColor(0x1A3B4856);
        c.drawRect(0f, 0f, w, h, fill);
        fill.setColor(0xFFFFFFFF);
        fill.setXfermode(xferAdd);
        drawUnitGlow(c, mistLight, w * 0.70f, h * 0.03f, w * 0.78f, h * 0.34f,
                0.25f + 0.04f * (float) Math.sin(t * 0.42f));
        drawUnitGlow(c, mistLight, w * 0.16f, h * 0.14f, w * 0.46f, h * 0.20f, 0.12f);
        fill.setXfermode(null);
        // 8 层大雾团：越往下越厚，但透明度都克制，保证歌词可读
        for (int i = 0; i < 8; i++) {
            float ry = h * (0.042f + 0.026f * ((i * 3) % 4) / 3f);
            float y = h * (0.14f + 0.105f * i) + (float) Math.sin(t * 0.22f + i * 1.7f) * h * 0.016f;
            float cx = w * 0.5f
                    + (float) Math.sin(t * (0.080f + 0.016f * i) + i * 1.31f) * w * 0.37f
                    + w * 0.075f * (float) Math.cos(i * 2.1f);
            float rx = w * (0.46f + 0.11f * ((i * 5) % 3));
            float a = (0.23f + 0.12f * ((i * 7) % 4) / 3f)
                    * (0.88f + 0.12f * (float) Math.sin(t * 0.33f + i));
            drawUnitGlow(c, (i & 1) == 0 ? mistBank : mistBankCool, cx, y, rx, ry, a);
        }
        // 上方几条更薄、更长的雾丝
        for (int i = 0; i < 5; i++) {
            float x = w * (0.15f + 0.20f * i) + (float) Math.sin(t * 0.12f + i * 1.9f) * w * 0.14f;
            float y = h * (0.27f + 0.125f * i) + (float) Math.cos(t * 0.18f + i * 0.7f) * h * 0.012f;
            drawUnitGlow(c, mistBank, x, y, w * 0.30f, h * 0.026f,
                    0.26f + 0.08f * (float) Math.sin(t * 0.41f + i * 1.2f));
        }
    }

    /** 飞鸟：柔和清晨/黄昏天空 + 低空暖阳光 + 三群排成 V 字/人字的海鸥剪影横掠。 */
    private void drawBirdBackdrop(Canvas c, int w, int h, float t) {
        ensureNatureShaders();
        ensureSoftShaders();
        float d = density;
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setXfermode(null);
        fill.setColor(0x1CFFEAD0);
        c.drawRect(0f, 0f, w, h, fill);
        fill.setColor(0xFFFFFFFF);
        drawUnitGlow(c, birdSkyCool, w * 0.28f, h * 0.02f, w * 0.92f, h * 0.48f, 0.54f);
        drawUnitGlow(c, birdSkyWarm, w * 0.72f, h * 0.80f, w * 0.96f, h * 0.48f, 0.48f);
        float sunPulse = 0.62f + 0.06f * (float) Math.sin(t * 0.82f);
        drawUnitGlow(c, birdSun, w * 0.76f, h * 0.44f, w * 0.38f, h * 0.16f, sunPulse);
        drawUnitGlow(c, birdSun, w * 0.76f, h * 0.44f, w * 0.11f, h * 0.060f, 0.82f);
        // 远处柔和云带
        float c1 = (float) Math.sin(t * 0.075f);
        float c2 = (float) Math.sin(t * 0.062f + 1.2f);
        drawUnitGlow(c, cloudPuff, w * 0.32f + c1 * w * 0.025f, h * 0.30f, w * 0.36f, h * 0.052f, 0.32f);
        drawUnitGlow(c, cloudPuff, w * 0.74f - c2 * w * 0.022f, h * 0.55f, w * 0.30f, h * 0.044f, 0.26f);
        drawUnitGlow(c, cloudPuff, w * 0.19f, h * 0.65f, w * 0.27f, h * 0.036f, 0.20f);
        // 三群飞鸟：近景 7 只，中景 6 只，远景 5 只
        for (int f = 0; f < 3; f++) {
            float dir = f == 1 ? -1f : 1f;
            float speed = (f == 0 ? 46f : (f == 1 ? 35f : 25f)) * d;
            float span = w + 260f * d;
            float raw = (t * speed + w * (0.64f + 0.19f * f)) % span;
            if (raw < 0f) raw += span;
            float cx = raw - 130f * d;
            if (dir < 0f) cx = w - cx;
            float cy = h * (0.24f + 0.085f * f) + (float) Math.sin(t * 0.33f + f * 1.9f) * h * 0.024f;
            float baseSize = (f == 0 ? 15f : (f == 1 ? 11.5f : 8.5f)) * d;
            int count = 7 - f;
            for (int j = 0; j < count; j++) {
                float side = j == 0 ? 0f : ((j & 1) == 1 ? -1f : 1f);
                int row = (j + 1) / 2;
                float offBack = row * baseSize * 2.55f;
                float offSide = side * row * baseSize * 1.85f
                        + (float) Math.sin(t * 0.8f + j * 2.3f + f) * baseSize * 0.50f;
                float bx = cx - dir * offBack;
                float by = cy + offSide + (float) Math.sin(t * 1.2f + j * 1.1f) * baseSize * 0.28f;
                float sz = baseSize * (0.82f + 0.18f * (float) Math.sin(j * 1.7f + f));
                float flap = (float) Math.sin(t * (f == 0 ? 5.0f : 5.7f) + j * 1.35f + f * 2.1f);
                float alpha = (f == 0 ? 0.78f : (f == 1 ? 0.66f : 0.54f))
                        * (0.90f + 0.10f * (float) Math.cos(t * 1.1f + j));
                drawBirdShape(c, bx, by, sz, flap, alpha, dir);
            }
        }
    }

    /** 4.4.0：海鸥/飞鸟剪影。大鸟用两片弯曲翼面 + 小身体，小鸟用两段弧线，扇翅由 flap(-1..1) 驱动。 */
    private void drawBirdShape(Canvas c, float x, float y, float sz, float flap, float alpha, float dir) {
        if (alpha <= 0.01f || sz <= 0.1f) return;
        float d = density;
        float tipY = -sz * (0.28f + 0.40f * flap);
        float midY = -sz * (0.02f + 0.10f * flap);
        c.save();
        c.translate(x, y);
        c.scale(dir, 1f);
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setXfermode(null);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setShader(null);
        stroke.setXfermode(null);
        if (sz < 10f * d) {
            stroke.setColor(withAlpha(0xFF241E2A, alpha * 0.92f));
            stroke.setStrokeWidth(Math.max(1.25f * d, sz * 0.15f));
            stroke.setStrokeCap(Paint.Cap.ROUND);
            stroke.setStrokeJoin(Paint.Join.ROUND);
            path.reset();
            path.moveTo(-sz * 1.05f, tipY);
            path.quadTo(-sz * 0.45f, midY, 0f, 0f);
            path.quadTo(sz * 0.45f, midY, sz * 1.05f, tipY);
            c.drawPath(path, stroke);
            c.restore();
            return;
        }
        // 左翼
        path.reset();
        path.moveTo(0f, 0f);
        path.quadTo(-sz * 0.50f, tipY * 0.55f + midY * 0.30f, -sz * 1.08f, tipY);
        path.quadTo(-sz * 0.52f, tipY * 0.54f + midY * 0.45f + sz * 0.10f, -sz * 0.06f, sz * 0.16f);
        path.close();
        fill.setColor(withAlpha(0xFF241D29, alpha));
        c.drawPath(path, fill);
        // 右翼
        path.reset();
        path.moveTo(0f, 0f);
        path.quadTo(sz * 0.50f, tipY * 0.55f + midY * 0.30f, sz * 1.08f, tipY);
        path.quadTo(sz * 0.52f, tipY * 0.54f + midY * 0.45f + sz * 0.10f, sz * 0.06f, sz * 0.16f);
        path.close();
        c.drawPath(path, fill);
        // 小身体/尾
        c.drawOval(-sz * 0.105f, -sz * 0.06f, sz * 0.105f, sz * 0.34f, fill);
        // 翼上缘暖色逆光边
        stroke.setColor(withAlpha(0xFFFFD9B0, alpha * 0.26f));
        stroke.setStrokeWidth(Math.max(0.75f * d, sz * 0.055f));
        stroke.setStrokeCap(Paint.Cap.ROUND);
        path.reset();
        path.moveTo(-sz * 0.90f, tipY * 0.90f);
        path.quadTo(-sz * 0.38f, midY * 0.65f, 0f, -sz * 0.03f);
        path.quadTo(sz * 0.38f, midY * 0.65f, sz * 0.90f, tipY * 0.90f);
        c.drawPath(path, stroke);
        c.restore();
    }

    /** 银河：斜贯画面的银白/蓝紫光带 + 暗尘埃带 + 128 颗闪烁星点（全部程序化固定布局）。 */
    private void drawMilkyWayBackdrop(Canvas c, int w, int h, float t) {
        ensureNatureShaders();
        ensureMilkyWayStars();
        ensureStarShaders();
        float d = density;
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setXfermode(null);
        fill.setColor(0x33050A20);
        c.drawRect(0f, 0f, w, h, fill);
        fill.setColor(0xFFFFFFFF);
        c.save();
        c.translate(w * 0.50f, h * 0.50f);
        c.rotate(-36f);
        drawUnitGlow(c, milkyCore, 0f, 0f, w * 0.95f, h * 0.135f, 0.56f);
        drawUnitGlow(c, milkyCoreCool, -w * 0.08f, 0f, w * 0.70f, h * 0.095f, 0.44f);
        drawUnitGlow(c, milkyCore, w * 0.12f, 0f, w * 0.48f, h * 0.075f, 0.42f);
        drawUnitGlow(c, milkyNebulaRose, -w * 0.22f, -h * 0.02f, w * 0.30f, h * 0.055f, 0.46f);
        drawUnitGlow(c, milkyNebulaBlue, w * 0.30f, h * 0.015f, w * 0.34f, h * 0.060f, 0.42f);
        fill.setXfermode(xferAdd);
        drawUnitGlow(c, milkyCore, w * 0.03f, 0f, w * 0.30f, h * 0.032f,
                0.36f + 0.05f * (float) Math.sin(t * 0.65f));
        fill.setXfermode(null);
        // 暗尘埃带：在亮带内部切出层次，不发灰
        for (int k = 0; k < 5; k++) {
            float u = -0.34f + 0.17f * k;
            drawUnitGlow(c, milkyDust, w * u, h * ((k & 1) == 0 ? -0.015f : 0.018f),
                    w * 0.30f, h * 0.014f, 0.36f);
        }
        c.restore();
        // 星点：固定位置，按相位闪烁
        fill.setXfermode(xferAdd);
        for (int i = 0; i < MW_STAR_N; i++) {
            float x = mwStarX[i] * w;
            float y = mwStarY[i] * h;
            float tw = 0.55f + 0.45f * (float) Math.sin(t * (1.1f + 0.27f * (i % 5)) + mwStarPhase[i]);
            float a = 0.30f + 0.70f * tw;
            float sz = mwStarSize[i] * d;
            int kind = mwStarKind[i];
            Shader glow = kind == 1 ? starWarmGlow : starCoolGlow;
            if (mwStarSize[i] > 2.05f) {
                drawUnitGlow(c, glow, x, y, sz * 5.2f, sz * 5.2f, a * 0.34f);
                drawUnitGlow(c, starWhite, x, y, sz * 0.85f, sz * 0.85f, a * 0.95f);
                drawSparkle(c, x, y, sz * 1.85f, 0f, withAlpha(0xFFFFFFFF, a * 0.34f));
            } else {
                drawSparkle(c, x, y, sz * 1.55f, 0f, withAlpha(mwStarColor[i], a * 0.90f));
                if (sz > 1.35f) {
                    drawUnitGlow(c, glow, x, y, sz * 2.4f, sz * 2.4f, a * 0.26f);
                }
            }
        }
        fill.setXfermode(null);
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

    // ------------------------------------------------------------ 4.2.6 真实光影场景
    /** 加载 assets/cyr_fx 下的三张纹理（表面水纹 / 焦散光网 / 真实泡沫）；失败则回退纯渐变。 */
    private void ensureOceanTextureShaders() {
        if (oceanTexTried) return;
        oceanTexTried = true;
        try {
            android.content.res.AssetManager am = getContext().getAssets();
            BitmapFactory.Options opt = new BitmapFactory.Options();
            opt.inScaled = false;
            opt.inPreferredConfig = Bitmap.Config.ARGB_8888;
            // 4.2.9：Android 13 以下回退路径也改用新版有机泡沫/折射焦散贴图，不再使用旧版噪点水面图
            oceanSurfaceShader = null;
            oceanCausticBmp = decodeOceanTex(am, "cyr_fx/ocean_caustic_flow.png", opt);
            if (oceanCausticBmp != null) {
                oceanCausticShader = new BitmapShader(oceanCausticBmp,
                        Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
            }
            oceanFoamBmp = decodeOceanTex(am, "cyr_fx/ocean_foam_swirl.png", opt);
            if (oceanFoamBmp != null) {
                oceanFoamShader = new BitmapShader(oceanFoamBmp,
                        Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
            }
        } catch (Throwable ignored) {
        }
    }

    private static Bitmap decodeOceanTex(android.content.res.AssetManager am, String path,
                                         BitmapFactory.Options opt) {
        InputStream in = null;
        try {
            in = am.open(path);
            return BitmapFactory.decodeStream(in, null, opt);
        } catch (Throwable ignored) {
            return null;
        } finally {
            try { if (in != null) in.close(); } catch (Throwable ignored) {}
        }
    }


    /**
     * 4.2.8 新版大海：单块连续透视海面（不是叠起来的 5 层色块）。
     * - 水体用半透明渐变，背景和界面能透过来；
     * - 真实水面/焦散/泡沫三张位图纹理整体铺在同一个裁剪面内，各自滚动，不形成横向分层；
     * - 波场用共享世界坐标的多分量波函数，在所有深度行上求同一个波面：
     *   波峰随相位向近处推进，横向波长从远到近逐渐变大，整片海面动态连贯；
     * - 每行按波面法线朝向逐段提亮（Additive 镜面反光），浪尖叠真实泡沫。
     */
    private void drawOceanRealistic(Canvas c, int w, int h, float t) {
        float d = density;
        ensureGradients(w, h);
        ensureLightFxShaders();
        float hy = h * 0.585f;
        float seaH = h - hy;

        // 4.3.0：新版大海改用写实海浪纹理 + 64x64 连续网格波场变形（全 Android 版本一致）
        if (!oceanGlTried) {
            oceanGlTried = true;
            try {
                oceanGlShader = CyrOceanShader.create(getContext().getAssets());
            } catch (Throwable ignored) {
                oceanGlShader = null;
            }
        }
        if (oceanGlShader != null) {
            try {
                fill.setStyle(Paint.Style.FILL);
                fill.setXfermode(null);
                fill.setShader(oceanSkyGrad);
                fill.setAlpha(255);
                c.drawRect(0f, 0f, w, hy + 2f * d, fill);
                fill.setShader(null);
                fill.setXfermode(xferAdd);
                float hb = 0.90f + 0.10f * (float) Math.sin(t * 0.8f);
                drawUnitGlow(c, oceanHorizonGlow, w * 0.50f, hy, w * 0.92f, h * 0.085f, 0.34f * hb);
                drawUnitGlow(c, oceanHorizonGlow, w * 0.22f, hy - 10f * d, w * 0.52f, h * 0.045f, 0.14f * hb);
                fill.setXfermode(null);
                CyrOceanShader.draw(oceanGlShader, c, w, h, hy, seaH, t);
                // 海平线薄雾收边
                fill.setXfermode(xferAdd);
                fill.setStyle(Paint.Style.FILL);
                drawUnitGlow(c, oceanHorizonGlow, w * 0.50f, hy + 2f * d, w * 0.78f, 14f * d, 0.22f * hb);
                drawUnitGlow(c, oceanHorizonGlow, w * 0.18f, hy + 4f * d, w * 0.45f, 10f * d, 0.10f);
                fill.setXfermode(null);
                fill.setShader(null);
                fill.setAlpha(255);
                stroke.setShader(null);
                stroke.setAlpha(255);
                stroke.setStyle(Paint.Style.STROKE);
                return;
            } catch (Throwable ignored) {
                oceanGlShader = null;
            }
        }

        ensureOceanTextureShaders();

        // 1) 海平线上方的薄雾（无硬边、低透明度）
        fill.setStyle(Paint.Style.FILL);
        fill.setXfermode(null);
        fill.setShader(oceanSkyGrad);
        fill.setAlpha(255);
        c.drawRect(0f, 0f, w, hy + 2f * d, fill);
        fill.setShader(null);
        fill.setXfermode(xferAdd);
        float hb = 0.90f + 0.10f * (float) Math.sin(t * 0.8f);
        drawUnitGlow(c, oceanHorizonGlow, w * 0.50f, hy, w * 0.92f, h * 0.085f, 0.34f * hb);
        drawUnitGlow(c, oceanHorizonGlow, w * 0.22f, hy - 10f * d, w * 0.52f, h * 0.045f, 0.14f * hb);
        fill.setXfermode(null);

        // 2) 连续海面路径（远处只有很细的起伏，避免一条硬直线把画面切开）
        buildOceanSurfacePath(path, w, h, t, hy);

        // 3) 半透明水体底色
        fill.setShader(oceanBodyGrad);
        fill.setAlpha(255);
        c.drawPath(path, fill);
        fill.setShader(null);

        c.save();
        c.clipPath(path);

        // 4-5) 真实纹理分区：远区（密/小）与近区（大/疏）各在 saveLayer 内铺表面水纹+焦散光网+泡沫，
        //      再用纵向渐变蒙版 DST_IN 交叉淡入淡出——既有透视缩放，又没有任何横向分层硬边。
        drawOceanTextureZone(c, w, h, t, hy, seaH, false);
        drawOceanTextureZone(c, w, h, t, hy, seaH, true);

        // 6) 连续透视波场：同一个世界空间波面在各深度行的投影与反光（核心动态）
        drawOceanWaveField(c, w, h, t, hy, seaH);

        // 8) 海面中央的天空反光碎金（半透明小高光，不遮背景）
        fill.setXfermode(xferAdd);
        for (int i = 0; i < 9; i++) {
            float fi = i;
            float yy = hy + seaH * (0.045f + fi * 0.098f);
            if (yy > h * 0.99f) break;
            float xx = w * (0.53f + 0.02f * (float) Math.sin(i * 1.7f))
                    + (float) Math.sin(t * 1.25f + fi * 1.63f) * w * (0.012f + 0.006f * fi);
            float aa = 0.24f / (1f + fi * 0.30f)
                    * (0.62f + 0.38f * (float) Math.sin(t * 2.1f + fi * 1.3f));
            drawUnitGlow(c, oceanGlint, xx, yy, w * (0.022f + 0.018f * fi),
                    (1.0f + 0.55f * fi) * d, aa);
        }
        c.restore();

        // 9) 海平线薄雾 / 潮光（收边柔和，让海与上方内容自然接上）
        fill.setXfermode(xferAdd);
        fill.setStyle(Paint.Style.FILL);
        drawUnitGlow(c, oceanHorizonGlow, w * 0.50f, hy + 2f * d, w * 0.78f, 14f * d, 0.24f * hb);
        drawUnitGlow(c, oceanHorizonGlow, w * 0.18f, hy + 4f * d, w * 0.45f, 10f * d, 0.12f);
        fill.setXfermode(null);
        fill.setShader(null);
        fill.setAlpha(255);
        stroke.setShader(null);
        stroke.setAlpha(255);
        stroke.setStyle(Paint.Style.STROKE);
    }

    /** 海面顶部轮廓：只带极小的远处起伏，不是水平硬切线。 */
    private void buildOceanSurfacePath(Path p, int w, int h, float t, float hy) {
        float d = density;
        p.reset();
        int n = 28;
        for (int i = 0; i <= n; i++) {
            float x = w * i / n;
            float ph = x / w * 6.2831855f;
            float y = hy + (0.85f * (float) Math.sin(ph * 2.3f - t * 0.75f)
                    + 0.55f * (float) Math.sin(ph * 5.1f + t * 1.05f)) * d;
            if (i == 0) p.moveTo(x, y); else p.lineTo(x, y);
        }
        p.lineTo(w, h * 1.02f);
        p.lineTo(0f, h * 1.02f);
        p.close();
    }

    /** 计算世界空间波面某一点的 (高度, 横向斜率)。所有行共用同一波场，动态连贯不跳层。 */
    private static float oceanWaveHeight(float u, float v, float t) {
        float ph = -0.72f * t;
        float h = 1.00f * (float) Math.sin(2.8f * u + 1.9f * v + ph * 1.9f + 0.30f)
                + 0.55f * (float) Math.sin(-1.7f * u + 2.8f * v + ph * 2.4f + 1.90f)
                + 0.30f * (float) Math.sin(5.1f * u + 4.2f * v + ph * 3.1f + 4.20f)
                + 0.42f * (float) Math.sin(1.1f * u + 5.5f * v + ph * 3.4f + 2.60f)
                + 0.14f * (float) Math.sin(-7.4f * u + 8.0f * v + ph * 4.3f + 5.00f);
        return h * 0.4149f; // 归一化（1+0.55+0.30+0.42+0.14=2.41）
    }

    private static float oceanWaveSlopeU(float u, float v, float t) {
        float ph = -0.72f * t;
        return 0.4149f * (
                2.8f * 1.00f * (float) Math.cos(2.8f * u + 1.9f * v + ph * 1.9f + 0.30f)
                - 1.7f * 0.55f * (float) Math.cos(-1.7f * u + 2.8f * v + ph * 2.4f + 1.90f)
                + 5.1f * 0.30f * (float) Math.cos(5.1f * u + 4.2f * v + ph * 3.1f + 4.20f)
                + 1.1f * 0.42f * (float) Math.cos(1.1f * u + 5.5f * v + ph * 3.4f + 2.60f)
                - 7.4f * 0.14f * (float) Math.cos(-7.4f * u + 8.0f * v + ph * 4.3f + 5.00f));
    }

    /**
     * 单个深度区的纹理层（saveLayer + 纵向 DST_IN 蒙版）：
     * 把真实水面贴图、焦散折射贴图和真实泡沫贴图按该区的透视尺度与漂移速度画进离屏层，
     * 再用 oceanMaskFar / oceanMaskNear 做平滑淡入淡出，远区与近区交叉过渡，没有横向硬边。
     */
    private void drawOceanTextureZone(Canvas c, int w, int h, float t, float hy, float seaH,
                                      boolean nearZone) {
        float d = density;
        float top = nearZone ? hy + seaH * 0.16f : hy;
        c.saveLayer(0f, top, w, h, null);
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setColor(0xFFFFFFFF);
        fill.setAlpha(255);
        fill.setXfermode(null);

        if (!nearZone) {
            // 远区：更密更小，靠近地平线只留淡淡水色纹理
            if (oceanSurfaceShader != null) {
                float tw = w * 0.52f, th = tw * 0.36f;
                setOceanTexMatrix(oceanSurfaceShader, tw, th, -t * 12f * d, hy + t * 8f * d);
                fill.setShader(oceanSurfaceShader);
                fill.setAlpha(56);
                c.drawRect(0f, hy, w, h, fill);
            }
            if (oceanCausticShader != null) {
                float tw = w * 0.34f, th = tw * 0.36f;
                setOceanTexMatrix(oceanCausticShader, tw, th, -t * 9f * d, hy + t * 6f * d);
                fill.setXfermode(xferAdd);
                fill.setShader(oceanCausticShader);
                fill.setAlpha(74);
                c.drawRect(0f, hy, w, h, fill);
                float tw2 = w * 0.60f, th2 = tw2 * 0.40f;
                setOceanTexMatrix(oceanCausticShader, tw2, th2, t * 6f * d, hy - t * 5f * d);
                fill.setAlpha(46);
                c.drawRect(0f, hy, w, h, fill);
                fill.setXfermode(null);
            }
            if (oceanFoamShader != null) {
                float tw = w * 0.42f, th = tw * 0.36f;
                setOceanTexMatrix(oceanFoamShader, tw, th, -t * 18f * d, hy + t * 10f * d);
                fill.setXfermode(xferAdd);
                fill.setShader(oceanFoamShader);
                fill.setAlpha(24);
                c.drawRect(0f, hy, w, h, fill);
                fill.setXfermode(null);
            }
        } else {
            // 近区：更大更舒展，接近镜头的水面纹理与焦散
            if (oceanSurfaceShader != null) {
                float tw = w * 1.05f, th = tw * 0.42f;
                setOceanTexMatrix(oceanSurfaceShader, tw, th, -t * 28f * d, hy + t * 20f * d);
                fill.setShader(oceanSurfaceShader);
                fill.setAlpha(46);
                c.drawRect(0f, hy, w, h, fill);
            }
            if (oceanCausticShader != null) {
                float tw = w * 0.82f, th = tw * 0.42f;
                setOceanTexMatrix(oceanCausticShader, tw, th, -t * 17f * d, hy + t * 13f * d);
                fill.setXfermode(xferAdd);
                fill.setShader(oceanCausticShader);
                fill.setAlpha(76);
                c.drawRect(0f, hy, w, h, fill);
                float tw2 = w * 1.42f, th2 = tw2 * 0.48f;
                setOceanTexMatrix(oceanCausticShader, tw2, th2, t * 11f * d, hy - t * 9f * d);
                fill.setAlpha(46);
                c.drawRect(0f, hy, w, h, fill);
                fill.setXfermode(null);
            }
            if (oceanFoamShader != null) {
                float tw = w * 0.96f, th = tw * 0.42f;
                setOceanTexMatrix(oceanFoamShader, tw, th, -t * 38f * d, hy + t * 26f * d);
                fill.setXfermode(xferAdd);
                fill.setShader(oceanFoamShader);
                fill.setAlpha(26);
                c.drawRect(0f, hy, w, h, fill);
                fill.setXfermode(null);
            }
        }

        // DST_IN 纵向蒙版：让本区纹理平滑淡入/淡出
        fill.setShader(nearZone ? oceanMaskNear : oceanMaskFar);
        fill.setXfermode(xferDstIn);
        fill.setAlpha(255);
        c.drawRect(0f, hy, w, h, fill);
        fill.setXfermode(null);
        fill.setShader(null);
        c.restore();
    }

    private void setOceanTexMatrix(BitmapShader shader, float tileW, float tileH,
                                   float tx, float ty) {
        oceanTexMatrix.reset();
        oceanTexMatrix.setScale(Math.max(1f, tileW) / 512f, Math.max(1f, tileH) / 512f);
        oceanTexMatrix.postTranslate(tx, ty);
        shader.setLocalMatrix(oceanTexMatrix);
    }

    /**
     * 连续波面反光绘制：
     * 从远到近取 19 个深度行，每行都采样同一个世界空间波函数，按透视变疏/振幅变大；
     * 斜率朝向光线的区段画成 Additive 软光+细亮线，浪尖叠泡沫光团。
     */
    private void drawOceanWaveField(Canvas c, int w, int h, float t, float hy, float seaH) {
        float d = density;
        final int rows = 26;
        float step = Math.max(4.2f * d, w / 150f);
        int n = Math.min(198, Math.max(24, (int) (w / step)));

        fill.setStyle(Paint.Style.FILL);
        fill.setXfermode(xferAdd);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeCap(Paint.Cap.ROUND);
        stroke.setShader(null);

        for (int r = 0; r < rows; r++) {
            float pf = rows > 1 ? (float) r / (rows - 1) : 1f;
            float p = (float) Math.pow(pf, 1.45f);        // 远处行距密、近处行距疏
            float rowY = hy + seaH * p;
            if (rowY > h + 4f * d) break;

            float v = 0.30f + 4.60f * p;
            float worldW = 5.60f * (1f - 0.78f * p);      // 远处横向可视世界宽度更大 → 更多波纹
            float uStepPerX = worldW / w;
            float ampPx = (1.0f + 32f * (float) Math.pow(p, 1.45f)) * d;
            float rowVis = 0.16f + 0.84f * p;
            if (p < 0.035f) rowVis *= 0.55f;

            oceanWaveAux.reset();
            float prevX = 0f;
            for (int i = 0; i <= n; i++) {
                float x = w * i / n;
                float u = (x / w - 0.5f) * worldW;
                float hh = oceanWaveHeight(u, v, t);
                float y = rowY - hh * ampPx;
                oceanRowY[i] = y;
                oceanRowH[i] = hh;
                if (i == 0) oceanWaveAux.moveTo(x, y); else oceanWaveAux.lineTo(x, y);
                prevX = x;
            }

            // 整条波面的柔光起伏（很淡，提供连续水体体积感）
            stroke.setColor(withAlpha(0xCFEAFF, 0.075f * rowVis));
            stroke.setStrokeWidth(Math.max(2.0f * d, ampPx * 0.52f));
            c.drawPath(oceanWaveAux, stroke);

            // 细分明暗段：朝光坡面分三档提亮，背光坡面用深蓝压暗（同一波场的连续明暗，不是分层色块）
            path2.reset();
            boltMain.reset();
            boltBranch.reset();
            oceanWaveDark.reset();
            for (int i = 0; i < n; i++) {
                float x0 = w * i / n;
                float x1 = w * (i + 1) / n;
                float xm = (x0 + x1) * 0.5f;
                float um = (xm / w - 0.5f) * worldW;
                float hm = oceanWaveHeight(um, v, t);
                float slopeU = oceanWaveSlopeU(um, v, t);
                float lit = -slopeU + 0.22f * hm;
                if (lit < -0.28f) {
                    oceanWaveDark.moveTo(x0, oceanRowY[i]);
                    oceanWaveDark.lineTo(x1, oceanRowY[i + 1]);
                } else if (lit > 0.05f) {
                    if (lit > 1.25f) {
                        boltBranch.moveTo(x0, oceanRowY[i]);
                        boltBranch.lineTo(x1, oceanRowY[i + 1]);
                    } else if (lit > 0.55f) {
                        boltMain.moveTo(x0, oceanRowY[i]);
                        boltMain.lineTo(x1, oceanRowY[i + 1]);
                    } else {
                        path2.moveTo(x0, oceanRowY[i]);
                        path2.lineTo(x1, oceanRowY[i + 1]);
                    }
                }
            }
            // 背光坡面深蓝暗部（正常混合，轻压背景，形成波谷体积）
            stroke.setColor(withAlpha(0x061B32, 0.18f * rowVis));
            stroke.setStrokeWidth(Math.max(1.6f * d, (2.2f + 2.6f * p) * d));
            c.drawPath(oceanWaveDark, stroke);
            // 朝光坡面三档反光（Additive 已在 fill 上，但 stroke 需要自己的 xfermode）
            stroke.setXfermode(xferAdd);
            stroke.setColor(withAlpha(0xD6F1FF, 0.13f * rowVis));
            stroke.setStrokeWidth(Math.max(1.8f * d, (2.4f + 3.5f * p) * d));
            c.drawPath(path2, stroke);
            stroke.setColor(withAlpha(0xE8F8FF, 0.28f * rowVis));
            stroke.setStrokeWidth(Math.max(1.1f * d, (1.1f + 1.5f * p) * d));
            c.drawPath(boltMain, stroke);
            stroke.setColor(withAlpha(0xFFFFFFFF, 0.62f * rowVis));
            stroke.setStrokeWidth(Math.max(0.8f * d, (0.75f + 0.5f * p) * d));
            c.drawPath(boltBranch, stroke);
            stroke.setXfermode(null);

            // 浪尖泡沫光团：局部高点且高度足够才点，数量稀少
            if (p > 0.16f) {
                int foamDrawn = 0;
                for (int i = 1; i < n && foamDrawn < 3; i++) {
                    float hm = oceanRowH[i];
                    if (hm > 0.56f && hm > oceanRowH[i - 1] && hm >= oceanRowH[i + 1]) {
                        float x = w * i / n;
                        float y = oceanRowY[i];
                        float pulse = 0.65f + 0.35f * (float) Math.sin(t * 2.2f + i * 1.7f + r * 0.9f);
                        fill.setXfermode(xferAdd);
                        drawUnitGlow(c, oceanFoamGlow, x, y + 1.2f * d,
                                (9f + 38f * p) * d, (1.5f + 4.2f * p) * d,
                                0.34f * rowVis * pulse);
                        drawUnitGlow(c, oceanFoamGlow, x - (12f + 26f * p) * d, y + 2.4f * d,
                                (5f + 20f * p) * d, (1.1f + 2.6f * p) * d,
                                0.18f * rowVis * pulse);
                        foamDrawn++;
                    }
                }
                fill.setXfermode(xferAdd);
            }
        }

        fill.setXfermode(null);
        fill.setAlpha(255);
        stroke.setAlpha(255);
        stroke.setShader(null);
        stroke.setStyle(Paint.Style.STROKE);
    }

    /** 叶子剪影路径（尖头椭圆 + 极淡叶脉，用来画树影和飘落叶影，避免一团黑椭圆）。 */
    private void buildLeafPath(Path p, float len, float wid) {
        p.reset();
        p.moveTo(-len, 0f);
        p.cubicTo(-len * 0.45f, -wid, len * 0.45f, -wid, len, 0f);
        p.cubicTo(len * 0.45f, wid, -len * 0.45f, wid, -len, 0f);
        p.close();
    }

    private void drawLeafSilhouette(Canvas c, float x, float y, float len, float wid,
                                    float rotDeg, float alpha) {
        if (alpha <= 0.004f) return;
        buildLeafPath(path2, len, wid);
        c.save();
        c.translate(x, y);
        c.rotate(rotDeg);
        fill.setXfermode(null);
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setColor(withAlpha(0xFF24160F, alpha));
        fill.setAlpha(255);
        c.drawPath(path2, fill);
        c.restore();
    }

    private void drawSoftLeafShadow(Canvas c, float x, float y, float rx, float ry,
                                    float rotDeg, float alpha) {
        if (alpha <= 0.003f) return;
        c.save();
        c.translate(x, y);
        c.rotate(rotDeg);
        drawUnitGlow(c, shadowLeafGrad, 0f, 0f, rx, ry, alpha);
        c.restore();
    }

    /** 离屏生成统一的人影剪影位图（头/颈/肩/躯干/双臂/双腿连成一体 + 柔边模糊），避免零散椭圆错乱。 */
    private void ensureShadowFigure() {
        if (shadowFigureTried) return;
        shadowFigureTried = true;
        try {
            int bw = 256, bh = 512;
            Bitmap bmp = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
            Canvas bc = new Canvas(bmp);
            int ink = 0xFF1B120D;
            BlurMaskFilter blur = new BlurMaskFilter(4.2f, BlurMaskFilter.Blur.NORMAL);
            Paint fp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            fp.setColor(ink);
            fp.setStyle(Paint.Style.FILL);
            fp.setMaskFilter(blur);
            float cx = 128f;
            // 头部（略椭圆 + 顶部发量），颈，躯干
            bc.drawOval(cx - 20f, 54f, cx + 20f, 100f, fp);
            bc.drawOval(cx - 22f, 52f, cx + 22f, 84f, fp);
            bc.drawRect(cx - 8f, 94f, cx + 8f, 122f, fp);
            Path tp = new Path();
            tp.moveTo(cx - 14f, 112f);
            tp.cubicTo(cx - 44f, 112f, cx - 52f, 132f, cx - 48f, 160f);
            tp.cubicTo(cx - 45f, 190f, cx - 36f, 230f, cx - 34f, 262f);
            tp.lineTo(cx - 41f, 300f);
            tp.lineTo(cx + 41f, 300f);
            tp.lineTo(cx + 34f, 262f);
            tp.cubicTo(cx + 36f, 230f, cx + 45f, 190f, cx + 48f, 160f);
            tp.cubicTo(cx + 52f, 132f, cx + 44f, 112f, cx + 14f, 112f);
            tp.close();
            bc.drawPath(tp, fp);
            Paint lp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            lp.setColor(ink);
            lp.setStyle(Paint.Style.STROKE);
            lp.setStrokeCap(Paint.Cap.ROUND);
            lp.setStrokeJoin(Paint.Join.ROUND);
            lp.setMaskFilter(blur);
            // 双腿（左腿略后、右腿略前，站姿自然）
            lp.setStrokeWidth(31f);
            bc.drawLine(cx - 20f, 290f, cx - 25f, 385f, lp);
            bc.drawLine(cx - 25f, 385f, cx - 28f, 452f, lp);
            bc.drawLine(cx + 18f, 290f, cx + 26f, 386f, lp);
            bc.drawLine(cx + 26f, 386f, cx + 33f, 455f, lp);
            // 双脚
            lp.setStrokeWidth(18f);
            bc.drawLine(cx - 28f, 461f, cx - 40f, 470f, lp);
            bc.drawLine(cx + 33f, 463f, cx + 47f, 471f, lp);
            // 双臂自然下垂
            lp.setStrokeWidth(20f);
            bc.drawLine(cx - 42f, 132f, cx - 59f, 196f, lp);
            bc.drawLine(cx - 59f, 196f, cx - 60f, 250f, lp);
            bc.drawLine(cx + 42f, 132f, cx + 59f, 196f, lp);
            bc.drawLine(cx + 59f, 196f, cx + 55f, 244f, lp);
            shadowFigureBmp = bmp;
        } catch (Throwable ignored) {
            shadowFigureBmp = null;
        }
    }

    /** 影子：克制的左上暖阳 + 细光束 + 角落清晰叶影/枝影 + 一条完整的人影长投影 + 浮尘。 */
    /** 4.2.9：预加载树冠叶影位图（左右两套真实枝叶 + 叶片剪影，柔边半透明投影）。 */
    private void ensureShadowCanopy() {
        if (shadowCanopyTried) return;
        shadowCanopyTried = true;
        try {
            BitmapFactory.Options opt = new BitmapFactory.Options();
            opt.inScaled = false;
            opt.inPreferredConfig = Bitmap.Config.ARGB_8888;
            shadowCanopyLeft = decodeOceanTex(getContext().getAssets(), "cyr_fx/shadow_canopy_left.png", opt);
            shadowCanopyRight = decodeOceanTex(getContext().getAssets(), "cyr_fx/shadow_canopy_right.png", opt);
        } catch (Throwable ignored) {
            shadowCanopyLeft = null;
            shadowCanopyRight = null;
        }
    }

    private void drawShadowBackdrop(Canvas c, int w, int h, float t) {
        float d = density;
        ensureGradients(w, h);
        ensureLightFxShaders();
        ensureShadowCanopy();
        float breath = 0.90f + 0.10f * (float) Math.sin(t * 0.85f);

        // 很克制的暖阳光（金橙色，只在顶部两角，为叶影提供对比，不铺满屏幕）
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(null);
        fill.setXfermode(xferAdd);
        drawUnitGlow(c, shadowAmbient, w * 0.10f, h * 0.025f, w * 0.52f, h * 0.20f, 0.14f * breath);
        drawUnitGlow(c, shadowAmbient, w * 0.94f, h * 0.05f, w * 0.40f, h * 0.15f, 0.09f * breath);
        fill.setXfermode(null);

        // 树冠叶影：左右两张枝叶剪影位图，从顶部两角探入，随风轻摆（只剩树叶的影子，无人影/无浮尘）
        if (shadowCanopyLeft != null || shadowCanopyRight != null) {
            float cw = w * 1.02f;
            float ch = cw * (560f / 1024f);
            shadowFigurePaint.setAlpha((int) (255f * (0.50f + 0.07f * breath)));
            if (shadowCanopyLeft != null) {
                float swayL = 1.15f * (float) Math.sin(t * 0.52f)
                        + 0.38f * (float) Math.sin(t * 0.91f + 0.7f);
                float dxL = 3.2f * d * (float) Math.sin(t * 0.41f + 0.4f);
                float dyL = 1.8f * d * (float) Math.sin(t * 0.63f + 1.1f);
                c.save();
                c.translate(-0.035f * w + dxL, -ch * 0.10f + dyL);
                c.rotate(swayL, 0f, 0f);
                c.scale(cw / 1024f, ch / 560f);
                c.drawBitmap(shadowCanopyLeft, 0f, 0f, shadowFigurePaint);
                c.restore();
            }
            if (shadowCanopyRight != null) {
                float swayR = -1.25f * (float) Math.sin(t * 0.47f + 1.1f)
                        - 0.36f * (float) Math.sin(t * 0.86f + 2.0f);
                float dxR = 3.0f * d * (float) Math.sin(t * 0.38f + 2.2f);
                float dyR = 1.6f * d * (float) Math.sin(t * 0.58f + 0.3f);
                c.save();
                c.translate(w - cw * 0.985f + dxR, -ch * 0.15f + dyR);
                c.rotate(swayR, cw, 0f);
                c.scale(cw / 1024f, ch / 560f);
                c.drawBitmap(shadowCanopyRight, 0f, 0f, shadowFigurePaint);
                c.restore();
            }
        }

        fill.setShader(null);
        fill.setXfermode(null);
        fill.setAlpha(255);
        fill.setStyle(Paint.Style.FILL);
        stroke.setAlpha(255);
    }

    /** 4.3.1：加载真实日落海景照片底图；失败则回退旧版纯渐变程序绘制。 */
    private void ensureSunsetPlate() {
        if (sunsetPlateTried) return;
        sunsetPlateTried = true;
        try {
            BitmapFactory.Options opt = new BitmapFactory.Options();
            opt.inScaled = false;
            opt.inPreferredConfig = Bitmap.Config.ARGB_8888;
            sunsetPlateBmp = decodeOceanTex(getContext().getAssets(), "cyr_fx/sunset_plate.jpg", opt);
        } catch (Throwable ignored) {
            sunsetPlateBmp = null;
        }
    }

    private void ensureSunsetPlateScrim(int h) {
        if (sunsetPlateScrim != null && sunsetPlateScrimH == h) return;
        sunsetPlateScrimH = h;
        sunsetPlateScrim = new LinearGradient(0f, 0f, 0f, h,
                new int[]{0x9A05040A, 0x4005040A, 0x0005040A, 0x0005040A, 0x2605040A, 0x8C05040A},
                new float[]{0f, 0.20f, 0.34f, 0.66f, 0.84f, 1f}, Shader.TileMode.CLAMP);
    }

    /** 4.3.1 真实日落：整幅写实日落海景照片为底 + 缓慢呼吸缩放/微平移 + 太阳光晕呼吸 + 海面倒影碎金闪烁 + 上下压暗保证歌词可读。 */
    private void drawSunsetPlateBackdrop(Canvas c, int w, int h, float t) {
        float d = density;
        float breath = 0.90f + 0.10f * (float) Math.sin(t * 0.85f);
        float zoom = 1.060f + 0.018f * (float) Math.sin(t * 0.11f);
        float panX = (float) Math.sin(t * 0.07f) * w * 0.006f;
        float panY = (float) Math.sin(t * 0.05f + 1.2f) * h * 0.003f;
        float base = Math.max(w / (float) sunsetPlateBmp.getWidth(), h / (float) sunsetPlateBmp.getHeight());
        float scale = base * zoom;

        c.save();
        c.translate(w * 0.5f + panX, h * 0.5f + panY);
        c.scale(scale, scale);
        c.drawBitmap(sunsetPlateBmp, -sunsetPlateBmp.getWidth() * 0.5f, -sunsetPlateBmp.getHeight() * 0.5f, sunsetPlatePaint);
        c.restore();

        // 太阳位置（照片构图：水平居中、约 61.5% 高度）
        float sunX = w * 0.50f, sunY = h * 0.615f, horizon = h * 0.622f;

        // 太阳与地平线的柔和呼吸光晕（极低透明度，只为画面“活”起来，不覆盖照片细节）
        fill.setStyle(Paint.Style.FILL);
        fill.setXfermode(xferAdd);
        drawUnitGlow(c, sunsetHaloWide, sunX, sunY, w * 0.46f, w * 0.34f, 0.085f * breath);
        drawUnitGlow(c, sunsetHaloTight, sunX, sunY, w * 0.20f, w * 0.15f, 0.070f * breath);
        drawUnitGlow(c, sunsetHorizonGlow, sunX, horizon, w * 0.62f, h * 0.030f, 0.10f * breath);

        // 海面金色倒影光路上的细碎波光（随播放缓慢闪烁、整体克制，避免变成规则光带）
        for (int i = 0; i < 12; i++) {
            float fi = i / 11f;
            float y = horizon + (0.022f + fi * 0.30f) * h;
            float spread = w * (0.030f + 0.075f * fi);
            float ox = (float) Math.sin(t * 1.15f + i * 1.73f) * w * 0.018f * (0.3f + fi);
            float a = (0.045f + 0.040f * (1f - fi))
                    * (0.55f + 0.45f * (float) Math.sin(t * 2.1f + i * 1.31f));
            if (a < 0f) a = 0f;
            drawUnitGlow(c, sunsetGlint, sunX + ox, y, spread, (1.6f + fi * 2.4f) * d, a);
        }
        fill.setXfermode(null);

        // 上下压暗：保证顶部状态栏/中上部歌词与底部控制区可读
        ensureSunsetPlateScrim(h);
        fill.setShader(sunsetPlateScrim);
        fill.setAlpha(255);
        c.drawRect(0f, 0f, w, h, fill);
        fill.setShader(null);
        fill.setAlpha(255);
        fill.setStyle(Paint.Style.FILL);
    }

    /** 日落（4.3.1 起优先使用写实照片底图；素材缺失时才回退旧版程序绘制）。 */
    private void drawSunsetBackdrop(Canvas c, int w, int h, float t) {
        float d = density;
        ensureGradients(w, h);
        ensureLightFxShaders();
        ensureSunsetPlate();
        if (sunsetPlateBmp != null) {
            drawSunsetPlateBackdrop(c, w, h, t);
            return;
        }
        float horizon = h * 0.645f;
        float sunX = w * 0.50f, sunY = horizon - 18f * d, R = 52f * d;

        fill.setStyle(Paint.Style.FILL);
        fill.setXfermode(null);
        fill.setShader(sunsetSky);
        fill.setAlpha(255);
        c.drawRect(0f, 0f, w, h, fill);
        fill.setShader(null);

        // 大气光晕与向上散射的体积光
        fill.setXfermode(xferAdd);
        float p1 = 0.92f + 0.08f * (float) Math.sin(t * 0.9f);
        drawUnitGlow(c, sunsetHaloWide, sunX, sunY, R * 7.4f, R * 4.8f, 0.56f * p1);
        drawUnitGlow(c, sunsetHaloTight, sunX, sunY, R * 3.1f, R * 2.6f, 0.64f * p1);
        c.save();
        c.translate(sunX, sunY);
        for (int i = 0; i < 9; i++) {
            float ang = -168f + i * 18f;
            float len = R * (3.6f + 1.2f * ((i * 3) % 4) / 3f
                    + 0.5f * (float) Math.sin(t * 1.1f + i * 0.9f));
            float thick = R * (0.22f + 0.08f * ((i * 5) % 3));
            c.save();
            c.rotate(ang);
            drawUnitGlow(c, sunsetRay, len * 0.55f, 0f, len * 0.55f, thick,
                    0.13f + 0.05f * (float) Math.sin(t * 1.3f + i));
            c.restore();
        }
        c.restore();
        fill.setXfermode(null);

        // 落日圆盘：近地平线略扁（1.08 : 0.93），球面受光 + 低空大气消光暗带
        c.save();
        c.translate(sunX, sunY);
        c.scale(R * 1.08f, R * 0.93f);
        path.reset();
        path.addCircle(0f, 0f, 1f, Path.Direction.CW);
        c.clipPath(path);
        fill.setXfermode(null);
        fill.setShader(sunsetDisc);
        fill.setAlpha(252);
        c.drawCircle(0f, 0f, 1f, fill);
        fill.setShader(sunsetDiscHaze);
        fill.setAlpha(210);
        c.drawRect(-1.05f, 0.20f, 1.05f, 1.05f, fill);
        fill.setShader(null);
        fill.setAlpha(255);
        c.restore();

        // 海面：地平线以下为暗色海，落日前方有断金反射
        fill.setXfermode(null);
        fill.setShader(sunsetSeaGrad);
        c.drawRect(0f, horizon, w, h, fill);
        fill.setShader(null);
        fill.setXfermode(xferAdd);
        drawUnitGlow(c, sunsetHorizonGlow, sunX, horizon, w * 0.80f, h * 0.060f, 0.58f * p1);
        fill.setXfermode(null);

        // 云层：暗紫云体在上，底缘被落日照成暖橙/玫红（Additive）
        for (int i = 0; i < SUN_CLOUD_X.length; i++) {
            float drift = (float) Math.sin(t * 0.26f + i * 1.3f) * w * 0.012f
                    + ((i & 1) == 0 ? 1f : -1f) * t * 2.0f * d;
            float cx = w * SUN_CLOUD_X[i] + drift;
            float cy = h * SUN_CLOUD_Y[i];
            float cw = w * SUN_CLOUD_W[i];
            float ch = (9f + 4f * (i % 3)) * d;
            fill.setXfermode(null);
            drawUnitGlow(c, sunsetCloudDark, cx, cy - ch * 0.40f, cw, ch * 0.72f, 0.46f);
            drawUnitGlow(c, sunsetCloudDark, cx - cw * 0.48f, cy - ch * 0.28f,
                    cw * 0.60f, ch * 0.52f, 0.34f);
            drawUnitGlow(c, sunsetCloudDark, cx + cw * 0.52f, cy - ch * 0.32f,
                    cw * 0.56f, ch * 0.48f, 0.32f);
            fill.setXfermode(xferAdd);
            drawUnitGlow(c, sunsetCloudGlow, cx, cy + ch * 0.48f, cw * 0.96f, ch * 0.52f, 0.52f);
            drawUnitGlow(c, sunsetCloudGlow, cx - cw * 0.48f, cy + ch * 0.26f,
                    cw * 0.46f, ch * 0.42f, 0.34f);
            drawUnitGlow(c, sunsetCloudGlow, cx + cw * 0.52f, cy + ch * 0.24f,
                    cw * 0.44f, ch * 0.40f, 0.32f);
        }

        // 远处低矮山影 + 海面落日反射光柱
        fill.setXfermode(null);
        drawUnitGlow(c, sunsetHill, w * 0.10f, horizon + 8f * d, w * 0.36f, h * 0.032f, 0.62f);
        drawUnitGlow(c, sunsetHill, w * 0.93f, horizon + 10f * d, w * 0.34f, h * 0.030f, 0.56f);
        fill.setXfermode(xferAdd);
        int cols = 13;
        for (int i = 0; i < cols; i++) {
            float fi = i;
            float y = horizon + (5f + fi) * h * 0.026f;
            if (y > h * 0.995f) break;
            float spread = w * (0.025f + 0.0115f * fi);
            float ox = (float) Math.sin(t * 1.35f + fi * 1.37f) * w * 0.014f * (0.35f + fi * 0.16f);
            float a = 0.50f * (1f - fi / (cols + 1f))
                    * (0.62f + 0.38f * (float) Math.sin(t * 2.3f + fi * 1.1f));
            drawUnitGlow(c, sunsetGlint, sunX + ox, y, spread, (2.0f + fi * 0.14f) * d, a);
        }
        fill.setXfermode(null);
        fill.setShader(null);
        fill.setAlpha(255);
    }

    /** 晚霞：紫红天空 + 玫瑰/珊瑚金/紫云层底缘透光 + 地平线余晖光幕与逆光光柱。 */
    private void drawEveningGlowBackdrop(Canvas c, int w, int h, float t) {
        float d = density;
        ensureGradients(w, h);
        ensureLightFxShaders();
        float horizon = h * 0.78f;

        fill.setStyle(Paint.Style.FILL);
        fill.setXfermode(null);
        fill.setShader(glowSky);
        fill.setAlpha(255);
        c.drawRect(0f, 0f, w, h, fill);
        fill.setShader(null);

        // 地平线余晖光幕（太阳已落到地平线下）
        fill.setXfermode(xferAdd);
        float p = 0.88f + 0.12f * (float) Math.sin(t * 0.7f);
        drawUnitGlow(c, glowHorizon, w * 0.50f, horizon, w * 0.95f, h * 0.10f, 0.58f * p);
        drawUnitGlow(c, glowHorizon, w * 0.24f, horizon - h * 0.02f, w * 0.55f, h * 0.055f, 0.32f * p);
        drawUnitGlow(c, glowHorizon, w * 0.78f, horizon - h * 0.015f, w * 0.55f, h * 0.050f, 0.30f * p);

        // 从地平线下方斜向上方的逆光光柱
        c.save();
        c.translate(w * 0.50f, horizon + h * 0.01f);
        for (int i = 0; i < 7; i++) {
            float ang = -165f + i * 25f;
            float len = w * (0.34f + 0.05f * (i % 3));
            c.save();
            c.rotate(ang);
            drawUnitGlow(c, glowRay, len * 0.55f, 0f, len * 0.52f, h * 0.030f,
                    0.11f + 0.035f * (float) Math.sin(t * 0.9f + i * 1.2f));
            c.restore();
        }
        c.restore();

        // 多层晚霞云：暗紫云体在上，玫瑰/珊瑚金/紫云底缘在下发光，整体缓慢横移
        for (int i = 0; i < EVE_CLOUD_X.length; i++) {
            float drift = (float) Math.sin(t * 0.22f + i * 1.17f) * w * 0.010f
                    + ((i & 1) == 0 ? 1f : -1f) * t * 1.8f * d;
            float cx = w * EVE_CLOUD_X[i] + drift;
            float cy = h * EVE_CLOUD_Y[i];
            float cw = w * EVE_CLOUD_W[i];
            float ch = (14f + 5f * (i % 3)) * d;
            fill.setXfermode(null);
            drawUnitGlow(c, glowCloudShadow, cx, cy - ch * 0.38f, cw, ch * 0.80f, 0.42f);
            drawUnitGlow(c, glowCloudShadow, cx - cw * 0.46f, cy - ch * 0.20f,
                    cw * 0.58f, ch * 0.62f, 0.30f);
            drawUnitGlow(c, glowCloudShadow, cx + cw * 0.48f, cy - ch * 0.24f,
                    cw * 0.56f, ch * 0.58f, 0.28f);
            int ci = EVE_CLOUD_C[i];
            Shader lit = ci == 0 ? glowCloudGold : (ci == 1 ? glowCloudRose : glowCloudViolet);
            float lift = 0.86f + 0.14f * (float) Math.sin(t * 0.6f + i * 1.7f);
            fill.setXfermode(xferAdd);
            drawUnitGlow(c, lit, cx + cw * 0.02f, cy + ch * 0.32f, cw * 0.96f, ch * 0.62f, 0.50f * lift);
            drawUnitGlow(c, lit, cx - cw * 0.44f, cy + ch * 0.16f, cw * 0.50f, ch * 0.48f, 0.36f * lift);
            drawUnitGlow(c, lit, cx + cw * 0.50f, cy + ch * 0.14f, cw * 0.50f, ch * 0.46f, 0.34f * lift);
            drawUnitGlow(c, glowCloudGold, cx, cy + ch * 0.62f, cw * 0.70f, ch * 0.20f,
                    (ci == 2 ? 0.20f : 0.34f) * lift);
        }

        // 低矮远山剪影
        fill.setXfermode(null);
        drawUnitGlow(c, glowHill, w * 0.14f, horizon + h * 0.045f, w * 0.42f, h * 0.055f, 0.58f);
        drawUnitGlow(c, glowHill, w * 0.88f, horizon + h * 0.050f, w * 0.40f, h * 0.050f, 0.54f);
        drawUnitGlow(c, glowHill, w * 0.50f, horizon + h * 0.085f, w * 0.80f, h * 0.050f, 0.46f);
        fill.setXfermode(null);
        fill.setShader(null);
        fill.setAlpha(255);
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
            case CyrLyricFxKeywords.FX_SHADOW: {
                ensureLightFxShaders();
                ensureStarShaders();
                if (p.type == 1) {
                    // 随风飘落的叶影：真正叶形剪影（尖头椭圆），不是黑椭圆团
                    float a = fade * p.alpha;
                    drawLeafSilhouette(c, p.x, p.y, p.size, p.size * 0.34f,
                            (float) Math.toDegrees(p.rot), a);
                } else {
                    // 光束里的暖色浮尘
                    float tw = 0.50f + 0.50f * (float) Math.sin(t * 2.0f + p.phase);
                    float a = p.alpha * (0.25f + 0.75f * fade) * (0.45f + 0.55f * tw);
                    float sz = p.size * (0.90f + 0.25f * tw);
                    fill.setXfermode(xferAdd);
                    drawUnitGlow(c, shadowDust, p.x, p.y, sz * 5.2f, sz * 5.2f, a * 0.68f);
                    drawUnitGlow(c, shadowDustCore, p.x, p.y, sz * 1.10f, sz * 1.10f, a * 0.86f);
                    fill.setXfermode(null);
                }
                break;
            }
            case CyrLyricFxKeywords.FX_SUNSET: {
                // 4.3.1：写实日落照片底图上只保留极淡的逆光暖尘，不再画白色星点和明显圆形散景
                ensureLightFxShaders();
                float tw = 0.50f + 0.50f * (float) Math.sin(t * 1.9f + p.phase);
                float a = p.alpha * (0.18f + 0.62f * fade) * (0.40f + 0.60f * tw);
                float sz = p.size * (0.85f + 0.18f * tw);
                fill.setXfermode(xferAdd);
                if (p.type == 1) {
                    drawUnitGlow(c, sunsetDust, p.x, p.y, sz * 3.4f, sz * 3.4f, a * 0.22f);
                } else {
                    drawUnitGlow(c, sunsetDust, p.x, p.y, sz * 3.8f, sz * 3.8f, a * 0.30f);
                }
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_EVENING_GLOW: {
                ensureLightFxShaders();
                ensureStarShaders();
                float tw = 0.50f + 0.50f * (float) Math.sin(t * 1.8f + p.phase);
                float a = p.alpha * (0.22f + 0.78f * fade) * (0.42f + 0.58f * tw);
                float sz = p.size * (0.88f + 0.22f * tw);
                boolean rose = ((p.color >> 16) & 0xFF) > ((p.color >> 8) & 0xFF) + 10;
                Shader dust = rose ? glowDustRose : glowDustGold;
                fill.setXfermode(xferAdd);
                if (p.type == 1) {
                    drawUnitGlow(c, glowBokeh, p.x, p.y, sz * 2.7f, sz * 2.7f, a * 0.55f);
                    drawUnitGlow(c, dust, p.x, p.y, sz * 0.90f, sz * 0.90f, a * 0.38f);
                } else {
                    drawUnitGlow(c, dust, p.x, p.y, sz * 5.0f, sz * 5.0f, a * 0.72f);
                    drawUnitGlow(c, starWhite, p.x, p.y, sz * 1.02f, sz * 1.02f, a * 0.84f);
                }
                fill.setXfermode(null);
                break;
            }
            case CyrLyricFxKeywords.FX_DANDELION: {
                ensureNatureShaders();
                ensureStarShaders();
                float a = p.alpha * (0.28f + 0.72f * fade);
                float sz = p.size * (0.94f + 0.06f * (float) Math.sin(t * 1.15f + p.phase));
                if (p.type == 1) {
                    // 远处小绒絮 / 逆光光点
                    fill.setXfermode(xferAdd);
                    drawUnitGlow(c, dandelionGlow, p.x, p.y, sz * 2.4f, sz * 2.4f, a * 0.55f);
                    drawUnitGlow(c, starWhite, p.x, p.y, sz * 0.52f, sz * 0.52f, a * 0.78f);
                    fill.setXfermode(null);
                    break;
                }
                // 逆光柔光
                fill.setXfermode(xferAdd);
                drawUnitGlow(c, dandelionGlow, p.x, p.y - sz * 0.15f, sz * 2.0f, sz * 2.0f, a * 0.34f);
                fill.setXfermode(null);
                c.save();
                c.translate(p.x, p.y);
                c.rotate(p.rot * 38f + (float) Math.sin(t * 0.75f + p.phase) * 9f);
                // 细长花梗 + 底部瘦果
                stroke.setColor(withAlpha(0xFFF1E8D2, a * 0.72f));
                stroke.setStrokeWidth(Math.max(0.7f * d, sz * 0.032f));
                c.drawLine(0f, 0f, 0f, sz * 0.62f, stroke);
                fill.setColor(withAlpha(0xFFE6D4A2, a * 0.92f));
                c.drawOval(-sz * 0.055f, sz * 0.58f, sz * 0.055f, sz * 0.75f, fill);
                // 冠毛：13 根半透明绒毛从顶端向上呈扇形张开，带一点逆光白边
                for (int k = 0; k < 13; k++) {
                    float ang = -1.15f + 2.30f * k / 12f;
                    float len = sz * (0.86f + 0.14f * (float) Math.cos(ang * 1.6f));
                    float ex = (float) Math.sin(ang) * len;
                    float ey = -(float) Math.cos(ang) * len;
                    stroke.setColor(withAlpha(0xFFFFFCF0, a * (0.50f + 0.28f * (float) Math.cos(ang))));
                    stroke.setStrokeWidth(Math.max(0.62f * d, sz * 0.026f));
                    path.reset();
                    path.moveTo(0f, 0f);
                    path.quadTo(ex * 0.48f, ey * 0.54f, ex, ey);
                    c.drawPath(path, stroke);
                    fill.setColor(withAlpha(0xFFFFFDF5, a * 0.46f));
                    c.drawCircle(ex, ey, Math.max(0.55f * d, sz * 0.022f), fill);
                }
                // 冠毛根部的绒球白芯
                fill.setColor(withAlpha(0xFFFFF8E6, a * 0.85f));
                c.drawCircle(0f, 0f, Math.max(1.0f * d, sz * 0.055f), fill);
                c.restore();
                break;
            }
            case CyrLyricFxKeywords.FX_MIST: {
                ensureNatureShaders();
                float a = p.alpha * (0.22f + 0.78f * fade);
                float sz = p.size * (0.9f + 0.18f * (float) Math.sin(t * 0.55f + p.phase));
                if (p.type == 1) {
                    // 极细的水汽亮尘
                    fill.setXfermode(xferAdd);
                    drawUnitGlow(c, mistLight, p.x, p.y, sz * 3.2f, sz * 3.2f, a * 0.52f);
                    fill.setXfermode(null);
                } else {
                    drawUnitGlow(c, mistBankCool, p.x, p.y, sz * 2.4f, sz * 1.35f, a * 0.85f);
                    drawUnitGlow(c, mistBank, p.x + sz * 0.35f, p.y - sz * 0.15f, sz * 1.5f, sz * 0.9f, a * 0.42f);
                }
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

    /** 4.2.6：真实光影新特效（影子 / 日落 / 晚霞）与真实海浪的渐变着色器。 */
    private void ensureLightFxShaders() {
        if (lightFxShadersReady) return;
        lightFxShadersReady = true;
        // ---- 影子：暖阳光束、柔边人影暗部、树影、浮尘 ----
        shadowAmbient = new RadialGradient(0f, 0f, 1f,
                new int[]{0x54FFC46A, 0x2CFFA94A, 0x10FF8A2E, 0x00FF7A1E},
                new float[]{0f, 0.34f, 0.70f, 1f}, Shader.TileMode.CLAMP);
        shadowShaft = new RadialGradient(-0.95f, 0f, 2.0f,
                new int[]{0x46FFD27A, 0x24FFB45A, 0x0EFF943A, 0x00FF8A2E},
                new float[]{0f, 0.20f, 0.55f, 1f}, Shader.TileMode.CLAMP);
        shadowDust = new RadialGradient(0f, 0f, 1f,
                new int[]{0xE6FFF0C2, 0x80FFD27A, 0x22FFB04A, 0x00FFB04A},
                new float[]{0f, 0.26f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        shadowDustCore = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFFFFF, 0xE6FFFADE, 0x66FFE6A8, 0x00FFE0A0},
                new float[]{0f, 0.20f, 0.58f, 1f}, Shader.TileMode.CLAMP);
        shadowLeafGrad = new RadialGradient(0f, 0f, 1f,
                new int[]{0xCC1C140C, 0x881B130B, 0x301B130B, 0x001B130B},
                new float[]{0f, 0.48f, 0.82f, 1f}, Shader.TileMode.CLAMP);
        shadowFigureGrad = new RadialGradient(0f, 0f, 1f,
                new int[]{0xAA17100A, 0x9217100A, 0x5A17100A, 0x0017100A},
                new float[]{0f, 0.52f, 0.82f, 1f}, Shader.TileMode.CLAMP);

        // ---- 日落：大气光晕、扁圆落日（左上白热 → 右下暗红）、底缘受光云、海面碎金 ----
        sunsetHaloWide = new RadialGradient(0f, 0f, 1f,
                new int[]{0x8CFFD98A, 0x55FF8A4A, 0x24C43A6A, 0x00A82A5A},
                new float[]{0f, 0.30f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        sunsetHaloTight = new RadialGradient(0f, 0f, 1f,
                new int[]{0xD8FFF6DC, 0x88FFC25A, 0x38FF7A2E, 0x00FF5A2E},
                new float[]{0f, 0.30f, 0.68f, 1f}, Shader.TileMode.CLAMP);
        sunsetDisc = new RadialGradient(-0.26f, -0.34f, 1.38f,
                new int[]{0xFFFFFFFF, 0xFFFFF7D4, 0xFFFFE08A, 0xFFFFB44A, 0xFFFF7A2E, 0xFFD9441E},
                new float[]{0f, 0.30f, 0.54f, 0.74f, 0.90f, 1f}, Shader.TileMode.CLAMP);
        sunsetDiscHaze = new LinearGradient(0f, 0f, 0f, 1f,
                new int[]{0x00FF8A4A, 0x00FF8A4A, 0x44FF7A3A, 0x88C2401E},
                new float[]{0f, 0.35f, 0.62f, 1f}, Shader.TileMode.CLAMP);
        sunsetCloudDark = new RadialGradient(0f, 0f, 1f,
                new int[]{0xB2351638, 0x70281232, 0x24281232, 0x00281232},
                new float[]{0f, 0.46f, 0.80f, 1f}, Shader.TileMode.CLAMP);
        sunsetCloudGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0xAAFFB25A, 0x66FF6A4A, 0x24C43A6A, 0x00C43A6A},
                new float[]{0f, 0.36f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        sunsetRay = new RadialGradient(-0.92f, 0f, 2.05f,
                new int[]{0x66FFF2C8, 0x33FFB45A, 0x10FF7A3A, 0x00FF6A2E},
                new float[]{0f, 0.14f, 0.48f, 1f}, Shader.TileMode.CLAMP);
        sunsetHorizonGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0xA8FFD27A, 0x55FF8A4A, 0x18FF6A3A, 0x00FF6A3A},
                new float[]{0f, 0.34f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        sunsetGlint = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFF6D8, 0xCCFFE08A, 0x55FFB45A, 0x00FF9A4A},
                new float[]{0f, 0.28f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        sunsetDust = new RadialGradient(0f, 0f, 1f,
                new int[]{0xE6FFE6A8, 0x80FFC27A, 0x22FF9A5A, 0x00FF8A4A},
                new float[]{0f, 0.26f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        sunsetBokeh = new RadialGradient(0f, 0f, 1f,
                new int[]{0x55FFD59A, 0x38FF9A6A, 0x16D85A7A, 0x00D85A7A},
                new float[]{0f, 0.42f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        sunsetHill = new RadialGradient(0f, 0f, 1f,
                new int[]{0xCC24102E, 0xAA1A0A24, 0x50201028, 0x00201028},
                new float[]{0f, 0.56f, 0.86f, 1f}, Shader.TileMode.CLAMP);

        // ---- 晚霞：余晖光幕、玫瑰/珊瑚金/紫云底缘、暗紫云体、逆光光柱 ----
        glowHorizon = new RadialGradient(0f, 0f, 1f,
                new int[]{0xB8FFD08A, 0x77FF7A6A, 0x3CFF4A7A, 0x00C83A8A},
                new float[]{0f, 0.32f, 0.68f, 1f}, Shader.TileMode.CLAMP);
        glowCloudGold = new RadialGradient(0f, 0f, 1f,
                new int[]{0xE0FFD98A, 0x9CFFA05A, 0x38FF6A3A, 0x00FF5A3A},
                new float[]{0f, 0.34f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        glowCloudRose = new RadialGradient(0f, 0f, 1f,
                new int[]{0xE0FF9AAE, 0x9CFF5E86, 0x3AC83A7A, 0x00C83A7A},
                new float[]{0f, 0.34f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        glowCloudViolet = new RadialGradient(0f, 0f, 1f,
                new int[]{0xD0C88AFF, 0x90A85AE0, 0x3A6A3AC0, 0x006A3AC0},
                new float[]{0f, 0.34f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        glowCloudShadow = new RadialGradient(0f, 0f, 1f,
                new int[]{0xB03A1A4A, 0x702A1038, 0x242A1038, 0x002A1038},
                new float[]{0f, 0.48f, 0.82f, 1f}, Shader.TileMode.CLAMP);
        glowRay = new RadialGradient(-0.92f, 0f, 2.05f,
                new int[]{0x5CFFD8B0, 0x30FF9A8A, 0x12FF6A9A, 0x00E05A9A},
                new float[]{0f, 0.16f, 0.50f, 1f}, Shader.TileMode.CLAMP);
        glowDustGold = new RadialGradient(0f, 0f, 1f,
                new int[]{0xF2FFE8B0, 0x90FFD08A, 0x24FFA06A, 0x00FF9A5A},
                new float[]{0f, 0.26f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        glowDustRose = new RadialGradient(0f, 0f, 1f,
                new int[]{0xF2FFC2D2, 0x90FF8AAE, 0x24FF5E96, 0x00FF5E96},
                new float[]{0f, 0.26f, 0.66f, 1f}, Shader.TileMode.CLAMP);
        glowBokeh = new RadialGradient(0f, 0f, 1f,
                new int[]{0x4CFFC2D2, 0x30FF9AB0, 0x14C86A9A, 0x00C86A9A},
                new float[]{0f, 0.42f, 0.78f, 1f}, Shader.TileMode.CLAMP);
        glowHill = new RadialGradient(0f, 0f, 1f,
                new int[]{0xB82A1438, 0x88200E2C, 0x38201028, 0x00201028},
                new float[]{0f, 0.56f, 0.86f, 1f}, Shader.TileMode.CLAMP);

        // ---- 真实海浪：水面反光、浪脊碎光、浪尖泡沫 ----
        oceanHorizonGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0x70DFF6FF, 0x337FDFFF, 0x0C7FDFFF, 0x007FDFFF},
                new float[]{0f, 0.36f, 0.72f, 1f}, Shader.TileMode.CLAMP);
        oceanGlint = new RadialGradient(0f, 0f, 1f,
                new int[]{0xFFFFFDF0, 0xD8D8F6FF, 0x669FE8FF, 0x009FE8FF},
                new float[]{0f, 0.26f, 0.62f, 1f}, Shader.TileMode.CLAMP);
        oceanFoamGlow = new RadialGradient(0f, 0f, 1f,
                new int[]{0xD8FFFFFF, 0x88E8FAFF, 0x33D0F4FF, 0x00D0F4FF},
                new float[]{0f, 0.32f, 0.70f, 1f}, Shader.TileMode.CLAMP);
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