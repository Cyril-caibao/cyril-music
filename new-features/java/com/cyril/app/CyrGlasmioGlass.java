package com.cyril.app;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.view.View;

/**
 * 4.0.87：基于 Glasmio（NEORUAA/Glasmio）玻璃组件源码移植的 Android Canvas/RuntimeShader 实现。
 *
 * 移植要点（全部取自 Glasmio glass 模块）：
 *  - SDF 连续圆角几何 + 法线梯度（GlassSdf.kt）；
 *  - Clear 材质：frost 0.75dp、内缘折射高 18pt / 位移 32.5pt、外缘 6.25pt / 10pt（NavigationGlassGeometry.kt）；
 *  - Regular 材质：frost 5dp、折射高度 min(短边/4, 20dp)、位移 min(短边/2, 60dp)；
 *  - 面色矩阵：Clear(sat 1.06, black 0.125, white 1.08)；Regular 深色(sat 1.30, black 0.125, white 1.125)（NavigationMaterialRenderer.kt）；
 *  - CASDF 高光条带 + key/fill 双角度 + diffuse 扩散（HighlightStyle.kt / NativeGlassEdges.kt）；
 *  - ClearHighlight / RegularHighlight 颜色矩阵（NativeVibrantColorMatrix.kt）；
 *  - Glasmio 7 段光谱采样色散（NativeGlassRefraction.kt）。
 *
 * API 33+ 使用 RuntimeShader 实时折射背景（CYR 页背景为 Wallpaper 的 Backdrop.bmp）；
 * 低版本或失败时使用分层渐变兜底。播放页底栏（MODE_NAV）采用 Glasmio Clear 的边缘光学：
 * 18dp 边缘带真实折射 + 7 段色散 + 顶/底高光，内部保留透明玻璃薄膜，让底栏真正清透。
 */
public final class CyrGlasmioGlass {
    public static final int MODE_CLEAR = 0;
    public static final int MODE_REGULAR = 1;
    public static final int MODE_NAV = 2;

    private static volatile boolean broken = false;
    private static volatile Bitmap navAmbient;
    private static final Object AMBIENT_LOCK = new Object();

    /**
     * 反射访问 classes15 中 package-private 的 Backdrop（壁纸采样：bmp / ox / oy / scale / gen / ready()）。
     * new-features 单独编译，编译期看不到 java-source 里的 Backdrop，所以这里走反射。
     */
    private static final class Bk {
        static boolean inited, ok;
        static java.lang.reflect.Method mReady;
        static java.lang.reflect.Field fBmp, fOx, fOy, fScale, fGen;

        static synchronized void init() {
            if (inited) return;
            inited = true;
            try {
                Class<?> c = Class.forName("com.cyril.app.Backdrop");
                mReady = c.getDeclaredMethod("ready");
                mReady.setAccessible(true);
                fBmp = c.getDeclaredField("bmp");
                fBmp.setAccessible(true);
                fOx = c.getDeclaredField("ox");
                fOx.setAccessible(true);
                fOy = c.getDeclaredField("oy");
                fOy.setAccessible(true);
                fScale = c.getDeclaredField("scale");
                fScale.setAccessible(true);
                fGen = c.getDeclaredField("gen");
                fGen.setAccessible(true);
                ok = true;
            } catch (Throwable t) {
                ok = false;
            }
        }

        static boolean ready() {
            init();
            if (!ok) return false;
            try { return Boolean.TRUE.equals(mReady.invoke(null)); } catch (Throwable t) { return false; }
        }

        static Bitmap bmp() {
            try { return (Bitmap) fBmp.get(null); } catch (Throwable t) { return null; }
        }

        static int gen() {
            try { return fGen.getInt(null); } catch (Throwable t) { return -1; }
        }

        static float scale() {
            try { return fScale.getFloat(null); } catch (Throwable t) { return 0f; }
        }

        static float ox() {
            try { return fOx.getFloat(null); } catch (Throwable t) { return 0f; }
        }

        static float oy() {
            try { return fOy.getFloat(null); } catch (Throwable t) { return 0f; }
        }
    }

    private CyrGlasmioGlass() { }

    public static Drawable create(View host, float radiusDp, int mode, int tintColor, boolean capsule, boolean bar) {
        return new GDrawable(host, radiusDp, mode, tintColor, capsule, bar);
    }

