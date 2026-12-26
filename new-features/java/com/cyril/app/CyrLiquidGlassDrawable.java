package com.cyril.app;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.view.View;

/** 真实液态玻璃：截取按钮正后方的窗口背景，做 SDF 位移折射 + 镜面 rim + tint。 */
public final class CyrLiquidGlassDrawable extends Drawable {
    private final View host;
    private final boolean circle;
    private Bitmap windowBitmap;
    private final int[] hostLoc = new int[2];
    private final int[] rootLoc = new int[2];
    private final Paint meshPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint tintPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint specPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint innerPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint fallbackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path clipPath = new Path();
    private final RectF rf = new RectF();
    private final int tintColor;
    private final int borderColor = 0x33FFFFFF;

    private Bitmap blurred;
    private CyrGlassShaderRenderer shaderRenderer;
    private Bitmap specular;
    private Bitmap interiorMask;
    private float[] mesh;
    private int meshCols = 64;
    private int meshRows = 10;
    private int meshW = -1;
    private int meshH = -1;
    private int cropX = -1;
    private int cropY = -1;
    private int cropW;
    private int cropH;

    public CyrLiquidGlassDrawable(View host, Bitmap windowBitmap, int tintColor) {
        this.host = host;
        this.circle = isFabHost(host);
        this.windowBitmap = windowBitmap;
        this.tintColor = tintColor;
        ColorMatrix cm = new ColorMatrix();
        cm.setSaturation(1.5f);
        float brightness = 1.0f;
        ColorMatrix bm = new ColorMatrix(new float[] {
                brightness, 0, 0, 0, 0,
                0, brightness, 0, 0, 0,
                0, 0, brightness, 0, 0,
                0, 0, 0, 1, 0
        });
        cm.postConcat(bm);
        meshPaint.setColorFilter(new ColorMatrixColorFilter(cm));
        tintPaint.setColorFilter(new PorterDuffColorFilter(tintColor, PorterDuff.Mode.SRC_IN));
        specPaint.setColorFilter(new PorterDuffColorFilter(Color.WHITE, PorterDuff.Mode.SRC_IN));
        specPaint.setAlpha(191);
        borderPaint.setStyle(Paint.Style.STROKE);
        borderPaint.setStrokeWidth(0.5f * host.getResources().getDisplayMetrics().density);
        borderPaint.setColor(0x33FFFFFF);
        innerPaint.setStyle(Paint.Style.STROKE);
        innerPaint.setStrokeWidth(0.5f * host.getResources().getDisplayMetrics().density);
        innerPaint.setColor(0x00000000);
        fallbackPaint.setColor(0x88101620);
    }

