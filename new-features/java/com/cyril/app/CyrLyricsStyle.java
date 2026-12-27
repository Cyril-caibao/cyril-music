package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;

import androidx.compose.ui.unit.TextUnitKt;

import java.io.File;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * 歌词样式：字号缩放 + 依据当前封面背景自动检测颜色并自适应歌词配色。
 *
 * <p>4.0.73：不再只看平均亮度。采样封面得到背景合成的平均 RGB，再取 HSV：
 * 深/浅背景使用“反色”高对比中性色（深色背景配浅色字、浅色背景配深色字），
 * 当前句强调色取背景的互补色并提高饱和度、同时保证 WCAG 对比度，
 * 这样彩色封面上也有鲜明的强调色，黑白封面上保留 Cyril 品牌绿。</p>
 *
 * <p>颜色以 Compose 的 packed Color（ARGB 放在高 32 位）返回，直接替换
 * {@code PColors.getTextWeak-0d7_KjU()} 这类调用。</p>
 */
public final class CyrLyricsStyle {

    private static final String FILE = "cyr_lyrics";
    private static final String KEY_SCALE = "scale";
    private static final String KEY_AUTO = "auto_color";

    public static final float SCALE_MIN = 0.80f;
    public static final float SCALE_MAX = 1.80f;
    public static final float SCALE_DEFAULT = 1.00f;

    /** 播放页当前解析到的封面文件，由 CommonKt.rememberArt 写入。 */
    public static volatile File art;

    // PColors 原始值：Text 0xFFF2F2F2 / TextDim 0xFFB3B3B3 / TextWeak 0xFF7C7C7C / Accent 0xFF00C853
    private static final int BASE_DIM = 0xFFB3B3B3;
    private static final int BASE_WEAK = 0xFF7C7C7C;
    private static final int BASE_ACCENT = 0xFF00C853;
    private static final double BRAND_HUE = 145.0;

    /** 背景在亮/暗之间切换的阈值（相对亮度）。 */
    private static final double DARK_BG_MAX = 0.18;

