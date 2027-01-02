package com.cyril.app;

import android.os.Build;
import androidx.compose.ui.graphics.AndroidRenderEffect_androidKt;
import androidx.compose.ui.graphics.RenderEffect;

/**
 * 4.0.97: real-time RenderEffect for the bottom navigation Clear glass + search field Clear glass.
 *
 * Glasmio original GlassSurface uses Compose layer + RenderEffect.createRuntimeShaderEffect:
 * every frame the page content behind the glass is the shader input and the original Clear
 * optics run in real time. The page content Column carries this effect (navigation icons and
 * search text are drawn inside the recorded content; the shader only changes glass regions).
 *
 * 4.4.3: touch white light is clipped by the capsule shape coverage (no glow outside the bar).
 * 4.4.2 alignment with Glasmio:
 *  - Static 7-band spectral dispersion (0.70) is kept: the bottom bar dispersion is
 *    part of the expected look.
 *  - Root cause of the 4.4.0 hard rectangular seam on the player page: the player
 *    page background layer is semi-transparent (alpha about 0.87), while Glasmio's
 *    literal nativeGlassAberrate shuffle assumes an opaque source and returns
 *    (r*a, g*a, b, a*a). That un-premultiplied the colour again inside cgStraight
 *    (r,g divided by a, blue by a^2), so the whole 18dp dispersion band was ~15-30%
 *    brighter than the non-dispersion area and ended in a hard contour.
 *  - cgAberrate now returns properly premultiplied (result*alpha, alpha). For opaque
 *    sources (alpha=1, all other pages) this is exactly Glasmio's literal output;
 *    for the semi-transparent player background it removes the seam while keeping
 *    the same 7-band dispersion fringes and press-lens optics.
 *  - Secondary glass region (uSearchOrigin/uSearchSize/uSearchRadius) for the library and
 *    queue search fields; geometry is reported by CyrSearchGlassDraw (GlobalPositionAware).
 *  - Touch-driven optical response for the bottom bar: finger acts as a convex lens bump in
 *    the glass surface (extra refraction + chromatic dispersion) and produces physically
 *    shaped white light: hotspot, soft bloom and a caustic ring that expands with speed.
 *    Everything is computed inside the AGSL shader (no Canvas-drawn rays).
 *
 * Shader strings are ASCII only; uniform changes rebuild the RenderEffect snapshot (Skia
 * copies the runtime shader builder when creating the effect).
 */
public final class CyrComposeClearGlass {
    private CyrComposeClearGlass() { }

    private static boolean initTried = false;
    private static boolean supported = false;
    private static String initError = "";
    private static volatile boolean failed = false;
    private static volatile String lastFailReason = "";
    private static volatile boolean desiredEnabled = true;
    private static boolean appliedEnabled = true;
    private static boolean geometryReady = false;

    private static int lastW = -1, lastH = -1;
    private static float lastDensity = -1f;
    private static float lastLeft = -1f, lastTop = -1f, lastBw = -1f, lastBh = -1f, lastRadius = -1f;

    // Search field glass region (reported by Compose GlobalPositionAware node)
    private static volatile int searchId = 0;
    private static volatile boolean searchActive = false;
    private static volatile float searchX, searchY, searchW, searchH, searchRadius;

    // Touch optics (bottom bar)
    private static volatile float touchX, touchY, touchE, touchVx, touchVy, touchSpeed;

    // 4.4.2: restore static 7-band dispersion (4.4.1 turning it off removed the bar's look).
    private static final float DISPERSION_FACTOR = 0.70f;

    // 4.0.99: Compose content layer only redraws when the host view is invalidated.
    // Uniform-only updates (search rect / clear) rebuild the RenderEffect outside Compose's
    // draw phase, so schedule a host invalidation or the new effect stays invisible until
    // some unrelated redraw happens.
    private static volatile java.lang.ref.WeakReference<android.view.View> hostRoot;

    public static void setHostRoot(android.view.View view) {
        if (view != null) hostRoot = new java.lang.ref.WeakReference<>(view);
    }

    private static void requestHostRedraw() {
        try {
            java.lang.ref.WeakReference<android.view.View> ref = hostRoot;
            android.view.View v = ref != null ? ref.get() : null;
            if (v != null) v.postInvalidateOnAnimation();
        } catch (Throwable ignored) { }
    }

