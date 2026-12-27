package com.cyril.app;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.os.SystemClock;
import android.view.PixelCopy;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/**
 * 4.0.90：底部导航栏 Clear 玻璃。
 *
 * 主路径（Android 13+，API 33+）：由 {@link CyrComposeClearGlass} 在根内容 Column 的
 * graphicsLayer RenderEffect 中实现「原版 Glasmio 同款」实时逐帧折射（无 PixelCopy、无轮询延迟）；
 * 本 View 只作为全屏透明几何探针，把底栏胶囊的位置/尺寸/像素密度同步给 RenderEffect 着色器，
 * 不绘制任何玻璃，不拦截触摸。
 *
 * 兜底路径（API < 33 或 RuntimeShader/RenderEffect 创建失败）：保留 PixelCopy 采集底栏上方内容带，
 * 但改为约 60ms 刷新一次，并按 Glasmio 原版 Clear 公式（超椭圆 CASDF、18dp/32.5dp 折射、无 7 段色散、
 * Clear 面色矩阵 alpha=1、0.75dp 微扩散、CASDF key/fill 与 ClearHighlight 高光）重绘。
 *
 * 旧版开关（nav_clear_glass=false）：恢复 4.0.86 旧版底部渐变 + 描边。
 */
public final class CyrNavClearView extends View {
    private final float density;
    private final Paint oldPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint shaderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF bar = new RectF();
    private final RectF fullBar = new RectF();
    private final Path path = new Path();

    private SharedPreferences sp;
    private boolean clearPref = true;
    private boolean attached;
    private boolean composeMode;
    private int lastW = -1, lastH = -1;

    private Handler handler;
    private boolean captureInFlight;
    private int capSeq;
    private Bitmap capBufA;
    private Bitmap capBufB;
    private Bitmap capture;
    private int captureGen;
    private Bitmap pendingBuf;

    private RuntimeShader shader;
    private BitmapShader srcShader;
    private int srcGen = -1;
    private boolean shaderBroken;
    private float lastBarH;

    private static final long FALLBACK_CAPTURE_MS = 60L;

    // 4.0.97: 底栏手指光学响应（触摸由 Window.Callback 全局观察，不受导航图标消费触摸影响）
    // 不再用 Canvas 绘制假光线：触摸位置/能量/移动方向传入 AGSL 着色器，由玻璃表面透镜折射、
    // 7 波段色散、镜面热点、柔光晕与焦散环真实计算。
    private boolean glowActive;
    private boolean glowLoop;
    private float glowX, glowY;
    private float glowEnergy;
    private float glowSpeed;      // 0..1.5 归一化移动速度
    private float glowVx, glowVy; // 最近一次移动方向
    private float glowPhase;
    private float glowLastT;
    private Window.Callback hookedOriginal;
    private Window.Callback hookedProxy;

    private final Runnable glowFrame = new Runnable() {
        @Override public void run() {
            if (!attached) { glowLoop = false; return; }
            long now = SystemClock.uptimeMillis();
            float dt = Math.min(0.05f, Math.max(0.001f, (now - glowLastT) / 1000f));
            glowLastT = now;
            glowPhase += dt;
            glowSpeed = Math.max(0f, glowSpeed - dt * 3.2f);
            if (glowActive) {
                if (glowEnergy < 0.80f) glowEnergy = Math.min(0.80f, glowEnergy + dt * 3.0f);
                glowEnergy = Math.max(0.80f, glowEnergy - dt * 0.22f);
            } else {
                glowEnergy -= dt * 2.2f;
            }
            if (glowEnergy <= 0.01f) {
                glowEnergy = 0f;
                glowSpeed = 0f;
                glowLoop = false;
                pushTouch();
                return;
            }
            pushTouch();
            if (glowLoop) postOnAnimation(this);
        }
    };

    /** 把触摸状态送进 Clear 着色器并请求整窗重绘（仅发光期间运行）。 */
    private void pushTouch() {
        try {
            CyrComposeClearGlass.updateTouch(glowX, glowY, glowEnergy, glowVx, glowVy, glowSpeed);
        } catch (Throwable ignored) { }
    }