    private static final ExecutorService POOL = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "cyr-lyrics-color");
        t.setPriority(Thread.MIN_PRIORITY);
        t.setDaemon(true);
        return t;
    });

    private static final class BgInfo {
        final double lum;
        final int r, g, b;
        final double hue, sat, val;
        final boolean lightText;

        BgInfo(double lum, int r, int g, int b) {
            this.lum = lum;
            this.r = r;
            this.g = g;
            this.b = b;
            double[] hsv = rgbToHsv(r, g, b);
            this.hue = hsv[0];
            this.sat = hsv[1];
            this.val = hsv[2];
            double cw = contrast(1.0, lum);
            double cb = contrast(0.0, lum);
            this.lightText = cw >= cb; // 哪个极色对比度更高就用哪个方向
        }
    }

    private static final class Palette {
        final int dim, weak, accent;
        Palette(int dim, int weak, int accent) {
            this.dim = dim;
            this.weak = weak;
            this.accent = accent;
        }
    }

    private static final BgInfo DEFAULT_BG = new BgInfo(0.06, 0, 0, 0);
    private static final Palette DEFAULT_PALETTE = buildPalette(DEFAULT_BG);

    private static volatile String lumKey;
    private static volatile String pendingKey = "";
    private static volatile Palette palette = DEFAULT_PALETTE;

    private CyrLyricsStyle() {
    }

    // ------------------------------------------------------------ 偏好

    private static SharedPreferences prefs() {
        try {
            Context c = AppCtxProvider.app();
            if (c == null) return null;
            return c.getSharedPreferences(FILE, Context.MODE_PRIVATE);
        } catch (Throwable t) {
            return null;
        }
    }

    public static float scale() {
        try {
            SharedPreferences p = prefs();
            if (p == null) return SCALE_DEFAULT;
            float v = p.getFloat(KEY_SCALE, SCALE_DEFAULT);
            if (Float.isNaN(v)) return SCALE_DEFAULT;
            return clamp(v);
        } catch (Throwable t) {
            return SCALE_DEFAULT;
        }
    }

    public static void setScale(Context c, float v) {
        try {
            c.getSharedPreferences(FILE, Context.MODE_PRIVATE).edit()
                    .putFloat(KEY_SCALE, clamp(v)).apply();
        } catch (Throwable ignored) {
        }
    }

    public static boolean autoColor() {
        try {
            SharedPreferences p = prefs();
            if (p == null) return true;
            return p.getBoolean(KEY_AUTO, true);
        } catch (Throwable t) {
            return true;
        }
    }

    public static void setAutoColor(Context c, boolean on) {
        try {
            c.getSharedPreferences(FILE, Context.MODE_PRIVATE).edit()
                    .putBoolean(KEY_AUTO, on).apply();
        } catch (Throwable ignored) {
        }
    }

    private static float clamp(float v) {
        if (v < SCALE_MIN) return SCALE_MIN;
        if (v > SCALE_MAX) return SCALE_MAX;
        return v;
    }

    // ------------------------------------------------------------ 字号

    /** 替换 TextUnitKt.getSp(int)：按用户缩放返回 TextUnit。 */
    public static long sp(int base) {
        return TextUnitKt.getSp(base * scale());
    }

    /** 替换 TextUnitKt.getSp(double)：按用户缩放返回 TextUnit。 */
    public static long spD(double base) {
        return TextUnitKt.getSp(base * scale());
    }

    // ------------------------------------------------------------ 颜色

    /** 未打拍歌词（原 TextDim），反色高对比，目标对比度 4.5。 */
    public static long dim() {
        if (!autoColor()) return pack(BASE_DIM);
        return pack(currentPalette().dim);
    }

    /** 普通歌词（原 TextWeak），反色高对比，目标对比度 4.0。 */
    public static long weak() {
        if (!autoColor()) return pack(BASE_WEAK);
        return pack(currentPalette().weak);
    }

    /** 当前行强调色（原 Accent）：互补色 + 高饱和，目标对比度 4.5。 */
    public static long accent() {
        if (!autoColor()) return pack(BASE_ACCENT);
        return pack(currentPalette().accent);
    }

    /** 歌词区背景相对亮度（已考虑封面 blur alpha 0.72 与 8% 黑色遮罩）。 */
    public static double bgLum() {
        if (!autoColor()) return 0.06;
        File f = art;
        if (f == null) return DEFAULT_BG.lum;
        try {
            String key = keyOf(f);
            if (key.equals(lumKey)) return paletteLum;
            schedule(f, key);
            return DEFAULT_BG.lum;
        } catch (Throwable t) {
            return DEFAULT_BG.lum;
        }
    }

    private static volatile double paletteLum = DEFAULT_BG.lum;

    private static String keyOf(File f) {
        return f.getAbsolutePath() + ":" + f.lastModified() + ":" + f.length();
    }

    private static Palette currentPalette() {
        File f = art;
        if (f == null) return DEFAULT_PALETTE;
        try {
            String key = keyOf(f);
            if (!key.equals(lumKey)) {
                schedule(f, key);
                return DEFAULT_PALETTE;
            }
            return palette;
        } catch (Throwable t) {
            return DEFAULT_PALETTE;
        }
    }

    private static void schedule(final File f, final String key) {
        try {
            if (key.equals(pendingKey) || key.equals(lumKey)) return;
            pendingKey = key;
            POOL.execute(() -> {
                try {
                    BgInfo info = sample(f);
                    Palette p = buildPalette(info);
                    paletteLum = info.lum;
                    palette = p;
                    lumKey = key;
                } catch (Throwable ignored) {
                } finally {
                    if (key.equals(pendingKey)) pendingKey = "";
                }
            });
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------ 调色板

    private static Palette buildPalette(BgInfo bg) {
        boolean lighten = bg.lightText;
        // 非当前句：反色中性色（深底用浅色、浅底用深色），带极轻微的互补色调。
        int dim = neutral(lighten, bg, 4.5, 0.84);
        int weak = neutral(lighten, bg, 4.0, 0.58);
        // 当前句：背景互补色；无彩色背景保留品牌绿，有彩色背景取互补色提饱和。
        double hue;
        if (bg.sat < 0.10 || bg.val < 0.035) {
            hue = BRAND_HUE;
        } else {
            hue = (bg.hue + 180.0) % 360.0;
        }
        double sat = bg.sat < 0.10 ? 0.82 : 0.88;
        int accent = vivid(hue, sat, lighten, bg, 4.5);
        return new Palette(dim, weak, accent);
    }

    /** 反色中性色：通过明暗方向选择近白/近黑，略带互补色低饱和染色，并强制达标对比度。 */
    private static int neutral(boolean lighten, BgInfo bg, double need, double level) {
        double comp = (bg.hue + 180.0) % 360.0;
        double s = bg.sat < 0.08 ? 0.0 : 0.085;
        double v = lighten ? (0.52 + 0.38 * level) : (0.14 + 0.16 * level);
        int[] c = hsvToRgb(comp, s, v);
        return forceContrast(c[0], c[1], c[2], bg.lum, need, lighten);
    }

    /** 互补高饱和强调色：亮背景压暗、暗背景提亮到对目标背景达标对比度。 */
    private static int vivid(double hue, double sat, boolean lighten, BgInfo bg, double need) {
        int[] c;
        if (lighten) {
            c = hsvToRgb(hue, sat, 1.0);
            double l = rel(c[0], c[1], c[2]);
            // 背景偏中灰时单靠高亮仍有对比度不足的可能，朝白混合直到达标。
            int guard = 0;
            double t = 0.10;
            while (contrast(l, bg.lum) < need && guard++ < 24) {
                c[0] = (int) Math.round(c[0] + (255 - c[0]) * t);
                c[1] = (int) Math.round(c[1] + (255 - c[1]) * t);
                c[2] = (int) Math.round(c[2] + (255 - c[2]) * t);
                l = rel(c[0], c[1], c[2]);
            }
            return (0xFF << 24) | (clamp255(c[0]) << 16) | (clamp255(c[1]) << 8) | clamp255(c[2]);
        } else {
            double v = 0.86;
            int guard = 0;
            while (true) {
                c = hsvToRgb(hue, sat, v);
                double l = rel(c[0], c[1], c[2]);
                if (contrast(l, bg.lum) >= need || guard++ > 24) break;
                v *= 0.84;
                if (v < 0.08) break;
            }
            return forceContrast(c[0], c[1], c[2], bg.lum, need, false);
        }
    }

    private static int forceContrast(int r, int g, int b, double bg, double need, boolean lighten) {
        double l = rel(r, g, b);
        int guard = 0;
        while (contrast(l, bg) < need && guard++ < 40) {
            if (lighten) {
                if (r >= 255 && g >= 255 && b >= 255) break;
                r = r + (int) Math.ceil((255 - r) * 0.20);
                g = g + (int) Math.ceil((255 - g) * 0.20);
                b = b + (int) Math.ceil((255 - b) * 0.20);
            } else {
                if (r <= 0 && g <= 0 && b <= 0) break;
                r = (int) Math.floor(r * 0.80);
                g = (int) Math.floor(g * 0.80);
                b = (int) Math.floor(b * 0.80);
            }
            r = clamp255(r); g = clamp255(g); b = clamp255(b);
            l = rel(r, g, b);
        }
        return (0xFF << 24) | (clamp255(r) << 16) | (clamp255(g) << 8) | clamp255(b);
    }

    private static int clamp255(int v) {
        return v < 0 ? 0 : Math.min(v, 255);
    }

    // ------------------------------------------------------------ 采样与色彩计算

    private static long pack(int argb) {
        return ((long) argb) << 32;
    }

    /** WCAG 相对亮度。 */
    private static double rel(int r, int g, int b) {
        return 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b);
    }

    private static double lin(int c) {
        double s = c / 255.0;
        return s <= 0.04045 ? s / 12.92 : Math.pow((s + 0.055) / 1.055, 2.4);
    }

    private static double contrast(double a, double bg) {
        double hi = Math.max(a, bg);
        double lo = Math.min(a, bg);
        return (hi + 0.05) / (lo + 0.05);
    }

    /** 取封面缩略图，算平均 RGB（合成到黑底并叠加 72% alpha 与 8% 黑遮罩）。 */
    private static BgInfo sample(File f) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(f.getAbsolutePath(), o);
        int w = o.outWidth, h = o.outHeight;
        if (w <= 0 || h <= 0) return DEFAULT_BG;

        int sample = 1;
        while (w / (sample * 2) >= 48 && h / (sample * 2) >= 48) sample *= 2;

        BitmapFactory.Options d = new BitmapFactory.Options();
        d.inSampleSize = sample;
        d.inPreferredConfig = Bitmap.Config.ARGB_8888;
        Bitmap bmp = BitmapFactory.decodeFile(f.getAbsolutePath(), d);
        if (bmp == null) return DEFAULT_BG;

        double sr = 0, sg = 0, sb = 0;
        long n = 0;
        try {
            int bw = bmp.getWidth(), bh = bmp.getHeight();
            int stepX = Math.max(1, bw / 36);
            int stepY = Math.max(1, bh / 36);
            for (int y = 0; y < bh; y += stepY) {
                for (int x = 0; x < bw; x += stepX) {
                    int px = bmp.getPixel(x, y);
                    double a = ((px >>> 24) & 0xFF) / 255.0;
                    sr += ((px >> 16) & 0xFF) * a;
                    sg += ((px >> 8) & 0xFF) * a;
                    sb += (px & 0xFF) * a;
                    n++;
                }
            }
        } finally {
            bmp.recycle();
        }
        if (n == 0) return DEFAULT_BG;

        // 背景 = 封面 blur 后 alpha 0.72，再叠 8% 黑色遮罩，底色为纯黑。
        double k = 0.72 * 0.92;
        int br = clamp255((int) Math.round(sr / n * k));
        int bg = clamp255((int) Math.round(sg / n * k));
        int bb = clamp255((int) Math.round(sb / n * k));
        double lum = rel(br, bg, bb);
        return new BgInfo(Math.max(0.0, Math.min(1.0, lum)), br, bg, bb);
    }

    private static double[] rgbToHsv(int r, int g, int b) {
        double rf = r / 255.0, gf = g / 255.0, bf = b / 255.0;
        double max = Math.max(rf, Math.max(gf, bf));
        double min = Math.min(rf, Math.min(gf, bf));
        double delta = max - min;
        double h;
        if (delta < 1e-6) {
            h = 0;
        } else if (max == rf) {
            h = 60 * (((gf - bf) / delta) % 6);
        } else if (max == gf) {
            h = 60 * (((bf - rf) / delta) + 2);
        } else {
            h = 60 * (((rf - gf) / delta) + 4);
        }
        if (h < 0) h += 360;
        double s = max <= 1e-6 ? 0 : delta / max;
        return new double[]{h, s, max};
    }

    private static int[] hsvToRgb(double h, double s, double v) {
        h = ((h % 360) + 360) % 360;
        double c = v * s;
        double x = c * (1 - Math.abs(((h / 60.0) % 2) - 1));
        double m = v - c;
        double r, g, b;
        if (h < 60) { r = c; g = x; b = 0; }
        else if (h < 120) { r = x; g = c; b = 0; }
        else if (h < 180) { r = 0; g = c; b = x; }
        else if (h < 240) { r = 0; g = x; b = c; }
        else if (h < 300) { r = x; g = 0; b = c; }
        else { r = c; g = 0; b = x; }
        return new int[]{
                clamp255((int) Math.round((r + m) * 255)),
                clamp255((int) Math.round((g + m) * 255)),
                clamp255((int) Math.round((b + m) * 255))
        };
    }
}
