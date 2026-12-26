package com.cyril.app;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.os.Build;

import java.util.HashMap;
import java.util.Map;

/**
 * API 33+ 的真逐像素玻璃。AGSL 直接按 liquid_glass_widgets 的
 * lightweight_glass.frag 的结构实现：SDF 圆角矩形、edgeZone 折射、
 * Fresnel rim、定向 specular、单层柔光，不再使用 drawBitmapMesh，
 * 因此不会出现网格分层。
 *
 * RuntimeShader 按尺寸/圆角/厚度/tint 缓存，多个按钮/歌曲行共用同一个
 * 编译结果；每次绘制只换 BitmapShader 输入，避免列表里几十个玻璃控件
 * 逐个编译导致明显延迟。
 */
final class CyrGlassShaderRenderer {
    private static final String AGSL =
            "uniform shader uBackdrop;\n" +
            "uniform vec2 uSize;\n" +
            "uniform float uRadius;\n" +
            "uniform float uEdgeZone;\n" +
            "uniform float uThickness;\n" +
            "uniform vec4 uTint;\n" +
            "\n" +
            "vec4 main(float2 fragCoord) {\n" +
            "    vec2 p = fragCoord;\n" +
            "    vec2 halfSize = uSize * 0.5;\n" +
            "    vec2 q = abs(p - halfSize) - halfSize + vec2(uRadius, uRadius);\n" +
            "    vec2 maxQ = max(q, vec2(0.0));\n" +
            "    float dist = length(maxQ) + min(max(q.x, q.y), 0.0) - uRadius;\n" +
            "    float edgeDist = abs(dist);\n" +
            "    float mask = 1.0 - smoothstep(-1.0, 1.0, dist);\n" +
            "    if (mask <= 0.0) { return vec4(0.0); }\n" +
            "    vec2 n = vec2(0.0);\n" +
            "    if (maxQ.x > 0.001 || maxQ.y > 0.001) {\n" +
            "        n = normalize(sign(p - halfSize) * maxQ);\n" +
            "    }\n" +
            "    float influence = smoothstep(uEdgeZone, 0.0, edgeDist);\n" +
            "    influence *= influence;\n" +
            "    vec2 samplePos = p + n * influence * uThickness * 0.5;\n" +
            "    vec4 bg = uBackdrop.eval(samplePos);\n" +
            "    vec3 rgb = bg.rgb;\n" +
            "    float luma = dot(rgb, vec3(0.2126, 0.7152, 0.0722));\n" +
            "    rgb = mix(vec3(luma), rgb, 1.5);\n" +
            "    float normalZ = sqrt(max(0.0, 1.0 - dot(n, n)));\n" +
            "    float rimMask = 1.0 - smoothstep(0.0, 1.2, edgeDist - 0.5);\n" +
            "    float fresnel = (1.0 - normalZ) * rimMask * 0.035;\n" +
            "    float glow = exp(-edgeDist / 3.0) * 0.025;\n" +
            "    vec2 lightDir = normalize(vec2(-0.707, -0.707));\n" +
            "    float spec = pow(max(dot(n, lightDir), 0.0), 16.0) * 0.18;\n" +
            "    float light = clamp(fresnel + glow + spec, 0.0, 0.30);\n" +
            "    rgb = mix(rgb, vec3(1.0), light);\n" +
            "    rgb = mix(rgb, uTint.rgb, uTint.a);\n" +
            "    rgb *= 0.94;\n" +
            "    return vec4(rgb * mask, mask);\n" +
            "}\n";

    private static final Map<String, CyrGlassShaderRenderer> CACHE = new HashMap<>();

    private final Object impl;

    static boolean isSupported() {
        return Build.VERSION.SDK_INT >= 33;
    }

    static CyrGlassShaderRenderer get(int width, int height, float radius,
                                      float edgeZone, float thickness, int tintColor) {
        if (!isSupported()) return null;
        String key = width + "x" + height + "/" + Math.round(radius * 10f)
                + "/" + Math.round(edgeZone * 10f) + "/" + Math.round(thickness * 10f)
                + "/" + tintColor;
        CyrGlassShaderRenderer cached = CACHE.get(key);
        if (cached != null) return cached;
        try {
            CyrGlassShaderRenderer fresh = new CyrGlassShaderRenderer(
                    new Impl(width, height, radius, edgeZone, thickness, tintColor));
            if (CACHE.size() > 24) CACHE.clear();
            CACHE.put(key, fresh);
            return fresh;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private CyrGlassShaderRenderer(Object impl) {
        this.impl = impl;
    }

    void draw(Canvas canvas, Bitmap backdrop) {
        ((Impl) impl).draw(canvas, backdrop);
    }

    /** RuntimeShader/AGSL 的全部引用都放在这个嵌套类里，API <33 不加载它。 */
    private static final class Impl {
        private final RuntimeShader shader;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final float radius;
        private final RectF rect;

        Impl(int width, int height, float radius, float edgeZone,
             float thickness, int tintColor) {
            shader = new RuntimeShader(AGSL);
            shader.setFloatUniform("uSize", width, height);
            shader.setFloatUniform("uRadius", radius);
            shader.setFloatUniform("uEdgeZone", edgeZone);
            shader.setFloatUniform("uThickness", thickness);
            shader.setFloatUniform("uTint",
                    Color.red(tintColor) / 255f,
                    Color.green(tintColor) / 255f,
                    Color.blue(tintColor) / 255f,
                    Color.alpha(tintColor) / 255f);
            paint.setShader(shader);
            this.radius = radius;
            this.rect = new RectF(0f, 0f, width, height);
        }

        void draw(Canvas canvas, Bitmap backdrop) {
            BitmapShader input = new BitmapShader(backdrop, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            shader.setInputShader("uBackdrop", input);
            canvas.drawRoundRect(rect, radius, radius, paint);
        }
    }
}
