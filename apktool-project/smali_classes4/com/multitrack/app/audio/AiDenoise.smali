.class public final Lcom/multitrack/app/audio/AiDenoise;
.super Ljava/lang/Object;
.source "AiDenoise.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/AiDenoise$Config;,
        Lcom/multitrack/app/audio/AiDenoise$Model;,
        Lcom/multitrack/app/audio/AiDenoise$Result;,
        Lcom/multitrack/app/audio/AiDenoise$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0013\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0003012B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J(\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0008H\u0002J\u001e\u0010\u0014\u001a\u00020\u00122\u0006\u0010\u0015\u001a\u00020\u00082\u0006\u0010\u0013\u001a\u00020\u00082\u0006\u0010\u0016\u001a\u00020\u0008J\u000e\u0010\u0017\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u0019J\u000e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0018\u001a\u00020\u0019J\u0016\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u000e2\u0006\u0010\u001f\u001a\u00020\u0008J<\u0010 \u001a\u0004\u0018\u00010\u000e2\u0006\u0010!\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u000e2\u0006\u0010\u0015\u001a\u00020\u00082\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00082\u0008\u0010&\u001a\u0004\u0018\u00010\'H\u0002J<\u0010(\u001a\u00020)2\u0006\u0010!\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u000e2\u0006\u0010\u0015\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u00192\u0008\u0008\u0002\u0010*\u001a\u00020+2\n\u0008\u0002\u0010,\u001a\u0004\u0018\u00010\'J\u000e\u0010-\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u000eJ\u001e\u0010.\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u000e2\u0006\u0010\u001f\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u00063"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AiDenoise;",
        "",
        "()V",
        "NOISE_BIAS",
        "",
        "QUIET_PERCENTILE",
        "TONAL_PROTECT",
        "TONAL_RADIUS",
        "",
        "TONAL_RATIO",
        "WIDE_SKIRT",
        "accumulateNonTonal",
        "",
        "psd",
        "",
        "sum",
        "",
        "cnt",
        "",
        "bins",
        "bandMap",
        "sampleRate",
        "bands",
        "bandsFor",
        "model",
        "Lcom/multitrack/app/audio/AiDenoise$Model;",
        "describe",
        "",
        "highBandNoise",
        "",
        "buf",
        "sr",
        "noiseFloor",
        "left",
        "right",
        "stft",
        "Lcom/multitrack/app/audio/Stft;",
        "frames",
        "profile",
        "Lcom/multitrack/app/audio/NoiseProfile;",
        "process",
        "Lcom/multitrack/app/audio/AiDenoise$Result;",
        "cfg",
        "Lcom/multitrack/app/audio/AiDenoise$Config;",
        "noiseProfile",
        "rmsDb",
        "toneAmplitude",
        "f",
        "Config",
        "Model",
        "Result",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/multitrack/app/audio/AiDenoise;

.field private static final NOISE_BIAS:F = 1.6f

.field private static final QUIET_PERCENTILE:F = 0.15f

.field private static final TONAL_PROTECT:F = 0.62f

.field private static final TONAL_RADIUS:I = 0x4

.field private static final TONAL_RATIO:F = 4.0f

.field private static final WIDE_SKIRT:I = 0x8


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/AiDenoise;

    invoke-direct {v0}, Lcom/multitrack/app/audio/AiDenoise;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/AiDenoise;->INSTANCE:Lcom/multitrack/app/audio/AiDenoise;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final accumulateNonTonal([F[D[II)V
    .locals 11
    .param p1, "psd"    # [F
    .param p2, "sum"    # [D
    .param p3, "cnt"    # [I
    .param p4, "bins"    # I

    .line 376
    const-wide/16 v0, 0x0

    .line 377
    .local v0, "boxSum":D
    const/4 v2, 0x0

    .local v2, "i":I
    add-int/lit8 v3, p4, -0x1

    const/4 v4, 0x4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-gt v2, v3, :cond_0

    :goto_0
    aget v5, p1, v2

    float-to-double v5, v5

    add-double/2addr v0, v5

    if-eq v2, v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 378
    .end local v2    # "i":I
    :cond_0
    add-int/lit8 v2, p4, -0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 379
    .local v2, "boxCnt":I
    const/4 v4, 0x0

    .local v4, "b":I
    :goto_1
    if-ge v4, p4, :cond_5

    .line 380
    int-to-double v5, v2

    div-double v5, v0, v5

    double-to-float v5, v5

    .line 381
    .local v5, "mean":F
    const v6, 0x2b8cbccc    # 1.0E-12f

    cmpl-float v6, v5, v6

    if-lez v6, :cond_1

    aget v6, p1, v4

    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v7, v5

    cmpl-float v6, v6, v7

    if-lez v6, :cond_1

    move v6, v3

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    .line 382
    .local v6, "tonal":Z
    :goto_2
    if-nez v6, :cond_2

    .line 383
    aget-wide v7, p2, v4

    aget v9, p1, v4

    float-to-double v9, v9

    add-double/2addr v7, v9

    aput-wide v7, p2, v4

    .line 384
    aget v7, p3, v4

    add-int/2addr v7, v3

    aput v7, p3, v4

    .line 387
    :cond_2
    add-int/lit8 v7, v4, 0x4

    add-int/2addr v7, v3

    .line 388
    .local v7, "add":I
    if-ge v7, p4, :cond_3

    .line 389
    aget v8, p1, v7

    float-to-double v8, v8

    add-double/2addr v0, v8

    .line 390
    add-int/lit8 v2, v2, 0x1

    .line 392
    :cond_3
    add-int/lit8 v8, v4, -0x4

    .line 393
    .local v8, "drop":I
    if-ltz v8, :cond_4

    .line 394
    aget v9, p1, v8

    float-to-double v9, v9

    sub-double/2addr v0, v9

    .line 395
    add-int/lit8 v2, v2, -0x1

    .line 379
    .end local v5    # "mean":F
    .end local v6    # "tonal":Z
    .end local v7    # "add":I
    .end local v8    # "drop":I
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 398
    .end local v4    # "b":I
    :cond_5
    return-void
.end method

.method private final noiseFloor([F[FILcom/multitrack/app/audio/Stft;ILcom/multitrack/app/audio/NoiseProfile;)[F
    .locals 22
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sampleRate"    # I
    .param p4, "stft"    # Lcom/multitrack/app/audio/Stft;
    .param p5, "frames"    # I
    .param p6, "profile"    # Lcom/multitrack/app/audio/NoiseProfile;

    .line 312
    move-object/from16 v0, p1

    move-object/from16 v1, p4

    move/from16 v2, p5

    invoke-virtual/range {p4 .. p4}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v3

    .line 313
    .local v3, "bins":I
    const v4, 0x3fcccccd    # 1.6f

    const v5, 0x2b8cbccc    # 1.0E-12f

    const/4 v6, 0x0

    if-eqz p6, :cond_3

    invoke-virtual/range {p6 .. p6}, Lcom/multitrack/app/audio/NoiseProfile;->getFftSize()I

    move-result v7

    const/16 v8, 0x800

    if-ne v7, v8, :cond_3

    invoke-virtual/range {p6 .. p6}, Lcom/multitrack/app/audio/NoiseProfile;->getBins()I

    move-result v7

    if-ne v7, v3, :cond_3

    .line 314
    new-array v7, v3, [F

    .line 315
    .local v7, "out":[F
    const/4 v8, 0x0

    .line 316
    .local v8, "any":F
    const/4 v9, 0x0

    .local v9, "b":I
    :goto_0
    if-ge v9, v3, :cond_1

    .line 317
    invoke-virtual/range {p6 .. p6}, Lcom/multitrack/app/audio/NoiseProfile;->getMagnitude()[F

    move-result-object v10

    aget v10, v10, v9

    invoke-virtual/range {p6 .. p6}, Lcom/multitrack/app/audio/NoiseProfile;->getMagnitude()[F

    move-result-object v11

    aget v11, v11, v9

    mul-float/2addr v10, v11

    mul-float/2addr v10, v4

    aput v10, v7, v9

    .line 318
    aget v10, v7, v9

    cmpl-float v10, v10, v8

    if-lez v10, :cond_0

    aget v8, v7, v9

    .line 316
    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 320
    .end local v9    # "b":I
    :cond_1
    cmpg-float v4, v8, v5

    if-gez v4, :cond_2

    goto :goto_1

    :cond_2
    move-object v6, v7

    :goto_1
    return-object v6

    .line 323
    .end local v7    # "out":[F
    .end local v8    # "any":F
    :cond_3
    new-array v7, v3, [F

    .line 324
    .local v7, "mag":[F
    new-array v8, v2, [F

    .line 325
    .local v8, "energy":[F
    const/4 v9, 0x0

    .local v9, "f":I
    :goto_2
    if-ge v9, v2, :cond_5

    .line 326
    invoke-virtual {v1, v0, v9, v7, v6}, Lcom/multitrack/app/audio/Stft;->analyse([FI[F[F)V

    .line 327
    const/4 v10, 0x0

    .line 328
    .local v10, "e":F
    const/4 v11, 0x1

    .local v11, "b":I
    :goto_3
    if-ge v11, v3, :cond_4

    aget v12, v7, v11

    aget v13, v7, v11

    mul-float/2addr v12, v13

    add-float/2addr v10, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 329
    .end local v11    # "b":I
    :cond_4
    aput v10, v8, v9

    .line 325
    .end local v10    # "e":F
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 331
    .end local v9    # "f":I
    :cond_5
    invoke-virtual {v8}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [F

    .line 332
    .local v9, "sorted":[F
    invoke-static {v9}, Lkotlin/collections/ArraysKt;->sort([F)V

    .line 333
    add-int/lit8 v10, v2, -0x1

    int-to-float v10, v10

    const v11, 0x3e19999a    # 0.15f

    mul-float/2addr v10, v11

    float-to-int v10, v10

    add-int/lit8 v11, v2, -0x1

    const/4 v12, 0x0

    invoke-static {v10, v12, v11}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v10

    .line 334
    .local v10, "idx":I
    aget v11, v9, v10

    .line 336
    .local v11, "threshold":F
    new-array v13, v3, [D

    .line 337
    .local v13, "sum":[D
    new-array v14, v3, [I

    .line 338
    .local v14, "cnt":[I
    new-array v15, v3, [F

    .line 339
    .local v15, "psd":[F
    const/16 v16, 0x0

    .line 340
    .local v16, "quietFrames":I
    const/16 v17, 0x0

    move/from16 v12, v17

    .local v12, "f":I
    :goto_4
    if-ge v12, v2, :cond_8

    .line 341
    aget v18, v8, v12

    cmpl-float v18, v18, v11

    if-gtz v18, :cond_7

    .line 342
    invoke-virtual {v1, v0, v12, v7, v6}, Lcom/multitrack/app/audio/Stft;->analyse([FI[F[F)V

    .line 343
    const/16 v18, 0x0

    move/from16 v5, v18

    .local v5, "b":I
    :goto_5
    if-ge v5, v3, :cond_6

    aget v18, v7, v5

    aget v19, v7, v5

    mul-float v18, v18, v19

    aput v18, v15, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 346
    .end local v5    # "b":I
    :cond_6
    move-object/from16 v5, p0

    invoke-direct {v5, v15, v13, v14, v3}, Lcom/multitrack/app/audio/AiDenoise;->accumulateNonTonal([F[D[II)V

    .line 347
    add-int/lit8 v16, v16, 0x1

    goto :goto_6

    .line 341
    :cond_7
    move-object/from16 v5, p0

    .line 340
    :goto_6
    add-int/lit8 v12, v12, 0x1

    const v5, 0x2b8cbccc    # 1.0E-12f

    goto :goto_4

    :cond_8
    move-object/from16 v5, p0

    .line 349
    .end local v12    # "f":I
    if-nez v16, :cond_9

    return-object v6

    .line 350
    :cond_9
    new-array v12, v3, [F

    .line 351
    .local v12, "out":[F
    const/16 v18, 0x0

    .line 352
    .local v18, "any":F
    const/16 v19, 0x0

    move/from16 v6, v19

    .local v6, "b":I
    :goto_7
    if-ge v6, v3, :cond_c

    .line 353
    aget v20, v14, v6

    if-lez v20, :cond_a

    aget-wide v20, v13, v6

    aget v4, v14, v6

    int-to-double v4, v4

    div-double v4, v20, v4

    double-to-float v4, v4

    goto :goto_8

    :cond_a
    const/4 v4, 0x0

    .line 354
    .local v4, "v":F
    :goto_8
    const v5, 0x3fcccccd    # 1.6f

    mul-float v20, v4, v5

    aput v20, v12, v6

    .line 355
    aget v5, v12, v6

    cmpl-float v5, v5, v18

    if-lez v5, :cond_b

    aget v5, v12, v6

    move/from16 v18, v5

    .line 352
    .end local v4    # "v":F
    :cond_b
    add-int/lit8 v6, v6, 0x1

    const v4, 0x3fcccccd    # 1.6f

    move-object/from16 v5, p0

    goto :goto_7

    .line 358
    .end local v6    # "b":I
    :cond_c
    const v4, 0x2b8cbccc    # 1.0E-12f

    cmpg-float v5, v18, v4

    if-gez v5, :cond_e

    .line 359
    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v4, v7, v5}, Lcom/multitrack/app/audio/Stft;->analyse([FI[F[F)V

    .line 360
    const/4 v4, 0x0

    .local v4, "b":I
    :goto_9
    if-ge v4, v3, :cond_f

    .line 361
    aget v6, v7, v4

    aget v17, v7, v4

    mul-float v6, v6, v17

    const/high16 v17, 0x3e800000    # 0.25f

    mul-float v6, v6, v17

    const v17, 0x3fcccccd    # 1.6f

    mul-float v6, v6, v17

    aput v6, v12, v4

    .line 362
    aget v6, v12, v4

    cmpl-float v6, v6, v18

    if-lez v6, :cond_d

    aget v18, v12, v4

    .line 360
    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 358
    .end local v4    # "b":I
    :cond_e
    const/4 v5, 0x0

    .line 366
    :cond_f
    const v4, 0x2b8cbccc    # 1.0E-12f

    cmpg-float v4, v18, v4

    if-gez v4, :cond_10

    move-object v6, v5

    goto :goto_a

    :cond_10
    move-object v6, v12

    :goto_a
    return-object v6
.end method

.method public static synthetic process$default(Lcom/multitrack/app/audio/AiDenoise;[F[FILcom/multitrack/app/audio/AiDenoise$Model;Lcom/multitrack/app/audio/AiDenoise$Config;Lcom/multitrack/app/audio/NoiseProfile;ILjava/lang/Object;)Lcom/multitrack/app/audio/AiDenoise$Result;
    .locals 14

    .line 100
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_0

    .line 105
    new-instance v0, Lcom/multitrack/app/audio/AiDenoise$Config;

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/audio/AiDenoise$Config;-><init>(FFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v12, v0

    goto :goto_0

    .line 100
    :cond_0
    move-object/from16 v12, p5

    :goto_0
    and-int/lit8 v0, p7, 0x20

    if-eqz v0, :cond_1

    .line 106
    const/4 v0, 0x0

    move-object v13, v0

    goto :goto_1

    .line 100
    :cond_1
    move-object/from16 v13, p6

    :goto_1
    move-object v7, p0

    move-object v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p4

    invoke-virtual/range {v7 .. v13}, Lcom/multitrack/app/audio/AiDenoise;->process([F[FILcom/multitrack/app/audio/AiDenoise$Model;Lcom/multitrack/app/audio/AiDenoise$Config;Lcom/multitrack/app/audio/NoiseProfile;)Lcom/multitrack/app/audio/AiDenoise$Result;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final bandMap(III)[I
    .locals 11
    .param p1, "sampleRate"    # I
    .param p2, "bins"    # I
    .param p3, "bands"    # I

    .line 407
    int-to-float v0, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 408
    .local v0, "nyq":F
    const/high16 v1, 0x41a00000    # 20.0f

    .line 409
    .local v1, "lo":F
    new-array v2, p2, [I

    .line 410
    .local v2, "map":[I
    int-to-float v3, p1

    const/16 v4, 0x800

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 411
    .local v3, "binHz":F
    div-float v4, v0, v1

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->log10(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 412
    .local v4, "span":F
    const/4 v5, 0x0

    .local v5, "b":I
    :goto_0
    if-ge v5, p2, :cond_1

    .line 413
    int-to-float v6, v5

    mul-float/2addr v6, v3

    .line 414
    .local v6, "f":F
    cmpg-float v7, v6, v1

    const/4 v8, 0x0

    if-gtz v7, :cond_0

    .line 415
    aput v8, v2, v5

    .line 416
    goto :goto_1

    .line 418
    :cond_0
    div-float v7, v6, v1

    float-to-double v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->log10(D)D

    move-result-wide v9

    double-to-float v7, v9

    div-float/2addr v7, v4

    .line 419
    .local v7, "t":F
    int-to-float v9, p3

    mul-float/2addr v9, v7

    float-to-int v9, v9

    add-int/lit8 v10, p3, -0x1

    invoke-static {v9, v8, v10}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v8

    aput v8, v2, v5

    .line 412
    .end local v6    # "f":F
    .end local v7    # "t":F
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 421
    .end local v5    # "b":I
    :cond_1
    return-object v2
.end method

.method public final bandsFor(Lcom/multitrack/app/audio/AiDenoise$Model;)I
    .locals 1
    .param p1, "model"    # Lcom/multitrack/app/audio/AiDenoise$Model;

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 434
    sget-object v0, Lcom/multitrack/app/audio/AiDenoise$Model;->VOCAL:Lcom/multitrack/app/audio/AiDenoise$Model;

    if-ne p1, v0, :cond_0

    const/16 v0, 0x30

    goto :goto_0

    :cond_0
    const/16 v0, 0x18

    :goto_0
    return v0
.end method

.method public final describe(Lcom/multitrack/app/audio/AiDenoise$Model;)Ljava/lang/String;
    .locals 2
    .param p1, "model"    # Lcom/multitrack/app/audio/AiDenoise$Model;

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 425
    sget-object v0, Lcom/multitrack/app/audio/AiDenoise$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/multitrack/app/audio/AiDenoise$Model;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 430
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :pswitch_0
    const-string v0, "60Hz \u4e0a\u4e0b\uff08\u5e95\u9f13\u3001\u8d1d\u65af\u57fa\u9891\uff09\u51e0\u4e4e\u4e0d\u52a8\uff0c\u77ac\u6001\u8d77\u97f3\u81ea\u52a8\u677e\u624b\uff0c\u5176\u4f59\u6309\u5206\u5e26\u63a9\u7801\u538b\u566a\u58f0\u3002"

    goto :goto_0

    .line 427
    :pswitch_1
    const-string v0, "\u8dd1\u7684\u662f\u5b98\u65b9\u9884\u8bad\u7ec3\u6743\u91cd\uff1a48kHz / FFT960 / 32 \u5e26 ERB \u63a9\u7801 + 5 \u9636\u6df1\u6ee4\u6ce2\u3002\u5f3a\u5ea6\u3001\u6b8b\u4f59\u5e95\u3001\u7ec6\u8282\u4e09\u6839\u6ed1\u6761\u5bf9\u5b83\u4e0d\u751f\u6548\uff08\u63a9\u7801\u7531\u6a21\u578b\u8f93\u51fa\uff09\u3002"

    .line 431
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final highBandNoise([FI)D
    .locals 9
    .param p1, "buf"    # [F
    .param p2, "sr"    # I

    const-string v0, "buf"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 461
    const-wide/16 v0, 0x0

    .line 462
    .local v0, "acc":D
    const/4 v2, 0x5

    new-array v3, v2, [Ljava/lang/Float;

    const v4, 0x45bb8000    # 6000.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/high16 v4, 0x45fa0000    # 8000.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const v4, 0x461c4000    # 10000.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v3, v5

    const v4, 0x463b8000    # 12000.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v3, v5

    const v4, 0x465ac000    # 14000.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v3, v5

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 463
    .local v4, "f":F
    invoke-virtual {p0, p1, p2, v4}, Lcom/multitrack/app/audio/AiDenoise;->toneAmplitude([FIF)D

    move-result-wide v5

    .line 464
    .local v5, "a":D
    mul-double v7, v5, v5

    add-double/2addr v0, v7

    .end local v4    # "f":F
    .end local v5    # "a":D
    goto :goto_0

    .line 466
    :cond_0
    int-to-double v2, v2

    div-double v2, v0, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    return-wide v2
.end method

.method public final process([F[FILcom/multitrack/app/audio/AiDenoise$Model;Lcom/multitrack/app/audio/AiDenoise$Config;Lcom/multitrack/app/audio/NoiseProfile;)Lcom/multitrack/app/audio/AiDenoise$Result;
    .locals 64
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sampleRate"    # I
    .param p4, "model"    # Lcom/multitrack/app/audio/AiDenoise$Model;
    .param p5, "cfg"    # Lcom/multitrack/app/audio/AiDenoise$Config;
    .param p6, "noiseProfile"    # Lcom/multitrack/app/audio/NoiseProfile;

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p4

    const-string v0, "left"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "model"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cfg"

    move-object/from16 v12, p5

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    array-length v0, v8

    array-length v1, v9

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 109
    .local v13, "n":I
    const/4 v14, 0x0

    const/4 v15, 0x0

    if-gtz v13, :cond_0

    new-instance v0, Lcom/multitrack/app/audio/AiDenoise$Result;

    invoke-direct {v0, v11, v15, v14}, Lcom/multitrack/app/audio/AiDenoise$Result;-><init>(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V

    return-object v0

    .line 110
    :cond_0
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/AiDenoise$Config;->getStrength()F

    move-result v0

    const/high16 v6, 0x42c80000    # 100.0f

    invoke-static {v0, v15, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v16

    .line 111
    .local v16, "strength":F
    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, v16, v0

    if-gtz v0, :cond_1

    new-instance v0, Lcom/multitrack/app/audio/AiDenoise$Result;

    invoke-direct {v0, v11, v15, v14}, Lcom/multitrack/app/audio/AiDenoise$Result;-><init>(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V

    return-object v0

    .line 113
    :cond_1
    new-instance v0, Lcom/multitrack/app/audio/Stft;

    const/16 v1, 0x200

    const/16 v5, 0x800

    invoke-direct {v0, v5, v1}, Lcom/multitrack/app/audio/Stft;-><init>(II)V

    move-object v4, v0

    .line 114
    .local v4, "stft":Lcom/multitrack/app/audio/Stft;
    invoke-virtual {v4}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v3

    .line 115
    .local v3, "bins":I
    invoke-virtual {v4, v13}, Lcom/multitrack/app/audio/Stft;->frameCount(I)I

    move-result v2

    .line 116
    .local v2, "frames":I
    const/4 v0, 0x4

    if-gt v2, v0, :cond_2

    new-instance v0, Lcom/multitrack/app/audio/AiDenoise$Result;

    invoke-direct {v0, v11, v15, v14}, Lcom/multitrack/app/audio/AiDenoise$Result;-><init>(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V

    return-object v0

    .line 118
    :cond_2
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v17, v2

    .end local v2    # "frames":I
    .local v17, "frames":I
    move-object/from16 v2, p2

    move/from16 v18, v3

    .end local v3    # "bins":I
    .local v18, "bins":I
    move/from16 v3, p3

    move-object/from16 v19, v4

    .end local v4    # "stft":Lcom/multitrack/app/audio/Stft;
    .local v19, "stft":Lcom/multitrack/app/audio/Stft;
    move/from16 v5, v17

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/audio/AiDenoise;->noiseFloor([F[FILcom/multitrack/app/audio/Stft;ILcom/multitrack/app/audio/NoiseProfile;)[F

    move-result-object v6

    .line 119
    .local v6, "noisePsd":[F
    if-nez v6, :cond_3

    new-instance v0, Lcom/multitrack/app/audio/AiDenoise$Result;

    invoke-direct {v0, v11, v15, v14}, Lcom/multitrack/app/audio/AiDenoise$Result;-><init>(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V

    return-object v0

    .line 121
    :cond_3
    invoke-virtual {v7, v11}, Lcom/multitrack/app/audio/AiDenoise;->bandsFor(Lcom/multitrack/app/audio/AiDenoise$Model;)I

    move-result v5

    .line 122
    .local v5, "bands":I
    move/from16 v4, v18

    .end local v18    # "bins":I
    .local v4, "bins":I
    invoke-virtual {v7, v10, v4, v5}, Lcom/multitrack/app/audio/AiDenoise;->bandMap(III)[I

    move-result-object v18

    .line 123
    .local v18, "binBand":[I
    new-array v3, v5, [F

    .line 124
    .local v3, "bandWeight":[F
    new-array v2, v5, [F

    .line 130
    .local v2, "bandGain":[F
    sget-object v0, Lcom/multitrack/app/audio/AiDenoise$Model;->VOCAL:Lcom/multitrack/app/audio/AiDenoise$Model;

    if-ne v11, v0, :cond_4

    const/high16 v0, 0x428c0000    # 70.0f

    goto :goto_0

    :cond_4
    const/high16 v0, 0x425c0000    # 55.0f

    :goto_0
    int-to-float v1, v10

    div-float/2addr v0, v1

    const/16 v1, 0x800

    int-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-double v14, v0

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-float v0, v14

    .line 131
    float-to-int v0, v0

    const/4 v14, 0x0

    invoke-static {v0, v14, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 130
    move v15, v0

    .line 132
    .local v15, "protectLowBin":I
    const/high16 v0, 0x43340000    # 180.0f

    int-to-float v14, v10

    div-float/2addr v0, v14

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v14, 0x0

    invoke-static {v0, v14, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 133
    .local v0, "speechLo":I
    const v20, 0x45834000    # 4200.0f

    int-to-float v14, v10

    div-float v20, v20, v14

    mul-float v14, v20, v1

    float-to-int v14, v14

    move/from16 v25, v0

    const/4 v0, 0x0

    .end local v0    # "speechLo":I
    .local v25, "speechLo":I
    invoke-static {v14, v0, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    .line 134
    .local v14, "speechHi":I
    const v20, 0x45bb8000    # 6000.0f

    int-to-float v0, v10

    div-float v20, v20, v0

    mul-float v0, v20, v1

    float-to-int v0, v0

    const/4 v1, 0x0

    invoke-static {v0, v1, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 138
    .local v0, "hissBin":I
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/AiDenoise$Config;->getFloorDb()F

    move-result v1

    move/from16 v24, v0

    .end local v0    # "hissBin":I
    .local v24, "hissBin":I
    const/high16 v0, -0x3dc00000    # -48.0f

    move-object/from16 v26, v2

    const/4 v2, 0x0

    .end local v2    # "bandGain":[F
    .local v26, "bandGain":[F
    invoke-static {v1, v0, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    const v27, 0x3df5c28f    # 0.12f

    mul-float v1, v16, v27

    sub-float/2addr v0, v1

    const/high16 v1, -0x3d900000    # -60.0f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 139
    .local v0, "effFloorDb":F
    float-to-double v1, v0

    const-wide/high16 v29, 0x4034000000000000L    # 20.0

    div-double v1, v1, v29

    const-wide/high16 v9, 0x4024000000000000L    # 10.0

    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v9, v1

    .line 140
    .local v9, "floorGain":F
    const/high16 v1, 0x42c80000    # 100.0f

    div-float v2, v16, v1

    const/high16 v10, 0x40200000    # 2.5f

    mul-float/2addr v2, v10

    const/high16 v10, 0x3f800000    # 1.0f

    add-float v21, v2, v10

    .line 141
    .local v21, "overSub":F
    const/high16 v2, 0x425c0000    # 55.0f

    div-float v2, v16, v2

    add-float v22, v2, v10

    .line 142
    .local v22, "maskPower":F
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/AiDenoise$Config;->getDetail()F

    move-result v2

    const/4 v10, 0x0

    invoke-static {v2, v10, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    div-float/2addr v2, v1

    const v1, 0x3f266666    # 0.65f

    mul-float v10, v2, v1

    .line 144
    .local v10, "detailMix":F
    new-array v2, v4, [F

    .line 145
    .local v2, "reL":[F
    new-array v1, v4, [F

    .line 146
    .local v1, "imL":[F
    new-array v7, v4, [F

    .line 147
    .local v7, "reR":[F
    new-array v12, v4, [F

    .line 148
    .local v12, "imR":[F
    new-array v8, v4, [F

    .line 149
    .local v8, "magL":[F
    move/from16 v30, v9

    .end local v9    # "floorGain":F
    .local v30, "floorGain":F
    new-array v9, v4, [F

    .line 150
    .local v9, "magR":[F
    move/from16 v31, v14

    .end local v14    # "speechHi":I
    .local v31, "speechHi":I
    new-array v14, v4, [F

    .line 152
    .local v14, "psd":[F
    move/from16 v32, v15

    .end local v15    # "protectLowBin":I
    .local v32, "protectLowBin":I
    new-array v15, v4, [F

    .line 154
    .local v15, "skirt":[F
    new-array v11, v4, [F

    .line 156
    .local v11, "smoothed":[F
    move/from16 v33, v0

    .end local v0    # "effFloorDb":F
    .local v33, "effFloorDb":F
    add-int/lit8 v0, v4, 0x1

    new-array v0, v0, [F

    .line 157
    .local v0, "prefix":[F
    move/from16 v34, v10

    .end local v10    # "detailMix":F
    .local v34, "detailMix":F
    new-array v10, v4, [F

    .line 158
    .local v10, "gain":[F
    move-object/from16 v35, v0

    .end local v0    # "prefix":[F
    .local v35, "prefix":[F
    new-array v0, v4, [F

    move-object/from16 v36, v1

    const/4 v1, 0x0

    .end local v1    # "imL":[F
    .local v36, "imL":[F
    :goto_1
    if-ge v1, v4, :cond_5

    const/high16 v29, 0x3f800000    # 1.0f

    aput v29, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    move-object/from16 v37, v0

    .line 159
    .local v37, "prevGain":[F
    new-array v1, v4, [F

    .line 161
    .local v1, "prevPsd":[F
    new-array v0, v13, [F

    .line 162
    .local v0, "outL":[F
    move-object/from16 v38, v10

    .end local v10    # "gain":[F
    .local v38, "gain":[F
    new-array v10, v13, [F

    .line 163
    .local v10, "outR":[F
    const-wide/16 v39, 0x0

    .line 164
    .local v39, "gainSum":D
    const-wide/16 v41, 0x0

    .line 165
    .local v41, "gainCount":J
    const/16 v43, 0x0

    .line 167
    .local v43, "energyAvg":F
    const/16 v44, 0x0

    move-wide/from16 v45, v41

    move/from16 v41, v13

    move/from16 v13, v44

    .local v13, "f":I
    .local v41, "n":I
    .local v45, "gainCount":J
    :goto_2
    move-object/from16 v42, v10

    move/from16 v10, v17

    .end local v17    # "frames":I
    .local v10, "frames":I
    .local v42, "outR":[F
    if-ge v13, v10, :cond_1d

    .line 168
    move-object/from16 v48, v0

    move/from16 v17, v10

    move/from16 v47, v24

    move/from16 v10, v25

    move/from16 v24, v33

    move-object/from16 v25, v35

    .end local v0    # "outL":[F
    .end local v33    # "effFloorDb":F
    .end local v35    # "prefix":[F
    .local v10, "speechLo":I
    .restart local v17    # "frames":I
    .local v24, "effFloorDb":F
    .local v25, "prefix":[F
    .local v47, "hissBin":I
    .local v48, "outL":[F
    move-object/from16 v0, v19

    move-object/from16 v33, v1

    const/high16 v28, -0x3d900000    # -60.0f

    .end local v1    # "prevPsd":[F
    .local v33, "prevPsd":[F
    move-object/from16 v1, p1

    move/from16 v35, v10

    move-object/from16 v10, v26

    move-object/from16 v26, v2

    .end local v2    # "reL":[F
    .local v10, "bandGain":[F
    .local v26, "reL":[F
    .local v35, "speechLo":I
    move v2, v13

    move-object/from16 v44, v10

    move-object v10, v3

    .end local v3    # "bandWeight":[F
    .local v10, "bandWeight":[F
    .local v44, "bandGain":[F
    move-object/from16 v3, v26

    move-object/from16 v49, v10

    move v10, v4

    .end local v4    # "bins":I
    .local v10, "bins":I
    .local v49, "bandWeight":[F
    move-object/from16 v4, v36

    move/from16 v50, v5

    .end local v5    # "bands":I
    .local v50, "bands":I
    move-object v5, v8

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Stft;->analyseSpectrum([FI[F[F[F)V

    .line 169
    move-object/from16 v1, p2

    move-object v3, v7

    move-object v4, v12

    move-object v5, v9

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Stft;->analyseSpectrum([FI[F[F[F)V

    .line 171
    const/4 v0, 0x0

    .line 172
    .local v0, "frameEnergy":F
    const/4 v1, 0x0

    .local v1, "b":I
    :goto_3
    const/high16 v2, 0x3f000000    # 0.5f

    if-ge v1, v10, :cond_6

    .line 173
    aget v3, v8, v1

    aget v4, v8, v1

    mul-float/2addr v3, v4

    aget v4, v9, v1

    aget v5, v9, v1

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float/2addr v3, v2

    .line 174
    .local v3, "p":F
    aput v3, v14, v1

    .line 175
    add-float/2addr v0, v3

    .line 172
    .end local v3    # "p":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 178
    .end local v1    # "b":I
    :cond_6
    const/4 v1, 0x0

    cmpg-float v3, v43, v1

    if-gtz v3, :cond_7

    move v1, v0

    goto :goto_4

    :cond_7
    const v1, 0x3f6b851f    # 0.92f

    mul-float v1, v1, v43

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v3, v0

    add-float/2addr v1, v3

    :goto_4
    move/from16 v43, v1

    .line 179
    const/4 v1, 0x0

    cmpl-float v3, v43, v1

    if-lez v3, :cond_8

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v3, v3, v43

    cmpl-float v3, v0, v3

    if-lez v3, :cond_8

    const/4 v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    .line 182
    .local v3, "transient":Z
    :goto_5
    const/4 v4, 0x0

    .line 183
    .local v4, "prefAcc":F
    const/4 v5, 0x0

    .local v5, "b":I
    :goto_6
    if-ge v5, v10, :cond_9

    .line 184
    aput v4, v25, v5

    .line 185
    aget v51, v14, v5

    add-float v4, v4, v51

    .line 183
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 187
    .end local v5    # "b":I
    :cond_9
    aput v4, v25, v10

    .line 191
    const/4 v5, 0x0

    .restart local v5    # "b":I
    :goto_7
    if-ge v5, v10, :cond_d

    .line 192
    add-int/lit8 v2, v5, -0x1

    const/4 v1, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 193
    .local v2, "lo1":I
    add-int/lit8 v1, v5, 0x1

    move/from16 v53, v0

    .end local v0    # "frameEnergy":F
    .local v53, "frameEnergy":F
    add-int/lit8 v0, v10, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 194
    .local v0, "hi1":I
    add-int/lit8 v1, v0, 0x1

    aget v1, v25, v1

    aget v54, v25, v2

    sub-float v1, v1, v54

    .line 195
    .local v1, "s3":F
    const/16 v54, 0x0

    .line 196
    .local v54, "ws":F
    const/16 v55, 0x0

    .line 197
    .local v55, "wc":I
    move/from16 v56, v0

    .end local v0    # "hi1":I
    .local v56, "hi1":I
    add-int/lit8 v0, v5, -0x8

    move/from16 v57, v2

    const/4 v2, 0x0

    .end local v2    # "lo1":I
    .local v57, "lo1":I
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 198
    .local v0, "lo2":I
    add-int/lit8 v2, v5, -0x2

    .line 199
    .local v2, "hi2":I
    if-lt v2, v0, :cond_a

    .line 200
    add-int/lit8 v58, v2, 0x1

    aget v58, v25, v58

    aget v59, v25, v0

    sub-float v58, v58, v59

    add-float v54, v54, v58

    .line 201
    sub-int v58, v2, v0

    const/16 v52, 0x1

    add-int/lit8 v58, v58, 0x1

    add-int v55, v55, v58

    .line 203
    :cond_a
    move/from16 v58, v0

    .end local v0    # "lo2":I
    .local v58, "lo2":I
    add-int/lit8 v0, v5, 0x2

    .line 204
    .local v0, "lo3":I
    move/from16 v59, v2

    .end local v2    # "hi2":I
    .local v59, "hi2":I
    add-int/lit8 v2, v5, 0x8

    move/from16 v60, v4

    .end local v4    # "prefAcc":F
    .local v60, "prefAcc":F
    add-int/lit8 v4, v10, -0x1

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 205
    .local v2, "hi3":I
    if-lt v2, v0, :cond_b

    .line 206
    add-int/lit8 v4, v2, 0x1

    aget v4, v25, v4

    aget v61, v25, v0

    sub-float v4, v4, v61

    add-float v54, v54, v4

    .line 207
    sub-int v4, v2, v0

    const/16 v52, 0x1

    add-int/lit8 v4, v4, 0x1

    add-int v55, v55, v4

    move/from16 v4, v55

    goto :goto_8

    .line 205
    :cond_b
    const/16 v52, 0x1

    move/from16 v4, v55

    .line 209
    .end local v55    # "wc":I
    .local v4, "wc":I
    :goto_8
    aput v1, v11, v5

    .line 210
    if-lez v4, :cond_c

    move/from16 v55, v0

    .end local v0    # "lo3":I
    .local v55, "lo3":I
    int-to-float v0, v4

    div-float v0, v54, v0

    goto :goto_9

    .end local v55    # "lo3":I
    .restart local v0    # "lo3":I
    :cond_c
    move/from16 v55, v0

    .end local v0    # "lo3":I
    .restart local v55    # "lo3":I
    move v0, v1

    :goto_9
    aput v0, v15, v5

    .line 191
    .end local v1    # "s3":F
    .end local v2    # "hi3":I
    .end local v4    # "wc":I
    .end local v54    # "ws":F
    .end local v55    # "lo3":I
    .end local v56    # "hi1":I
    .end local v57    # "lo1":I
    .end local v58    # "lo2":I
    .end local v59    # "hi2":I
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, v53

    move/from16 v4, v60

    const/high16 v2, 0x3f000000    # 0.5f

    goto/16 :goto_7

    .end local v53    # "frameEnergy":F
    .end local v60    # "prefAcc":F
    .local v0, "frameEnergy":F
    .local v4, "prefAcc":F
    :cond_d
    move/from16 v53, v0

    move/from16 v60, v4

    const/16 v52, 0x1

    .line 214
    .end local v0    # "frameEnergy":F
    .end local v4    # "prefAcc":F
    .end local v5    # "b":I
    .restart local v53    # "frameEnergy":F
    .restart local v60    # "prefAcc":F
    const/4 v0, 0x0

    .local v0, "b":I
    :goto_a
    const v1, 0x2b8cbccc    # 1.0E-12f

    if-ge v0, v10, :cond_e

    .line 215
    aget v2, v6, v0

    invoke-static {v2, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v1

    .line 216
    .local v1, "noiseP":F
    aget v2, v14, v0

    div-float/2addr v2, v1

    .line 217
    .local v2, "post":F
    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v5, v2, v4

    const/4 v4, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 218
    .local v5, "priorInst":F
    aget v4, v37, v0

    aget v54, v37, v0

    mul-float v4, v4, v54

    aget v54, v33, v0

    mul-float v4, v4, v54

    div-float/2addr v4, v1

    .line 219
    .local v4, "priorOld":F
    const v54, 0x3f7ae148    # 0.98f

    mul-float v54, v54, v4

    const v55, 0x3ca3d70a    # 0.02f

    mul-float v55, v55, v5

    add-float v54, v54, v55

    .line 220
    .local v54, "prior":F
    move/from16 v55, v1

    const/high16 v1, 0x3f800000    # 1.0f

    .end local v1    # "noiseP":F
    .local v55, "noiseP":F
    add-float v29, v54, v1

    div-float v29, v54, v29

    .line 224
    .local v29, "g":F
    sub-float v56, v2, v1

    move/from16 v57, v2

    const/high16 v51, 0x3f000000    # 0.5f

    .end local v2    # "post":F
    .local v57, "post":F
    mul-float v2, v56, v51

    move/from16 v56, v4

    const/4 v4, 0x0

    .end local v4    # "priorOld":F
    .local v56, "priorOld":F
    invoke-static {v2, v4, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    sub-float v2, v1, v2

    .line 225
    .local v2, "soft":F
    sub-float v23, v21, v1

    mul-float v23, v23, v27

    mul-float v23, v23, v2

    move/from16 v58, v5

    .end local v5    # "priorInst":F
    .local v58, "priorInst":F
    sub-float v5, v29, v23

    invoke-static {v5, v4, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    .line 226
    .end local v29    # "g":F
    .local v5, "g":F
    move-object v4, v8

    move-object/from16 v59, v9

    .end local v8    # "magL":[F
    .end local v9    # "magR":[F
    .local v4, "magL":[F
    .local v59, "magR":[F
    float-to-double v8, v5

    sub-float v29, v22, v1

    mul-float v29, v29, v2

    move/from16 v61, v2

    .end local v2    # "soft":F
    .local v61, "soft":F
    add-float v2, v29, v1

    float-to-double v1, v2

    invoke-static {v8, v9, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v38, v0

    .line 227
    aget v1, v14, v0

    aput v1, v33, v0

    .line 214
    .end local v5    # "g":F
    .end local v54    # "prior":F
    .end local v55    # "noiseP":F
    .end local v56    # "priorOld":F
    .end local v57    # "post":F
    .end local v58    # "priorInst":F
    .end local v61    # "soft":F
    add-int/lit8 v0, v0, 0x1

    move-object v8, v4

    move-object/from16 v9, v59

    goto :goto_a

    .end local v4    # "magL":[F
    .end local v59    # "magR":[F
    .restart local v8    # "magL":[F
    .restart local v9    # "magR":[F
    :cond_e
    move-object v4, v8

    move-object/from16 v59, v9

    .line 231
    .end local v0    # "b":I
    .end local v8    # "magL":[F
    .end local v9    # "magR":[F
    .restart local v4    # "magL":[F
    .restart local v59    # "magR":[F
    move-object/from16 v0, v49

    const/4 v2, 0x0

    .end local v49    # "bandWeight":[F
    .local v0, "bandWeight":[F
    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 232
    move-object/from16 v5, v44

    .end local v44    # "bandGain":[F
    .local v5, "bandGain":[F
    invoke-static {v5, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 233
    const/4 v8, 0x0

    .local v8, "b":I
    :goto_b
    if-ge v8, v10, :cond_f

    .line 234
    aget v9, v18, v8

    .line 235
    .local v9, "band":I
    aget v23, v14, v8

    add-float v23, v23, v1

    .line 236
    .local v23, "w":F
    aget v44, v0, v9

    add-float v44, v44, v23

    aput v44, v0, v9

    .line 237
    aget v44, v5, v9

    aget v49, v38, v8

    mul-float v49, v49, v23

    add-float v44, v44, v49

    aput v44, v5, v9

    .line 233
    .end local v9    # "band":I
    .end local v23    # "w":F
    add-int/lit8 v8, v8, 0x1

    goto :goto_b

    .line 239
    .end local v8    # "b":I
    :cond_f
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_c
    move/from16 v9, v50

    .end local v50    # "bands":I
    .local v9, "bands":I
    if-ge v8, v9, :cond_11

    .line 240
    aget v23, v0, v8

    cmpl-float v23, v23, v1

    if-lez v23, :cond_10

    aget v23, v5, v8

    aget v44, v0, v8

    div-float v23, v23, v44

    goto :goto_d

    :cond_10
    const/high16 v23, 0x3f800000    # 1.0f

    :goto_d
    aput v23, v5, v8

    .line 239
    add-int/lit8 v8, v8, 0x1

    move/from16 v50, v9

    goto :goto_c

    .line 244
    .end local v8    # "i":I
    :cond_11
    const/4 v8, 0x0

    .local v8, "b":I
    :goto_e
    if-ge v8, v10, :cond_1c

    .line 245
    aget v23, v18, v8

    aget v23, v5, v23

    const/high16 v29, 0x3f800000    # 1.0f

    sub-float v44, v29, v34

    mul-float v23, v23, v44

    aget v44, v38, v8

    mul-float v44, v44, v34

    add-float v2, v23, v44

    .line 250
    .local v2, "g":F
    aget v23, v15, v8

    cmpl-float v23, v23, v1

    if-lez v23, :cond_12

    aget v23, v11, v8

    aget v44, v15, v8

    const/high16 v50, 0x40800000    # 4.0f

    mul-float v44, v44, v50

    const/high16 v50, 0x40400000    # 3.0f

    mul-float v44, v44, v50

    cmpl-float v23, v23, v44

    if-lez v23, :cond_12

    move/from16 v23, v52

    goto :goto_f

    :cond_12
    const/16 v23, 0x0

    .line 251
    .local v23, "tonal":Z
    :goto_f
    if-eqz v23, :cond_13

    const v1, 0x3f1eb852    # 0.62f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 253
    :cond_13
    sget-object v1, Lcom/multitrack/app/audio/AiDenoise$Model;->VOCAL:Lcom/multitrack/app/audio/AiDenoise$Model;

    move-object/from16 v50, v11

    move-object/from16 v11, p4

    .end local v11    # "smoothed":[F
    .local v50, "smoothed":[F
    if-ne v11, v1, :cond_19

    .line 254
    nop

    .line 256
    move/from16 v1, v32

    .end local v32    # "protectLowBin":I
    .local v1, "protectLowBin":I
    if-ge v8, v1, :cond_14

    move-object/from16 v32, v0

    .end local v0    # "bandWeight":[F
    .local v32, "bandWeight":[F
    const/high16 v0, 0x3e800000    # 0.25f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v51, v31

    move-object/from16 v31, v4

    move/from16 v4, v30

    goto/16 :goto_11

    .line 258
    .end local v32    # "bandWeight":[F
    .restart local v0    # "bandWeight":[F
    :cond_14
    move-object/from16 v32, v0

    .end local v0    # "bandWeight":[F
    .restart local v32    # "bandWeight":[F
    move/from16 v0, v35

    .end local v35    # "speechLo":I
    .local v0, "speechLo":I
    if-gt v0, v8, :cond_15

    move/from16 v35, v0

    move/from16 v0, v31

    .end local v31    # "speechHi":I
    .local v0, "speechHi":I
    .restart local v35    # "speechLo":I
    if-gt v8, v0, :cond_16

    move/from16 v31, v52

    goto :goto_10

    .end local v35    # "speechLo":I
    .local v0, "speechLo":I
    .restart local v31    # "speechHi":I
    :cond_15
    move/from16 v35, v0

    move/from16 v0, v31

    .end local v31    # "speechHi":I
    .local v0, "speechHi":I
    .restart local v35    # "speechLo":I
    :cond_16
    const/16 v31, 0x0

    :goto_10
    if-eqz v31, :cond_17

    const v31, 0x3fe66666    # 1.8f

    move/from16 v51, v0

    .end local v0    # "speechHi":I
    .local v51, "speechHi":I
    mul-float v0, v30, v31

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move-object/from16 v31, v4

    move/from16 v4, v30

    goto :goto_11

    .line 260
    .end local v51    # "speechHi":I
    .restart local v0    # "speechHi":I
    :cond_17
    move/from16 v51, v0

    .end local v0    # "speechHi":I
    .restart local v51    # "speechHi":I
    move/from16 v0, v47

    .end local v47    # "hissBin":I
    .local v0, "hissBin":I
    if-le v8, v0, :cond_18

    const v31, 0x3f59999a    # 0.85f

    move/from16 v47, v0

    .end local v0    # "hissBin":I
    .restart local v47    # "hissBin":I
    mul-float v0, v2, v31

    move-object/from16 v31, v4

    move/from16 v4, v30

    .end local v30    # "floorGain":F
    .local v4, "floorGain":F
    .local v31, "magL":[F
    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    goto :goto_11

    .end local v31    # "magL":[F
    .end local v47    # "hissBin":I
    .restart local v0    # "hissBin":I
    .local v4, "magL":[F
    .restart local v30    # "floorGain":F
    :cond_18
    move/from16 v47, v0

    move-object/from16 v31, v4

    move/from16 v4, v30

    .end local v0    # "hissBin":I
    .end local v30    # "floorGain":F
    .local v4, "floorGain":F
    .restart local v31    # "magL":[F
    .restart local v47    # "hissBin":I
    goto :goto_11

    .line 264
    .end local v1    # "protectLowBin":I
    .end local v51    # "speechHi":I
    .local v0, "bandWeight":[F
    .local v4, "magL":[F
    .restart local v30    # "floorGain":F
    .local v31, "speechHi":I
    .local v32, "protectLowBin":I
    :cond_19
    move/from16 v51, v31

    move/from16 v1, v32

    move-object/from16 v32, v0

    move-object/from16 v31, v4

    move/from16 v4, v30

    .line 265
    .end local v0    # "bandWeight":[F
    .end local v30    # "floorGain":F
    .restart local v1    # "protectLowBin":I
    .local v4, "floorGain":F
    .local v31, "magL":[F
    .local v32, "bandWeight":[F
    .restart local v51    # "speechHi":I
    if-ge v8, v1, :cond_1a

    const v0, 0x3f666666    # 0.9f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_11

    .line 266
    :cond_1a
    if-eqz v3, :cond_1b

    const/high16 v0, 0x3f400000    # 0.75f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 269
    :cond_1b
    :goto_11
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v2, v4, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    .line 270
    aput v2, v38, v8

    .line 271
    aput v2, v37, v8

    .line 272
    move/from16 v29, v1

    .end local v1    # "protectLowBin":I
    .local v29, "protectLowBin":I
    float-to-double v0, v2

    add-double v39, v39, v0

    .line 273
    const-wide/16 v0, 0x1

    add-long v45, v45, v0

    .line 275
    move-object/from16 v0, v26

    .end local v26    # "reL":[F
    .local v0, "reL":[F
    aget v1, v0, v8

    mul-float/2addr v1, v2

    aput v1, v0, v8

    .line 276
    move-object/from16 v1, v36

    .end local v36    # "imL":[F
    .local v1, "imL":[F
    aget v26, v1, v8

    mul-float v26, v26, v2

    aput v26, v1, v8

    .line 277
    aget v26, v7, v8

    mul-float v26, v26, v2

    aput v26, v7, v8

    .line 278
    aget v26, v12, v8

    mul-float v26, v26, v2

    aput v26, v12, v8

    .line 244
    .end local v2    # "g":F
    .end local v23    # "tonal":Z
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v26, v0

    move/from16 v30, v4

    move-object/from16 v4, v31

    move-object/from16 v0, v32

    move-object/from16 v11, v50

    move/from16 v31, v51

    const v1, 0x2b8cbccc    # 1.0E-12f

    const/4 v2, 0x0

    move/from16 v32, v29

    goto/16 :goto_e

    .end local v1    # "imL":[F
    .end local v29    # "protectLowBin":I
    .end local v50    # "smoothed":[F
    .end local v51    # "speechHi":I
    .local v0, "bandWeight":[F
    .local v4, "magL":[F
    .restart local v11    # "smoothed":[F
    .restart local v26    # "reL":[F
    .restart local v30    # "floorGain":F
    .local v31, "speechHi":I
    .local v32, "protectLowBin":I
    .restart local v36    # "imL":[F
    :cond_1c
    move-object/from16 v50, v11

    move/from16 v51, v31

    move/from16 v29, v32

    move-object/from16 v1, v36

    move-object/from16 v11, p4

    move-object/from16 v32, v0

    move-object/from16 v31, v4

    move-object/from16 v0, v26

    move/from16 v4, v30

    .line 281
    .end local v8    # "b":I
    .end local v11    # "smoothed":[F
    .end local v26    # "reL":[F
    .end local v30    # "floorGain":F
    .end local v36    # "imL":[F
    .local v0, "reL":[F
    .restart local v1    # "imL":[F
    .local v4, "floorGain":F
    .restart local v29    # "protectLowBin":I
    .local v31, "magL":[F
    .local v32, "bandWeight":[F
    .restart local v50    # "smoothed":[F
    .restart local v51    # "speechHi":I
    move-object/from16 v2, v19

    move-object/from16 v8, v48

    .end local v19    # "stft":Lcom/multitrack/app/audio/Stft;
    .end local v48    # "outL":[F
    .local v2, "stft":Lcom/multitrack/app/audio/Stft;
    .local v8, "outL":[F
    invoke-virtual {v2, v13, v0, v1, v8}, Lcom/multitrack/app/audio/Stft;->synthesiseSpectrum(I[F[F[F)V

    .line 282
    move-object/from16 v0, v42

    .end local v42    # "outR":[F
    .local v0, "outR":[F
    .restart local v26    # "reL":[F
    invoke-virtual {v2, v13, v7, v12, v0}, Lcom/multitrack/app/audio/Stft;->synthesiseSpectrum(I[F[F[F)V

    .line 167
    .end local v3    # "transient":Z
    .end local v53    # "frameEnergy":F
    .end local v60    # "prefAcc":F
    add-int/lit8 v13, v13, 0x1

    move v4, v10

    move-object/from16 v2, v26

    move-object/from16 v3, v32

    move-object/from16 v1, v33

    move-object/from16 v11, v50

    move-object v10, v0

    move-object/from16 v26, v5

    move-object v0, v8

    move v5, v9

    move/from16 v33, v24

    move/from16 v32, v29

    move-object/from16 v8, v31

    move/from16 v24, v47

    move/from16 v31, v51

    move-object/from16 v9, v59

    move/from16 v62, v35

    move-object/from16 v35, v25

    move/from16 v25, v62

    goto/16 :goto_2

    .end local v17    # "frames":I
    .end local v29    # "protectLowBin":I
    .end local v47    # "hissBin":I
    .end local v50    # "smoothed":[F
    .end local v51    # "speechHi":I
    .end local v59    # "magR":[F
    .local v0, "outL":[F
    .local v1, "prevPsd":[F
    .local v2, "reL":[F
    .local v3, "bandWeight":[F
    .local v4, "bins":I
    .local v5, "bands":I
    .local v8, "magL":[F
    .local v9, "magR":[F
    .local v10, "frames":I
    .restart local v11    # "smoothed":[F
    .restart local v19    # "stft":Lcom/multitrack/app/audio/Stft;
    .local v24, "hissBin":I
    .local v25, "speechLo":I
    .local v26, "bandGain":[F
    .restart local v30    # "floorGain":F
    .local v31, "speechHi":I
    .local v32, "protectLowBin":I
    .local v33, "effFloorDb":F
    .local v35, "prefix":[F
    .restart local v36    # "imL":[F
    .restart local v42    # "outR":[F
    :cond_1d
    move-object/from16 v59, v9

    move/from16 v17, v10

    move-object/from16 v50, v11

    move/from16 v47, v24

    move/from16 v51, v31

    move/from16 v29, v32

    move/from16 v24, v33

    const/high16 v28, -0x3d900000    # -60.0f

    move-object/from16 v11, p4

    move-object/from16 v33, v1

    move-object/from16 v32, v3

    move v10, v4

    move v9, v5

    move-object/from16 v31, v8

    move-object/from16 v5, v26

    move/from16 v4, v30

    move-object/from16 v1, v36

    move-object v8, v0

    move-object/from16 v26, v2

    move-object/from16 v2, v19

    move-object/from16 v0, v42

    move-object/from16 v62, v35

    move/from16 v35, v25

    move-object/from16 v25, v62

    .line 286
    .end local v3    # "bandWeight":[F
    .end local v11    # "smoothed":[F
    .end local v13    # "f":I
    .end local v19    # "stft":Lcom/multitrack/app/audio/Stft;
    .end local v30    # "floorGain":F
    .end local v36    # "imL":[F
    .end local v42    # "outR":[F
    .local v0, "outR":[F
    .local v1, "imL":[F
    .local v2, "stft":Lcom/multitrack/app/audio/Stft;
    .local v4, "floorGain":F
    .local v5, "bandGain":[F
    .local v8, "outL":[F
    .local v9, "bands":I
    .local v10, "bins":I
    .restart local v17    # "frames":I
    .local v24, "effFloorDb":F
    .local v25, "prefix":[F
    .local v26, "reL":[F
    .restart local v29    # "protectLowBin":I
    .local v31, "magL":[F
    .local v32, "bandWeight":[F
    .local v33, "prevPsd":[F
    .local v35, "speechLo":I
    .restart local v47    # "hissBin":I
    .restart local v50    # "smoothed":[F
    .restart local v51    # "speechHi":I
    .restart local v59    # "magR":[F
    move-object/from16 v3, p1

    move-object/from16 v19, v31

    move/from16 v13, v41

    .end local v31    # "magL":[F
    .end local v41    # "n":I
    .local v13, "n":I
    .local v19, "magL":[F
    invoke-virtual {v2, v8, v3, v13}, Lcom/multitrack/app/audio/Stft;->normaliseOverlapAdd([F[FI)F

    .line 287
    move-object/from16 v1, p2

    .end local v1    # "imL":[F
    .restart local v36    # "imL":[F
    invoke-virtual {v2, v0, v1, v13}, Lcom/multitrack/app/audio/Stft;->normaliseOverlapAdd([F[FI)F

    .line 289
    const-wide/16 v41, 0x0

    move-object/from16 v20, v0

    move-wide/from16 v0, v45

    .end local v45    # "gainCount":J
    .local v0, "gainCount":J
    .local v20, "outR":[F
    cmp-long v23, v0, v41

    if-lez v23, :cond_1e

    move-object/from16 v23, v2

    .end local v2    # "stft":Lcom/multitrack/app/audio/Stft;
    .local v23, "stft":Lcom/multitrack/app/audio/Stft;
    long-to-double v2, v0

    div-double v2, v39, v2

    double-to-float v2, v2

    move/from16 v30, v2

    goto :goto_12

    .end local v23    # "stft":Lcom/multitrack/app/audio/Stft;
    .restart local v2    # "stft":Lcom/multitrack/app/audio/Stft;
    :cond_1e
    move-object/from16 v23, v2

    .end local v2    # "stft":Lcom/multitrack/app/audio/Stft;
    .restart local v23    # "stft":Lcom/multitrack/app/audio/Stft;
    const/high16 v30, 0x3f800000    # 1.0f

    :goto_12
    move/from16 v2, v30

    .line 290
    .local v2, "avgGain":F
    const v3, 0x358637bd    # 1.0E-6f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_1f

    move-wide/from16 v62, v0

    move/from16 v1, v28

    move-wide/from16 v27, v62

    goto :goto_13

    :cond_1f
    move-wide/from16 v27, v0

    .end local v0    # "gainCount":J
    .local v27, "gainCount":J
    float-to-double v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr v1, v0

    :goto_13
    move v0, v1

    .line 291
    .local v0, "dropDb":F
    new-instance v1, Lcom/multitrack/app/audio/AiDenoise$Result;

    move/from16 v3, v17

    .end local v17    # "frames":I
    .local v3, "frames":I
    invoke-direct {v1, v11, v0, v3}, Lcom/multitrack/app/audio/AiDenoise$Result;-><init>(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V

    return-object v1
.end method

.method public final rmsDb([F)D
    .locals 11
    .param p1, "buf"    # [F

    const-string v0, "buf"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 452
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const-wide/high16 v2, -0x3fa2000000000000L    # -120.0

    if-eqz v0, :cond_1

    return-wide v2

    .line 453
    :cond_1
    const-wide/16 v4, 0x0

    .line 454
    .local v4, "sum":D
    array-length v0, p1

    :goto_1
    if-ge v1, v0, :cond_2

    aget v6, p1, v1

    .local v6, "v":F
    float-to-double v7, v6

    float-to-double v9, v6

    mul-double/2addr v7, v9

    add-double/2addr v4, v7

    .end local v6    # "v":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 455
    :cond_2
    array-length v0, p1

    int-to-double v0, v0

    div-double v0, v4, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 456
    .local v0, "rms":D
    const-wide v6, 0x3d719799812dea11L    # 1.0E-12

    cmpg-double v6, v0, v6

    if-gtz v6, :cond_3

    goto :goto_2

    :cond_3
    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v6

    mul-double/2addr v2, v6

    :goto_2
    return-wide v2
.end method

.method public final toneAmplitude([FIF)D
    .locals 12
    .param p1, "buf"    # [F
    .param p2, "sr"    # I
    .param p3, "f"    # F

    const-string v0, "buf"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 438
    array-length v0, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 439
    .local v0, "n":I
    if-gtz v0, :cond_0

    const-wide/16 v1, 0x0

    return-wide v1

    .line 440
    :cond_0
    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v3, p3

    mul-double/2addr v3, v1

    int-to-double v1, p2

    div-double/2addr v3, v1

    .line 441
    .local v3, "w":D
    const-wide/16 v1, 0x0

    .line 442
    .local v1, "re":D
    const-wide/16 v5, 0x0

    .line 443
    .local v5, "im":D
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v0, :cond_1

    .line 444
    aget v8, p1, v7

    float-to-double v8, v8

    int-to-double v10, v7

    mul-double/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v1, v8

    .line 445
    aget v8, p1, v7

    float-to-double v8, v8

    int-to-double v10, v7

    mul-double/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v5, v8

    .line 443
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 447
    .end local v7    # "i":I
    :cond_1
    mul-double v7, v1, v1

    mul-double v9, v5, v5

    add-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    mul-double/2addr v7, v9

    int-to-double v9, v0

    div-double/2addr v7, v9

    return-wide v7
.end method
