package com.cyril.app;

import android.graphics.Bitmap;
import android.widget.ImageView;

/**
 * 玻璃折射用的"底片"：屏幕上的壁纸位图 + 窗口坐标映射。
 *
 * 背景是 centerCrop 的 ImageView，玻璃要按真实位置采样它，否则折射会和背景错位。
 *   texel = (windowX - ox) / scale
 */
final class Backdrop {

    static Bitmap bmp;
    static int gen = 0;

    static int viewW = 1, viewH = 1;
    static int winX, winY;      // 背景 View 在窗口中的位置
    static float scale = 1f;    // 位图像素 / 窗口像素
    static float ox, oy;        // 位图像素 (0,0) 对应的窗口坐标

    private Backdrop() {
    }

    static void set(ImageView v, Bitmap b) {
        if (b == null || b.isRecycled()) return;
        bmp = b;
        viewW = Math.max(1, v.getWidth());
        viewH = Math.max(1, v.getHeight());
        int[] loc = new int[2];
        v.getLocationInWindow(loc);
        winX = loc[0];
        winY = loc[1];
        float s = Math.max((float) viewW / Math.max(1, b.getWidth()),
                (float) viewH / Math.max(1, b.getHeight()));
        if (!(s > 0) || !isFinite(s)) s = 1f;
        scale = s;
        ox = winX + (viewW - b.getWidth() * s) * 0.5f;
        oy = winY + (viewH - b.getHeight() * s) * 0.5f;
        gen++;
    }

    static boolean ready() {
        return bmp != null && !bmp.isRecycled() && bmp.getWidth() > 0 && scale > 0;
    }

    private static boolean isFinite(float f) {
        return !Float.isNaN(f) && !Float.isInfinite(f);
    }
}
