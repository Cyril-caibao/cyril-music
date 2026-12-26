.class final Lcom/cyril/app/GlassShader;
.super Ljava/lang/Object;
.source "GlassShader.java"


# static fields
.field static final IOR:F = 1.52f

.field private static final SRC:Ljava/lang/String; = "uniform shader uSrc;\nuniform float2 uOrigin;\nuniform float2 uSize;\nuniform float  uRadius;\nuniform float  uBezel;\nuniform float3 uTint;\nuniform float  uTintA;\nuniform float2 uLight;\nuniform float  uSpec;\nuniform float  uFrost;\nuniform float  uDisp;\nuniform float  uChroma;\n\nconst float IOR = 1.52;\n\nfloat sdRound(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r, r);\n    return length(max(q, float2(0.0, 0.0))) + min(max(q.x, q.y), 0.0) - r;\n}\n\nhalf3 sample3(float2 p) {\n    return eval(uSrc, p).rgb;\n}\n\nhalf4 main(float2 coord) {\n    float2 p = coord - uOrigin;\n    float2 c = uSize * 0.5;\n    float2 q = p - c;\n\n    float d = sdRound(q, c, uRadius);\n    float x = clamp(-d / max(uBezel, 1.0), 0.0, 1.0);\n\n    float e = 0.8;\n    float gx = sdRound(q + float2(e, 0.0), c, uRadius)\n             - sdRound(q - float2(e, 0.0), c, uRadius);\n    float gy = sdRound(q + float2(0.0, e), c, uRadius)\n             - sdRound(q - float2(0.0, e), c, uRadius);\n    float2 nrm = normalize(float2(gx, gy) + float2(1e-5, 1e-5));\n\n    // squircle \u659c\u9762\u5256\u9762\u4e0e\u5176\u5bfc\u6570\n    float u1 = 1.0 - x;\n    float u4 = u1 * u1 * u1 * u1;\n    float f  = pow(max(1.0 - u4, 0.0), 0.25);\n    float df = clamp(3.0 * u1 * u1 / pow(max(1.0 - u4, 0.0006), 0.75), 0.0, 7.0);\n\n    // Snell\uff1a\u4f4d\u79fb = \u539a\u5ea6 \u00d7 tan(\u5165\u5c04 - \u6298\u5c04)\n    float ths = atan(df);\n    float thr = asin(clamp(sin(ths) / IOR, -0.999, 0.999));\n    float thick = uBezel * (0.72 + 0.55 * f);\n    float disp = thick * tan(ths - thr);\n    disp = min(disp, uBezel * 0.55);\n    disp *= smoothstep(0.0, 1.6, -d) * uDisp;\n\n    float2 dir = -nrm;\n    float2 sp = p + dir * disp + uOrigin;\n\n    half3 col;\n    float fr = uFrost * (1.0 - 0.7 * x);\n    if (fr > 0.25) {\n        col  = sample3(sp) * 0.40;\n        col += sample3(sp + float2(fr, 0.0)) * 0.15;\n        col += sample3(sp - float2(fr, 0.0)) * 0.15;\n        col += sample3(sp + float2(0.0, fr)) * 0.15;\n        col += sample3(sp - float2(0.0, fr)) * 0.15;\n    } else {\n        col = sample3(sp);\n    }\n\n    // \u8272\u6563\uff1a\u7ea2\u84dd\u6cbf\u6cd5\u7ebf\u5404\u504f\u4e00\u70b9\uff0c\u7eff\u4fdd\u6301\u57fa\u51c6\n    float ca = uChroma * disp;\n    if (ca > 0.15) {\n        float3 rgb;\n        rgb.r = sample3(p + dir * (disp + ca) + uOrigin).r;\n        rgb.g = col.g;\n        rgb.b = sample3(p + dir * max(disp - ca, 0.0) + uOrigin).b;\n        col = half3(rgb);\n    }\n\n    // \u900f\u5c04\uff1a\u73bb\u7483\u4f1a\u8ba9\u80cc\u540e\u989c\u8272\u66f4\u6d53\u4e00\u70b9\uff08\u8fd1\u4f3c backdrop \u7684 saturate/brightness\uff09\n    half lum = dot(col, half3(0.299, 0.587, 0.114));\n    col = mix(half3(lum), col, half(1.14));\n    col = col * half(1.03);\n\n    // \u67d3\u8272\uff1a\u4e2d\u95f4\u66f4\u900f\u3001\u8fb9\u7f18\u7a0d\u539a\n    col = mix(col, half3(uTint), half(clamp(uTintA * (0.72 - 0.35 * x), 0.0, 1.0)));\n\n    // \u4e09\u7ef4\u5149\u611f\n    float3 sn = normalize(float3(nrm * (df * 0.5), 1.0));\n    float3 L  = normalize(float3(uLight, 0.65));\n    float spec = pow(max(dot(sn, normalize(L + float3(0.0, 0.0, 1.0))), 0.0), 42.0);\n    float fres = pow(1.0 - clamp(dot(sn, float3(0.0, 0.0, 1.0)), 0.0, 1.0), 3.0);\n    col += half3(spec * uSpec + fres * 0.035);\n\n    // \u4eae\u8fb9\u53ea\u51fa\u73b0\u5728\u8fce\u5149\u4fa7\uff0c\u4e14\u6781\u7a84\uff1b\u4e0d\u662f\u63cf\u8fb9\n    float rim = smoothstep(1.6, 0.0, -d) * clamp(dot(nrm, normalize(uLight)), 0.0, 1.0);\n    col += half3(rim * 0.08);\n\n    // \u80cc\u5149\u4fa7\u7684\u5185\u9634\u5f71\uff0c\u8bfb\u51fa\u73bb\u7483\u7684\u539a\u5ea6\n    float inner = smoothstep(uBezel * 1.1, 0.0, -d) * clamp(-dot(nrm, normalize(uLight)), 0.0, 1.0);\n    col = col * half(1.0 - inner * 0.13);\n\n    // \u8868\u9762\u659c\u5411 sheen\uff1a\u6574\u5757\u73bb\u7483\u7684\u5761\u5ea6\uff0c\u5f88\u6de1\u4f46\u8ba9\u4e2d\u5fc3\u4e0d\u7a7a\n    float sh = clamp((p.x * 0.55 + p.y * 0.83)\n                   / max(uSize.x * 0.9 + uSize.y * 0.6, 1.0), 0.0, 1.0);\n    col += half3(0.010 * (1.0 - sh));\n\n    return half4(col, 1.0);\n}\n"