    /** 4.1.2: 用调用方提供的局部底图（多轨编辑页）做真实折射，不污染全局 Backdrop。 */
    public static Drawable createLocal(View host, float radiusDp, int mode, int tintColor,
                                       boolean capsule, boolean bar, Bitmap backdrop, View backdropHost) {
        GDrawable d = new GDrawable(host, radiusDp, mode, tintColor, capsule, bar);
        d.localBmp = backdrop;
        d.localHost = backdropHost;
        return d;
    }

    /** 4.1.3: Compose 多轨编辑器的背景玻璃（局部环境底图 + 窗口偏移，本地画布坐标）。 */
    public static GDrawable createCompose(View host, float radiusDp, int mode, int tintColor,
                                         boolean capsule, Bitmap backdrop, View backdropHost, float winX, float winY) {
        // 0dp 直角面板不能被 GDrawable 构造器默认成 26dp 圆角
        GDrawable d = new GDrawable(host, radiusDp <= 0f ? 0.001f : radiusDp, mode, tintColor, capsule, false);
        d.localBmp = backdrop;
        d.localHost = backdropHost;
        d.winX = winX;
        d.winY = winY;
        return d;
    }

    static Bitmap navAmbient() {
        Bitmap b = navAmbient;
        if (b != null && !b.isRecycled()) return b;
        synchronized (AMBIENT_LOCK) {
            b = navAmbient;
            if (b != null && !b.isRecycled()) return b;
            try {
                int w = 256, h = 512;
                Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
                Canvas c = new Canvas(out);
                c.drawColor(0xFF070B14);
                Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
                p.setShader(new LinearGradient(0, 0, w, h, new int[]{
                        0xFF0A1224, 0xFF16284A, 0xFF2B1B4A, 0xFF0C1B2C
                }, new float[]{0f, 0.38f, 0.72f, 1f}, Shader.TileMode.CLAMP));
                c.drawRect(0, 0, w, h, p);
                // 柔和的青 / 紫 / 暖色光斑，让 Clear 边缘折射出可感知的色散
                drawBlob(c, w * 0.22f, h * 0.30f, w * 0.62f, 0x66A8E6FF);
                drawBlob(c, w * 0.82f, h * 0.56f, w * 0.58f, 0x66B99BFF);
                drawBlob(c, w * 0.36f, h * 0.86f, w * 0.66f, 0x5594FFD1);
                drawBlob(c, w * 0.86f, h * 0.88f, w * 0.42f, 0x55FFB86B);
                navAmbient = out;
                return out;
            } catch (Throwable t) {
                return null;
            }
        }
    }

