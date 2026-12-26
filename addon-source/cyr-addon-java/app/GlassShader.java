package com.cyril.app;

import android.graphics.RuntimeShader;
import android.os.Build;

/**
 * 折射式液态玻璃的 AGSL 着色器（Android 13 / API 33 起可用）。
 *
 * 不是"蒙一层半透明白"——真的按物理光路把背景掰弯：
 *
 *   1. 圆角矩形 SDF，梯度即表面外法线；
 *   2. 边缘按 squircle 剖面 f(x) = (1-(1-x)^4)^(1/4) 隆起，斜率 f'(x) 决定入射角；
 *   3. Snell 折射 sinθt = sinθs / n（n=1.52，BK7 冕牌玻璃），横向位移
 *      d = t(x)·tan(θs-θt)，t(x) 是玻璃厚度 —— 位移峰值落在紧贴描边的位置，
 *      向内迅速衰减到 0，所以只有"边"会弯，"心"是清的；
 *   4. RGB 三通道给不同的等效折射率，边缘出彩色色散；
 *   5. 三层光感：Fresnel 边缘反射 + Blinn-Phong 镜面高光 + 背光侧内阴影，
 *      靠亮度差而不是描边做出厚度。
 *
 * 参数全部走 uniform，每帧只更新数值，不重建着色器。
 */
final class GlassShader {

    static volatile boolean forceFallback = false;

    private GlassShader() {
    }

    static boolean supported() {
        return Build.VERSION.SDK_INT >= 33 && !forceFallback;
    }

    static RuntimeShader create() {
        try {
            return new RuntimeShader(SRC);
        } catch (Throwable t) {
            forceFallback = true;
            return null;
        }
    }

    /** 一份"够用就好"的玻璃参数，调用方再覆盖尺寸/位置。 */
    static final float IOR = 1.52f;