.field static volatile forceFallback:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cyril/app/GlassShader;->forceFallback:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method static create()Landroid/graphics/RuntimeShader;
    .locals 2

    .line 35
    :try_start_0
    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader uSrc;\nuniform float2 uOrigin;\nuniform float2 uSize;\nuniform float  uRadius;\nuniform float  uBezel;\nuniform float3 uTint;\nuniform float  uTintA;\nuniform float2 uLight;\nuniform float  uSpec;\nuniform float  uFrost;\nuniform float  uDisp;\nuniform float  uChroma;\n\nconst float IOR = 1.52;\n\nfloat sdRound(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r, r);\n    return length(max(q, float2(0.0, 0.0))) + min(max(q.x, q.y), 0.0) - r;\n}\n\nhalf3 sample3(float2 p) {\n    return eval(uSrc, p).rgb;\n}\n\nhalf4 main(float2 coord) {\n    float2 p = coord - uOrigin;\n    float2 c = uSize * 0.5;\n    float2 q = p - c;\n\n    float d = sdRound(q, c, uRadius);\n    float x = clamp(-d / max(uBezel, 1.0), 0.0, 1.0);\n\n    float e = 0.8;\n    float gx = sdRound(q + float2(e, 0.0), c, uRadius)\n             - sdRound(q - float2(e, 0.0), c, uRadius);\n    float gy = sdRound(q + float2(0.0, e), c, uRadius)\n             - sdRound(q - float2(0.0, e), c, uRadius);\n    float2 nrm = normalize(float2(gx, gy) + float2(1e-5, 1e-5));\n\n    // squircle \u659c\u9762\u5256\u9762\u4e0e\u5176\u5bfc\u6570\n    float u1 = 1.0 - x;\n    float u4 = u1 * u1 * u1 * u1;\n    float f  = pow(max(1.0 - u4, 0.0), 0.25);\n    float df = clamp(3.0 * u1 * u1 / pow(max(1.0 - u4, 0.0006), 0.75), 0.0, 7.0);\n\n    // Snell\uff1a\u4f4d\u79fb = \u539a\u5ea6 \u00d7 tan(\u5165\u5c04 - \u6298\u5c04)\n    float ths = atan(df);\n    float thr = asin(clamp(sin(ths) / IOR, -0.999, 0.999));\n    float thick = uBezel * (0.72 + 0.55 * f);\n    float disp = thick * tan(ths - thr);\n    disp = min(disp, uBezel * 0.55);\n    disp *= smoothstep(0.0, 1.6, -d) * uDisp;\n\n    float2 dir = -nrm;\n    float2 sp = p + dir * disp + uOrigin;\n\n    half3 col;\n    float fr = uFrost * (1.0 - 0.7 * x);\n    if (fr > 0.25) {\n        col  = sample3(sp) * 0.40;\n        col += sample3(sp + float2(fr, 0.0)) * 0.15;\n        col += sample3(sp - float2(fr, 0.0)) * 0.15;\n        col += sample3(sp + float2(0.0, fr)) * 0.15;\n        col += sample3(sp - float2(0.0, fr)) * 0.15;\n    } else {\n        col = sample3(sp);\n    }\n\n    // \u8272\u6563\uff1a\u7ea2\u84dd\u6cbf\u6cd5\u7ebf\u5404\u504f\u4e00\u70b9\uff0c\u7eff\u4fdd\u6301\u57fa\u51c6\n    float ca = uChroma * disp;\n    if (ca > 0.15) {\n        float3 rgb;\n        rgb.r = sample3(p + dir * (disp + ca) + uOrigin).r;\n        rgb.g = col.g;\n        rgb.b = sample3(p + dir * max(disp - ca, 0.0) + uOrigin).b;\n        col = half3(rgb);\n    }\n\n    // \u900f\u5c04\uff1a\u73bb\u7483\u4f1a\u8ba9\u80cc\u540e\u989c\u8272\u66f4\u6d53\u4e00\u70b9\uff08\u8fd1\u4f3c backdrop \u7684 saturate/brightness\uff09\n    half lum = dot(col, half3(0.299, 0.587, 0.114));\n    col = mix(half3(lum), col, half(1.14));\n    col = col * half(1.03);\n\n    // \u67d3\u8272\uff1a\u4e2d\u95f4\u66f4\u900f\u3001\u8fb9\u7f18\u7a0d\u539a\n    col = mix(col, half3(uTint), half(clamp(uTintA * (0.72 - 0.35 * x), 0.0, 1.0)));\n\n    // \u4e09\u7ef4\u5149\u611f\n    float3 sn = normalize(float3(nrm * (df * 0.5), 1.0));\n    float3 L  = normalize(float3(uLight, 0.65));\n    float spec = pow(max(dot(sn, normalize(L + float3(0.0, 0.0, 1.0))), 0.0), 42.0);\n    float fres = pow(1.0 - clamp(dot(sn, float3(0.0, 0.0, 1.0)), 0.0, 1.0), 3.0);\n    col += half3(spec * uSpec + fres * 0.035);\n\n    // \u4eae\u8fb9\u53ea\u51fa\u73b0\u5728\u8fce\u5149\u4fa7\uff0c\u4e14\u6781\u7a84\uff1b\u4e0d\u662f\u63cf\u8fb9\n    float rim = smoothstep(1.6, 0.0, -d) * clamp(dot(nrm, normalize(uLight)), 0.0, 1.0);\n    col += half3(rim * 0.08);\n\n    // \u80cc\u5149\u4fa7\u7684\u5185\u9634\u5f71\uff0c\u8bfb\u51fa\u73bb\u7483\u7684\u539a\u5ea6\n    float inner = smoothstep(uBezel * 1.1, 0.0, -d) * clamp(-dot(nrm, normalize(uLight)), 0.0, 1.0);\n    col = col * half(1.0 - inner * 0.13);\n\n    // \u8868\u9762\u659c\u5411 sheen\uff1a\u6574\u5757\u73bb\u7483\u7684\u5761\u5ea6\uff0c\u5f88\u6de1\u4f46\u8ba9\u4e2d\u5fc3\u4e0d\u7a7a\n    float sh = clamp((p.x * 0.55 + p.y * 0.83)\n                   / max(uSize.x * 0.9 + uSize.y * 0.6, 1.0), 0.0, 1.0);\n    col += half3(0.010 * (1.0 - sh));\n\n    return half4(col, 1.0);\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 36
    :catchall_0
    move-exception v0

    .line 37
    const/4 v0, 0x1

    sput-boolean v0, Lcom/cyril/app/GlassShader;->forceFallback:Z

    .line 38
    const/4 v0, 0x0

    return-object v0
.end method

.method static supported()Z
    .locals 2

    .line 30
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    sget-boolean v0, Lcom/cyril/app/GlassShader;->forceFallback:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