    private static void drawBlob(Canvas c, float cx, float cy, float radius, int color) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShader(new RadialGradient(cx, cy, radius, color, color & 0x00FFFFFF, Shader.TileMode.CLAMP));
        c.drawCircle(cx, cy, radius, p);
    }

    private static float dp(Context c, float v) {
        Resources r = c.getResources();
        return v * r.getDisplayMetrics().density;
    }

    static final class GDrawable extends Drawable {
        private final View host;
        private final float radiusDp;
        private final int material;
        private final int tintColor;
        private final boolean capsule;
        private final boolean bar;
        private final float density;
        private final RectF r = new RectF();
        private final Path path = new Path();
        private final Path path2 = new Path();
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Matrix mtx = new Matrix();
        private final int[] loc = new int[2];
        private final int[] loc2 = new int[2];
        private RuntimeShader shader;
        private Bitmap localBmp;
        private View localHost;
        private BitmapShader localSrc;
        private Bitmap localSrcBmp;
        private BitmapShader src;
        private BitmapShader sharpSrc;
        private int sharpGen = -1;
        private int srcGen = -1;
        private int srcMode = -1;
        private boolean pressed;
        private boolean selected;
        private boolean enabled = true;
        private boolean dead;
        // 4.1.3: Compose 节点绘制时，画布本地坐标 0..w 与窗口坐标的偏移（多轨编辑器玻璃）
        private float winX, winY;

        GDrawable(View host, float radiusDp, int material, int tintColor, boolean capsule, boolean bar) {
            this.host = host;
            this.radiusDp = radiusDp <= 0f ? 26f : radiusDp;
            this.material = material;
            this.tintColor = tintColor;
            this.capsule = capsule;
            this.bar = bar;
            Context c = host != null ? host.getContext() : null;
            this.density = c != null ? c.getResources().getDisplayMetrics().density : 1f;
            paint.setStyle(Paint.Style.FILL);
        }

        void setWindowOffset(float x, float y) {
            winX = x;
            winY = y;
        }

        @Override public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.width() <= 0 || b.height() <= 0 || dead) return;
            r.set(b.left, b.top, b.right, b.bottom);
            float rad = radiusDp * density;
            if (capsule) rad = Math.min(r.width(), r.height()) * 0.5f;
            rad = Math.max(0f, Math.min(rad, Math.min(r.width(), r.height()) * 0.5f));
            if (drawShader(canvas, b, rad)) return;
            drawFallback(canvas, rad);
        }

        private float stateAlpha() {
            float mul = 1f;
            if (pressed) mul += 0.55f;
            if (selected) mul += 0.45f;
            if (!enabled) mul *= 0.55f;
            return mul;
        }

        private boolean drawShader(Canvas canvas, Rect b, float rad) {
            if (broken || Build.VERSION.SDK_INT < 33) return false;
            View v = host;
            if (v == null && getCallback() instanceof View) v = (View) getCallback();
            if (v == null) return false;
            float[] tint = tintRgba();
            try {
                if (shader == null) {
                    shader = new RuntimeShader(SRC);
                }
                BitmapShader useSrc = null;
                BitmapShader local = null;
                if (localBmp != null && !localBmp.isRecycled() && localHost != null
                        && localHost.getWidth() > 0 && localHost.getHeight() > 0) {
                    if (localSrc == null || localSrcBmp != localBmp) {
                        localSrc = new BitmapShader(localBmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                        localSrcBmp = localBmp;
                    }
                    int vw = localHost.getWidth();
                    int vh = localHost.getHeight();
                    localHost.getLocationInWindow(loc2);
                    float sc = Math.max(vw / (float) localBmp.getWidth(), vh / (float) localBmp.getHeight());
                    if (!(sc > 0f)) sc = 1f;
                    float ox = loc2[0] + (vw - localBmp.getWidth() * sc) * 0.5f;
                    float oy = loc2[1] + (vh - localBmp.getHeight() * sc) * 0.5f;
                    v.getLocationInWindow(loc);
                    mtx.reset();
                    mtx.setScale(1f / sc, 1f / sc);
                    mtx.postTranslate((loc[0] + winX - ox) / sc, (loc[1] + winY - oy) / sc);
                    localSrc.setLocalMatrix(mtx);
                    local = localSrc;
                }
                if (local != null) {
                    useSrc = local;
                } else if (material == MODE_NAV) {
                    Bitmap amb = navAmbient();
                    if (amb == null || amb.isRecycled()) return false;
                    if (src == null || srcMode != MODE_NAV) {
                        src = new BitmapShader(amb, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                        srcMode = MODE_NAV;
                        srcGen = -2;
                    }
                    int vw = Math.max(1, v.getWidth());
                    int vh = Math.max(1, v.getHeight());
                    mtx.reset();
                    mtx.setScale(amb.getWidth() / (float) vw, amb.getHeight() / (float) vh);
                    src.setLocalMatrix(mtx);
                    useSrc = src;
                } else if (material == MODE_CLEAR && CyrBackdropSharp.ready()) {
                    // 4.0.88：Clear 使用清晰壁纸源（与背景同色彩滤镜），做到 minimal diffusion 的透亮
                    Bitmap sb = CyrBackdropSharp.bmp();
                    View hv = CyrBackdropSharp.host();
                    if (sb != null && !sb.isRecycled() && hv != null && hv.getWidth() > 0 && hv.getHeight() > 0) {
                        int g = CyrBackdropSharp.gen();
                        if (sharpSrc == null || sharpGen != g) {
                            sharpSrc = new BitmapShader(sb, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                            sharpGen = g;
                        }
                        int vw = Math.max(1, hv.getWidth());
                        int vh = Math.max(1, hv.getHeight());
                        hv.getLocationInWindow(loc2);
                        float sc = Math.max(vw / (float) sb.getWidth(), vh / (float) sb.getHeight());
                        if (sc <= 0f) sc = 1f;
                        float ox = loc2[0] + (vw - sb.getWidth() * sc) * 0.5f;
                        float oy = loc2[1] + (vh - sb.getHeight() * sc) * 0.5f;
                        v.getLocationInWindow(loc);
                        mtx.reset();
                        mtx.setScale(1f / sc, 1f / sc);
                        mtx.postTranslate((loc[0] - ox) / sc, (loc[1] - oy) / sc);
                        sharpSrc.setLocalMatrix(mtx);
                        useSrc = sharpSrc;
                    }
                }
                if (useSrc == null) {
                    // Regular（以及清晰源尚未就绪时的 Clear）：采样预模糊壁纸 Backdrop
                    if (!Bk.ready()) return false;
                    int gen = Bk.gen();
                    if (src == null || srcMode != MODE_CLEAR || srcGen != gen) {
                        Bitmap bmp = Bk.bmp();
                        if (bmp == null || bmp.isRecycled()) return false;
                        src = new BitmapShader(bmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                        srcMode = MODE_CLEAR;
                        srcGen = gen;
                    }
                    v.getLocationInWindow(loc);
                    float sc = Bk.scale();
                    if (sc <= 0f) return false;
                    mtx.reset();
                    mtx.setScale(1f / sc, 1f / sc);
                    mtx.postTranslate((loc[0] - Bk.ox()) / sc, (loc[1] - Bk.oy()) / sc);
                    src.setLocalMatrix(mtx);
                    useSrc = src;
                }
                shader.setInputShader("uSrc", useSrc);
                shader.setFloatUniform("uOrigin", b.left, b.top);
                shader.setFloatUniform("uSize", b.width(), b.height());
                shader.setFloatUniform("uRadius", rad);
                shader.setFloatUniform("uDensity", density);
                shader.setFloatUniform("uMode", material == MODE_CLEAR ? 0f : (material == MODE_REGULAR ? 1f : 2f));
                shader.setFloatUniform("uBar", bar ? 1f : 0f);
                float scrimTop = 0f;
                float scrimH = 0f;
                if (material != MODE_NAV) {
                    View bh = localHost != null ? localHost : CyrBackdropSharp.host();
                    if (bh != null && bh.getHeight() > 0) {
                        bh.getLocationInWindow(loc2);
                        v.getLocationInWindow(loc);
                        scrimTop = loc[1] - loc2[1];
                        scrimH = bh.getHeight();
                    }
                }
                shader.setFloatUniform("uScrimTop", scrimTop);
                shader.setFloatUniform("uScrimH", scrimH);
                shader.setFloatUniform("uTint", tint[0], tint[1], tint[2], tint[3]);
                shader.setFloatUniform("uPress", pressed ? 1f : 0f);
                shader.setFloatUniform("uSelected", selected ? 1f : 0f);
                paint.setShader(shader);
                paint.setStrokeWidth(0f);
                canvas.drawRect(b, paint);
                paint.setShader(null);
                return true;
            } catch (Throwable t) {
                broken = true;
                return false;
            }
        }

        private float[] tintRgba() {
            int c = tintColor;
            float a = ((c >>> 24) & 0xFF) / 255f;
            float rr = ((c >>> 16) & 0xFF) / 255f;
            float gg = ((c >>> 8) & 0xFF) / 255f;
            float bb = (c & 0xFF) / 255f;
            if (material == MODE_CLEAR || material == MODE_NAV) {
                if (selected) a = Math.min(0.72f, a + 0.10f);
            }
            return new float[]{rr, gg, bb, a};
        }

        private float[] tintWithState() {
            int c = tintColor;
            float a = ((c >>> 24) & 0xFF) / 255f * stateAlpha();
            if (a > 0.9f) a = 0.9f;
            return new float[]{
                    ((c >>> 16) & 0xFF) / 255f,
                    ((c >>> 8) & 0xFF) / 255f,
                    (c & 0xFF) / 255f,
                    a
            };
        }

        private void buildPath(Path p, float rad) {
            if (bar) {
                float[] radii = {rad, rad, rad, rad, 0f, 0f, 0f, 0f};
                p.reset();
                p.addRoundRect(r, radii, Path.Direction.CW);
            } else {
                p.reset();
                p.addRoundRect(r, rad, rad, Path.Direction.CW);
            }
        }

        private void drawFallback(Canvas canvas, float rad) {
            buildPath(path, rad);
            paint.setShader(null);
            paint.setStyle(Paint.Style.FILL);
            float[] t = tintWithState();
            boolean clear = material != MODE_REGULAR;
            if (clear) {
                // Clear：极清透 + 亮边 + 暗部渐变 + 斜向 sheen
                paint.setColor(argb(t[3] * 1.35f, t[0], t[1], t[2]));
                canvas.drawPath(path, paint);
                paint.setShader(new LinearGradient(r.left, r.top, r.right, r.bottom, new int[]{
                        0x24FFFFFF, 0x0AFFFFFF, 0x04FFFFFF, 0x14FFFFFF
                }, new float[]{0f, 0.28f, 0.62f, 1f}, Shader.TileMode.CLAMP));
                canvas.drawPath(path, paint);
                paint.setShader(new LinearGradient(r.left, r.top, r.left, r.bottom, new int[]{
                        0x00000000, 0x00000000, 0x14000000
                }, new float[]{0f, 0.62f, 1f}, Shader.TileMode.CLAMP));
                canvas.drawPath(path, paint);
                paint.setShader(null);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(Math.max(1f, density));
                paint.setShader(new LinearGradient(r.left, r.top, r.right, r.bottom, new int[]{
                        0x8AFFFFFF, 0x22FFFFFF, 0x10FFFFFF, 0x30FFFFFF
                }, new float[]{0f, 0.33f, 0.68f, 1f}, Shader.TileMode.CLAMP));
                canvas.drawPath(path, paint);
                if (material == MODE_NAV) {
                    // 顶缘一条柔和高光
                    Path top = path2;
                    top.reset();
                    top.moveTo(r.left + rad, r.top + 0.75f * density);
                    top.lineTo(r.right - rad, r.top + 0.75f * density);
                    paint.setShader(new LinearGradient(r.left, r.top, r.right, r.top, new int[]{
                            0x00FFFFFF, 0xAAFFFFFF, 0x00FFFFFF
                    }, new float[]{0.08f, 0.5f, 0.92f}, Shader.TileMode.CLAMP));
                    paint.setStrokeWidth(1.15f * density);
                    canvas.drawPath(top, paint);
                }
                paint.setShader(null);
                paint.setStyle(Paint.Style.FILL);
            } else {
                // Regular：磨砂渐变 + 顶部柔光 + 内阴影 + 亮边
                paint.setShader(new LinearGradient(r.left, r.top, r.left + r.width() * 0.35f, r.bottom, new int[]{
                        argb(t[3] + 0.10f, t[0] + 0.08f, t[1] + 0.10f, t[2] + 0.14f),
                        argb(t[3] * 0.65f, t[0], t[1], t[2]),
                        argb(t[3] * 0.45f, t[0], t[1], t[2])
                }, new float[]{0f, 0.40f, 1f}, Shader.TileMode.CLAMP));
                canvas.drawPath(path, paint);
                paint.setShader(new RadialGradient(r.left + r.width() * 0.22f, r.top, Math.max(r.width(), r.height()) * 0.92f,
                        0x24FFFFFF, 0x00FFFFFF, Shader.TileMode.CLAMP));
                canvas.drawPath(path, paint);
                paint.setShader(new LinearGradient(r.left, r.top, r.right, r.top, new int[]{
                        0x00000000, 0x40000000, 0x00000000
                }, new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP));
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(1.1f * density);
                paint.setShader(new LinearGradient(r.left, r.top, r.right, r.bottom, new int[]{
                        0x66FFFFFF, 0x22FFFFFF, 0x0AFFFFFF, 0x28FFFFFF
                }, new float[]{0f, 0.34f, 0.70f, 1f}, Shader.TileMode.CLAMP));
                canvas.drawPath(path, paint);
                paint.setShader(null);
                paint.setStyle(Paint.Style.FILL);
            }
        }

        private static int argb(float a, float rr, float gg, float bb) {
            if (a < 0f) a = 0f; if (a > 1f) a = 1f;
            if (rr < 0f) rr = 0f; if (rr > 1f) rr = 1f;
            if (gg < 0f) gg = 0f; if (gg > 1f) gg = 1f;
            if (bb < 0f) bb = 0f; if (bb > 1f) bb = 1f;
            return ((int) (a * 255f + 0.5f) << 24) | ((int) (rr * 255f + 0.5f) << 16)
                    | ((int) (gg * 255f + 0.5f) << 8) | (int) (bb * 255f + 0.5f);
        }

        @Override protected boolean onStateChange(int[] state) {
            boolean p = false, s = false, e = false;
            for (int st : state) {
                if (st == 16842919) p = true;
                else if (st == 16842913) s = true;
                else if (st == 16842910) e = true;
            }
            if (p != pressed || s != selected || e != enabled) {
                pressed = p; selected = s; enabled = e;
                invalidateSelf();
            }
            return true;
        }

        @Override public boolean isStateful() { return true; }

        @Override public void setAlpha(int alpha) { }

        @Override public void setColorFilter(ColorFilter colorFilter) { }

        @Override public int getOpacity() { return -3; }
    }

    /**
     * Glasmio SDF / 折射 / 面色 / 高光移植着色器。
     * 注意：AGSL 没有 sRGB/gamma 管理，直接在线性化显示值上计算，效果与 Glasmio SDR 管线一致。
     */
    private static final String SRC = ""
            + "uniform shader uSrc;\n"
            + "uniform float2 uOrigin;\n"
            + "uniform float2 uSize;\n"
            + "uniform float uRadius;\n"
            + "uniform float uDensity;\n"
            + "uniform float uMode;\n"
            + "uniform float uBar;\n"
            + "uniform float4 uTint;\n"
            + "uniform float uPress;\n"
            + "uniform float uSelected;\n"
            + "uniform float uScrimTop;\n"
            + "uniform float uScrimH;\n"
            + CyrNativeClearGlsl.FUNCS
            + "// MainActivity vertical black scrim: 40% -> 30% -> 65%\n"
            + "float3 applyScrim(float3 c, float localY) {\n"
            + "    if (uScrimH < 0.5) return c;\n"
            + "    float t = clamp((localY + uScrimTop) / max(uScrimH, 1.0), 0.0, 1.0);\n"
            + "    float a = t < 0.5 ? mix(0.40, 0.30, t * 2.0) : mix(0.30, 0.65, (t - 0.5) * 2.0);\n"
            + "    return c * (1.0 - a);\n"
            + "}\n"
            + "float3 sampleSharpW(float2 p) {\n"
            + "    half4 s = uSrc.eval(uOrigin + p);\n"
            + "    return applyScrim(cgStraight(s), p.y);\n"
            + "}\n"
            + "half4 main(float2 coord) {\n"
            + "    float2 p = coord - uOrigin;\n"
            + "    float pad = 2.0 * uDensity + 6.0;\n"
            + "    if (p.x < -pad || p.y < -pad || p.x > uSize.x + pad || p.y > uSize.y + pad) return half4(float4(0.0));\n"
            + "    float3 f = cgBoundaryField(p, uSize, uRadius);\n"
            + "    float sd = f.x;\n"
            + "    float2 n = f.yz;\n"
            + "    float d = uDensity;\n"
            + "    float clear = (uMode < 0.5 || uMode > 1.5) ? 1.0 : 0.0;\n"
            + "    float heightPx = clear > 0.5 ? 18.0 * d : min(min(uSize.x, uSize.y) * 0.25, 20.0 * d);\n"
            + "    float amountPx = clear > 0.5 ? 32.5 * d : min(min(uSize.x, uSize.y) * 0.5, 60.0 * d);\n"
            + "    float disp = cgDisplacement(sd, 1.0 / max(heightPx, 0.001), -amountPx);\n"
            + "    float2 samplePos = p + n * disp;\n"
            + "    // Glasmio SDR raw path: no working/native gamma conversion; single pass uses ray LOD0 sample + original Completion\n"
            + "    float3 orig = sampleSharpW(p);\n"
            + "    float4 filtered = float4(sampleSharpW(samplePos), 1.0);\n"
            + "    float4 completed = clear > 0.5\n"
            + "        ? cgCompleteClear(filtered, orig, sd, n, d)\n"
            + "        : cgCompleteRegularDark(filtered, orig, sd, n, d);\n"
            + "    float ta = clamp(uTint.a * (1.0 + 0.55 * uPress + 0.45 * uSelected), 0.0, 1.0);\n"
            + "    if (ta > 0.001) completed.rgb = mix(completed.rgb, uTint.rgb * completed.a, ta);\n"
            + "    return half4(float4(clamp(completed.rgb, 0.0, 1.0), clamp(completed.a, 0.0, 1.0)));\n"
            + "}\n";
}