    private final SharedPreferences.OnSharedPreferenceChangeListener prefListener =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String key) {
                    if (key == null || "nav_clear_glass".equals(key)) {
                        clearPref = CyrGlassPrefs.isNavClear(getContext());
                        CyrComposeClearGlass.setEnabled(clearPref && composeMode);
                        invalidate();
                        if (composeMode) {
                            View root = getRootView();
                            if (root != null) root.invalidate();
                        } else if (clearPref && handler != null && attached) {
                            handler.removeCallbacks(tick);
                            handler.postDelayed(tick, FALLBACK_CAPTURE_MS);
                        }
                    }
                }
            };

    private final Runnable recheck = new Runnable() {
        @Override public void run() {
            if (composeMode && !CyrComposeClearGlass.isSupported()) {
                composeMode = false;
                clearPref = CyrGlassPrefs.isNavClear(getContext());
                if (handler != null && attached) {
                    handler.removeCallbacks(tick);
                    handler.postDelayed(tick, FALLBACK_CAPTURE_MS);
                }
            }
            syncGeometry(true);
            invalidate();
        }
    };

    private final Runnable tick = new Runnable() {
        @Override public void run() {
            if (!attached || handler == null) return;
            try {
                boolean alive = composeMode && CyrComposeClearGlass.isDrawPathAlive();
                if (!alive && clearPref && isShown() && getWidth() > 0 && getHeight() > 0 && !captureInFlight) {
                    captureOnce();
                }
                // 4.0.96: 自建实时路径有效时不再每 60ms 强制整窗重绘；仅在兜底模式刷新。
                if (!alive) invalidate();
            } catch (Throwable ignored) { }
            handler.postDelayed(this, FALLBACK_CAPTURE_MS);
        }
    };

    private final PixelCopy.OnPixelCopyFinishedListener copyListener =
            new PixelCopy.OnPixelCopyFinishedListener() {
                @Override public void onPixelCopyFinished(int copyResult) {
                    captureInFlight = false;
                    Bitmap buf = pendingBuf;
                    pendingBuf = null;
                    if (copyResult == PixelCopy.SUCCESS && buf != null && !buf.isRecycled() && attached) {
                        capture = buf;
                        captureGen++;
                        invalidate();
                    }
                }
            };

    public CyrNavClearView(Context context) {
        super(context);
        density = context.getResources().getDisplayMetrics().density;
        lastBarH = 80f * density;
        setWillNotDraw(false);
        setClickable(false);
        setFocusable(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        try {
            composeMode = CyrComposeClearGlass.isSupported();
        } catch (Throwable t) {
            composeMode = false;
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        return false;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        try {
            composeMode = CyrComposeClearGlass.isSupported();
            clearPref = CyrGlassPrefs.isNavClear(getContext());
            if (composeMode) CyrComposeClearGlass.setEnabled(clearPref);
            sp = getContext().getSharedPreferences("cyr_ui", Context.MODE_PRIVATE);
            sp.registerOnSharedPreferenceChangeListener(prefListener);
        } catch (Throwable ignored) { }
        hookWindowTouch();
        handler = new Handler(Looper.getMainLooper());
        postDelayed(recheck, 60L);
        postDelayed(recheck, 180L);
        postDelayed(recheck, 420L);
        postDelayed(recheck, 900L);
        handler.postDelayed(tick, 120L);
    }

    @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        syncGeometry(true);
    }

    @Override protected void onDetachedFromWindow() {
        attached = false;
        try {
            if (sp != null) sp.unregisterOnSharedPreferenceChangeListener(prefListener);
        } catch (Throwable ignored) { }
        if (handler != null) {
            handler.removeCallbacks(tick);
            handler.removeCallbacksAndMessages(null);
        }
        removeCallbacks(recheck);
        glowActive = false;
        glowLoop = false;
        glowEnergy = 0f;
        glowSpeed = 0f;
        removeCallbacks(glowFrame);
        try { CyrComposeClearGlass.updateTouch(0f, 0f, 0f, 0f, 0f, 0f); } catch (Throwable ignored) { }
        unhookWindowTouch();
        super.onDetachedFromWindow();
    }

    private void hookWindowTouch() {
        if (hookedProxy != null) return;
        try {
            final Window win = findWindow();
            if (win == null) return;
            final Window.Callback orig = win.getCallback();
            if (orig == null) return;
            ClassLoader cl = orig.getClass().getClassLoader();
            if (cl == null) cl = CyrNavClearView.class.getClassLoader();
            Window.Callback proxy = (Window.Callback) Proxy.newProxyInstance(cl,
                    new Class<?>[]{Window.Callback.class}, new InvocationHandler() {
                        @Override public Object invoke(Object p, Method m, Object[] args) throws Throwable {
                            try {
                                if ("dispatchTouchEvent".equals(m.getName()) && args != null
                                        && args.length == 1 && args[0] instanceof MotionEvent) {
                                    try { observeTouch((MotionEvent) args[0]); } catch (Throwable ignored) { }
                                }
                                return m.invoke(orig, args);
                            } catch (InvocationTargetException ite) {
                                throw ite.getTargetException() != null ? ite.getTargetException() : ite;
                            }
                        }
                    });
            win.setCallback(proxy);
            hookedOriginal = orig;
            hookedProxy = proxy;
        } catch (Throwable ignored) { }
    }

    private void unhookWindowTouch() {
        try {
            Window win = findWindow();
            if (win != null && hookedProxy != null && win.getCallback() == hookedProxy && hookedOriginal != null) {
                win.setCallback(hookedOriginal);
            }
        } catch (Throwable ignored) { }
        hookedOriginal = null;
        hookedProxy = null;
    }

    private boolean inGlowZone(float x, float y) {
        if (bar.width() <= 1f || bar.height() <= 1f) return false;
        float padX = 20f * density;
        float padTop = 56f * density;
        float padBottom = 28f * density;
        return x >= bar.left - padX && x <= bar.right + padX
                && y >= bar.top - padTop && y <= bar.bottom + padBottom;
    }

    /** 全局触摸观察：手指落在底栏胶囊（含上方 56dp 接近区）时点亮/拖动白光。 */
    private void observeTouch(MotionEvent ev) {
        if (ev == null || !clearPref) return;
        int action = ev.getActionMasked();
        if (action != MotionEvent.ACTION_DOWN && action != MotionEvent.ACTION_MOVE
                && action != MotionEvent.ACTION_UP && action != MotionEvent.ACTION_CANCEL) return;
        int[] loc = new int[2];
        getLocationOnScreen(loc);
        float x = ev.getRawX() - loc[0];
        float y = ev.getRawY() - loc[1];
        if (action == MotionEvent.ACTION_DOWN) {
            if (!inGlowZone(x, y)) return;
            glowActive = true;
            glowX = x;
            glowY = y;
            glowEnergy = Math.max(glowEnergy, 0.62f);
            glowSpeed = 0f;
            glowVx = 0f;
            glowVy = 0f;
            glowPhase = 0f;
            startGlowLoop();
            pushTouch();
        } else if (action == MotionEvent.ACTION_MOVE) {
            if (!glowActive) return;
            float dx = x - glowX;
            float dy = y - glowY;
            float dist = (float) Math.sqrt(dx * dx + dy * dy);
            glowX = x;
            glowY = y;
            if (dist > 0.5f) {
                float nx = dx / dist;
                float ny = dy / dist;
                glowVx = nx;
                glowVy = ny;
                // 移动越快/越远，白光越强、扩散越大
                float add = Math.min(0.22f, dist * 0.0018f);
                glowEnergy = Math.min(1.8f, glowEnergy + add);
                glowSpeed = Math.min(1.5f, Math.max(glowSpeed, dist * 0.018f) + dist * 0.0025f);
                startGlowLoop();
            }
        } else { // UP / CANCEL
            if (!glowActive) return;
            glowActive = false;
            startGlowLoop();
        }
    }

    private void startGlowLoop() {
        if (!attached) return;
        if (glowLoop) return;
        glowLoop = true;
        glowLastT = SystemClock.uptimeMillis();
        postOnAnimation(glowFrame);
    }

    private float barHeightPx() {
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

    private void computeGeometry(int w, int h, float bh) {
        lastBarH = bh;
        float top = Math.max(0f, h - bh);
        fullBar.set(0f, top, w, h);
        float side = 10f * density;
        float bottomGap = 6f * density;
        float topGap = 2f * density;
        float l = side;
        float r = w - side;
        float t = top + topGap;
        float b = h - bottomGap;
        if (r - l < 40f * density) { l = 0f; r = w; }
        if (b - t < 24f * density) { t = top; b = h; }
        bar.set(l, t, r, b);
    }

    /** 同步底栏胶囊几何到 Compose RenderEffect 着色器；几何变化时触发下一帧重绘。 */
    private void syncGeometry(boolean force) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        if (!force && w == lastW && h == lastH) {
            if (composeMode) CyrComposeClearGlass.setEnabled(clearPref && composeMode);
            return;
        }
        lastW = w;
        lastH = h;
        float bh = barHeightPx();
        computeGeometry(w, h, bh);
        if (composeMode) {
            View host = getRootView();
            if (host != null) CyrComposeClearGlass.setHostRoot(host);
            CyrComposeClearGlass.setEnabled(clearPref && composeMode);
            float bw = Math.max(1f, bar.width());
            float bh2 = Math.max(1f, bar.height());
            CyrComposeClearGlass.updateGeometry(w, h, density, bar.left, bar.top,
                    bw, bh2, Math.min(bw, bh2) * 0.5f);
            View root = getRootView();
            if (root != null) root.invalidate();
        }
    }

    private Window findWindow() {
        Context c = getContext();
        int guard = 0;
        while (c instanceof ContextWrapper && guard++ < 16) {
            if (c instanceof Activity) return ((Activity) c).getWindow();
            Context next = ((ContextWrapper) c).getBaseContext();
            if (next == null || next == c) break;
            c = next;
        }
        return c instanceof Activity ? ((Activity) c).getWindow() : null;
    }

    /** 兜底路径：采集底栏正上方一条真实页面内容带（不含底栏图标和本玻璃叠层）。 */
    private void captureOnce() {
        if (Build.VERSION.SDK_INT < 26) return;
        Window win = findWindow();
        if (win == null) return;
        syncGeometry(false);
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        if (bar.width() <= 1f || bar.height() <= 1f) return;

        float bh = Math.max(1f, bar.height());
        float l = bar.left;
        float r = bar.right;
        float t = bar.top;

        int[] loc = new int[2];
        getLocationInWindow(loc);
        View root = getRootView();
        int[] rloc = new int[2];
        if (root != null) root.getLocationInWindow(rloc);
        int maxX = rloc[0] + (root != null ? root.getWidth() : w);
        int maxY = rloc[1] + (root != null ? root.getHeight() : h);

        int left = loc[0] + Math.round(l);
        int right = loc[0] + Math.round(r);
        int capBottom = loc[1] + (int) Math.floor(t) - 1;
        int stripH = (int) Math.max(32f * density, Math.min(72f * density, bh * 0.95f));
        int capTop = capBottom - stripH;

        if (left < rloc[0]) left = rloc[0];
        if (right > maxX) right = maxX;
        if (capTop < rloc[1]) capTop = rloc[1];
        if (capBottom > maxY) capBottom = maxY;
        int cw = right - left;
        int ch = capBottom - capTop;
        if (cw <= 8 || ch <= 8) return;

        if (capBufA == null || capBufA.isRecycled() || capBufA.getWidth() != cw || capBufA.getHeight() != ch
                || capBufB == null || capBufB.isRecycled() || capBufB.getWidth() != cw || capBufB.getHeight() != ch) {
            if (capBufA != null && !capBufA.isRecycled()) capBufA.recycle();
            if (capBufB != null && !capBufB.isRecycled()) capBufB.recycle();
            capBufA = Bitmap.createBitmap(cw, ch, Bitmap.Config.ARGB_8888);
            capBufB = Bitmap.createBitmap(cw, ch, Bitmap.Config.ARGB_8888);
            capture = null;
            srcGen = -1;
        }
        Bitmap buf = (capSeq++ & 1) == 0 ? capBufA : capBufB;
        pendingBuf = buf;
        captureInFlight = true;
        try {
            Rect rect = new Rect(left, capTop, right, capBottom);
            PixelCopy.request(win, rect, buf, copyListener, handler);
        } catch (Throwable t2) {
            captureInFlight = false;
            pendingBuf = null;
        }
    }

    private void ensureShader() {
        if (shaderBroken || Build.VERSION.SDK_INT < 33) return;
        try {
            if (shader == null) shader = new RuntimeShader(SRC);
            Bitmap cap = capture;
            if (cap == null || cap.isRecycled()) return;
            if (srcShader == null || srcGen != captureGen) {
                srcShader = new BitmapShader(cap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                srcGen = captureGen;
            }
        } catch (Throwable t) {
            shaderBroken = true;
        }
    }

    private void drawOld(Canvas canvas, int w, int h) {
        float top = Math.max(0f, h - lastBarH);
        fullBar.set(0f, top, w, h);
        oldPaint.setStyle(Paint.Style.FILL);
        oldPaint.setShader(new LinearGradient(0f, top, 0f, h, new int[]{
                0x1F000000, 0x9E000000
        }, new float[]{0f, 1f}, Shader.TileMode.CLAMP));
        canvas.drawRect(fullBar, oldPaint);
        oldPaint.setShader(null);
        oldPaint.setStyle(Paint.Style.STROKE);
        oldPaint.setStrokeWidth(Math.max(1f, density));
        oldPaint.setColor(0x1AFFFFFF);
        canvas.drawRect(fullBar.left + 0.5f * density, fullBar.top + 0.5f * density,
                fullBar.right - 0.5f * density, fullBar.bottom - 0.5f * density, oldPaint);
        oldPaint.setStyle(Paint.Style.FILL);
    }

    @Override protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        syncGeometry(false);

        if (!clearPref) {
            drawOld(canvas, w, h);
            return;
        }

        // 4.0.93: 仅当自建 RenderNode 路径真的生效（isDrawPathAlive）才交给 Compose 层绘制；
        // 否则继续走 PixelCopy 玻璃，避免再次出现“底栏什么都没有”。
        if (composeMode && CyrComposeClearGlass.isDrawPathAlive()) {
            return;
        }

        ensureShader();
        if (shader != null && srcShader != null && capture != null && !capture.isRecycled()
                && Build.VERSION.SDK_INT >= 33 && !shaderBroken) {
            if (drawRefracted(canvas)) {
                return;
            }
        }
        drawFallback(canvas);
    }

    private final Paint hudPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    /** 4.0.93 诊断 HUD：显示 Compose 渲染路径状态与自建 RenderNode 计数。 */
    private void drawHud(Canvas canvas, int w, int h) {
        try {
            String l1 = CyrComposeClearGlass.debugInfo();
            String l2 = "vw=" + w + " vh=" + h + " mode=" + (composeMode ? 1 : 0)
                    + " pref=" + (clearPref ? 1 : 0) + " bar=" + Math.round(bar.left) + ","
                    + Math.round(bar.top) + "," + Math.round(bar.width()) + "x" + Math.round(bar.height());
            float ts = Math.max(14f, 8.5f * density);
            hudPaint.setStyle(Paint.Style.FILL);
            hudPaint.setTextSize(ts);
            float maxW = w - 24f;
            float tw = Math.max(hudPaint.measureText(l1), hudPaint.measureText(l2));
            if (tw > maxW && tw > 0f) {
                ts = Math.max(10f, ts * maxW / tw);
                hudPaint.setTextSize(ts);
            }
            float top = 110f;
            float boxH = ts * 2.8f;
            hudPaint.setColor(0xCC000000);
            canvas.drawRect(4f, top, w - 4f, top + boxH, hudPaint);
            hudPaint.setColor(0xFFFFFFFF);
            canvas.drawText(l1, 12f, top + ts * 1.15f, hudPaint);
            canvas.drawText(l2, 12f, top + ts * 2.45f, hudPaint);
        } catch (Throwable ignored) { }
    }

    private boolean drawRefracted(Canvas canvas) {
        try {
            float bw = Math.max(1f, bar.width());
            float bh = Math.max(1f, bar.height());
            float radius = Math.min(bw, bh) * 0.5f;
            float capW = Math.max(1, capture.getWidth());
            float capH = Math.max(1, capture.getHeight());
            shader.setInputShader("uSrc", srcShader);
            shader.setFloatUniform("uOrigin", bar.left, bar.top);
            shader.setFloatUniform("uSize", bw, bh);
            shader.setFloatUniform("uRadius", radius);
            shader.setFloatUniform("uDensity", density);
            shader.setFloatUniform("uCapSize", capW, capH);
            shader.setFloatUniform("uCapScale", capW / bw, -capH / bh);
            shaderPaint.setShader(shader);
            shaderPaint.setStrokeWidth(0f);
            canvas.drawRect(bar, shaderPaint);
            shaderPaint.setShader(null);
            return true;
        } catch (Throwable t) {
            shaderBroken = true;
            shaderPaint.setShader(null);
            return false;
        }
    }

    /** 未采集到背景或 AGSL 不可用时的兜底：淡白玻璃膜 + 细亮边。 */
    private void drawFallback(Canvas canvas) {
        float l = bar.left, t = bar.top, r = bar.right, b = bar.bottom;
        if (r - l <= 1f || b - t <= 1f) return;
        float rad = Math.min(bar.width(), bar.height()) * 0.5f;
        path.reset();
        path.addRoundRect(bar, rad, rad, Path.Direction.CW);

        p.setStyle(Paint.Style.FILL);
        p.setShader(new LinearGradient(0f, t, 0f, b, new int[]{
                0x1CFFFFFF, 0x14FFFFFF, 0x16FFFFFF, 0x1EFFFFFF
        }, new float[]{0f, 0.34f, 0.72f, 1f}, Shader.TileMode.CLAMP));
        canvas.drawPath(path, p);
        p.setShader(null);

        canvas.save();
        canvas.clipPath(path);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(5f * density);
        p.setColor(0x0EFFFFFF);
        canvas.drawPath(path, p);
        p.setStrokeWidth(2.2f * density);
        p.setColor(0x1CFFFFFF);
        canvas.drawPath(path, p);
        canvas.restore();

        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(Math.max(1f, 1.15f * density));
        p.setShader(new LinearGradient(0f, t, 0f, t + bar.height() * 0.38f, new int[]{
                0xE6FFFFFF, 0x55FFFFFF, 0x00FFFFFF
        }, new float[]{0f, 0.35f, 1f}, Shader.TileMode.CLAMP));
        canvas.drawPath(path, p);
        p.setShader(null);

        p.setShader(new LinearGradient(0f, b, 0f, b - bar.height() * 0.32f, new int[]{
                0x99FFFFFF, 0x2AFFFFFF, 0x00FFFFFF
        }, new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP));
        canvas.drawPath(path, p);
        p.setShader(null);

        p.setStrokeWidth(Math.max(1f, 1.05f * density));
        p.setShader(new LinearGradient(l, t, r, b, new int[]{
                0xCCFFFFFF, 0x33FFFFFF, 0x1FFFFFFF, 0xA6FFFFFF
        }, new float[]{0f, 0.30f, 0.64f, 1f}, Shader.TileMode.CLAMP));
        canvas.drawPath(path, p);
        p.setShader(null);
        p.setStyle(Paint.Style.FILL);
    }

    /**
     * 兜底 AGSL：与 Compose RenderEffect 使用同一套 Glasmio Clear 精确公式（CyrNativeClearGlsl），
     * uSrc 为底栏上方内容带的 PixelCopy，按胶囊局部坐标映射到捕获带（y 翻转）。
     */
    private static final String SRC = ""
            + "uniform shader uSrc;\n"
            + "uniform float2 uOrigin;\n"
            + "uniform float2 uSize;\n"
            + "uniform float uRadius;\n"
            + "uniform float uDensity;\n"
            + "uniform float2 uCapSize;\n"
            + "uniform float2 uCapScale;\n"
            + CyrNativeClearGlsl.FUNCS
            + "float3 sampleCap(float2 barPos) {\n"
            + "    float s = min(1.0, uCapSize.y / max(uSize.y, 0.0001));\n"
            + "    float2 cp = float2(barPos.x * (uCapSize.x / max(uSize.x, 0.0001)),\n"
            + "                       uCapSize.y - uSize.y * s + barPos.y * s);\n"
            + "    cp = clamp(cp, float2(0.0, 0.0), uCapSize - float2(1.0, 1.0));\n"
            + "    return cgStraight(uSrc.eval(cp));\n"
            + "}\n"
            + "half4 main(float2 coord) {\n"
            + "    float2 q = coord - uOrigin;\n"
            + "    float pad = 2.0 * uDensity + 6.0;\n"
            + "    if (q.x < -pad || q.y < -pad || q.x > uSize.x + pad || q.y > uSize.y + pad) return half4(float4(0.0));\n"
            + "    float3 f = cgBoundaryField(q, uSize, uRadius);\n"
            + "    float sd = f.x;\n"
            + "    float2 n = f.yz;\n"
            + "    float d = uDensity;\n"
            + "    float heightPx = 18.0 * d;\n"
            + "    float amountPx = 32.5 * d;\n"
            + "    float disp = cgDisplacement(sd, 1.0 / max(heightPx, 0.0001), -amountPx);\n"
            + "    float2 samplePos = q + n * disp;\n"
            + "    float3 orig = sampleCap(q);\n"
            + "    float4 filtered = float4(sampleCap(samplePos), 1.0);\n"
            + "    float4 completed = cgCompleteClear(filtered, orig, sd, n, d);\n"
            + "    return half4(float4(clamp(completed.rgb, float3(0.0), float3(1.0)), clamp(completed.a, 0.0, 1.0)));\n"
            + "}\n";
}
