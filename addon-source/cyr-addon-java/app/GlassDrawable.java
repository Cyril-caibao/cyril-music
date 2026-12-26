package com.cyril.app;

import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.view.View;

/**
 * 液态玻璃（v1.1）。
 *
 * Android 13+：走 {@link GlassShader} 的折射着色器——按 SDF 法线把背后的壁纸真的掰弯，
 * 边缘有色散、有 Fresnel 反射、有厚度内阴影，中间是清的。
 *
 * 低版本 / 着色器编译失败：退回渐变方案（只有光，没有边），但补一条只出现在
 * 迎光侧的极窄亮边，避免"平板一样的膜"。
 */
public final class GlassDrawable extends Drawable {

    private final float radius;
    private final int tint;
    private final float density;
    /** 宿主 View：背景 Drawable 的 callback 未必是 View（StateListDrawable 会吃掉），所以显式传。 */
    private View host;

    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF r = new RectF();
    private final Matrix mtx = new Matrix();

    private boolean pressed;

    // 渐变兜底
    private int cw = -1, ch = -1;
    private LinearGradient bodyGrad, sheenGrad, rimGrad;
    private RadialGradient specGrad;

    // 折射
    private RuntimeShader shader;
    private BitmapShader src;
    private int srcGen = -1;
    private boolean glassBroken;
    private final int[] loc = new int[2];

    public GlassDrawable(float radiusPx, int tintValue, float density) {
        this(radiusPx, tintValue, density, null);
    }

    public GlassDrawable(float radiusPx, int tintValue, float density, View host) {
        this.host = host;
        this.radius = radiusPx;
        this.tint = clamp(tintValue);
        this.density = density <= 0 ? 1f : density;
        p.setStyle(Paint.Style.FILL);
    }

    private static int clamp(int v) {
        return v < 0 ? 0 : (v > 255 ? 255 : v);
    }

    private static int a(int alpha, int rgb) {
        return (clamp(alpha) << 24) | (rgb & 0xFFFFFF);
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        if (b.width() <= 0 || b.height() <= 0) return;
        r.set(b.left, b.top, b.right, b.bottom);
        float rad = Math.min(radius, Math.min(r.width(), r.height()) / 2f);

        if (drawRefraction(c, b, rad)) return;
        drawFallback(c, rad);
    }

    // ---------------- 折射 ----------------

    private boolean drawRefraction(Canvas c, Rect b, float rad) {
        if (glassBroken || !GlassShader.supported() || !Backdrop.ready()) return false;
        View host = this.host != null ? this.host
                : (getCallback() instanceof View ? (View) getCallback() : null);
        if (host == null) return false;

        if (shader == null) {
            shader = GlassShader.create();
            if (shader == null) {
                glassBroken = true;
                return false;
            }
        }
        if (src == null || srcGen != Backdrop.gen) {
            try {
                src = new BitmapShader(Backdrop.bmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                srcGen = Backdrop.gen;
            } catch (Throwable t) {
                glassBroken = true;
                return false;
            }
        }

        host.getLocationInWindow(loc);

        float s = Backdrop.scale;
        if (!(s > 0)) return false;
        // texel = (window - ox) / s
        mtx.setScale(1f / s, 1f / s);
        mtx.postTranslate((loc[0] - Backdrop.ox) / s, (loc[1] - Backdrop.oy) / s);
        src.setLocalMatrix(mtx);

        float w = b.width(), h = b.height();
        float bezel = Math.min(dp(15f), Math.min(w, h) * 0.26f);
        float base = tint / 255f;

        try {
            shader.setInputShader("uSrc", src);
            shader.setFloatUniform("uOrigin", b.left, b.top);
            shader.setFloatUniform("uSize", w, h);
            shader.setFloatUniform("uRadius", rad);
            shader.setFloatUniform("uBezel", bezel);
            shader.setFloatUniform("uTint", 1f, 1f, 1f);
            shader.setFloatUniform("uTintA", base * (pressed ? 1.7f : 1.0f) * 1.05f);
            shader.setFloatUniform("uLight", -0.42f, -0.91f);
            shader.setFloatUniform("uSpec", pressed ? 0.95f : 0.40f);
            shader.setFloatUniform("uFrost", pressed ? 1.0f : 0.35f);
            shader.setFloatUniform("uDisp", 1.0f);
            shader.setFloatUniform("uChroma", 0.008f);
        } catch (Throwable t) {
            glassBroken = true;
            return false;
        }

        p.setShader(shader);
        c.drawRoundRect(r, rad, rad, p);
        p.setShader(null);
        return true;
    }

    // ---------------- 兜底 ----------------

    private void drawFallback(Canvas c, float rad) {
        ensure();
        p.setStyle(Paint.Style.FILL);

        p.setShader(bodyGrad);
        c.drawRoundRect(r, rad, rad, p);

        p.setShader(sheenGrad);
        c.drawRoundRect(r, rad, rad, p);

        p.setShader(specGrad);
        c.drawRoundRect(r, rad, rad, p);

        // 迎光侧极窄亮边：只有一侧亮，所以读起来是"厚度"而不是"相框"
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(Math.max(1f, dp(1.1f)));
        p.setShader(rimGrad);
        c.drawRoundRect(new RectF(r.left + p.getStrokeWidth() / 2f, r.top + p.getStrokeWidth() / 2f,
                r.right - p.getStrokeWidth() / 2f, r.bottom - p.getStrokeWidth() / 2f),
                Math.max(0f, rad - p.getStrokeWidth() / 2f), Math.max(0f, rad - p.getStrokeWidth() / 2f), p);
        p.setStyle(Paint.Style.FILL);
        p.setShader(null);
    }

    private float dp(float v) {
        return v * density;
    }

    private void ensure() {
        int w = Math.max(1, (int) r.width());
        int h = Math.max(1, (int) r.height());
        if (w == cw && h == ch && bodyGrad != null) return;
        cw = w;
        ch = h;

        bodyGrad = new LinearGradient(r.left, r.top, r.left + w * 0.16f, r.bottom,
                a(tint, 0xFFFFFF), a((int) (tint * 0.18f), 0xFFFFFF), Shader.TileMode.CLAMP);

        sheenGrad = new LinearGradient(r.left, r.top, r.right, r.bottom,
                new int[]{a(9, 0xFFFFFF), a(4, 0xFFFFFF), a(0, 0xFFFFFF)},
                new float[]{0f, 0.42f, 0.78f}, Shader.TileMode.CLAMP);

        specGrad = new RadialGradient(r.left + w * 0.26f, r.top + h * 0.01f,
                Math.max(w, h) * 0.72f,
                a(17, 0xFFFFFF), a(0, 0xFFFFFF), Shader.TileMode.CLAMP);

        rimGrad = new LinearGradient(r.left, r.top, r.right, r.bottom,
                new int[]{a(46, 0xFFFFFF), a(10, 0xFFFFFF), a(0, 0xFFFFFF), a(0, 0xFFFFFF)},
                new float[]{0f, 0.30f, 0.55f, 1f}, Shader.TileMode.CLAMP);
    }

    @Override
    protected boolean onStateChange(int[] state) {
        boolean ps = false;
        for (int s : state) if (s == android.R.attr.state_pressed) ps = true;
        if (ps != pressed) {
            pressed = ps;
            invalidateSelf();
        }
        return true;
    }

    @Override
    public boolean isStateful() {
        return true;
    }

    @Override
    public void setAlpha(int alpha) {
    }

    @Override
    public void setColorFilter(ColorFilter cf) {
    }

    @Override
    public int getOpacity() {
        return android.graphics.PixelFormat.TRANSLUCENT;
    }
}
