package com.cyril.app;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.view.View;

import java.lang.ref.WeakReference;

/**
 * 4.0.88：Clear 玻璃专用的「清晰壁纸」采样源。
 *
 * 旧 Backdrop.bmp 是 Wallpaper.blur() 后的预模糊壁纸，Clear（minimal diffusion，0.75dp）
 * 若继续采样它就会失去 Glasmio 原版 Clear 的「清透、几乎不磨砂、背景线条清晰」观感。
 * 这里在 MainActivity.applyBackground() 生成模糊壁纸时，同步从原始壁纸派生一张
 * 清晰副本（最大边 960px，应用与背景相同的 vivid(1.7, 1.06) 色彩滤镜），供 Clear 材质折射。
 * Regular 仍使用预模糊 Backdrop，保持 5dp 磨砂。
 */
public final class CyrBackdropSharp {
    private static volatile Bitmap bmp;
    private static volatile int gen;
    private static volatile WeakReference<View> hostRef;

    private CyrBackdropSharp() { }

    public static void setFromRaw(Bitmap raw, View host) {
        if (raw == null || raw.isRecycled()) return;
        try {
            if (host != null) hostRef = new WeakReference<>(host);
            int w = raw.getWidth();
            int h = raw.getHeight();
            if (w <= 0 || h <= 0) return;
            int maxDim = 960;
            float s = Math.min(1f, maxDim / (float) Math.max(w, h));
            int nw = Math.max(1, Math.round(w * s));
            int nh = Math.max(1, Math.round(h * s));
            Bitmap out = Bitmap.createBitmap(nw, nh, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(out);
            Paint p = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            p.setColorFilter(new ColorMatrixColorFilter(vivid(1.7f, 1.06f)));
            c.drawBitmap(raw, null, new Rect(0, 0, nw, nh), p);
            Bitmap old = bmp;
            bmp = out;
            gen++;
            if (old != null && old != out && !old.isRecycled()) old.recycle();
        } catch (Throwable ignored) { }
    }

    static boolean ready() {
        Bitmap b = bmp;
        return b != null && !b.isRecycled() && b.getWidth() > 0 && b.getHeight() > 0 && host() != null;
    }

    static Bitmap bmp() { return bmp; }

    static int gen() { return gen; }

    static View host() {
        WeakReference<View> r = hostRef;
        return r != null ? r.get() : null;
    }

    /** 与 Wallpaper.vivid(1.7, 1.06) 相同的色彩矩阵（new-features 编译期看不到 Wallpaper，故内联）。 */
    private static ColorMatrix vivid(float f, float f2) {
        float f3 = 1.0f - f;
        float f4 = 0.213f * f3;
        float f5 = 0.715f * f3;
        float f6 = f3 * 0.072f;
        float f7 = (f4 + f) * f2;
        float f8 = f5 * f2;
        float f9 = f6 * f2;
        float f10 = f4 * f2;
        return new ColorMatrix(new float[]{
                f7, f8, f9, 0.0f, 0.0f,
                f10, (f5 + f) * f2, f9, 0.0f, 0.0f,
                f10, f8, (f6 + f) * f2, 0.0f, 0.0f,
                0.0f, 0.0f, 0.0f, 1.0f, 0.0f
        });
    }
}