    public static boolean isSupported() {
        ensureInit();
        return supported && !failed;
    }

    /** Packaged-level accessors for the local search-field Clear glass layer (4.1.0). */
    static String shaderSource() {
        return SRC;
    }

    static float densityPx() {
        return lastDensity > 0f ? lastDensity : 2.5f;
    }

    private static synchronized void ensureInit() {
        if (initTried) return;
        initTried = true;
        if (Build.VERSION.SDK_INT < 33) {
            supported = false;
            initError = "sdk" + Build.VERSION.SDK_INT;
            return;
        }
        try {
            supported = Api33.init();
            if (!supported && initError.isEmpty()) initError = "init";
        } catch (Throwable t) {
            supported = false;
            String msg = t.getClass().getSimpleName() + ":" + t.getMessage();
            if (msg.length() > 90) msg = msg.substring(0, 90);
            initError = msg;
        }
    }

    /** Used by Compose GraphicsLayerScope.setRenderEffect; null falls back to old path. */
    public static RenderEffect composeEffect() {
        ensureInit();
        return (supported && !failed) ? Api33.composeEffect : null;
    }

    /** Framework RenderEffect applied to our own content RenderNode. */
    public static android.graphics.RenderEffect nativeEffect() {
        ensureInit();
        return (supported && !failed) ? Api33.nativeEffect : null;
    }

    public static int geoW() {
        return (supported && !failed && geometryReady) ? lastW : -1;
    }

    public static int geoH() {
        return (supported && !failed && geometryReady) ? lastH : -1;
    }

    /** Only for init/uniform-level failures (shader unusable); per-frame draw failures retry. */
    public static void fail(String reason) {
        if (!failed) {
            failed = true;
            lastFailReason = reason == null ? "" : reason;
            appliedEnabled = false;
        }
    }

    public static boolean isDrawPathAlive() {
        return supported && !failed && geometryReady && CyrComposeGlassDraw.appliedOnce
                && CyrComposeGlassDraw.lastDrawOk;
    }

    public static String debugInfo() {
        return "GL sup=" + (supported ? 1 : 0) + " fail=" + (failed ? 1 : 0)
                + (lastFailReason.isEmpty() ? "" : (" why=" + lastFailReason))
                + " geo=" + lastW + "x" + lastH + " on=" + (desiredEnabled ? 1 : 0)
                + (initError.isEmpty() ? "" : (" init=" + initError))
                + " " + CyrComposeGlassDraw.stats();
    }

    public static void setEnabled(boolean on) {
        desiredEnabled = on;
        ensureInit();
        if (supported && !failed) {
            boolean active = on && geometryReady;
            if (appliedEnabled != active) {
                appliedEnabled = active;
                applyUniforms(true);
            }
        }
    }

    public static void updateGeometry(int w, int h, float density, float left, float top,
                                      float bw, float bh, float radius) {
        ensureInit();
        if (!supported || failed || w <= 0 || h <= 0 || bw <= 1f || bh <= 1f) return;
        if (w == lastW && h == lastH && density == lastDensity
                && left == lastLeft && top == lastTop && bw == lastBw && bh == lastBh
                && radius == lastRadius) {
            return;
        }
        try {
            lastW = w; lastH = h; lastDensity = density;
            lastLeft = left; lastTop = top; lastBw = bw; lastBh = bh; lastRadius = radius;
            geometryReady = true;
            appliedEnabled = desiredEnabled;
            applyUniforms(true);
        } catch (Throwable t) {
            fail("update " + t.getClass().getSimpleName());
        }
    }

    /** Called by CyrSearchGlassDraw when a search field is laid out (root coordinates in px). */
    public static void setSearchRect(int id, float x, float y, float w, float h) {
        ensureInit();
        if (!supported || failed) return;
        if (w <= 2f || h <= 2f || x != x || y != y) return;
        float rad = 28f * (lastDensity > 0f ? lastDensity : 2.5f);
        float r = Math.min(rad, Math.min(w, h) * 0.5f);
        boolean changed = !searchActive || searchId != id || searchX != x || searchY != y
                || searchW != w || searchH != h || searchRadius != r;
        if (!changed) return;
        searchId = id;
        searchActive = true;
        searchX = x; searchY = y; searchW = w; searchH = h; searchRadius = r;
        applyUniforms(false);
    }

