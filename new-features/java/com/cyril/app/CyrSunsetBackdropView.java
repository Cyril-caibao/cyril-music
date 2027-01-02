package com.cyril.app;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;

/**
 * 4.3.2：日落写实动态背景（位于页面内容下方，绝不遮挡歌词、歌名和播放控件）。
 *
 * 用软件内原有日落原图（assets/cyr_fx/sunset_plate.jpg）做固定机位的实时微动：
 *   - 视角完全锁定：不缩放、不平移，海平线与太阳位置固定；
 *   - 云层区：极缓慢的柔和横向形变；
 *   - 海面区：基于 drawBitmapMesh 的多相位细波起伏，越靠近画面底部波动越明显；
 *   - 太阳光晕呼吸 + 海面金色倒影细碎闪烁；
 *   - 前后往返循环：相位按 0 → 4s → 0 往返，天然首尾衔接。
 *
 * 由 CyrLyricFxView 的“日落”特效状态通过静态字段驱动，只在歌词命中「日落」时显示。
 */
public final class CyrSunsetBackdropView extends View {
    private static final String PLATE_ASSET = "cyr_fx/sunset_plate.jpg";
    private static final float HORIZON_FRAC = 0.635f;   // 原图海平线所在高度比例
    private static final float SUN_Y_FRAC = 0.586f;     // 原图太阳中心高度比例
    private static final float CYCLE_HALF_SEC = 4.0f;   // 单程 4 秒，往返共 8 秒
    // 4.4.0：网格 29×41 顶点（原 33×49），顶点/三角形减少约 26%，固定机位观感不变，降低每帧 trig 与 GPU 网格开销
    private static final int MESH_W = 28;
    private static final int MESH_H = 40;
    private static final long FRAME_MS = 33L; // 缓慢海面/云层以 ~30fps 刷新，把刷新带宽让给界面与音频线程

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Paint meshPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint glowPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint scrimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final PorterDuffXfermode xferAdd = new PorterDuffXfermode(PorterDuff.Mode.ADD);

    private Bitmap plate;
    private boolean plateTried;
    private boolean attached;
    private boolean windowVisible;
    private boolean tickerRunning;
    private boolean wasActive;
    private long lastTickMs;
    private float animClock;
    private float drawClock;

    private int geomW;
    private int geomH;
    private float scale;
    private float left;
    private float top;
    private float drawW;
    private float drawH;
    private float horizonY;
    private float sunX;
    private float sunY;
    private float[] baseX;
    private float[] baseY;
    private float[] verts;

    private LinearGradient scrimShader;
    private RadialGradient haloWideShader;
    private RadialGradient haloTightShader;
    private RadialGradient glintShader;

    private final Runnable ticker = new Runnable() {
        @Override public void run() {
            if (!attached || !windowVisible) {
                tickerRunning = false;
                return;
            }
            long now = SystemClock.uptimeMillis();
            float dt = lastTickMs == 0L ? 0.016f : Math.min(0.05f, (now - lastTickMs) / 1000f);
            lastTickMs = now;
            boolean active = isSceneActive();
            if (active) {
                if (!wasActive) {
                    animClock = 0f;
                    lastTickMs = now;
                } else {
                    animClock += dt;
                }
                drawClock += dt;
                invalidate();
            } else if (wasActive) {
                invalidate();
            }
            wasActive = active;
            handler.postDelayed(this, active ? FRAME_MS : 120L);
        }
    };

    public CyrSunsetBackdropView(android.content.Context context) {
        super(context);
        setWillNotDraw(false);
        setClickable(false);
        setFocusable(false);
        setFocusableInTouchMode(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        glowPaint.setXfermode(xferAdd);
    }

    private static boolean isSceneActive() {
        return CyrLyricFxView.sunsetSceneEffect() == CyrLyricFxKeywords.FX_SUNSET
                && CyrLyricFxView.sunsetSceneAlpha() > 0.001f;
    }

    @Override public boolean onTouchEvent(android.view.MotionEvent event) {
        return false;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        windowVisible = true;
        ensurePlate();
        startTicker();
    }

    @Override protected void onDetachedFromWindow() {
        attached = false;
        stopTicker();
        super.onDetachedFromWindow();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        windowVisible = visibility == VISIBLE;
        if (attached) {
            if (windowVisible) {
                lastTickMs = 0L;
                startTicker();
            } else {
                stopTicker();
            }
        }
    }

    @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        if (w > 0 && h > 0) rebuildGeometry(w, h);
    }

    private void startTicker() {
        if (!attached || !windowVisible || tickerRunning) return;
        tickerRunning = true;
        lastTickMs = 0L;
        handler.removeCallbacks(ticker);
        handler.post(ticker);
    }

    private void stopTicker() {
        tickerRunning = false;
        handler.removeCallbacks(ticker);
    }

