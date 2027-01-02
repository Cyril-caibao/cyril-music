package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.LruCache;
import android.view.View;

import java.io.File;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * 4.1.4：播放页黑胶唱片机结构（参考用户截图：黑色大唱片 + 中央圆形专辑封面 + 同心沟槽高光 +
 * 白色四角星光 + 右侧唱臂/配重/唱针，播放时唱片旋转、歌暂停时唱臂抬起归位）。
 *
 * 由 CyrVinylCompose.Cover 通过 AndroidView 嵌入 NowPlayingScreen 的封面位置（竖屏/横屏共用）。
 * 设置页关闭唱片机时原地退回普通圆角方形封面，保证不重启 Activity 也能立即生效。
 */
public final class CyrVinylView extends View {
    private static final int FRAME_MS = 33;
    private static final int IDLE_MS = 260;
    private static final float BASE_DEG_PER_SEC = 36f;
    private static final int STAR_PX = 192;
    private static volatile Bitmap starSprite;
    private static final PorterDuffXfermode ADD_MODE = new PorterDuffXfermode(PorterDuff.Mode.ADD);

    private static final LruCache<String, Bitmap> ART_CACHE = new LruCache<String, Bitmap>(24 * 1024 * 1024) {
        @Override protected int sizeOf(String key, Bitmap value) {
            return value == null ? 0 : value.getByteCount();
        }
    };
    private static final ExecutorService LOADER = Executors.newSingleThreadExecutor(new java.util.concurrent.ThreadFactory() {
        @Override public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "cyr-vinyl-art");
            t.setDaemon(true);
            return t;
        }
    });

    // 星光坐标：以唱片半径 R 为单位，相对唱片圆心（上右弧 + 下右弧，贴近参考图2）
    private static final float[][] SPARKS = new float[][]{
            {-0.52f, -0.60f, 0.62f}, {-0.30f, -0.78f, 1.00f}, {-0.06f, -0.84f, 0.55f},
            {0.20f, -0.73f, 0.82f}, {0.48f, -0.60f, 0.66f}, {0.71f, -0.45f, 0.78f},
            {0.86f, -0.20f, 0.52f}, {0.89f, 0.10f, 0.66f}, {0.77f, 0.43f, 0.92f},
            {0.57f, 0.66f, 0.56f}, {0.32f, 0.83f, 0.86f}, {0.08f, 0.88f, 0.46f},
            {-0.18f, 0.81f, 0.52f}, {0.66f, 0.02f, 0.48f}, {0.44f, 0.52f, 0.42f}
    };

    private final float density;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint artPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint shaderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    // 4.1.7：星光用「径向渐变光晕 + 线性渐变衍射星芒」的发光贴图，以 ADD 加色混合叠到唱片上，
    // 形成真实光核/色散光晕/镜头星芒的累积发光，不再手绘硬边四角星多边形。
    private final Paint glowPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Path clipPath = new Path();
    private final Path labelPath = new Path();
    private final Path armPath = new Path();
    private final RectF rf = new RectF();
    private final RectF rf2 = new RectF();
    private final Rect srcRect = new Rect();

    private RadialGradient discGrad;
    private SweepGradient sheenGrad;
    private float gradR = -1f;

    private Bitmap art;
    private String artKey;
    private int cornerDp = 8;
    private boolean attached;
    private boolean windowVisible = true;
    private boolean tickerRunning;
    private boolean prefRegistered;
    private SharedPreferences sp;
    private int stylePref = CyrVinylPrefs.DEFAULT_STYLE;
    private boolean rotatePref = true;
    private boolean armPref = true;
    private boolean sparklePref = true;
    private int speedPref = CyrVinylPrefs.DEFAULT_SPEED;

    private float rotation;
    private float spinVel;
    private float armAngle = -12f;
    private float sparkleTime;
    private long lastNs;

    private final SharedPreferences.OnSharedPreferenceChangeListener prefListener =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override public void onSharedPreferenceChanged(SharedPreferences p, String key) {
                    refreshPrefs();
                    invalidate();
                    ensureTicker();
                }
            };

    private final Runnable tick = new Runnable() {
        @Override public void run() {
            tickerRunning = false;
            if (!attached || !windowVisible) return;
            refreshPrefs();
            if (stylePref != CyrVinylPrefs.STYLE_VINYL) return;
            long now = System.nanoTime();
            float dt = lastNs == 0L ? 0.033f : (now - lastNs) / 1_000_000_000f;
            lastNs = now;
            if (dt < 0f) dt = 0f;
            if (dt > 0.08f) dt = 0.08f;
            boolean playing = CyrVinylState.isPlaying();
            float targetSpeed = (rotatePref && playing) ? BASE_DEG_PER_SEC * (speedPref / 100f) : 0f;
            float k = Math.min(1f, dt * (targetSpeed > spinVel ? 4.5f : 2.6f));
            spinVel += (targetSpeed - spinVel) * k;
            if (Math.abs(spinVel) < 0.05f) spinVel = 0f;
            rotation = (rotation + spinVel * dt) % 360f;
            if (rotation < 0f) rotation += 360f;

            float targetArm = playing ? 0f : -12f;
            armAngle += (targetArm - armAngle) * Math.min(1f, dt * 6.5f);
            if (Math.abs(targetArm - armAngle) < 0.05f) armAngle = targetArm;
            sparkleTime += dt;
            invalidate();

            boolean moving = (rotatePref && (playing || spinVel > 0.2f))
                    || Math.abs(armAngle - targetArm) > 0.08f
                    || sparklePref;
            schedule(moving ? FRAME_MS : IDLE_MS);
        }
    };

    public CyrVinylView(Context context) {
        super(context);
        density = context.getResources().getDisplayMetrics().density;
        setWillNotDraw(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        setClickable(false);
        setFocusable(false);
        fill.setStyle(Paint.Style.FILL);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeCap(Paint.Cap.ROUND);
        stroke.setStrokeJoin(Paint.Join.ROUND);
        glowPaint.setStyle(Paint.Style.FILL);
        glowPaint.setXfermode(ADD_MODE);
        try { refreshPrefs(); } catch (Throwable ignored) { }
    }

    public void setCornerDp(float corner) {
        cornerDp = Math.max(0, Math.round(corner));
        invalidate();
    }

    public void setCoverFile(File file) {
        String key = null;
        try {
            if (file != null && file.exists()) {
                key = file.getAbsolutePath() + "|" + file.lastModified() + "|" + file.length();
            }
        } catch (Throwable ignored) { }
        if (key == null ? artKey == null : key.equals(artKey)) return;
        artKey = key;
        if (key == null) {
            art = null;
            invalidate();
            return;
        }
        Bitmap hit = ART_CACHE.get(key);
        if (hit != null && !hit.isRecycled()) {
            art = hit;
            invalidate();
            return;
        }
        art = null;
        invalidate();
        final String k = key;
        final File f = file;
        LOADER.execute(new Runnable() {
            @Override public void run() {
                final Bitmap b = decodeArt(f, 720);
                if (b == null) return;
                ART_CACHE.put(k, b);
                handler.post(new Runnable() {
                    @Override public void run() {
                        if (k.equals(artKey)) {
                            art = b;
                            invalidate();
                        }
                    }
                });
            }
        });
    }

    private static Bitmap decodeArt(File f, int maxPx) {
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(f.getAbsolutePath(), o);
            int w = o.outWidth, h = o.outHeight;
            if (w <= 0 || h <= 0) return null;
            int sample = 1;
            int max = Math.max(w, h);
            while (max / sample > maxPx * 2) sample *= 2;
            BitmapFactory.Options d = new BitmapFactory.Options();
            d.inSampleSize = sample;
            d.inPreferredConfig = Bitmap.Config.ARGB_8888;
            return BitmapFactory.decodeFile(f.getAbsolutePath(), d);
        } catch (Throwable t) {
            return null;
        }
    }

    private void refreshPrefs() {
        Context c = getContext();
        sp = CyrVinylPrefs.prefs(c);
        if (sp == null) return;
        stylePref = CyrVinylPrefs.getStyle(c);
        rotatePref = CyrVinylPrefs.getRotate(c);
        armPref = CyrVinylPrefs.getArm(c);
        sparklePref = CyrVinylPrefs.getSparkle(c);
        speedPref = CyrVinylPrefs.getSpeed(c);
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        windowVisible = true;
        refreshPrefs();
        if (sp != null && !prefRegistered) {
            try {
                sp.registerOnSharedPreferenceChangeListener(prefListener);
                prefRegistered = true;
            } catch (Throwable ignored) { }
        }
        ensureTicker();
    }

    @Override protected void onDetachedFromWindow() {
        attached = false;
        stopTicker();
        if (prefRegistered && sp != null) {
            try { sp.unregisterOnSharedPreferenceChangeListener(prefListener); } catch (Throwable ignored) { }
            prefRegistered = false;
        }
        super.onDetachedFromWindow();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        windowVisible = visibility == VISIBLE;
        if (windowVisible) {
            lastNs = 0L;
            ensureTicker();
        } else {
            stopTicker();
        }
    }

    private void schedule(long delay) {
        if (!attached || !windowVisible || stylePref != CyrVinylPrefs.STYLE_VINYL) return;
        tickerRunning = true;
        handler.postDelayed(tick, delay);
    }

    private void ensureTicker() {
        if (!attached || !windowVisible || stylePref != CyrVinylPrefs.STYLE_VINYL) return;
        if (!tickerRunning) {
            tickerRunning = true;
            handler.postDelayed(tick, FRAME_MS);
        }
    }

    private void stopTicker() {
        tickerRunning = false;
        handler.removeCallbacks(tick);
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        int wm = MeasureSpec.getMode(widthSpec);
        int hm = MeasureSpec.getMode(heightSpec);
        int w = MeasureSpec.getSize(widthSpec);
        int h = MeasureSpec.getSize(heightSpec);
        if (wm == MeasureSpec.UNSPECIFIED) w = Math.round(280 * density);
        if (hm == MeasureSpec.UNSPECIFIED) h = w;
        setMeasuredDimension(resolveSize(w, widthSpec), resolveSize(h, heightSpec));
    }

    @Override protected void onDraw(Canvas canvas) {
        int w = getWidth(), h = getHeight();
        if (w <= 0 || h <= 0) return;
        try {
            if (stylePref != CyrVinylPrefs.STYLE_VINYL) {
                drawPlainCover(canvas, w, h);
                return;
            }
            drawVinyl(canvas, w, h);
        } catch (Throwable t) {
            // 4.1.5：任意绘制异常都不允许拖垮播放页，退回纯色底
            try {
                fill.setShader(null);
                fill.setColor(0xFF15171C);
                canvas.drawRect(0, 0, w, h, fill);
            } catch (Throwable ignored) { }
        }
    }

    // ---------------------------------------------------------------- 关闭时：原版圆角方形封面

    private void drawPlainCover(Canvas canvas, int w, int h) {
        float corner = cornerDp * density;
        rf.set(0, 0, w, h);
        clipPath.reset();
        clipPath.addRoundRect(rf, corner, corner, Path.Direction.CW);
        int save = canvas.save();
        canvas.clipPath(clipPath);
        fill.setShader(null);
        fill.setColor(0xFF1F242D);
        canvas.drawRect(rf, fill);
        drawArtOrPlaceholder(canvas, rf);
        canvas.restoreToCount(save);
    }

    private void drawArtOrPlaceholder(Canvas canvas, RectF area) {
        Bitmap b = art;
        if (b != null && !b.isRecycled()) {
            float bw = b.getWidth(), bh = b.getHeight();
            float scale = Math.max(area.width() / bw, area.height() / bh);
            float sw = area.width() / scale;
            float sh = area.height() / scale;
            int l = Math.max(0, Math.round((bw - sw) * 0.5f));
            int t = Math.max(0, Math.round((bh - sh) * 0.5f));
            srcRect.set(l, t, Math.min(b.getWidth(), l + Math.round(sw)), Math.min(b.getHeight(), t + Math.round(sh)));
            canvas.drawBitmap(b, srcRect, area, artPaint);
            return;
        }
        // 无封面：渐变圆底 + 音符
        float cx = area.centerX(), cy = area.centerY();
        float s = Math.min(area.width(), area.height());
        fill.setShader(new RadialGradient(cx, cy, s * 0.65f,
                new int[]{0xFF323A48, 0xFF202630, 0xFF151A22},
                new float[]{0f, 0.6f, 1f}, Shader.TileMode.CLAMP));
        canvas.drawRect(area, fill);
        fill.setShader(null);
        drawMusicNote(canvas, cx, cy, s * 0.34f, 0xA8B8CC);
    }

    private void drawMusicNote(Canvas canvas, float cx, float cy, float s, int color) {
        float headR = s * 0.155f;
        fill.setStyle(Paint.Style.FILL);
        fill.setColor(color);
        canvas.save();
        canvas.rotate(-22f, cx + s * 0.06f, cy + s * 0.20f);
        canvas.drawOval(cx - s * 0.42f - headR, cy + s * 0.20f - headR * 0.78f,
                cx - s * 0.42f + headR, cy + s * 0.20f + headR * 0.78f, fill);
        canvas.drawOval(cx + s * 0.24f - headR, cy + s * 0.02f - headR * 0.78f,
                cx + s * 0.24f + headR, cy + s * 0.02f + headR * 0.78f, fill);
        canvas.restore();
        stroke.setShader(null);
        stroke.setColor(color);
        stroke.setStrokeWidth(s * 0.075f);
        canvas.drawLine(cx - s * 0.28f, cy + s * 0.16f, cx - s * 0.28f, cy - s * 0.28f, stroke);
        canvas.drawLine(cx + s * 0.36f, cy - s * 0.02f, cx + s * 0.36f, cy - s * 0.46f, stroke);
        stroke.setStrokeWidth(s * 0.11f);
        canvas.drawLine(cx - s * 0.30f, cy - s * 0.30f, cx + s * 0.38f, cy - s * 0.48f, stroke);
    }

    // ---------------------------------------------------------------- 唱片机

    private void drawVinyl(Canvas canvas, int w, int h) {
        float min = Math.min(w, h);
        // 4.1.7：唱片整体放大（半径 0.42→0.47）并始终居中；唱臂内收，避免放大后底座超出右边界。
        float R = min * 0.47f;
        if (R <= 0) return;
        float cx = w * 0.50f;
        float cy = h * 0.50f;
        if (discGrad == null || Math.abs(gradR - R) > 0.5f) {
            gradR = R;
            discGrad = new RadialGradient(0, 0, R,
                    new int[]{0xFF262A31, 0xFF15171C, 0xFF0B0C0F, 0xFF171A20, 0xFF060709},
                    new float[]{0f, 0.28f, 0.56f, 0.84f, 1f}, Shader.TileMode.CLAMP);
            sheenGrad = new SweepGradient(0, 0,
                    new int[]{0x00000000, 0x30FFFFFF, 0x00000000, 0x16B8D8FF, 0x00000000, 0x26FFFFFF, 0x00000000},
                    new float[]{0f, 0.10f, 0.25f, 0.43f, 0.60f, 0.78f, 1f});
        }

        // 唱片下方柔和阴影（随唱片放大略收回，避免贴边裁切）
        fill.setShader(null);
        fill.setColor(0x30000000);
        canvas.drawCircle(cx, cy + R * 0.025f, R * 1.035f, fill);

        // 唱片本体（随旋转角旋转）
        int save = canvas.save();
        canvas.translate(cx, cy);
        canvas.rotate(rotation);

        fill.setShader(discGrad);
        canvas.drawCircle(0, 0, R, fill);
        fill.setShader(null);

        // 同心沟槽
        stroke.setShader(null);
        stroke.setStrokeWidth(Math.max(1f, R * 0.0042f));
        for (int i = 0; i < 34; i++) {
            float t = i / 33f;
            float gr = R * (0.30f + 0.67f * t);
            boolean major = (i % 4 == 0);
            stroke.setColor(major ? 0x26FFFFFF : 0x12FFFFFF);
            canvas.drawCircle(0, 0, gr, stroke);
        }
        // 深色间隔环
        stroke.setStrokeWidth(R * 0.020f);
        stroke.setColor(0x99000000);
        canvas.drawCircle(0, 0, R * 0.555f, stroke);

        // 转动高光（SweepGradient）
        shaderPaint.setShader(sheenGrad);
        canvas.drawCircle(0, 0, R * 0.978f, shaderPaint);
        shaderPaint.setShader(null);

        // 外缘高光与暗边
        stroke.setStrokeWidth(R * 0.014f);
        stroke.setColor(0x3CFFFFFF);
        canvas.drawCircle(0, 0, R * 0.992f, stroke);
        stroke.setStrokeWidth(R * 0.010f);
        stroke.setColor(0x66000000);
        canvas.drawCircle(0, 0, R * 1.004f, stroke);

        // 中央圆形专辑封面（随唱片旋转）
        float labelR = R * 0.485f;
        labelPath.reset();
        labelPath.addCircle(0, 0, labelR, Path.Direction.CW);
        int save2 = canvas.save();
        canvas.clipPath(labelPath);
        rf.set(-labelR, -labelR, labelR, labelR);
        drawArtOrPlaceholder(canvas, rf);
        canvas.restoreToCount(save2);

        // 封面外圈压边阴影与细高光
        stroke.setStrokeWidth(R * 0.030f);
        stroke.setColor(0xB80A0B0D);
        canvas.drawCircle(0, 0, labelR + R * 0.008f, stroke);
        stroke.setStrokeWidth(R * 0.010f);
        stroke.setColor(0x3DFFFFFF);
        canvas.drawCircle(0, 0, labelR - R * 0.012f, stroke);

        canvas.restoreToCount(save);

        // 星光（不随唱片旋转，缓慢闪烁）
        if (sparklePref) drawSparkles(canvas, cx, cy, R);

        // 右侧唱臂/配重/唱针
        if (armPref) drawTonearm(canvas, cx, cy, R);
    }

    /** 生成 192px 的星光发光贴图：高光白芯 + 冰蓝/蓝紫径向光晕 + 暖冷色散边 + 线性渐变衍射星芒。 */
    private static Bitmap starSprite() {
        Bitmap b = starSprite;
        if (b != null && !b.isRecycled()) return b;
        synchronized (CyrVinylView.class) {
            b = starSprite;
            if (b != null && !b.isRecycled()) return b;
            try {
                Bitmap out = Bitmap.createBitmap(STAR_PX, STAR_PX, Bitmap.Config.ARGB_8888);
                Canvas c = new Canvas(out);
                float h = STAR_PX * 0.5f;
                Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
                p.setStyle(Paint.Style.FILL);

                // 1) 最外层色散晕：中心透明，蓝/青/暖紫在光圈边缘薄薄分离，最外缘完全透明（无硬边）
                p.setShader(new RadialGradient(h, h, h * 0.99f,
                        new int[]{0x00000000, 0x00000000, 0x244A9DFF, 0x2A7E5CFF, 0x00000000},
                        new float[]{0f, 0.42f, 0.65f, 0.82f, 1f}, Shader.TileMode.CLAMP));
                c.drawCircle(h, h, h * 0.99f, p);

                // 2) 主光晕：炽白核心 → 冰蓝 → 蓝紫 → 透明的大范围径向渐变
                p.setShader(new RadialGradient(h, h, h * 0.74f,
                        new int[]{0xFFFFFFFF, 0xEAF4FBFF, 0x9E78C8FF, 0x465C8CFF, 0x126A58FF, 0x00000000},
                        new float[]{0f, 0.07f, 0.22f, 0.48f, 0.78f, 1f}, Shader.TileMode.CLAMP));
                c.drawCircle(h, h, h * 0.74f, p);

                // 3) 主衍射星芒：十字光束的柔边外层 + 细亮光丝，沿两端渐隐
                drawSpriteRay(c, h, 0f, h * 0.98f, h * 0.060f, 0.80f);
                drawSpriteRay(c, h, 90f, h * 0.98f, h * 0.060f, 0.80f);
                drawSpriteRay(c, h, 0f, h * 0.98f, h * 0.017f, 1.0f);
                drawSpriteRay(c, h, 90f, h * 0.98f, h * 0.017f, 1.0f);

                // 4) 斜向短星芒，形成 8 角镜头星芒的层次（比主星芒暗，避免手绘感）
                drawSpriteRay(c, h, 45f, h * 0.54f, h * 0.024f, 0.46f);
                drawSpriteRay(c, h, 135f, h * 0.54f, h * 0.024f, 0.46f);

                // 5) 中央炽白光核：极亮且柔边
                p.setShader(new RadialGradient(h, h, h * 0.105f,
                        new int[]{0xFFFFFFFF, 0xF2FFFFFF, 0x66D8F2FF, 0x00000000},
                        new float[]{0f, 0.22f, 0.62f, 1f}, Shader.TileMode.CLAMP));
                c.drawCircle(h, h, h * 0.105f, p);

                starSprite = out;
                return out;
            } catch (Throwable t) {
                return null;
            }
        }
    }

    private static void drawSpriteRay(Canvas c, float h, float angleDeg, float len, float width, float alpha) {
        int aSoft = Math.max(0, Math.min(255, Math.round(255 * alpha * 0.22f)));
        int aMid = Math.max(0, Math.min(255, Math.round(255 * alpha * 0.62f)));
        int aHot = Math.max(0, Math.min(255, Math.round(255 * alpha)));
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeWidth(width);
        p.setShader(new LinearGradient(-len, 0f, len, 0f,
                new int[]{
                        0x00FFFFFF,
                        (aSoft << 24) | 0xCFE8FF,
                        (aMid << 24) | 0xEFF8FF,
                        (aHot << 24) | 0xFFFFFF,
                        (aMid << 24) | 0xEFF8FF,
                        (aSoft << 24) | 0xCFE8FF,
                        0x00FFFFFF
                },
                new float[]{0f, 0.16f, 0.38f, 0.50f, 0.62f, 0.84f, 1f}, Shader.TileMode.CLAMP));
        int save = c.save();
        c.translate(h, h);
        c.rotate(angleDeg);
        c.drawLine(-len, 0f, len, 0f, p);
        c.restoreToCount(save);
    }

    private void drawSparkles(Canvas canvas, float cx, float cy, float R) {
        Bitmap sprite = starSprite();
        if (sprite == null) return;
        try {
            for (int i = 0; i < SPARKS.length; i++) {
                float[] s = SPARKS[i];
                float x = cx + s[0] * R;
                float y = cy + s[1] * R;
                float base = s[2] * R * 0.052f;
                float wave = 0.5f + 0.5f * (float) Math.sin(sparkleTime * 2.1f + i * 1.37f);
                float intensity = 0.30f + 0.70f * wave;
                float dest = base * 6.4f * (0.82f + 0.30f * wave);
                int alpha = Math.round(70 + 185 * intensity);
                if (alpha > 255) alpha = 255;

                // 主光晕 + 衍射星芒贴图（ADD 加色混合：与唱片底色真实累加光线）
                float half = dest * 0.5f;
                rf.set(x - half, y - half, x + half, y + half);
                glowPaint.setAlpha(alpha);
                canvas.drawBitmap(sprite, null, rf, glowPaint);

                // 更小更亮的二次叠加：让亮星中心形成过曝白核与短星芒（自然镜头光斑的层次）
                if (s[2] >= 0.60f) {
                    float core = dest * 0.46f;
                    float ch = core * 0.5f;
                    rf.set(x - ch, y - ch, x + ch, y + ch);
                    glowPaint.setAlpha(Math.min(255, alpha + 12));
                    canvas.drawBitmap(sprite, null, rf, glowPaint);
                }
            }
        } finally {
            glowPaint.setAlpha(255);
        }
    }

    private void drawTonearm(Canvas canvas, float cx, float cy, float R) {
        // 4.1.7：唱片放大且居中后，唱臂底座/转轴向左内收，保证底座右缘仍在视图内。
        float pivotX = cx + R * 0.965f;
        float pivotY = cy - R * 0.68f;

        // 底座板（静止）
        rf.set(pivotX - R * 0.085f, pivotY - R * 0.17f, pivotX + R * 0.085f, pivotY + R * 0.33f);
        fill.setShader(null);
        fill.setColor(0xE01A1D23);
        canvas.drawRoundRect(rf, R * 0.085f, R * 0.085f, fill);
        rf2.set(rf.left + R * 0.008f, rf.top + R * 0.008f, rf.right - R * 0.008f, rf.bottom - R * 0.008f);
        stroke.setStrokeWidth(Math.max(1f, R * 0.008f));
        stroke.setColor(0x30FFFFFF);
        canvas.drawRoundRect(rf2, R * 0.078f, R * 0.078f, stroke);

        int save = canvas.save();
        canvas.rotate(armAngle, pivotX, pivotY);

        // 配重/转轴头
        rf.set(pivotX - R * 0.085f, pivotY - R * 0.16f, pivotX + R * 0.085f, pivotY + R * 0.10f);
        fill.setColor(0xFF2C3038);
        canvas.drawRoundRect(rf, R * 0.065f, R * 0.065f, fill);
        rf2.set(rf.left + R * 0.010f, rf.top + R * 0.010f, rf.right - R * 0.010f, rf.bottom - R * 0.010f);
        stroke.setStrokeWidth(Math.max(1f, R * 0.010f));
        stroke.setColor(0x4DFFFFFF);
        canvas.drawRoundRect(rf2, R * 0.058f, R * 0.058f, stroke);
        stroke.setStrokeWidth(Math.max(1f, R * 0.014f));
        stroke.setColor(0x807C8492);
        canvas.drawCircle(pivotX, pivotY - R * 0.03f, R * 0.045f, stroke);
        fill.setColor(0xFF101217);
        canvas.drawCircle(pivotX, pivotY - R * 0.03f, R * 0.028f, fill);

        // 唱臂（竖杆 + 弯折肘部 + 斜向唱头段）
        float endX = cx + R * 0.685f;
        float endY = cy + R * 0.585f;
        armPath.reset();
        armPath.moveTo(pivotX - R * 0.020f, pivotY + R * 0.08f);
        armPath.lineTo(pivotX - R * 0.014f, cy + R * 0.04f);
        armPath.quadTo(pivotX - R * 0.014f, cy + R * 0.30f, cx + R * 0.805f, cy + R * 0.465f);
        armPath.lineTo(endX, endY);

        stroke.setStrokeCap(Paint.Cap.ROUND);
        stroke.setStrokeJoin(Paint.Join.ROUND);
        stroke.setColor(0x66000000);
        stroke.setStrokeWidth(R * 0.055f);
        canvas.drawPath(armPath, stroke);
        stroke.setColor(0xFF8E95A2);
        stroke.setStrokeWidth(R * 0.030f);
        canvas.drawPath(armPath, stroke);
        stroke.setColor(0xFFD9DEE8);
        stroke.setStrokeWidth(R * 0.010f);
        canvas.drawPath(armPath, stroke);

        // 唱头/唱针（沿末段方向约 40°）
        canvas.save();
        canvas.translate(endX, endY);
        canvas.rotate(40f);
        rf.set(-R * 0.055f, -R * 0.055f, R * 0.055f, R * 0.115f);
        fill.setColor(0xFF2B2F37);
        canvas.drawRoundRect(rf, R * 0.035f, R * 0.035f, fill);
        rf2.set(rf.left + R * 0.010f, rf.top + R * 0.010f, rf.right - R * 0.010f, rf.bottom - R * 0.010f);
        stroke.setStrokeWidth(Math.max(1f, R * 0.008f));
        stroke.setColor(0x40FFFFFF);
        canvas.drawRoundRect(rf2, R * 0.028f, R * 0.028f, stroke);
        stroke.setColor(0xFFD5DAE3);
        stroke.setStrokeWidth(R * 0.016f);
        canvas.drawLine(0, R * 0.115f, 0, R * 0.185f, stroke);
        fill.setColor(0xFFF0F3F8);
        canvas.drawCircle(0, R * 0.185f, R * 0.012f, fill);
        canvas.restore();

        canvas.restoreToCount(save);
    }
}