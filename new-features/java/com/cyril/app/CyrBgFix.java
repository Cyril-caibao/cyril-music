package com.cyril.app;

import android.graphics.Bitmap;

/**
 * 4.0.96：修复 CYR 界面换背景后无法再打开。
 *
 * 旧 Wallpaper.blur() 用 Bitmap.createScaledBitmap() 缩放壁纸后直接交给 boxBlur() setPixels()。
 * Android 的 createScaledBitmap 在目标尺寸恰好等于源尺寸时会直接返回源 Bitmap（BitmapFactory
 * 解码出来的是 immutable 位图），setPixels 随即抛 IllegalStateException: Bitmap is immutable。
 * 此时 onActivityResult 已经先把 content:// 背景写进 SharedPreferences("cyr").bg，于是每次
 * MainActivity.onCreate → applyBackground() 都在同一处崩溃（Unable to start activity ...）。
 * 这里在缩放后保证得到可变位图（不可变就 copy 一份 ARGB_8888 可变副本）。
 */
public final class CyrBgFix {
    private CyrBgFix() { }

    public static Bitmap ensureMutable(Bitmap src) {
        if (src == null) return null;
        try {
            if (src.isMutable()) return src;
            Bitmap copy = src.copy(Bitmap.Config.ARGB_8888, true);
            return copy != null ? copy : src;
        } catch (Throwable t) {
            return src;
        }
    }
}