    /** Called by CyrSearchGlassDraw when the field leaves the tree. */
    public static void clearSearchRect(int id) {
        if (searchId != id || !searchActive) return;
        searchId = 0;
        searchActive = false;
        applyUniforms(false);
    }

    /**
     * Called by CyrNavClearView touch observer. x/y in view pixels, energy 0..~1.8,
     * vx/vy unit movement direction, speed 0..1.5.
     */
    public static void updateTouch(float x, float y, float energy, float vx, float vy, float speed) {
        ensureInit();
        if (!supported || failed) return;
        boolean active = energy > 0.001f;
        float nx = active ? x : 0f, ny = active ? y : 0f;
        float ne = active ? energy : 0f;
        float nvx = active ? vx : 0f, nvy = active ? vy : 0f;
        float ns = active ? speed : 0f;
        if (touchX == nx && touchY == ny && Math.abs(touchE - ne) < 0.002f
                && touchVx == nvx && touchVy == nvy && Math.abs(touchSpeed - ns) < 0.004f) return;
        touchX = nx; touchY = ny; touchE = ne; touchVx = nvx; touchVy = nvy; touchSpeed = ns;
        applyUniforms(false);
    }

    private static synchronized boolean applyUniforms(boolean fatal) {
        if (!supported || failed) return false;
        try {
            boolean active = desiredEnabled && geometryReady;
            boolean ok = Api33.apply(active, lastW, lastH, lastDensity,
                    lastLeft, lastTop, lastBw, lastBh, lastRadius,
                    searchActive && active, searchX, searchY, searchW, searchH, searchRadius,
                    touchX, touchY, touchE, touchVx, touchVy, touchSpeed);
            if (!ok) {
                if (fatal) fail("uniformRebuild");
                else lastFailReason = "uniformRebuild";
                return false;
            }
            requestHostRedraw();
            return true;
        } catch (Throwable t) {
            if (fatal) fail("uniform " + t.getClass().getSimpleName());
            return false;
        }
    }

    private static final class Api33 {
        static android.graphics.RuntimeShader shader;
        static RenderEffect composeEffect;
        static android.graphics.RenderEffect nativeEffect;

        static boolean init() {
            android.graphics.RuntimeShader s = new android.graphics.RuntimeShader(SRC);
            shader = s;
            try {
                s.setFloatUniform("uOrigin", 0f, 0f);
                s.setFloatUniform("uSize", 0f, 0f);
                s.setFloatUniform("uRadius", 0f);
                s.setFloatUniform("uDensity", 2.5f);
                s.setFloatUniform("uEnabled", 0f);
                s.setFloatUniform("uSearchOrigin", 0f, 0f);
                s.setFloatUniform("uSearchSize", 0f, 0f);
                s.setFloatUniform("uSearchRadius", 0f);
                s.setFloatUniform("uSearchEnabled", 0f);
                s.setFloatUniform("uTouch", 0f, 0f);
                s.setFloatUniform("uGlow", 0f);
                s.setFloatUniform("uTouchDir", 0f, 0f);
                s.setFloatUniform("uTouchSpeed", 0f);
            } catch (Throwable t) {
                return false;
            }
            return rebuild(0f);
        }

        static boolean apply(boolean active, int w, int h, float density,
                             float left, float top, float bw, float bh, float radius,
                             boolean searchOn, float sx, float sy, float sw, float sh, float srad,
                             float tx, float ty, float te, float tvx, float tvy, float tspeed) {
            if (shader == null) return false;
            try {
                shader.setFloatUniform("uDensity", density > 0f ? density : 2.5f);
                shader.setFloatUniform("uOrigin", left, top);
                shader.setFloatUniform("uSize", bw, bh);
                shader.setFloatUniform("uRadius", radius);
                shader.setFloatUniform("uSearchOrigin", sx, sy);
                shader.setFloatUniform("uSearchSize", sw, sh);
                shader.setFloatUniform("uSearchRadius", srad);
                shader.setFloatUniform("uSearchEnabled", searchOn ? 1f : 0f);
                shader.setFloatUniform("uTouch", tx, ty);
                shader.setFloatUniform("uGlow", te);
                shader.setFloatUniform("uTouchDir", tvx, tvy);
                shader.setFloatUniform("uTouchSpeed", tspeed);
            } catch (Throwable t) {
                return false;
            }
            return rebuild(active ? 1f : 0f);
        }