    private void ensurePlate() {
        if (plateTried) return;
        plateTried = true;
        try {
            BitmapFactory.Options opt = new BitmapFactory.Options();
            opt.inScaled = false;
            opt.inPreferredConfig = Bitmap.Config.ARGB_8888;
            plate = decodeAsset(getContext().getAssets(), PLATE_ASSET, opt);
        } catch (Throwable ignored) {
            plate = null;
        }
        if (plate != null && getWidth() > 0 && getHeight() > 0) {
            rebuildGeometry(getWidth(), getHeight());
        }
    }

    private static Bitmap decodeAsset(android.content.res.AssetManager am, String path, BitmapFactory.Options opt) {
        java.io.InputStream in = null;
        try {
            in = am.open(path);
            return BitmapFactory.decodeStream(in, null, opt);
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) {
                try { in.close(); } catch (Throwable ignored) { }
            }
        }
    }

    private void rebuildGeometry(int w, int h) {
        if (plate == null || plate.getWidth() <= 0 || plate.getHeight() <= 0) return;
        geomW = w;
        geomH = h;
        // 固定 3% 余量，保证网格轻微波动时边缘不露底；这是静态安全边，不是镜头缩放动画
        scale = Math.max(w / (float) plate.getWidth(), h / (float) plate.getHeight()) * 1.03f;
        drawW = plate.getWidth() * scale;
        drawH = plate.getHeight() * scale;
        left = (w - drawW) * 0.5f;
        top = (h - drawH) * 0.5f;
        horizonY = top + drawH * HORIZON_FRAC;
        sunX = w * 0.5f;
        sunY = top + drawH * SUN_Y_FRAC;

        int cols = MESH_W + 1;
        int rows = MESH_H + 1;
        int count = cols * rows;
        if (baseX == null || baseX.length != count) {
            baseX = new float[count];
            baseY = new float[count];
            verts = new float[count * 2];
        }
        int k = 0;
        for (int r = 0; r < rows; r++) {
            float v = r / (float) MESH_H;
            float y = top + v * drawH;
            for (int c = 0; c < cols; c++) {
                float u = c / (float) MESH_W;
                float x = left + u * drawW;
                baseX[k] = x;
                baseY[k] = y;
                k++;
            }
        }

        // 4.3.3：大幅减薄压暗层，让日落晚霞与海面保持鲜明；只在顶部状态栏和底部控件/导航区适度压暗
        scrimShader = new LinearGradient(0f, 0f, 0f, h,
                new int[]{
                        0x800B0712, 0x380B0712, 0x240B0712, 0x1F0B0712,
                        0x260B0712, 0x400B0712, 0x730B0712, 0xA60B0712
                },
                new float[]{0f, 0.12f, 0.26f, 0.42f, 0.56f, 0.70f, 0.86f, 1f},
                Shader.TileMode.CLAMP);

        haloWideShader = new RadialGradient(sunX, sunY, Math.max(1f, w * 0.52f),
                new int[]{0x5CFFE2B8, 0x2AFFC27A, 0x00FFB060},
                new float[]{0f, 0.42f, 1f}, Shader.TileMode.CLAMP);
        haloTightShader = new RadialGradient(sunX, sunY, Math.max(1f, w * 0.19f),
                new int[]{0xA8FFF4DC, 0x3CFFD696, 0x00FFC27A},
                new float[]{0f, 0.40f, 1f}, Shader.TileMode.CLAMP);
        glintShader = new RadialGradient(0f, 0f, 1f,
                new int[]{0xA8FFE8B8, 0x3CFFC87A, 0x00FFB060},
                new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP);
        // 4.3.3：略提饱和度，让晚霞层次更清楚（不改变构图和机位）
        android.graphics.ColorMatrix cm = new android.graphics.ColorMatrix();
        cm.setSaturation(1.12f);
        meshPaint.setColorFilter(new android.graphics.ColorMatrixColorFilter(cm));
    }

    @Override protected void onDraw(Canvas canvas) {
        if (plate == null) return;
        float alpha = CyrLyricFxView.sunsetSceneAlpha();
        if (CyrLyricFxView.sunsetSceneEffect() != CyrLyricFxKeywords.FX_SUNSET || alpha <= 0.001f) return;
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        if (geomW != w || geomH != h || verts == null) rebuildGeometry(w, h);
        if (verts == null || scrimShader == null) return;
        if (alpha > 1f) alpha = 1f;

        drawScene(canvas, w, h, alpha);
    }

    private float pingPongClock() {
        float half = CYCLE_HALF_SEC;
        float period = half * 2f;
        float c = animClock % period;
        if (c < 0f) c += period;
        return c <= half ? c : period - c;
    }

    private void drawScene(Canvas canvas, int w, int h, float alpha) {
        float t = pingPongClock();
        float d = w / 1080f;                      // 以 1080p 宽为基准的像素尺度
        float waterH = Math.max(1f, h - horizonY);
        int cols = MESH_W + 1;
        int rows = MESH_H + 1;
        int idx = 0;

        for (int r = 0; r < rows; r++) {
            int rowBase = r * cols;
            for (int c = 0; c < cols; c++) {
                float bx = baseX[rowBase + c];
                float by = baseY[rowBase + c];
                float dx = 0f, dy = 0f;
                if (by > horizonY) {
                    float depth = (by - horizonY) / waterH;
                    if (depth > 1f) depth = 1f;
                    float smooth = depth * depth * (3f - 2f * depth);
                    float fadeIn = depth / 0.07f;
                    if (fadeIn > 1f) fadeIn = 1f;
                    fadeIn = fadeIn * fadeIn * (3f - 2f * fadeIn);
                    // 主波列（横向传播 + 纵向轻微涌动）
                    float p1 = t * 1.12f + by * 0.018f + bx * 0.0062f;
                    float p2 = t * 1.62f - by * 0.011f + bx * 0.0105f;
                    float p3 = t * 0.86f + by * 0.006f - bx * 0.0042f;
                    float ampX = (1.8f + 6.8f * smooth) * d;
                    float ampY = (0.7f + 2.5f * smooth) * d;
                    dx = ((float) Math.sin(p1) * 0.62f + (float) Math.sin(p2) * 0.38f) * ampX
                            + (float) Math.sin(p3) * 1.15f * d * smooth;
                    dy = (float) Math.cos(p1 * 0.83f + 0.7f) * ampY
                            + (float) Math.sin(p2 * 0.61f) * 0.75f * d * smooth;
                    dx *= fadeIn;
                    dy *= fadeIn;
                } else if (by > top) {
                    // 天空云层：极缓慢的柔和横向形变（海平线和太阳附近衰减为 0，不移动太阳）
                    float q = by / Math.max(1f, horizonY);
                    if (q < 0f) q = 0f;
                    if (q > 1f) q = 1f;
                    float mask = (float) Math.sin(Math.PI * q);
                    mask *= mask;
                    dx = (float) Math.sin(t * 0.52f + by * 0.0082f + bx * 0.0032f) * 3.4f * d * mask;
                    dy = (float) Math.cos(t * 0.40f + bx * 0.0040f + by * 0.0030f) * 0.9f * d * mask;
                }
                verts[idx++] = bx + dx;
                verts[idx++] = by + dy;
            }
        }

        meshPaint.setAlpha((int) (255f * alpha + 0.5f));
        canvas.drawBitmapMesh(plate, MESH_W, MESH_H, verts, 0, null, 0, meshPaint);

        // 柔和光晕呼吸（低强度，保留原图细节）
        float breath = 0.62f + 0.20f * (float) Math.sin(t * 1.55f);
        float breath2 = 0.55f + 0.16f * (float) Math.sin(t * 1.55f + 0.9f);
        glowPaint.setXfermode(xferAdd);
        glowPaint.setShader(haloWideShader);
        glowPaint.setAlpha((int) (255f * alpha * Math.min(1f, breath) + 0.5f));
        canvas.drawCircle(sunX, sunY, w * 0.52f, glowPaint);
        glowPaint.setShader(haloTightShader);
        glowPaint.setAlpha((int) (255f * alpha * Math.min(1f, breath2) + 0.5f));
        canvas.drawCircle(sunX, sunY, w * 0.19f, glowPaint);

        // 海面金色倒影碎光：沿太阳正下方细碎闪动（低透明度、非规则光带）
        glowPaint.setShader(glintShader);
        for (int i = 0; i < 12; i++) {
            float fi = i / 11f;
            float y = horizonY + (0.030f + 0.310f * fi) * waterH;
            float spread = (0.016f + 0.052f * fi) * w;
            float ox = (float) Math.sin(t * 1.55f + i * 1.37f) * (0.003f + 0.009f * fi) * w;
            float flicker = 0.5f + 0.5f * (float) Math.sin(t * 2.15f + i * 1.93f);
            float a = (0.20f + 0.45f * flicker) * (0.62f - 0.32f * fi) * alpha;
            canvas.save();
            canvas.translate(sunX + ox, y);
            canvas.scale(spread, Math.max(1f, (0.0045f + 0.0035f * fi) * h));
            glowPaint.setAlpha((int) (255f * a + 0.5f));
            canvas.drawCircle(0f, 0f, 1f, glowPaint);
            canvas.restore();
        }
        glowPaint.setShader(null);
        glowPaint.setXfermode(null);

        // 上下压暗层（位于背景内部、界面内容之下）
        scrimPaint.setShader(scrimShader);
        scrimPaint.setAlpha((int) (255f * alpha + 0.5f));
        canvas.drawRect(0f, 0f, w, h, scrimPaint);
        scrimPaint.setShader(null);
        scrimPaint.setAlpha(255);
        meshPaint.setAlpha(255);
    }
}
