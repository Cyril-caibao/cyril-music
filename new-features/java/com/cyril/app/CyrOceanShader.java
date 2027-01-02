package com.cyril.app;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;

import java.io.InputStream;

/**
 * 4.3.0：新版大海——真实海浪照片级海面纹理 + 连续网格波场变形。
 *
 * 不再使用程序噪点/法线贴图拼凑（那种细碎斑块看起来像水底碎石而不是海浪）。
 * 改为一张 1536x1536 的写实海浪纹理（青绿色卷曲浪峰、白色碎浪花、阳光闪烁），
 * 用 Canvas.drawBitmapMesh 把整张纹理划分成 64x64 连续网格：
 *   - 每个顶点按透视测绘到海平线以下区域（远处压缩、近处放大），顶部用顶点 alpha 平滑淡入海平线；
 *   - 每帧用四组行进波 + 横向波的连续位移场推动网格顶点，浪形、浪脊和浪花随波面一起起伏、
 *     向镜头方向滚动，纹理本身不会被切块或分层；
 *   - 顶点 alpha 由 0 平滑过渡到约 0.71，保持半透明，背景和界面依然能透出来；
 *   - 不依赖 AGSL/RuntimeShader，Android 全版本一致，也避免子着色器采样差异。
 */
final class CyrOceanShader {
    private static final int MESH_W = 64;
    private static final int MESH_H = 64;
    private static final float TEX_SPAN = 0.88f;      // 屏幕显示纹理中央 88%，四周留出位移余量
    private static final float PERSP_TOP = 0.91f;     // 顶部横向视宽系数
    private static final float PERSP_DELTA = 0.13f;   // 近处视宽收窄量，形成透视
    private static final float V_EXP = 1.10f;         // 纵向透视压缩指数
    private static final float MAX_ALPHA = 0.71f;     // 半透明海水最高不透明度

    private final Bitmap plate;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
    private final float[] verts = new float[(MESH_W + 1) * (MESH_H + 1) * 2];
    private final int[] colors = new int[(MESH_W + 1) * (MESH_H + 1)];

    private CyrOceanShader(AssetManager am, Bitmap plate) {
        this.plate = plate;
    }

    private static Bitmap decode(AssetManager am, String path) {
        InputStream is = null;
        try {
            BitmapFactory.Options opt = new BitmapFactory.Options();
            opt.inScaled = false;
            opt.inPreferredConfig = Bitmap.Config.ARGB_8888;
            is = am.open(path);
            return BitmapFactory.decodeStream(is, null, opt);
        } catch (Throwable t) {
            return null;
        } finally {
            if (is != null) {
                try { is.close(); } catch (Throwable ignored) { }
            }
        }
    }

    static Object create(AssetManager am) {
        try {
            Bitmap bmp = decode(am, "cyr_fx/ocean_wave_plate.jpg");
            if (bmp == null) return null;
            return new CyrOceanShader(am, bmp);
        } catch (Throwable t) {
            return null;
        }
    }

    private static float clamp01(float x) {
        return x < 0f ? 0f : (x > 1f ? 1f : x);
    }

    private static float smooth(float a, float b, float x) {
        float t = clamp01((x - a) / (b - a));
        return t * t * (3f - 2f * t);
    }

    private static float signedPow(float v, float e) {
        if (v >= 0f) return (float) Math.pow(v, e);
        return -(float) Math.pow(-v, e);
    }

    private void buildMesh(int w, int h, float hy, float seaH, float t) {
        final float invVExp = 1f / V_EXP;
        final float sway = (float) Math.sin(t * 0.13f + 0.4f);
        int k = 0;
        int ci = 0;
        for (int j = 0; j <= MESH_H; j++) {
            float v = j / (float) MESH_H;
            float vn = (v - 0.5f) / TEX_SPAN + 0.5f;
            float py = signedPow(vn, invVExp);
            float cyp = clamp01(py);
            float persp = PERSP_TOP - PERSP_DELTA * cyp;
            float baseY = hy + py * seaH;
            float amp = 0.45f + 0.75f * cyp;
            float perspSafe = Math.max(0.25f, persp);
            float yScale = 1f / (TEX_SPAN * Math.max(0.55f, (float) Math.pow(Math.max(cyp, 0.02f), 0.10f)));
            float fade = smooth(0.0f, 0.10f, cyp);
            float body = 0.16f + 0.55f * smooth(0.0f, 0.65f, cyp);
            int alpha = (int) (255f * clamp01(fade * body) * (MAX_ALPHA / 0.71f));
            int color = (alpha << 24) | 0x00FFFFFF;
            for (int i = 0; i <= MESH_W; i++) {
                float u = i / (float) MESH_W;
                float px = (u - 0.5f) / (TEX_SPAN * perspSafe) + 0.5f;
                float cxp = clamp01(px);
                float x = px * w;
                float y = baseY;
                // 连续波场：镜头前进方向的涌浪 + 中频浪脊 + 横向交叉波 + 细碎水纹
                float swell = (float) Math.sin(cyp * 5.5f - t * 0.95f
                        + (cxp - 0.5f) * 2.0f * sway
                        + 0.8f * (float) Math.sin(cxp * 4.2f + t * 0.27f));
                float chop = (float) Math.sin(cyp * 15.0f - t * 1.55f + cxp * 5.2f + 1.2f);
                float cross = (float) Math.sin(cxp * 7.5f + cyp * 3.4f + t * 0.78f);
                float small = (float) Math.sin(cxp * 13.0f - cyp * 6.0f - t * 1.1f);
                float du = amp * (0.011f * swell + 0.004f * chop + 0.005f * cross);
                float dv = amp * (0.015f * chop + 0.008f * swell + 0.003f * small);
                // 顶点前向位移 = 采样偏移的反向（等价于整幅海面被波场带着起伏）
                x -= du / (TEX_SPAN * perspSafe) * w;
                y -= dv * yScale * seaH;
                verts[k++] = x;
                verts[k++] = y;
                colors[ci++] = color;
            }
        }
    }

    static void draw(Object obj, Canvas c, int w, int h, float hy, float seaH, float t) {
        if (!(obj instanceof CyrOceanShader)) return;
        CyrOceanShader o = (CyrOceanShader) obj;
        if (o.plate.isRecycled()) return;
        o.buildMesh(w, h, hy, seaH, t);
        o.paint.setAlpha(255);
        c.drawBitmapMesh(o.plate, MESH_W, MESH_H, o.verts, 0, o.colors, 0, o.paint);
    }
}
