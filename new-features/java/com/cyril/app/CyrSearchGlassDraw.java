package com.cyril.app;

import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RecordingCanvas;
import android.graphics.RuntimeShader;
import android.os.Build;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.AndroidCanvas_androidKt;
import androidx.compose.ui.graphics.Canvas;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.graphics.drawscope.DrawContext;
import androidx.compose.ui.node.DrawModifierNode;
import androidx.compose.ui.node.ModifierNodeElement;

import java.lang.reflect.Method;

/**
 * 4.1.1: search-field glass = Glasmio Search-page search bar material, copied from source.
 *
 * Glasmio Search screen: GlasmioFloatingSearch -> GlasmioSearchToolbar ->
 *   GlassSurface(shape = Capsule(), style = GlassSurfaceStyle.Navigation)
 * style default: material = null (Regular), emphasis = Regular, sampleBackdrop = true,
 * navigationSurfaceAlphaMultiplier = 1.25f, darkFraction = 1, diffusion = DefaultGlassDiffusion (.5f).
 * NavigationMaterialRenderer (material=null): saturation 1.30, black .125, white 1.125,
 * luminanceRollOff = regularGlassDiffusionRollOff(.4, .5) = .4, faceFill alpha 0, no fills/tint/overlay.
 * NavigationGlassGeometry (extent 44dp): blur 5dp, innerHeight 11dp / innerAmount 22dp,
 * outerHeight 16dp / outerAmount 16dp, captureScale .5, mainBlur alphas 0.
 * Regular fill weights (dark): darken .9, lighten 0, normal .5; fillRadius = 8dp; outerOpacity .6.
 * Over the black Library/Queue backdrop the blurred/refracted/fill layers stay black, so the
 * completion output is the exact Regular dark face + top CASDF highlight + inner ring + key fill
 * (`nativeCompletionAppearance` for Regular, `nativeGlassBackgroundCompletion` with bias -.3).
 *
 * Search field content (text/icon) is composited above the glass unprocessed, exactly like
 * Glasmio's GlassSurface { content } layering; the Material OutlinedTextField border is skipped
 * by clamping the content sample 1.5dp inside the capsule.
 */
public final class CyrSearchGlassDraw {
    private static volatile Method sizeMethod;
    private static volatile RuntimeShader cachedShader;

    private CyrSearchGlassDraw() { }

    /** 4.1.2: 原版（非 Glasmio）搜索框圆角 10dp；Glasmio Search 胶囊 28dp。 */
    public static int searchCornerDpInt() {
        return CyrGlasmioUi.useGlasmio(CyrActivityRef.context()) ? 28 : 10;
    }

    public static Modifier withSearchGlass(Modifier modifier) {
        if (modifier == null) return null;
        return modifier.then(new SearchGlassElement());
    }

    private static long drawSize(DrawContext dc) throws Exception {
        Method m = sizeMethod;
        if (m == null) {
            m = Class.forName("androidx.compose.ui.graphics.drawscope.DrawContext")
                    .getMethod("getSize-NH-jbRc");
            sizeMethod = m;
        }
        return ((Long) m.invoke(dc)).longValue();
    }

    private static RuntimeShader newShader() {
        return new RuntimeShader(SRC);
    }

