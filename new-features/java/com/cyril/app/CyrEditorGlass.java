package com.cyril.app;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.Window;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Brush;
import androidx.compose.ui.graphics.Shape;

import java.lang.ref.WeakReference;
import java.lang.reflect.Method;

/**
 * 4.1.3: 多轨编辑器（Compose EditorScreen）Glasmio 玻璃化总入口。
 *
 * 设计：
 *  - 窗口背景铺一张深蓝紫青的局部环境底图（AmbientDrawable），供 GDrawable 的
 *    Clear / Regular RuntimeShader 采样，从而得到真实的模糊、边缘折射与 7 段色散；
 *  - Palette getter 的深色常量经 palette()/paletteBorder() 转为半透明玻璃色板；
 *  - Compose 的 BackgroundKt.background 调用替换为 bg()/bgDefault()/bgBrushDefault()，
 *    命中玻璃色板时挂上 CyrEditorGlassDraw 的 DrawModifierNode（绘制 GDrawable 后再画内容），
 *    根背景透明露出窗口环境图，普通纯色/渐变仍交给原 BackgroundKt；
 *  - 设置页关闭「Glasmio 玻璃界面」后，palette 返回原色、背景回调原 BackgroundKt、
 *    窗口恢复原 #1B1B1B，实现一键还原旧版界面。
 */
public final class CyrEditorGlass {
    public static final int STYLE_ROOT = 1;
    public static final int STYLE_REGULAR = 2;
    public static final int STYLE_CLEAR = 3;
    public static final int STYLE_DIALOG = 4;

    private static final int TINT_CLEAR = 0x14FFFFFF;
    private static final int TINT_DIALOG_RAW = 0xB0121C30;
    private static final int TINT_DIALOG_LOAD = 0xB0121826;

    private static WeakReference<View> decorRef;
    private static WeakReference<Activity> actRef;
    private static Bitmap amb;
    private static int ambW, ambH;

    private static volatile Method mBg, mBgDefault, mBgBrushDefault, mBorder;

    private CyrEditorGlass() { }

    public static boolean enabled() {
        if (!CyrGlasmioUi.useGlasmio(CyrActivityRef.context())) return false;
        // 4.1.9：多轨编辑界面「恢复旧版界面」独立开关，与全局 Glasmio 玻璃开关解耦。
        return !CyrEditorOldUi.isOldState();
    }

    public static View decorView() {
        try {
            View v = decorRef != null ? decorRef.get() : null;
            if (v != null && v.isAttachedToWindow()) return v;
            Activity a = CyrActivityRef.get();
            if (a == null) a = actRef != null ? actRef.get() : null;
            if (a != null) {
                Window w = a.getWindow();
                if (w != null) {
                    View d = w.getDecorView();
                    if (d != null) {
                        decorRef = new WeakReference<>(d);
                        return d;
                    }
                }
            }
        } catch (Throwable ignored) { }
        return null;
    }

    /** MainActivity.onResume / onCreate 调用：按开关安装或还原窗口环境背景。 */
    public static void installWindow(Activity a) {
        if (a == null) return;
        try {
            String cn = a.getClass().getName();
            if (!"com.multitrack.app.MainActivity".equals(cn)) return;
            Window w = a.getWindow();
            if (w == null) return;
            View decor = w.getDecorView();
            if (decor == null) return;
            decorRef = new WeakReference<>(decor);
            actRef = new WeakReference<>(a);
            if (!CyrGlasmioUi.useGlasmio(a)) {
                decor.setBackground(new ColorDrawable(0xFF1B1B1B));
                amb = null;
                ambW = ambH = 0;
                return;
            }
            if (Build.VERSION.SDK_INT < 26) {
                decor.setBackground(new ColorDrawable(0xFF070B14));
                return;
            }
            Bitmap b = ambient(decor);
            if (b == null) {
                decor.setBackground(new ColorDrawable(0xFF070B14));
                return;
            }
            if (!(decor.getBackground() instanceof AmbientDrawable)) {
                decor.setBackground(new AmbientDrawable(b));
            }
        } catch (Throwable ignored) { }
    }

