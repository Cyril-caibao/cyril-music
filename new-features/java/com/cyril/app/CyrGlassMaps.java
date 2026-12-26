package com.cyril.app;

import android.graphics.Bitmap;
import android.graphics.Color;

/**
 * Port of vepando/liquid-glass-react 的 maps.ts（MIT）。
 * 生成 SDF 位移网格、镜面高光 alpha 图和内部渐变遮罩。
 * 不依赖 RenderScript / RuntimeShader，API 24+ 的 Canvas.drawBitmapMesh 即可折射。
 */
public final class CyrGlassMaps {
    public static final int PROFILE_SQUIRCLE = 0;
    public static final int PROFILE_CIRCLE = 1;
    public static final int PROFILE_LIP = 2;

    private static final int SAMPLES = 160;
    private static final float EPS = 1e-4f;

    private CyrGlassMaps() { }

    /** 1D 玻璃边缘高度剖面：t=0 外缘，t=1 平坦区。 */
    private static float profileHeight(int profile, float t) {
        if (t < 0f) t = 0f;
        if (t > 1f) t = 1f;
        float convex = (float) Math.pow(1.0 - Math.pow(1.0 - t, 4.0), 0.25);
        if (profile == PROFILE_CIRCLE) {
            return (float) Math.sqrt(1.0 - (1.0 - t) * (1.0 - t));
        }
        if (profile == PROFILE_LIP) {
            float s = t * t * t * (t * (t * 6f - 15f) + 10f);
            return convex * (1f - s) + (1f - convex * 0.35f) * s;
        }
        return convex;
    }

    /** 按 Snell 定律计算边缘横向位移（px，正=向内侧采样）。 */
    private static float[] refractionProfile(float bezel, float thickness, float ior, int profile) {
        float[] out = new float[SAMPLES];
        if (bezel <= 0f || thickness < 0f || ior <= 0f) return out;
        float eta = 1f / ior;
        float h = 1e-3f;
        for (int i = 0; i < SAMPLES; i++) {
            float t = (i + 0.5f) / SAMPLES;
            float z = profileHeight(profile, t) * thickness;
            float slope = ((profileHeight(profile, t + h) - profileHeight(profile, t - h)) / (2f * h)) * (thickness / bezel);
            float inv = 1f / (float) Math.sqrt(slope * slope + 1f);
            float nx = -slope * inv;
            float nz = inv;
            float cosi = nz;
            float k = 1f - eta * eta * (1f - cosi * cosi);
            if (k < 0f) {
                out[i] = 0f;
                continue;
            }
            float f = eta * cosi - (float) Math.sqrt(k);
            float tx = f * nx;
            float tz = -eta + f * nz;
            float denom = -tz;
            out[i] = denom != 0f ? (tx / denom) * z : 0f;
        }
        return out;
    }

    private static float fieldDist(float px, float py, int w, int h, float r, float[] normal) {
        float hw = w * 0.5f;
        float hh = h * 0.5f;
        float dx = px - hw;
        float dy = py - hh;
        float sx = dx < 0f ? -1f : 1f;
        float sy = dy < 0f ? -1f : 1f;
        float qx = Math.abs(dx) - (hw - r);
        float qy = Math.abs(dy) - (hh - r);
        if (qx > 0f && qy > 0f) {
            float len = (float) Math.hypot(qx, qy);
            if (len < EPS) len = EPS;
            normal[0] = sx * qx / len;
            normal[1] = sy * qy / len;
            return r - len;
        } else if (qx > qy) {
            normal[0] = sx;
            normal[1] = 0f;
            return r - qx;
        } else {
            normal[0] = 0f;
            normal[1] = sy;
            return r - qy;
        }
    }

    /**
     * 生成 drawBitmapMesh 用的顶点。返回数组每两个 float 一个点，已包含折射位移。
     * @param refraction 2.0 为 regular，1.3 为 clear。
     */
    public static float[] buildMesh(int width, int height, int radius, float bezel,
                                    float thickness, float ior, int profile, float refraction,
                                    int cols, int rows) {
        if (width <= 0 || height <= 0) return new float[0];
        float r = Math.min(radius, Math.min(width, height) * 0.5f);
        float bz = Math.max(1f, Math.min(bezel, Math.min(width, height) * 0.5f));
        bz = Math.min(bz, r);
        float[] prof = refractionProfile(bz, thickness, ior, profile);
        float max = 1e-4f;
        for (float v : prof) max = Math.max(max, Math.abs(v));

        float[] verts = new float[(cols + 1) * (rows + 1) * 2];
        float[] n = new float[2];
        int k = 0;
        for (int row = 0; row <= rows; row++) {
            float sy = height * row / (float) rows;
            for (int col = 0; col <= cols; col++) {
                float sx = width * col / (float) cols;
                float d = fieldDist(sx, sy, width, height, r, n);
                float ox = 0f, oy = 0f;
                // 网格最外圈钉在原始边界，避免 drawBitmapMesh 边缘采样缺失
                // 造成按钮两端出现“尖角/拖尾”。内部仍按源码位移。
                boolean outer = col == 0 || col == cols || row == 0 || row == rows;
                if (!outer && d >= 0f && d < bz) {
                    int idx = Math.min(SAMPLES - 1, (int) Math.floor((d / bz) * SAMPLES));
                    float s = prof[idx] / max;
                    ox = -n[0] * s * max * refraction;
                    oy = -n[1] * s * max * refraction;
                }
                verts[k++] = sx + ox;
                verts[k++] = sy + oy;
            }
        }
        return verts;
    }


