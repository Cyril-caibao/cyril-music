package com.cyril.app;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.net.Uri;

import java.io.InputStream;

/** 背景壁纸：默认渐变生成、自定义图片加载、降采样盒式模糊。 */
public final class Wallpaper {

    private Wallpaper() {
    }

    /** 模拟 backdrop-filter: saturate(1.7) brightness(1.06)，让玻璃后面的颜色更"厚"。 */
    public static android.graphics.ColorMatrixColorFilter vivid(float sat, float bright) {
        float R = 0.213f, G = 0.715f, B = 0.072f;
        float sr = (1 - sat) * R, sg = (1 - sat) * G, sb = (1 - sat) * B;
        float[] m = {
                (sr + sat) * bright, sg * bright, sb * bright, 0, 0,
                sr * bright, (sg + sat) * bright, sb * bright, 0, 0,
                sr * bright, sg * bright, (sb + sat) * bright, 0, 0,
                0, 0, 0, 1, 0
        };
        return new android.graphics.ColorMatrixColorFilter(new android.graphics.ColorMatrix(m));
    }

    /** 没有自定义背景时用的深空渐变。 */
    public static Bitmap generated(int w, int h) {
        Bitmap b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        c.drawColor(0xFF080A14);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        float big = Math.max(w, h);

        p.setShader(new RadialGradient(w * 0.16f, h * 0.10f, big * 0.66f,
                0xFF23407E, 0x00000000, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, w, h, p);

        p.setShader(new RadialGradient(w * 0.94f, h * 0.26f, big * 0.60f,
                0xFF6B2A63, 0x00000000, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, w, h, p);

        p.setShader(new RadialGradient(w * 0.42f, h * 0.66f, big * 0.55f,
                0xFF1C5C74, 0x00000000, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, w, h, p);

        p.setShader(new RadialGradient(w * 0.66f, h * 0.96f, big * 0.58f,
                0xFF0F5C4E, 0x00000000, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, w, h, p);

        p.setShader(null);
        return b;
    }

    /** 读图并降采样，避免 OOM。 */
    public static Bitmap load(Context c, Uri uri, int maxSide) throws Exception {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        try (InputStream in = c.getContentResolver().openInputStream(uri)) {
            BitmapFactory.decodeStream(in, null, o);
        }
        if (o.outWidth <= 0 || o.outHeight <= 0) throw new IllegalStateException("看不懂这张图");
        int sample = 1;
        while (Math.max(o.outWidth, o.outHeight) / sample > maxSide * 2) sample *= 2;

        BitmapFactory.Options o2 = new BitmapFactory.Options();
        o2.inSampleSize = sample;
        try (InputStream in = c.getContentResolver().openInputStream(uri)) {
            Bitmap b = BitmapFactory.decodeStream(in, null, o2);
            if (b == null) throw new IllegalStateException("解码失败");
            return b;
        }
    }

    /**
     * level 0=不模糊，1/2/3=弱/中/强。
     * 做法是降采样 + 三遍盒式模糊，再交给 GPU 放大，比 RenderScript 稳、比大图高斯快。
     * 返回的图尺寸很小，由 ImageView 拉伸，内存占用可忽略。
     */
    public static Bitmap blur(Bitmap src, int level) {
        if (src == null || level <= 0) return src;
        // 从"几乎不糊"开始：弱档只去掉噪点，保住画面结构，别让背景变成色块
        int div = level == 1 ? 1 : (level == 2 ? 2 : 3);
        int cap = level == 1 ? 1080 : (level == 2 ? 900 : 720);
        int w = Math.max(64, Math.min(cap, src.getWidth() / div));
        int h = Math.max(64, Math.round((float) src.getHeight() * w / Math.max(1, src.getWidth())));
        Bitmap small = Bitmap.createScaledBitmap(src, w, h, true);
        int radius = Math.max(1, Math.round(w / (level == 1 ? 460f : (level == 2 ? 260f : 140f))));
        boxBlur(small, radius);
        return small;
    }

    private static void boxBlur(Bitmap b, int r) {
        int w = b.getWidth(), h = b.getHeight();
        int[] px = new int[w * h];
        int[] tmp = new int[w * h];
        b.getPixels(px, 0, w, 0, 0, w, h);
        for (int pass = 0; pass < 3; pass++) {
            blurH(px, tmp, w, h, r);
            blurV(tmp, px, w, h, r);
        }
        b.setPixels(px, 0, w, 0, 0, w, h);
    }

    private static void blurH(int[] in, int[] out, int w, int h, int r) {
        int div = 2 * r + 1;
        for (int y = 0; y < h; y++) {
            int row = y * w;
            int sr = 0, sg = 0, sb = 0;
            for (int i = -r; i <= r; i++) {
                int c = in[row + clamp(i, w)];
                sr += (c >> 16) & 0xFF;
                sg += (c >> 8) & 0xFF;
                sb += c & 0xFF;
            }
            for (int x = 0; x < w; x++) {
                out[row + x] = 0xFF000000 | ((sr / div) << 16) | ((sg / div) << 8) | (sb / div);
                int add = in[row + clamp(x + r + 1, w)];
                int sub = in[row + clamp(x - r, w)];
                sr += ((add >> 16) & 0xFF) - ((sub >> 16) & 0xFF);
                sg += ((add >> 8) & 0xFF) - ((sub >> 8) & 0xFF);
                sb += (add & 0xFF) - (sub & 0xFF);
            }
        }
    }

    private static void blurV(int[] in, int[] out, int w, int h, int r) {
        int div = 2 * r + 1;
        for (int x = 0; x < w; x++) {
            int sr = 0, sg = 0, sb = 0;
            for (int i = -r; i <= r; i++) {
                int c = in[clamp(i, h) * w + x];
                sr += (c >> 16) & 0xFF;
                sg += (c >> 8) & 0xFF;
                sb += c & 0xFF;
            }
            for (int y = 0; y < h; y++) {
                out[y * w + x] = 0xFF000000 | ((sr / div) << 16) | ((sg / div) << 8) | (sb / div);
                int add = in[clamp(y + r + 1, h) * w + x];
                int sub = in[clamp(y - r, h) * w + x];
                sr += ((add >> 16) & 0xFF) - ((sub >> 16) & 0xFF);
                sg += ((add >> 8) & 0xFF) - ((sub >> 8) & 0xFF);
                sb += (add & 0xFF) - (sub & 0xFF);
            }
        }
    }

    private static int clamp(int v, int n) {
        return v < 0 ? 0 : (v >= n ? n - 1 : v);
    }
}