    static final String SRC = ""
            + "uniform shader content;\n"
            + "uniform float2 uSize;\n"
            + "uniform float uRadius;\n"
            + "uniform float uDensity;\n"
            + "uniform float uInset;\n"
            + CyrNativeClearGlsl.FUNCS
            // NativeGlassEdges.kt nativeGaussianTail
            + "float cgSearchGaussianTail(float value) {\n"
            + "    float x = clamp(value, -2.0, 2.0);\n"
            + "    float q = x * x;\n"
            + "    return (((0.00295448 * q - 0.03445430) * q + 0.168213) * q - 0.560546) * x + 0.5;\n"
            + "}\n"
            // NativeGlassEdges.kt nativeGlassRingCoverage (clear = 0)
            + "float cgSearchRingCoverage(float shiftedDistance, float coverage, float density) {\n"
            + "    float a = shiftedDistance / (5.0 * density) * 0.7071067811865476;\n"
            + "    float b = (shiftedDistance + 4.0 * density) / (5.0 * density) * 0.7071067811865476;\n"
            + "    return clamp(cgSearchGaussianTail(a) - cgSearchGaussianTail(b), 0.0, 1.0)\n"
            + "        * 0.06 * coverage;\n"
            + "}\n"
            // NavigationMaterialRenderer.kt endpoint_navigationMaterialFaceRaw (Regular dark, rollOff .4)
            + "float4 cgSearchFaceRawRegularDark(float4 sampled) {\n"
            + "    float3 color = sampled.rgb;\n"
            + "    float luminance = dot(color, float3(0.2126, 0.7152, 0.0722));\n"
            + "    float gain = clamp(1.0 - luminance * 0.4, 0.0, 1.0);\n"
            + "    color = mix(float3(luminance * gain), color * gain, 1.0 + 0.3 * (1.0 - gain));\n"
            + "    luminance = dot(color, float3(0.2126, 0.7152, 0.0722));\n"
            + "    color = (luminance * (1.125 - 0.125) + 0.125) + (color - luminance) * 1.30;\n"
            + "    return float4(color, sampled.a);\n"
            + "}\n"
            // NativeGlassCompletion.kt nativeCompletionAppearance (Regular dark, no tint/fills,
            // ring = nativeGlassRingCoverage, topHighlight = nativeCompletionHighlightMask(angle 0))
            + "float4 cgSearchComplete(float4 filtered, float3 original, float sd, float2 grad,\n"
            + "    float density, float ring) {\n"
            + "    float coverage = cgShapeCoverage(sd, grad);\n"
            + "    float key = coverage < 1.0 ? cgStrokeKeyFill(sd, grad, density, 0.2588190451) : 0.0;\n"
            + "    if (coverage <= 0.0 && key <= 0.000001) return float4(0.0, 0.0, 0.0, 0.0);\n"
            + "    float4 covered = float4(0.0);\n"
            + "    float3 originalFace = float3(0.0);\n"
            + "    for (int fc = 0; fc < 2; ++fc) {\n"
            + "        float4 faceResult = cgSearchFaceRawRegularDark(fc == 0 ? filtered : float4(original, 1.0));\n"
            + "        if (fc == 0) {\n"
            + "            covered = faceResult * coverage;\n"
            + "            covered.rgb *= 1.0 - ring;\n"
            + "            covered.a = covered.a * (1.0 - ring) + ring;\n"
            + "            if (!(key > 0.000001 && covered.a < 1.0)) break;\n"
            + "        } else {\n"
            + "            originalFace = faceResult.rgb;\n"
            + "        }\n"
            + "    }\n"
            + "    float4 completed = cgBackgroundCompletion(covered, original, originalFace, key, 1.0, -0.3);\n"
            + "    float highlightMask = cgCompletionHighlightMask(sd, grad, density);\n"
            + "    if (highlightMask > 0.0) {\n"
            + "        float4 actual = float4(completed.rgb + (1.0 - completed.a) * original, 1.0);\n"
            + "        float4 light = float4(cgVibrantRegular(actual.rgb) * highlightMask, highlightMask);\n"
            + "        completed = light + completed * (1.0 - light.a);\n"
            + "    }\n"
            + "    return completed;\n"
            + "}\n"
            + "half4 main(float2 p) {\n"
            + "    float pad = 2.0 * uDensity + 6.0;\n"
            + "    if (p.x < -pad || p.y < -pad || p.x > uSize.x + pad || p.y > uSize.y + pad)\n"
            + "        return half4(0.0);\n"
            + "    float d = uDensity;\n"
            + "    float3 f = cgBoundaryField(p, uSize, uRadius);\n"
            + "    float sd = f.x;\n"
            + "    float2 n = f.yz;\n"
            + "    float coverage = cgShapeCoverage(sd, n);\n"
            + "    float ring = 0.0;\n"
            + "    if (coverage > 0.0 && sd >= -36.0 * d) {\n"
            + "        float shifted = cgBoundaryField(p - float2(0.0, 8.0 * d), uSize, uRadius).x;\n"
            + "        ring = cgSearchRingCoverage(shifted, coverage, d);\n"
            + "    }\n"
            + "    // Backdrop behind the field on Library/Queue is opaque black (page background).\n"
            + "    float4 glass = cgSearchComplete(float4(0.0, 0.0, 0.0, 1.0), float3(0.0), sd, n, d, ring);\n"
            + "    // 4.1.2: field text/icon sampled 3dp inside the capsule (skips Material 2dp focused\n"
            + "    // border + AA), and masked by shape coverage so pixels outside the capsule never\n"
            + "    // composite sampled border color (which smeared into a square focus frame).\n"
            + "    float2 q = p;\n"
            + "    if (sd > -uInset) q = p - n * (sd + uInset);\n"
            + "    half4 txt = content.eval(q);\n"
            + "    txt *= coverage;\n"
            + "    float ta = float(txt.a);\n"
            + "    float3 outRgb = float3(txt.rgb) + glass.rgb * (1.0 - ta);\n"
            + "    float outA = ta + glass.a * (1.0 - ta);\n"
            + "    return half4(float4(clamp(outRgb, float3(0.0), float3(1.0)), clamp(outA, 0.0, 1.0)));\n"
            + "}\n";