    /**
     * Flutter lightweight_glass.frag 的 edgeZone 折射：
     * edgeInfluence = smoothstep(edgeZone, 0, dist)^2，offset = normal * influence * thickness * 0.5。
     * 与 Snell 版并存，当前按钮使用这一版，边缘折射更明显。
     */
    public static float[] buildFlutterMesh(int width, int height, int radius, float edgeZone,
                                           float thickness, float refraction, int cols, int rows) {
        if (width <= 0 || height <= 0) return new float[0];
        float r = Math.min(radius, Math.min(width, height) * 0.5f);
        float zone = Math.max(1f, Math.min(edgeZone, Math.min(width, height) * 0.5f));
        zone = Math.min(zone, r);
        float[] verts = new float[(cols + 1) * (rows + 1) * 2];
        float[] n = new float[2];
        int k = 0;
        for (int row = 0; row <= rows; row++) {
            float sy = height * row / (float) rows;
            for (int col = 0; col <= cols; col++) {
                float sx = width * col / (float) cols;
                float d = fieldDist(sx, sy, width, height, r, n);
                float ox = 0f, oy = 0f;
                boolean outer = col == 0 || col == cols || row == 0 || row == rows;
                if (!outer && d >= 0f && d < zone) {
                    float t = d / zone;
                    float s = t * t * (3f - 2f * t);       // smoothstep(0, zone, d)
                    float influence = 1f - s;
                    influence *= influence;
                    float offset = influence * thickness * 0.5f * refraction;
                    ox = -n[0] * offset;
                    oy = -n[1] * offset;
                }
                verts[k++] = sx + ox;
                verts[k++] = sy + oy;
            }
        }
        return verts;
    }
    /** 内部遮罩：边缘 25% 透明，中心不透明，用来让 tint 不糊住折射边缘。 */
    public static Bitmap buildInteriorMask(int width, int height, int radius, float bezel) {
        if (width <= 0 || height <= 0) return null;
        int[] px = new int[width * height];
        float r = Math.min(radius, Math.min(width, height) * 0.5f);
        float bz = Math.max(1f, Math.min(bezel, Math.min(width, height) * 0.5f));
        bz = Math.min(bz, r);
        float[] n = new float[2];
        for (int y = 0; y < height; y++) {
            for (int x = 0; x < width; x++) {
                float d = fieldDist(x + 0.5f, y + 0.5f, width, height, r, n);
                float t = d / bz;
                if (t < 0f) t = 0f;
                if (t > 1f) t = 1f;
                float s = t * t * (3f - 2f * t);
                int a = (int) ((0.06f + 0.94f * s) * 255f);
                px[y * width + x] = Color.argb(a, 255, 255, 255);
            }
        }
        Bitmap b = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        b.setPixels(px, 0, width, 0, 0, width, height);
        return b;
    }

    /** 镜面高光 alpha 图：边框亮线 + 内侧柔光 + 方向性感光。 */
    public static Bitmap buildSpecular(int width, int height, int radius, float bezel,
                                       float lightAngleDeg, float rimWidth, float glowWidth) {
        if (width <= 0 || height <= 0) return null;
        int[] px = new int[width * height];
        float r = Math.min(radius, Math.min(width, height) * 0.5f);
        float bz = Math.max(1f, Math.min(bezel, Math.min(width, height) * 0.5f));
        bz = Math.min(bz, r);
        float cutoff = Math.max(rimWidth * 6f, glowWidth * 3.5f);
        double rad = Math.toRadians(lightAngleDeg);
        float lx = (float) Math.cos(rad);
        float ly = (float) Math.sin(rad);
        float[] n = new float[2];
        for (int y = 0; y < height; y++) {
            for (int x = 0; x < width; x++) {
                float d = fieldDist(x + 0.5f, y + 0.5f, width, height, r, n);
                if (d < 0f || d > cutoff) continue;
                float facing = n[0] * lx + n[1] * ly;
                float lit = (float) Math.pow(Math.abs(facing), 1.6f);
                float directional = facing < 0f ? lit : lit * 0.7f;
                float ambient = 0.3f;
                float line = (float) Math.exp(-Math.pow(d / rimWidth, 2.0));
                float glow = (float) Math.exp(-d / Math.max(1f, glowWidth)) * (0.05f + 0.22f * directional);
                float aa = Math.min(1f, d + 0.5f);
                // 单层 hairline + 一层柔光；旧版的第二道 inner ring 会在按钮内缘
                // 形成明显同心分层，这里去掉。
                float a = (line * (ambient + directional * 0.7f) + glow) * aa;
                int alpha = (int) Math.max(0f, Math.min(255f, a * 255f));
                px[y * width + x] = Color.argb(alpha, 255, 255, 255);
            }
        }
        Bitmap b = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        b.setPixels(px, 0, width, 0, 0, width, height);
        return b;
    }
}