    /** GDrawable 的局部环境底图：与窗口同比例，GDrawable 会 centerCrop 采样。 */
    public static Bitmap ambient(View decor) {
        try {
            int vw = 0, vh = 0;
            if (decor != null) {
                vw = decor.getWidth();
                vh = decor.getHeight();
            }
            if (vw <= 0 || vh <= 0) {
                Context c = CyrActivityRef.context();
                if (c == null && decor != null) c = decor.getContext();
                if (c != null) {
                    DisplayMetrics dm = c.getResources().getDisplayMetrics();
                    vw = dm.widthPixels;
                    vh = dm.heightPixels;
                }
            }
            if (vw <= 0) vw = 1080;
            if (vh <= 0) vh = 2400;
            if (amb != null && !amb.isRecycled() && ambW == vw && ambH == vh) return amb;
            int bw = 480;
            int bh = Math.max(480, Math.round(480f * vh / vw));
            Bitmap bmp = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bmp);
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            // 深夜海蓝主渐变
            p.setShader(new LinearGradient(0, 0, bw, bh, new int[]{
                    0xFF0A1428, 0xFF15305C, 0xFF2B4A82, 0xFF1A335C, 0xFF0B1326
            }, new float[]{0f, 0.28f, 0.52f, 0.78f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, bw, bh, p);
            // Glasmio 风格彩色光斑：蓝 / 紫 / 青 / 暖橙 / 玫红（提高亮度，抵消 GDrawable 内部 scrim）
            blob(c, bw * 0.16f, bh * 0.20f, bw * 0.80f, 0xAA5B9CFF);
            blob(c, bw * 0.86f, bh * 0.36f, bw * 0.75f, 0xAA9A6BFF);
            blob(c, bw * 0.44f, bh * 0.58f, bw * 0.82f, 0x888BE8FF);
            blob(c, bw * 0.12f, bh * 0.82f, bw * 0.74f, 0x8837E0C0);
            blob(c, bw * 0.86f, bh * 0.80f, bw * 0.72f, 0x88FFB45E);
            blob(c, bw * 0.62f, bh * 0.10f, bw * 0.58f, 0x66FF6FB0);
            // 斜向光带（供 Regular 模糊与 Clear 边缘色散采样）
            p.setShader(new LinearGradient(0, bh * 0.16f, bw, bh * 0.30f, new int[]{
                    0x00FFFFFF, 0x55FFFFFF, 0x14FFFFFF, 0x4ABFE4FF, 0x00FFFFFF
            }, new float[]{0f, 0.30f, 0.50f, 0.72f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, bh * 0.14f, bw, bh * 0.32f, p);
            p.setShader(new LinearGradient(0, bh * 0.62f, bw, bh * 0.50f, new int[]{
                    0x00000000, 0x448FC8FF, 0x10FFFFFF, 0x3A9C7BFF, 0x00000000
            }, new float[]{0f, 0.34f, 0.52f, 0.74f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, bh * 0.48f, bw, bh * 0.66f, p);
            amb = bmp;
            ambW = vw;
            ambH = vh;
            return bmp;
        } catch (Throwable t) {
            return amb;
        }
    }

    private static void blob(Canvas c, float cx, float cy, float radius, int color) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShader(new RadialGradient(cx, cy, radius, color, color & 0x00FFFFFF, Shader.TileMode.CLAMP));
        c.drawCircle(cx, cy, radius, p);
    }

    private static long pack(int argb) {
        return (argb & 0xffffffffL) << 32;
    }

    /** Palette getter 深色常量 → 玻璃色板；关闭玻璃时原样返回旧色。 */
    public static long palette(long argb) {
        int c = (int) argb;
        if (!enabled()) return pack(c);
        switch (c) {
            case 0xFF1B1B1B: return pack(0x66070B14); // Bg → 根透明（露出窗口环境图）
            case 0xFF2A2A2A: return pack(0x80111A2C); // Panel
            case 0xFF303030: return pack(0x80162034); // PanelAlt（音轨头）
            case 0xFF1F1F1F: return pack(0x66101928); // Lane（时间轴轨道）
            case 0xFF232323: return pack(0x80101826); // MenuBg / WaveBg
            case 0xFF232628: return pack(0x80121B2B); // MixBg（混合总线）
            case 0xFF101317: return pack(0x8A0A101C); // NavBg（概览）
            case 0xFF1A1A1A: return pack(0x99101826); // TimecodeBg
            case 0xFF2B2B2B: return pack(0xCC101A2C); // DropdownBg
            case 0xFF3A3A3A: return pack(0x24FFFFFF); // BtnBg → Clear 按钮
            case 0xFF3E3E3E: return pack(0x3088B8E8); // Grid
            case 0xFF4A4A4A: return pack(0x80B8D8FF); // DropdownBorder
            case 0xFF7FA6C8: return pack(0xFF9FD0FF); // DropdownTitle
            case 0xFF37414B: return pack(0x663F8FD8); // RowActive
            default: return pack(c);
        }
    }

    /** Palette.getBorder：玻璃态亮银边，关闭时返回原 #3A3A3A。 */
    public static long paletteBorder(long argb) {
        int c = (int) argb;
        if (!enabled()) return pack(c);
        return pack(0x66C8DEFF);
    }

    private static int styleOf(long color) {
        int c = (int) (color >>> 32);
        switch (c) {
            case 0x66070B14: return STYLE_ROOT;
            case 0x80111A2C:
            case 0x80162034:
            case 0x80121B2B:
            case 0x80101826:
            case 0x99101826:
            case 0x8A0A101C:
                return STYLE_REGULAR;
            case 0xCC101A2C:
            case 0xFF2B2B2B:
            case 0xE6202020:
                return STYLE_DIALOG;
            case 0x24FFFFFF:
                return STYLE_CLEAR;
            default:
                return 0;
        }
    }

    private static int tintOf(long color, int style) {
        int c = (int) (color >>> 32);
        if (style == STYLE_CLEAR) return TINT_CLEAR;
        if (c == 0xFF2B2B2B) return TINT_DIALOG_RAW;
        if (c == 0xE6202020) return TINT_DIALOG_LOAD;
        switch (c) {
            case 0x66070B14: return 0x00070B14;
            case 0x80111A2C: return 0x59111A2C; // Panel
            case 0x80162034: return 0x4D162034; // PanelAlt
            case 0x66101928: return 0x2E101928; // Lane
            case 0x80101826: return 0x52101826; // MenuBg / WaveBg
            case 0x80121B2B: return 0x4D121B2B; // MixBg
            case 0x8A0A101C: return 0x520A101C; // NavBg
            case 0x99101826: return 0x52101826; // TimecodeBg
            case 0xCC101A2C: return 0xB8101A2C; // Dropdown / dialog
            default: return c;
        }
    }

    private static Modifier glass(Modifier modifier, long color, int mask, boolean hasMask) {
        int style = styleOf(color);
        if (style == 0) return null;
        if (style == STYLE_ROOT) return modifier;
        int tint = tintOf(color, style);
        if (style == STYLE_CLEAR) {
            return CyrEditorGlassDraw.wrap(modifier, style, tint, 0f, true);
        }
        boolean defaultShape = hasMask && (mask & 2) != 0;
        float radius = style == STYLE_DIALOG ? 18f : (defaultShape ? 0f : 12f);
        return CyrEditorGlassDraw.wrap(modifier, style, tint, radius, false);
    }

    // ---- 替换 BackgroundKt 的入口（smali 静态调用） ----

    public static Modifier bgDefault(Modifier modifier, long color, Shape shape, int mask, Object unused) {
        if (!enabled()) return origBgDefault(modifier, color, shape, mask, unused);
        try {
            Modifier g = glass(modifier, color, mask, true);
            if (g != null) return g;
        } catch (Throwable ignored) { }
        return origBgDefault(modifier, color, shape, mask, unused);
    }

    public static Modifier bg(Modifier modifier, long color, Shape shape) {
        if (!enabled()) return origBg(modifier, color, shape);
        try {
            Modifier g = glass(modifier, color, 0, false);
            if (g != null) return g;
        } catch (Throwable ignored) { }
        return origBg(modifier, color, shape);
    }

    public static Modifier bgBrushDefault(Modifier modifier, Brush brush, Shape shape, float alpha, int mask, Object unused) {
        return origBgBrushDefault(modifier, brush, shape, alpha, mask, unused);
    }

    /**
     * 4.1.4：按钮外框（BorderKt.border）替换入口。
     * 开启玻璃时，按钮本身已经由 Clear 胶囊玻璃绘制，旧版 RoundedCornerShape 方框会与胶囊叠加成
     * 「内层胶囊 + 外层方框」，这里直接返回原 Modifier 去掉方框；关闭玻璃/一键还原时转发原 BorderKt。
     */
    public static Modifier border(Modifier modifier, float width, long color, Shape shape) {
        if (enabled()) return modifier;
        try {
            Method m = mBorder;
            if (m == null) {
                Class<?> mod = Class.forName("androidx.compose.ui.Modifier");
                Class<?> shapeC = Class.forName("androidx.compose.ui.graphics.Shape");
                m = Class.forName("androidx.compose.foundation.BorderKt")
                        .getDeclaredMethod("border-xT4_qwU", mod, float.class, long.class, shapeC);
                m.setAccessible(true);
                mBorder = m;
            }
            Object r = m.invoke(null, modifier, width, color, shape);
            if (r instanceof Modifier) return (Modifier) r;
        } catch (Throwable ignored) { }
        return modifier;
    }

    private static Modifier origBg(Modifier m, long color, Shape shape) {
        try {
            if (mBg == null) {
                Class<?> mod = Class.forName("androidx.compose.ui.Modifier");
                Class<?> shapeC = Class.forName("androidx.compose.ui.graphics.Shape");
                mBg = Class.forName("androidx.compose.foundation.BackgroundKt")
                        .getDeclaredMethod("background-bw27NRU", mod, long.class, shapeC);
                mBg.setAccessible(true);
            }
            return (Modifier) mBg.invoke(null, m, color, shape);
        } catch (Throwable t) {
            return m;
        }
    }

    private static Modifier origBgDefault(Modifier m, long color, Shape shape, int mask, Object unused) {
        try {
            if (mBgDefault == null) {
                Class<?> mod = Class.forName("androidx.compose.ui.Modifier");
                Class<?> shapeC = Class.forName("androidx.compose.ui.graphics.Shape");
                mBgDefault = Class.forName("androidx.compose.foundation.BackgroundKt")
                        .getDeclaredMethod("background-bw27NRU$default", mod, long.class, shapeC, int.class, Object.class);
                mBgDefault.setAccessible(true);
            }
            return (Modifier) mBgDefault.invoke(null, m, color, shape, mask, unused);
        } catch (Throwable t) {
            return m;
        }
    }

    private static Modifier origBgBrushDefault(Modifier m, Brush brush, Shape shape, float alpha, int mask, Object unused) {
        try {
            if (mBgBrushDefault == null) {
                Class<?> mod = Class.forName("androidx.compose.ui.Modifier");
                Class<?> brushC = Class.forName("androidx.compose.ui.graphics.Brush");
                Class<?> shapeC = Class.forName("androidx.compose.ui.graphics.Shape");
                mBgBrushDefault = Class.forName("androidx.compose.foundation.BackgroundKt")
                        .getDeclaredMethod("background$default", mod, brushC, shapeC, float.class, int.class, Object.class);
                mBgBrushDefault.setAccessible(true);
            }
            return (Modifier) mBgBrushDefault.invoke(null, m, brush, shape, alpha, mask, unused);
        } catch (Throwable t) {
            return m;
        }
    }

    /** 窗口环境底图 Drawable：centerCrop 铺满，与 GDrawable 的采样矩阵一致。 */
    static final class AmbientDrawable extends Drawable {
        private final Bitmap bmp;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Rect dst = new Rect();

        AmbientDrawable(Bitmap b) { bmp = b; }

        @Override public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (bmp == null || bmp.isRecycled() || b.width() <= 0 || b.height() <= 0) return;
            float sc = Math.max(b.width() / (float) bmp.getWidth(), b.height() / (float) bmp.getHeight());
            int dw = Math.round(bmp.getWidth() * sc);
            int dh = Math.round(bmp.getHeight() * sc);
            int l = b.left + (b.width() - dw) / 2;
            int t = b.top + (b.height() - dh) / 2;
            dst.set(l, t, l + dw, t + dh);
            canvas.drawBitmap(bmp, null, dst, paint);
        }

        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