    private static final String SRC =
            "uniform shader uSrc;\n" +
            "uniform float2 uOrigin;\n" +
            "uniform float2 uSize;\n" +
            "uniform float  uRadius;\n" +
            "uniform float  uBezel;\n" +
            "uniform float3 uTint;\n" +
            "uniform float  uTintA;\n" +
            "uniform float2 uLight;\n" +
            "uniform float  uSpec;\n" +
            "uniform float  uFrost;\n" +
            "uniform float  uDisp;\n" +
            "uniform float  uChroma;\n" +
            "\n" +
            "const float IOR = 1.52;\n" +
            "\n" +
            "float sdRound(float2 p, float2 b, float r) {\n" +
            "    float2 q = abs(p) - b + float2(r, r);\n" +
            "    return length(max(q, float2(0.0, 0.0))) + min(max(q.x, q.y), 0.0) - r;\n" +
            "}\n" +
            "\n" +
            "half3 sample3(float2 p) {\n" +
            "    return eval(uSrc, p).rgb;\n" +
            "}\n" +
            "\n" +
            "half4 main(float2 coord) {\n" +
            "    float2 p = coord - uOrigin;\n" +
            "    float2 c = uSize * 0.5;\n" +
            "    float2 q = p - c;\n" +
            "\n" +
            "    float d = sdRound(q, c, uRadius);\n" +
            "    float x = clamp(-d / max(uBezel, 1.0), 0.0, 1.0);\n" +
            "\n" +
            "    float e = 0.8;\n" +
            "    float gx = sdRound(q + float2(e, 0.0), c, uRadius)\n" +
            "             - sdRound(q - float2(e, 0.0), c, uRadius);\n" +
            "    float gy = sdRound(q + float2(0.0, e), c, uRadius)\n" +
            "             - sdRound(q - float2(0.0, e), c, uRadius);\n" +
            "    float2 nrm = normalize(float2(gx, gy) + float2(1e-5, 1e-5));\n" +
            "\n" +
            "    // squircle 斜面剖面与其导数\n" +
            "    float u1 = 1.0 - x;\n" +
            "    float u4 = u1 * u1 * u1 * u1;\n" +
            "    float f  = pow(max(1.0 - u4, 0.0), 0.25);\n" +
            "    float df = clamp(3.0 * u1 * u1 / pow(max(1.0 - u4, 0.0006), 0.75), 0.0, 7.0);\n" +
            "\n" +
            "    // Snell：位移 = 厚度 × tan(入射 - 折射)\n" +
            "    float ths = atan(df);\n" +
            "    float thr = asin(clamp(sin(ths) / IOR, -0.999, 0.999));\n" +
            "    float thick = uBezel * (0.72 + 0.55 * f);\n" +
            "    float disp = thick * tan(ths - thr);\n" +
            "    disp = min(disp, uBezel * 0.55);\n" +
            "    disp *= smoothstep(0.0, 1.6, -d) * uDisp;\n" +
            "\n" +
            "    float2 dir = -nrm;\n" +
            "    float2 sp = p + dir * disp + uOrigin;\n" +
            "\n" +
            "    half3 col;\n" +
            "    float fr = uFrost * (1.0 - 0.7 * x);\n" +
            "    if (fr > 0.25) {\n" +
            "        col  = sample3(sp) * 0.40;\n" +
            "        col += sample3(sp + float2(fr, 0.0)) * 0.15;\n" +
            "        col += sample3(sp - float2(fr, 0.0)) * 0.15;\n" +
            "        col += sample3(sp + float2(0.0, fr)) * 0.15;\n" +
            "        col += sample3(sp - float2(0.0, fr)) * 0.15;\n" +
            "    } else {\n" +
            "        col = sample3(sp);\n" +
            "    }\n" +
            "\n" +
            "    // 色散：红蓝沿法线各偏一点，绿保持基准\n" +
            "    float ca = uChroma * disp;\n" +
            "    if (ca > 0.15) {\n" +
            "        float3 rgb;\n" +
            "        rgb.r = sample3(p + dir * (disp + ca) + uOrigin).r;\n" +
            "        rgb.g = col.g;\n" +
            "        rgb.b = sample3(p + dir * max(disp - ca, 0.0) + uOrigin).b;\n" +
            "        col = half3(rgb);\n" +
            "    }\n" +
            "\n" +
            "    // 透射：玻璃会让背后颜色更浓一点（近似 backdrop 的 saturate/brightness）\n" +
            "    half lum = dot(col, half3(0.299, 0.587, 0.114));\n" +
            "    col = mix(half3(lum), col, half(1.14));\n" +
            "    col = col * half(1.03);\n" +
            "\n" +
            "    // 染色：中间更透、边缘稍厚\n" +
            "    col = mix(col, half3(uTint), half(clamp(uTintA * (0.72 - 0.35 * x), 0.0, 1.0)));\n" +
            "\n" +
            "    // 三维光感\n" +
            "    float3 sn = normalize(float3(nrm * (df * 0.5), 1.0));\n" +
            "    float3 L  = normalize(float3(uLight, 0.65));\n" +
            "    float spec = pow(max(dot(sn, normalize(L + float3(0.0, 0.0, 1.0))), 0.0), 42.0);\n" +
            "    float fres = pow(1.0 - clamp(dot(sn, float3(0.0, 0.0, 1.0)), 0.0, 1.0), 3.0);\n" +
            "    col += half3(spec * uSpec + fres * 0.06);\n" +
            "\n" +
            "    // 亮边只出现在迎光侧，且极窄；不是描边\n" +
            "    float rim = smoothstep(1.6, 0.0, -d) * clamp(dot(nrm, normalize(uLight)), 0.0, 1.0);\n" +
            "    col += half3(rim * 0.16);\n" +
            "\n" +
            "    // 背光侧的内阴影，读出玻璃的厚度\n" +
            "    float inner = smoothstep(uBezel * 1.1, 0.0, -d) * clamp(-dot(nrm, normalize(uLight)), 0.0, 1.0);\n" +
            "    col = col * half(1.0 - inner * 0.13);\n" +
            "\n" +
            "    // 表面斜向 sheen：整块玻璃的坡度，很淡但让中心不空\n" +
            "    float sh = clamp((p.x * 0.55 + p.y * 0.83)\n" +
            "                   / max(uSize.x * 0.9 + uSize.y * 0.6, 1.0), 0.0, 1.0);\n" +
            "    col += half3(0.020 * (1.0 - sh));\n" +
            "\n" +
            "    return half4(col, 1.0);\n" +
            "}\n";
}