        /**
         * RenderEffect.createRuntimeShaderEffect snapshots the RuntimeShader uniforms at creation
         * time (Skia copies the runtime shader builder). Uniform changes therefore always rebuild
         * the effect, exactly like Glasmio's NavigationGlassFilter / Lens do.
         */
        static boolean rebuild(float enabled) {
            if (shader == null) return false;
            try {
                shader.setFloatUniform("uEnabled", enabled);
                android.graphics.RenderEffect fx =
                        android.graphics.RenderEffect.createRuntimeShaderEffect(shader, "content");
                if (fx == null) return false;
                nativeEffect = fx;
                composeEffect = AndroidRenderEffect_androidKt.asComposeRenderEffect(fx);
                return true;
            } catch (Throwable t) {
                return false;
            }
        }
    }

    private static final String SRC = ""
            + "uniform shader content;\n"
            + "uniform float2 uOrigin;\n"
            + "uniform float2 uSize;\n"
            + "uniform float uRadius;\n"
            + "uniform float uDensity;\n"
            + "uniform float uEnabled;\n"
            + "uniform float2 uSearchOrigin;\n"
            + "uniform float2 uSearchSize;\n"
            + "uniform float uSearchRadius;\n"
            + "uniform float uSearchEnabled;\n"
            + "uniform float2 uTouch;\n"
            + "uniform float uGlow;\n"
            + "uniform float2 uTouchDir;\n"
            + "uniform float uTouchSpeed;\n"
            + CyrNativeClearGlsl.FUNCS
            // Glasmio NativeGlassRefraction.kt nativeGlassAberrate (7-band spectral sampling),
            // alpha output fixed to true premultiplied (result*alpha, alpha) for translucent input.
            + "float3 cgAberrateStraight(half4 color) {\n"
            + "    float3 rgb = float3(color.rgb);\n"
            + "    rgb = float3(abs(rgb.r) < 0.000001 ? 0.0 : rgb.r,\n"
            + "        abs(rgb.g) < 0.000001 ? 0.0 : rgb.g, abs(rgb.b) < 0.000001 ? 0.0 : rgb.b);\n"
            + "    return rgb / max(float(color.a), 0.000001);\n"
            + "}\n"
            + "half4 cgAberrate(float2 coordinate, float2 delta) {\n"
            + "    float3 result = float3(0.0);\n"
            + "    float alpha = 0.0;\n"
            + "    for (int band = 0; band < 7; ++band) {\n"
            + "        float offset = (3.0 - float(band)) * (1.0 / 3.0);\n"
            + "        half4 sampleColor = content.eval(coordinate + delta * offset);\n"
            + "        float3 s = cgAberrateStraight(sampleColor);\n"
            + "        float rw = max(1.0 - float(band) * (1.0 / 3.0), 0.0) * 0.5;\n"
            + "        float gw = max(1.0 - abs(float(band) - 3.0) * (1.0 / 3.0), 0.0) * (1.0 / 3.0);\n"
            + "        float bw = max(1.0 - float(6 - band) * (1.0 / 3.0), 0.0) * 0.5;\n"
            + "        result += float3(s.r * rw, s.g * gw, s.b * bw);\n"
            + "        alpha += float(sampleColor.a);\n"
            + "    }\n"
            + "    alpha /= 7.0;\n"
            + "    return half4(result * alpha, alpha);\n"
            + "}\n"
            // One Clear glass rounded-rect region. Glasmio Clear static dispersion = 0; allowTouch=1 adds press lens optics + spectral dispersion.
            + "half4 cgRegion(float2 coord, float2 origin, float2 size, float radius, float dispersion, float allowTouch) {\n"
            + "    float2 q = coord - origin;\n"
            + "    float d = uDensity;\n"
            + "    float pad = 2.0 * d + 6.0;\n"
            + "    if (q.x < -pad || q.y < -pad || q.x > size.x + pad || q.y > size.y + pad) return content.eval(coord);\n"
            + "    float3 f = cgBoundaryField(q, size, radius);\n"
            + "    float sd = f.x;\n"
            + "    float2 n = f.yz;\n"
            + "    float heightPx = 18.0 * d;\n"
            + "    float amountPx = 32.5 * d;\n"
            + "    float disp = cgDisplacement(sd, 1.0 / max(heightPx, 0.0001), -amountPx);\n"
            + "    float2 samplePos = coord + n * disp;\n"
            + "    float2 chroma = n * disp * dispersion;\n"
            + "    float touchOn = (allowTouch > 0.5 && uGlow > 0.001) ? 1.0 : 0.0;\n"
            + "    float2 tq = coord - uTouch;\n"
            + "    float td = length(tq);\n"
            + "    float2 radial = td > 0.0001 ? tq / td : float2(0.0);\n"
            + "    float lensR = 78.0 * d;\n"
            + "    float tu = td / max(lensR, 0.0001);\n"
            + "    if (touchOn > 0.5) {\n"
            + "        float fall = exp(-tu * tu * 1.55) * uGlow;\n"
            + "        float slope = tu * fall;\n"
            + "        // convex lens bump: rays bend toward the finger; dispersion follows the same geometry\n"
            + "        float bump = -30.0 * d * slope * exp(-tu * tu * 0.55);\n"
            + "        float flow = clamp(uTouchSpeed, 0.0, 1.5) * 7.0 * d * fall;\n"
            + "        float2 push = radial * bump + uTouchDir * flow;\n"
            + "        samplePos += push;\n"
            + "        chroma += push * 0.62;\n"
            + "    }\n"
            + "    float4 filtered;\n"
            + "    if (max(abs(chroma.x), abs(chroma.y)) > 0.001) {\n"
            + "        filtered = float4(cgAberrate(samplePos, chroma));\n"
            + "    } else {\n"
            + "        filtered = float4(content.eval(samplePos));\n"
            + "    }\n"
            + "    half4 origH = content.eval(coord);\n"
            + "    float4 orig4 = float4(origH);\n"
            + "    float3 origStraight = cgStraight(origH);\n"
            + "    float4 completed = cgCompleteClear(filtered, origStraight, sd, n, d);\n"
            + "    float3 outPremul = completed.rgb + orig4.rgb * (1.0 - completed.a);\n"
            + "    float outAlpha = completed.a + orig4.a * (1.0 - completed.a);\n"
            + "    if (touchOn > 0.5) {\n"
            + "        float e = clamp(uGlow, 0.0, 1.5);\n"
            + "        float flowN = clamp(uTouchSpeed / 1.2, 0.0, 1.0);\n"
            + "        float moveDot = dot(radial, uTouchDir);\n"
            + "        // Light spreads on the leading side when the finger moves\n"
            + "        float front = 0.58 + 0.42 * max(moveDot, 0.0) * flowN;\n"
            + "        // Specular hotspot directly under the finger (tight)\n"
            + "        float hot = exp(-tu * tu * 15.0) * 0.95;\n"
            + "        // Tight diffuse bloom only; outer big halo removed\n"
            + "        float bloom = exp(-tu * tu * 2.4) * 0.26;\n"
            + "        // Caustic ring from the convex surface focusing white light; expands with speed\n"
            + "        float ringU = 0.60 + 0.12 * flowN;\n"
            + "        float ringW = 0.050 + 0.030 * flowN;\n"
            + "        float ringV = (tu - ringU) / ringW;\n"
            + "        float ring = exp(-ringV * ringV) * 0.42 * front;\n"
            + "        float glassMask = cgShapeCoverage(sd, n);\n"
            + "        float lightMask = (hot + bloom + ring) * e * glassMask;\n"
            + "        outPremul += float3(1.0, 0.985, 0.96) * lightMask;\n"
            + "    }\n"
            + "    return half4(float4(clamp(outPremul, float3(0.0), float3(1.0)), clamp(outAlpha, 0.0, 1.0)));\n"
            + "}\n"
            + "half4 main(float2 coord) {\n"
            + "    if (uEnabled < 0.5 && uSearchEnabled < 0.5) return content.eval(coord);\n"
            + "    half4 res = content.eval(coord);\n"
            + "    if (uEnabled > 0.5) res = cgRegion(coord, uOrigin, uSize, uRadius, " + DISPERSION_FACTOR + ", 1.0);\n"
            + "    if (uSearchEnabled > 0.5) res = cgRegion(coord, uSearchOrigin, uSearchSize, uSearchRadius, " + DISPERSION_FACTOR + ", 0.0);\n"
            + "    return res;\n"
            + "}\n";
}