    static final class SearchGlassElement extends ModifierNodeElement {
        @Override public Modifier.Node create() {
            return new SearchGlassNode();
        }

        @Override public void update(Modifier.Node node) { }

        @Override public boolean equals(Object other) {
            return other == this || other instanceof SearchGlassElement;
        }

        @Override public int hashCode() {
            return 0x43797253;
        }
    }

    static final class SearchGlassNode extends Modifier.Node implements DrawModifierNode {
        private RuntimeShader shader;
        private RenderEffect effect;
        private RenderNode node;
        private int w = -1, h = -1;
        private float density = -1f;

        @Override public void draw(ContentDrawScope scope) {
            if (!CyrGlasmioUi.useGlasmio(CyrActivityRef.context())) {
                scope.drawContent();
                return;
            }
            DrawContext dc = scope.getDrawContext();
            Canvas composeCanvas = dc.getCanvas();
            android.graphics.Canvas orig = AndroidCanvas_androidKt.getNativeCanvas(composeCanvas);
            int width = 0, height = 0;
            try {
                long size = drawSize(dc);
                width = Math.round(Float.intBitsToFloat((int) (size >> 32)));
                height = Math.round(Float.intBitsToFloat((int) (size & 0xffffffffL)));
            } catch (Throwable ignored) { }
            if (orig == null || Build.VERSION.SDK_INT < 33 || !orig.isHardwareAccelerated()
                    || width <= 4 || height <= 4) {
                scope.drawContent();
                return;
            }
            float d = CyrComposeClearGlass.densityPx();
            try {
                if (shader == null || node == null || w != width || h != height || density != d) {
                    RuntimeShader s = newShader();
                    s.setFloatUniform("uSize", (float) width, (float) height);
                    s.setFloatUniform("uRadius", Math.min(width, height) * 0.5f);
                    s.setFloatUniform("uDensity", d);
                    s.setFloatUniform("uInset", 3.0f * d);
                    RenderEffect fx = RenderEffect.createRuntimeShaderEffect(s, "content");
                    if (fx == null) {
                        scope.drawContent();
                        return;
                    }
                    RenderNode fresh = new RenderNode("CyrSearchNavGlass");
                    fresh.setPosition(0, 0, width, height);
                    if (!fresh.setRenderEffect(fx)) {
                        scope.drawContent();
                        return;
                    }
                    shader = s;
                    effect = fx;
                    node = fresh;
                    w = width;
                    h = height;
                    density = d;
                }
                RecordingCanvas rec = node.beginRecording(width, height);
                Canvas recCanvas = AndroidCanvas_androidKt.Canvas(rec);
                boolean recorded = false;
                try {
                    dc.setCanvas(recCanvas);
                    scope.drawContent();
                    recorded = true;
                } finally {
                    try { node.endRecording(); } catch (Throwable ignored) { }
                    dc.setCanvas(composeCanvas);
                }
                if (!recorded) {
                    scope.drawContent();
                    return;
                }
                orig.drawRenderNode(node);
            } catch (Throwable t) {
                try { scope.drawContent(); } catch (Throwable ignored) { }
            }
        }

        @Override public void onDetach() {
            shader = null;
            effect = null;
            node = null;
            w = -1;
            h = -1;
            density = -1f;
            super.onDetach();
        }
    }
}