    @Override
    public void draw(Canvas canvas) {
        try {
            drawInner(canvas);
        } catch (Throwable t) {
            try {
                Rect b = getBounds();
                if (b.width() > 0 && b.height() > 0) {
                    fallbackPaint.setColor(0x66101620);
                    canvas.drawRoundRect(new RectF(b), Math.min(b.width(), b.height()) * 0.2f,
                            Math.min(b.width(), b.height()) * 0.2f, fallbackPaint);
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private void drawInner(Canvas canvas) {
        Rect b = getBounds();
        int w = b.width();
        int h = b.height();
        if (w <= 0 || h <= 0 || windowBitmap == null || windowBitmap.isRecycled()) return;

        host.getLocationInWindow(hostLoc);
        host.getRootView().getLocationInWindow(rootLoc);
        int x = hostLoc[0] - rootLoc[0];
        int y = hostLoc[1] - rootLoc[1];
        if (x < 0) x = 0;
        if (y < 0) y = 0;
        int cw = Math.min(w, windowBitmap.getWidth() - x);
        int ch = Math.min(h, windowBitmap.getHeight() - y);
        if (cw <= 0 || ch <= 0) return;

        if (x != cropX || y != cropY || cw != cropW || ch != cropH) {
            rebuild(x, y, cw, ch);
        }
        float radius = radiusFor(w, h);
        if (shaderRenderer != null) {
            rf.set(b.left, b.top, b.right, b.bottom);
            clipPath.reset();
            clipPath.addRoundRect(rf, radius, radius, Path.Direction.CW);
            canvas.save();
            canvas.translate(b.left, b.top);
            canvas.clipPath(clipPath);
            shaderRenderer.draw(canvas, blurred);
            if (host.isPressed()) {
                Paint p = new Paint();
                p.setColor(0x12FFFFFF);
                canvas.drawRect(0, 0, w, h, p);
            }
            canvas.restore();
            return;
        }
        if (blurred == null || mesh == null || specular == null || interiorMask == null) {
            float r0 = radius;
            rf.set(b.left, b.top, b.right, b.bottom);
            canvas.drawRoundRect(rf, r0, r0, fallbackPaint);
            rf.inset(1.2f, 1.2f);
            canvas.drawRoundRect(rf, Math.max(0f, r0 - 1.2f), Math.max(0f, r0 - 1.2f), borderPaint);
            return;
        }

        rf.set(b.left, b.top, b.right, b.bottom);
        clipPath.reset();
        clipPath.addRoundRect(rf, radius, radius, Path.Direction.CW);

        canvas.save();
        canvas.translate(b.left, b.top);
        canvas.clipPath(clipPath);
        canvas.drawBitmapMesh(blurred, meshCols, meshRows, mesh, 0, null, 0, meshPaint);
        Rect src = new Rect(0, 0, interiorMask.getWidth(), interiorMask.getHeight());
        canvas.drawBitmap(interiorMask, src, new RectF(0, 0, w, h), tintPaint);
        canvas.drawBitmap(specular, src, new RectF(0, 0, w, h), specPaint);
        if (host.isPressed()) {
            Paint p = new Paint();
            p.setColor(0x14FFFFFF);
            canvas.drawRect(0, 0, w, h, p);
        }
        canvas.restore();

        float inset = borderPaint.getStrokeWidth() * 0.5f;
        rf.set(b.left + inset, b.top + inset, b.right - inset, b.bottom - inset);
        canvas.drawRoundRect(rf, Math.max(0f, radius - inset), Math.max(0f, radius - inset), borderPaint);
        rf.inset(1.5f, 1.5f);
        canvas.drawRoundRect(rf, Math.max(0f, radius - 2f), Math.max(0f, radius - 2f), innerPaint);
    }

    private void rebuild(int x, int y, int cw, int ch) {
        cropX = x;
        cropY = y;
        cropW = cw;
        cropH = ch;
        shaderRenderer = null;
        recycle(blurred);
        recycle(specular);
        recycle(interiorMask);
        try {
            float density = host.getResources().getDisplayMetrics().density;
            int blurPx = Math.max(4, (int) (5f * density));
            int div = Math.max(2, blurPx / 2);
            int sw = Math.max(1, cw / div);
            int sh = Math.max(1, ch / div);
            Bitmap crop = Bitmap.createBitmap(windowBitmap, x, y, cw, ch);
            Bitmap small = Bitmap.createScaledBitmap(crop, sw, sh, true);
            blurred = Bitmap.createScaledBitmap(small, cw, ch, true);
            if (small != crop) small.recycle();
            if (crop != small) crop.recycle();
            float radius = radiusFor(cw, ch);
            float edgeZone = 10f * density;
            edgeZone = Math.min(edgeZone, radius);
            shaderRenderer = null;
            if (CyrGlassShaderRenderer.isSupported()) {
                shaderRenderer = CyrGlassShaderRenderer.get(cw, ch, radius,
                        edgeZone, 20f * density, tintColor);
            }
            if (shaderRenderer == null) {
                int cols = Math.max(64, Math.min(240, cw / 2));
                int rows = Math.max(24, Math.min(96, ch / 2));
                meshCols = cols;
                meshRows = rows;
                mesh = CyrGlassMaps.buildFlutterMesh(cw, ch, (int) radius, edgeZone,
                        20f * density, 1.0f, cols, rows);
                float rim = 1.2f * density;
                float glow = Math.min(20f * density, Math.max(4f * density, edgeZone * 0.6f));
                specular = CyrGlassMaps.buildSpecular(cw, ch, (int) radius, edgeZone,
                        -135f, rim, glow);
                interiorMask = CyrGlassMaps.buildInteriorMask(cw, ch, (int) radius, edgeZone);
            }
        } catch (Throwable t) {
            blurred = null;
            specular = null;
            interiorMask = null;
        }
    }

    public void setBackdrop(Bitmap bg) {
        if (bg == null || bg == windowBitmap) return;
        this.windowBitmap = bg;
        this.shaderRenderer = null;
        this.cropX = -1;
        this.cropY = -1;
        this.cropW = 0;
        this.cropH = 0;
        recycle(blurred);
        recycle(specular);
        recycle(interiorMask);
        blurred = null;
        specular = null;
        interiorMask = null;
        mesh = null;
        invalidateSelf();
    }

    private float radiusFor(int w, int h) {
        if (circle) return Math.min(w, h) * 0.5f;
        float density = host.getResources().getDisplayMetrics().density;
        return Math.min(18f * density, Math.min(w, h) * 0.5f);
    }

    private static boolean isFabHost(View v) {
        if (v == null || v.getId() == View.NO_ID) return false;
        try {
            return "fabNote".equals(v.getResources().getResourceEntryName(v.getId()));
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void recycle(Bitmap b) {
        if (b != null && !b.isRecycled()) b.recycle();
    }

    @Override public void setAlpha(int alpha) { }
    @Override public void setColorFilter(ColorFilter cf) { }
    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    @Override public boolean isStateful() { return true; }
    @Override public boolean setState(int[] stateSet) {
        boolean changed = super.setState(stateSet);
        if (changed) invalidateSelf();
        return changed;
    }
}
