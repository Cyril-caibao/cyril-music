.class public final Lcom/multitrack/app/audio/SpectralDenoise;
.super Ljava/lang/Object;
.source "SpectralDenoise.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J*\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u000c\u001a\u00020\rJ.\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\u0011\u001a\u00020\u0012J2\u0010\u0013\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u0014\u001a\u00020\rJ \u0010\u0015\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\t2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/multitrack/app/audio/SpectralDenoise;",
        "",
        "()V",
        "FFT_SIZE",
        "",
        "HOP",
        "adaptiveProfile",
        "Lcom/multitrack/app/audio/NoiseProfile;",
        "left",
        "",
        "right",
        "sampleRate",
        "name",
        "",
        "apply",
        "",
        "profile",
        "cfg",
        "Lcom/multitrack/app/audio/DenoiseConfig;",
        "profileFrom",
        "source",
        "smoothNoise",
        "src",
        "widthHz",
        "",
        "sr",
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

.field public static final FFT_SIZE:I = 0x800

.field public static final HOP:I = 0x200

.field public static final INSTANCE:Lcom/multitrack/app/audio/SpectralDenoise;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/SpectralDenoise;

    invoke-direct {v0}, Lcom/multitrack/app/audio/SpectralDenoise;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/SpectralDenoise;->INSTANCE:Lcom/multitrack/app/audio/SpectralDenoise;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic adaptiveProfile$default(Lcom/multitrack/app/audio/SpectralDenoise;[F[FILjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/audio/NoiseProfile;
    .locals 0

    .line 96
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 100
    const-string p4, "\u81ea\u52a8\u4f30\u8ba1"

    .line 96
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/SpectralDenoise;->adaptiveProfile([F[FILjava/lang/String;)Lcom/multitrack/app/audio/NoiseProfile;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic profileFrom$default(Lcom/multitrack/app/audio/SpectralDenoise;[F[FILjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/audio/NoiseProfile;
    .locals 6

    .line 58
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 63
    const-string p5, ""

    move-object v5, p5

    goto :goto_0

    .line 58
    :cond_0
    move-object v5, p5

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/SpectralDenoise;->profileFrom([F[FILjava/lang/String;Ljava/lang/String;)Lcom/multitrack/app/audio/NoiseProfile;

    move-result-object p0

    return-object p0
.end method

.method private final smoothNoise([FFI)[F
    .locals 15
    .param p1, "src"    # [F
    .param p2, "widthHz"    # F
    .param p3, "sr"    # I

    .line 229
    move-object/from16 v0, p1

    const/4 v1, 0x0

    cmpg-float v1, p2, v1

    if-gtz v1, :cond_0

    return-object v0

    .line 230
    :cond_0
    const/high16 v1, 0x45000000    # 2048.0f

    move/from16 v2, p3

    int-to-float v3, v2

    div-float/2addr v1, v3

    .line 231
    .local v1, "binsPerHz":F
    mul-float v3, p2, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    const/16 v4, 0xc

    const/4 v5, 0x0

    invoke-static {v3, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 232
    .local v3, "radius":I
    if-gtz v3, :cond_1

    return-object v0

    .line 233
    :cond_1
    array-length v4, v0

    new-array v4, v4, [F

    .line 234
    .local v4, "out":[F
    const/4 v6, 0x0

    .local v6, "i":I
    array-length v7, v0

    :goto_0
    if-ge v6, v7, :cond_5

    .line 235
    const-wide/16 v8, 0x0

    .line 236
    .local v8, "acc":D
    const/4 v10, 0x0

    .line 237
    .local v10, "cnt":I
    neg-int v11, v3

    .local v11, "d":I
    if-gt v11, v3, :cond_4

    .line 238
    :goto_1
    add-int v12, v6, v11

    .line 239
    .local v12, "j":I
    if-ltz v12, :cond_2

    array-length v13, v0

    if-ge v12, v13, :cond_2

    const/4 v13, 0x1

    goto :goto_2

    :cond_2
    move v13, v5

    :goto_2
    if-eqz v13, :cond_3

    aget v13, v0, v12

    float-to-double v13, v13

    add-double/2addr v8, v13

    add-int/lit8 v10, v10, 0x1

    .line 237
    .end local v12    # "j":I
    :cond_3
    if-eq v11, v3, :cond_4

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 241
    .end local v11    # "d":I
    :cond_4
    int-to-double v11, v10

    div-double v11, v8, v11

    double-to-float v11, v11

    aput v11, v4, v6

    .line 234
    .end local v8    # "acc":D
    .end local v10    # "cnt":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 243
    .end local v6    # "i":I
    :cond_5
    return-object v4
.end method


# virtual methods
.method public final adaptiveProfile([F[FILjava/lang/String;)Lcom/multitrack/app/audio/NoiseProfile;
    .locals 22
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sampleRate"    # I
    .param p4, "name"    # Ljava/lang/String;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "left"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "right"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "name"

    move-object/from16 v9, p4

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    array-length v2, v0

    array-length v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 103
    .local v2, "n":I
    div-int/lit8 v3, p3, 0x4

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    return-object v4

    .line 104
    :cond_0
    new-instance v3, Lcom/multitrack/app/audio/Stft;

    const/16 v5, 0x800

    const/16 v6, 0x200

    invoke-direct {v3, v5, v6}, Lcom/multitrack/app/audio/Stft;-><init>(II)V

    move-object v10, v3

    .line 105
    .local v10, "stft":Lcom/multitrack/app/audio/Stft;
    invoke-virtual {v10, v2}, Lcom/multitrack/app/audio/Stft;->frameCount(I)I

    move-result v11

    .line 106
    .local v11, "total":I
    const/4 v3, 0x4

    if-ge v11, v3, :cond_1

    return-object v4

    .line 107
    :cond_1
    new-array v3, v2, [F

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v2, :cond_2

    aget v7, v0, v6

    aget v8, v1, v6

    add-float/2addr v7, v8

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    aput v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    move-object v12, v3

    .line 108
    .local v12, "mono":[F
    invoke-virtual {v10}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v3

    new-array v13, v3, [F

    .line 110
    .local v13, "mag":[F
    new-array v14, v11, [F

    .line 111
    .local v14, "energy":[F
    const/4 v3, 0x0

    .local v3, "f":I
    :goto_1
    if-ge v3, v11, :cond_4

    .line 112
    invoke-virtual {v10, v12, v3, v13, v4}, Lcom/multitrack/app/audio/Stft;->analyse([FI[F[F)V

    .line 113
    const/4 v6, 0x0

    .line 114
    .local v6, "e":F
    const/4 v7, 0x1

    .local v7, "b":I
    invoke-virtual {v10}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v8

    :goto_2
    if-ge v7, v8, :cond_3

    aget v15, v13, v7

    aget v16, v13, v7

    mul-float v15, v15, v16

    add-float/2addr v6, v15

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 115
    .end local v7    # "b":I
    :cond_3
    aput v6, v14, v3

    .line 111
    .end local v6    # "e":F
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 117
    .end local v3    # "f":I
    :cond_4
    invoke-static {v14}, Lkotlin/collections/ArraysKt;->sortedArray([F)[F

    move-result-object v15

    .line 118
    .local v15, "sorted":[F
    add-int/lit8 v3, v11, -0x1

    int-to-float v3, v3

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v6

    float-to-int v3, v3

    add-int/lit8 v6, v11, -0x1

    invoke-static {v3, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v16

    .line 119
    .local v16, "idx":I
    aget v17, v15, v16

    .line 121
    .local v17, "threshold":F
    invoke-virtual {v10}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v3

    new-array v8, v3, [D

    .line 122
    .local v8, "out":[D
    const/4 v3, 0x0

    .line 123
    .local v3, "take":I
    const/4 v6, 0x0

    move/from16 v21, v6

    move v6, v3

    move/from16 v3, v21

    .local v3, "f":I
    .local v6, "take":I
    :goto_3
    if-ge v3, v11, :cond_7

    .line 124
    aget v7, v14, v3

    cmpl-float v7, v7, v17

    if-gtz v7, :cond_6

    .line 125
    invoke-virtual {v10, v12, v3, v13, v4}, Lcom/multitrack/app/audio/Stft;->analyse([FI[F[F)V

    .line 126
    const/4 v7, 0x0

    .restart local v7    # "b":I
    invoke-virtual {v10}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v5

    :goto_4
    if-ge v7, v5, :cond_5

    aget-wide v19, v8, v7

    aget v4, v13, v7

    float-to-double v0, v4

    add-double v19, v19, v0

    aput-wide v19, v8, v7

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v4, 0x0

    goto :goto_4

    .line 127
    .end local v7    # "b":I
    :cond_5
    add-int/lit8 v6, v6, 0x1

    .line 123
    :cond_6
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :goto_3

    .line 129
    .end local v3    # "f":I
    :cond_7
    if-nez v6, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 130
    :cond_8
    invoke-virtual {v10}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v0

    new-array v7, v0, [F

    const/4 v5, 0x0

    :goto_5
    if-ge v5, v0, :cond_9

    aget-wide v3, v8, v5

    move/from16 v18, v0

    int-to-double v0, v6

    div-double/2addr v3, v0

    double-to-float v0, v3

    aput v0, v7, v5

    add-int/lit8 v5, v5, 0x1

    move/from16 v0, v18

    goto :goto_5

    .line 131
    .local v7, "mag2":[F
    :cond_9
    invoke-static {v7}, Lkotlin/collections/ArraysKt;->maxOrNull([F)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_6

    :cond_a
    const/4 v0, 0x0

    :goto_6
    const v1, 0x358637bd    # 1.0E-6f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_b

    const/4 v0, 0x0

    return-object v0

    .line 132
    :cond_b
    new-instance v0, Lcom/multitrack/app/audio/NoiseProfile;

    const/16 v1, 0x800

    const-string v18, "\u81ea\u52a8\u4f30\u8ba1"

    move-object v3, v0

    move-object/from16 v4, p4

    move/from16 v5, p3

    move/from16 v19, v6

    .end local v6    # "take":I
    .local v19, "take":I
    move v6, v1

    move-object v1, v8

    .end local v8    # "out":[D
    .local v1, "out":[D
    move-object/from16 v8, v18

    invoke-direct/range {v3 .. v8}, Lcom/multitrack/app/audio/NoiseProfile;-><init>(Ljava/lang/String;II[FLjava/lang/String;)V

    return-object v0
.end method

.method public final apply([F[FILcom/multitrack/app/audio/NoiseProfile;Lcom/multitrack/app/audio/DenoiseConfig;)V
    .locals 29
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sampleRate"    # I
    .param p4, "profile"    # Lcom/multitrack/app/audio/NoiseProfile;
    .param p5, "cfg"    # Lcom/multitrack/app/audio/DenoiseConfig;

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p3

    const-string v0, "left"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "profile"

    move-object/from16 v9, p4

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cfg"

    move-object/from16 v10, p5

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    array-length v0, v6

    array-length v1, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 151
    .local v11, "n":I
    if-gtz v11, :cond_0

    return-void

    .line 152
    :cond_0
    new-instance v0, Lcom/multitrack/app/audio/Stft;

    const/16 v1, 0x200

    const/16 v2, 0x800

    invoke-direct {v0, v2, v1}, Lcom/multitrack/app/audio/Stft;-><init>(II)V

    move-object v12, v0

    .line 153
    .local v12, "stft":Lcom/multitrack/app/audio/Stft;
    invoke-virtual {v12}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v13

    .line 154
    .local v13, "bins":I
    invoke-virtual/range {p4 .. p4}, Lcom/multitrack/app/audio/NoiseProfile;->getBins()I

    move-result v0

    if-eq v0, v13, :cond_1

    return-void

    .line 156
    :cond_1
    invoke-virtual/range {p4 .. p4}, Lcom/multitrack/app/audio/NoiseProfile;->getMagnitude()[F

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/DenoiseConfig;->getBandWidthHz()F

    move-result v1

    move-object/from16 v14, p0

    invoke-direct {v14, v0, v1, v8}, Lcom/multitrack/app/audio/SpectralDenoise;->smoothNoise([FFI)[F

    move-result-object v15

    .line 157
    .local v15, "noise":[F
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/DenoiseConfig;->getEffectiveFloorDb()F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v3, 0x4034000000000000L    # 20.0

    div-double/2addr v0, v3

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v5, v0

    .line 158
    .local v5, "floorGain":F
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/DenoiseConfig;->getProtectLowHz()F

    move-result v0

    int-to-float v1, v8

    div-float/2addr v0, v1

    int-to-float v1, v2

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v4, 0x0

    invoke-static {v0, v4, v13}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 159
    .local v3, "protectBin":I
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/DenoiseConfig;->getBandWidthHz()F

    move-result v0

    int-to-float v2, v8

    div-float/2addr v2, v1

    div-float/2addr v0, v2

    const/high16 v16, 0x40000000    # 2.0f

    div-float v0, v0, v16

    .line 160
    float-to-int v0, v0

    const/4 v1, 0x6

    invoke-static {v0, v4, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 159
    move v2, v0

    .line 162
    .local v2, "smoothBins":I
    invoke-virtual {v12, v11}, Lcom/multitrack/app/audio/Stft;->frameCount(I)I

    move-result v1

    .line 163
    .local v1, "frames":I
    new-array v0, v11, [F

    .line 164
    .local v0, "outL":[F
    new-array v8, v11, [F

    .line 165
    .local v8, "outR":[F
    new-array v9, v13, [F

    .line 166
    .local v9, "magL":[F
    new-array v10, v13, [F

    .line 167
    .local v10, "magR":[F
    new-array v14, v13, [F

    .line 168
    .local v14, "reL":[F
    new-array v7, v13, [F

    .line 169
    .local v7, "imL":[F
    new-array v6, v13, [F

    .line 170
    .local v6, "reR":[F
    move/from16 v17, v11

    .end local v11    # "n":I
    .local v17, "n":I
    new-array v11, v13, [F

    .line 171
    .local v11, "imR":[F
    move-object/from16 v18, v8

    .end local v8    # "outR":[F
    .local v18, "outR":[F
    new-array v8, v13, [F

    .line 172
    .local v8, "gain":[F
    new-array v4, v13, [F

    move-object/from16 v20, v0

    const/4 v0, 0x0

    .end local v0    # "outL":[F
    .local v20, "outL":[F
    :goto_0
    const/high16 v21, 0x3f800000    # 1.0f

    if-ge v0, v13, :cond_2

    aput v21, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    move-object/from16 v22, v4

    .line 173
    .local v22, "prev":[F
    new-array v4, v13, [F

    .line 175
    .local v4, "tmp":[F
    const/4 v0, 0x0

    .local v0, "f":I
    :goto_1
    if-ge v0, v1, :cond_10

    .line 176
    move-object/from16 v23, v20

    move/from16 v20, v0

    .end local v0    # "f":I
    .local v20, "f":I
    .local v23, "outL":[F
    move-object v0, v12

    move/from16 v24, v1

    .end local v1    # "frames":I
    .local v24, "frames":I
    move-object/from16 v1, p1

    move/from16 v25, v2

    .end local v2    # "smoothBins":I
    .local v25, "smoothBins":I
    move/from16 v2, v20

    move-object/from16 v26, v8

    move v8, v3

    .end local v3    # "protectBin":I
    .local v8, "protectBin":I
    .local v26, "gain":[F
    move-object v3, v14

    move-object/from16 v27, v14

    move-object v14, v4

    .end local v4    # "tmp":[F
    .local v14, "tmp":[F
    .local v27, "reL":[F
    move-object v4, v7

    move/from16 v19, v5

    .end local v5    # "floorGain":F
    .local v19, "floorGain":F
    move-object v5, v9

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Stft;->analyseSpectrum([FI[F[F[F)V

    .line 177
    move-object/from16 v1, p2

    move-object v3, v6

    move-object v4, v11

    move-object v5, v10

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Stft;->analyseSpectrum([FI[F[F[F)V

    .line 178
    const/4 v0, 0x0

    .local v0, "b":I
    :goto_2
    if-ge v0, v13, :cond_7

    .line 179
    aget v1, v9, v0

    aget v2, v9, v0

    mul-float/2addr v1, v2

    .line 180
    .local v1, "pl":F
    aget v2, v10, v0

    aget v3, v10, v0

    mul-float/2addr v2, v3

    .line 181
    .local v2, "pr":F
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 182
    .local v3, "px":F
    if-lt v0, v8, :cond_6

    const v4, 0x2b8cbccc    # 1.0E-12f

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_3

    goto :goto_3

    .line 186
    :cond_3
    aget v4, v15, v0

    aget v5, v15, v0

    mul-float/2addr v4, v5

    const v5, 0x4023d70a    # 2.56f

    mul-float/2addr v4, v5

    .line 187
    .local v4, "n2":F
    sub-float v5, v3, v4

    div-float/2addr v5, v3

    .line 188
    .local v5, "g":F
    cmpg-float v28, v5, v19

    if-gez v28, :cond_4

    move/from16 v5, v19

    .line 189
    :cond_4
    cmpl-float v28, v5, v21

    if-lez v28, :cond_5

    const/high16 v5, 0x3f800000    # 1.0f

    .line 190
    :cond_5
    aput v5, v26, v0

    goto :goto_4

    .line 183
    .end local v4    # "n2":F
    .end local v5    # "g":F
    :cond_6
    :goto_3
    aput v21, v26, v0

    .line 184
    nop

    .line 178
    .end local v1    # "pl":F
    .end local v2    # "pr":F
    .end local v3    # "px":F
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 193
    .end local v0    # "b":I
    :cond_7
    const/4 v0, 0x1

    move/from16 v1, v25

    .end local v25    # "smoothBins":I
    .local v1, "smoothBins":I
    if-lt v1, v0, :cond_d

    .line 194
    move-object/from16 v0, v26

    const/4 v2, 0x0

    .end local v26    # "gain":[F
    .local v0, "gain":[F
    invoke-static {v0, v2, v14, v2, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 195
    const/4 v3, 0x0

    .local v3, "b":I
    :goto_5
    if-ge v3, v13, :cond_c

    .line 196
    aget v4, v14, v3

    mul-float v4, v4, v16

    .line 197
    .local v4, "acc":F
    const/high16 v5, 0x40000000    # 2.0f

    .line 198
    .local v5, "wsum":F
    const/4 v2, 0x1

    .local v2, "d":I
    if-gt v2, v1, :cond_a

    .line 199
    :goto_6
    move/from16 v25, v8

    .end local v8    # "protectBin":I
    .local v25, "protectBin":I
    int-to-float v8, v2

    div-float v8, v21, v8

    .line 200
    .local v8, "w":F
    sub-int v26, v3, v2

    if-ltz v26, :cond_8

    sub-int v26, v3, v2

    aget v26, v14, v26

    mul-float v26, v26, v8

    add-float v4, v4, v26

    add-float/2addr v5, v8

    .line 201
    :cond_8
    move-object/from16 v26, v9

    .end local v9    # "magL":[F
    .local v26, "magL":[F
    add-int v9, v3, v2

    if-ge v9, v13, :cond_9

    add-int v9, v3, v2

    aget v9, v14, v9

    mul-float/2addr v9, v8

    add-float/2addr v4, v9

    add-float/2addr v5, v8

    .line 198
    .end local v8    # "w":F
    :cond_9
    if-eq v2, v1, :cond_b

    add-int/lit8 v2, v2, 0x1

    move/from16 v8, v25

    move-object/from16 v9, v26

    goto :goto_6

    .end local v25    # "protectBin":I
    .end local v26    # "magL":[F
    .local v8, "protectBin":I
    .restart local v9    # "magL":[F
    :cond_a
    move/from16 v25, v8

    move-object/from16 v26, v9

    .line 203
    .end local v2    # "d":I
    .end local v8    # "protectBin":I
    .end local v9    # "magL":[F
    .restart local v25    # "protectBin":I
    .restart local v26    # "magL":[F
    :cond_b
    div-float v2, v4, v5

    aput v2, v0, v3

    .line 195
    .end local v4    # "acc":F
    .end local v5    # "wsum":F
    add-int/lit8 v3, v3, 0x1

    move/from16 v8, v25

    move-object/from16 v9, v26

    const/4 v2, 0x0

    goto :goto_5

    .end local v25    # "protectBin":I
    .end local v26    # "magL":[F
    .restart local v8    # "protectBin":I
    .restart local v9    # "magL":[F
    :cond_c
    move/from16 v25, v8

    move-object/from16 v26, v9

    .end local v8    # "protectBin":I
    .end local v9    # "magL":[F
    .restart local v25    # "protectBin":I
    .restart local v26    # "magL":[F
    goto :goto_7

    .line 193
    .end local v0    # "gain":[F
    .end local v3    # "b":I
    .end local v25    # "protectBin":I
    .restart local v8    # "protectBin":I
    .restart local v9    # "magL":[F
    .local v26, "gain":[F
    :cond_d
    move/from16 v25, v8

    move-object/from16 v0, v26

    move-object/from16 v26, v9

    .line 207
    .end local v8    # "protectBin":I
    .end local v9    # "magL":[F
    .restart local v0    # "gain":[F
    .restart local v25    # "protectBin":I
    .local v26, "magL":[F
    :goto_7
    const/4 v2, 0x0

    .local v2, "b":I
    :goto_8
    if-ge v2, v13, :cond_f

    .line 208
    aget v3, v22, v2

    .line 209
    .local v3, "p":F
    aget v4, v0, v2

    .line 210
    .local v4, "g":F
    cmpg-float v5, v4, v3

    if-gez v5, :cond_e

    sub-float v5, v4, v3

    const v8, 0x3f0ccccd    # 0.55f

    goto :goto_9

    :cond_e
    sub-float v5, v4, v3

    const v8, 0x3da3d70a    # 0.08f

    :goto_9
    mul-float/2addr v5, v8

    add-float/2addr v5, v3

    .line 211
    .local v5, "next":F
    aput v5, v22, v2

    .line 212
    aget v8, v27, v2

    mul-float/2addr v8, v5

    aput v8, v27, v2

    .line 213
    aget v8, v7, v2

    mul-float/2addr v8, v5

    aput v8, v7, v2

    .line 214
    aget v8, v6, v2

    mul-float/2addr v8, v5

    aput v8, v6, v2

    .line 215
    aget v8, v11, v2

    mul-float/2addr v8, v5

    aput v8, v11, v2

    .line 207
    .end local v3    # "p":F
    .end local v4    # "g":F
    .end local v5    # "next":F
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 217
    .end local v2    # "b":I
    :cond_f
    move/from16 v4, v20

    move-object/from16 v2, v23

    move-object/from16 v3, v27

    .end local v20    # "f":I
    .end local v23    # "outL":[F
    .end local v27    # "reL":[F
    .local v2, "outL":[F
    .local v3, "reL":[F
    .local v4, "f":I
    invoke-virtual {v12, v4, v3, v7, v2}, Lcom/multitrack/app/audio/Stft;->synthesiseSpectrum(I[F[F[F)V

    .line 218
    move-object/from16 v5, v18

    .end local v18    # "outR":[F
    .local v5, "outR":[F
    invoke-virtual {v12, v4, v6, v11, v5}, Lcom/multitrack/app/audio/Stft;->synthesiseSpectrum(I[F[F[F)V

    .line 175
    add-int/lit8 v4, v4, 0x1

    move-object v8, v0

    move-object/from16 v20, v2

    move v0, v4

    move-object v4, v14

    move/from16 v5, v19

    move-object/from16 v9, v26

    move v2, v1

    move-object v14, v3

    move/from16 v1, v24

    move/from16 v3, v25

    goto/16 :goto_1

    .end local v19    # "floorGain":F
    .end local v24    # "frames":I
    .end local v25    # "protectBin":I
    .end local v26    # "magL":[F
    .local v0, "f":I
    .local v1, "frames":I
    .local v2, "smoothBins":I
    .local v3, "protectBin":I
    .local v4, "tmp":[F
    .local v5, "floorGain":F
    .local v8, "gain":[F
    .restart local v9    # "magL":[F
    .local v14, "reL":[F
    .restart local v18    # "outR":[F
    .local v20, "outL":[F
    :cond_10
    move/from16 v24, v1

    move v1, v2

    move/from16 v25, v3

    move/from16 v19, v5

    move-object/from16 v26, v9

    move-object v3, v14

    move-object/from16 v5, v18

    move-object/from16 v2, v20

    move-object v14, v4

    move v4, v0

    move-object v0, v8

    .line 223
    .end local v4    # "tmp":[F
    .end local v8    # "gain":[F
    .end local v9    # "magL":[F
    .end local v18    # "outR":[F
    .end local v20    # "outL":[F
    .local v0, "gain":[F
    .local v1, "smoothBins":I
    .local v2, "outL":[F
    .local v3, "reL":[F
    .local v5, "outR":[F
    .local v14, "tmp":[F
    .restart local v19    # "floorGain":F
    .restart local v24    # "frames":I
    .restart local v25    # "protectBin":I
    .restart local v26    # "magL":[F
    move-object/from16 v4, p1

    move-object v8, v6

    move/from16 v6, v17

    .end local v17    # "n":I
    .local v6, "n":I
    .local v8, "reR":[F
    invoke-virtual {v12, v2, v4, v6}, Lcom/multitrack/app/audio/Stft;->normaliseOverlapAdd([F[FI)F

    .line 224
    move-object v9, v7

    move-object/from16 v7, p2

    .end local v7    # "imL":[F
    .local v9, "imL":[F
    invoke-virtual {v12, v5, v7, v6}, Lcom/multitrack/app/audio/Stft;->normaliseOverlapAdd([F[FI)F

    .line 225
    return-void
.end method

.method public final profileFrom([F[FILjava/lang/String;Ljava/lang/String;)Lcom/multitrack/app/audio/NoiseProfile;
    .locals 20
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sampleRate"    # I
    .param p4, "name"    # Ljava/lang/String;
    .param p5, "source"    # Ljava/lang/String;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "left"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "right"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "name"

    move-object/from16 v9, p4

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "source"

    move-object/from16 v10, p5

    invoke-static {v10, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    array-length v2, v0

    array-length v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 66
    .local v2, "n":I
    div-int/lit8 v3, p3, 0x7

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    return-object v4

    .line 67
    :cond_0
    new-instance v3, Lcom/multitrack/app/audio/Stft;

    const/16 v5, 0x800

    const/16 v6, 0x200

    invoke-direct {v3, v5, v6}, Lcom/multitrack/app/audio/Stft;-><init>(II)V

    move-object v11, v3

    .line 68
    .local v11, "stft":Lcom/multitrack/app/audio/Stft;
    invoke-virtual {v11, v2}, Lcom/multitrack/app/audio/Stft;->frameCount(I)I

    move-result v3

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v12

    .line 70
    .local v12, "total":I
    div-int/lit16 v3, v12, 0x7d0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 71
    .local v13, "stride":I
    invoke-virtual {v11}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v3

    new-array v14, v3, [D

    .line 72
    .local v14, "sum":[D
    invoke-virtual {v11}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v3

    new-array v15, v3, [F

    .line 74
    .local v15, "mag":[F
    new-array v3, v2, [F

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v2, :cond_1

    aget v7, v0, v6

    aget v8, v1, v6

    add-float/2addr v7, v8

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    aput v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    move-object v8, v3

    .line 75
    .local v8, "mono":[F
    const/4 v3, 0x0

    .line 76
    .local v3, "used":I
    const/4 v6, 0x0

    move/from16 v19, v6

    move v6, v3

    move/from16 v3, v19

    .line 77
    .local v3, "f":I
    .local v6, "used":I
    :goto_1
    if-ge v3, v12, :cond_3

    .line 78
    invoke-virtual {v11, v8, v3, v15, v4}, Lcom/multitrack/app/audio/Stft;->analyse([FI[F[F)V

    .line 79
    const/4 v7, 0x0

    .local v7, "b":I
    invoke-virtual {v11}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v5

    :goto_2
    if-ge v7, v5, :cond_2

    aget-wide v17, v14, v7

    aget v4, v15, v7

    float-to-double v0, v4

    add-double v17, v17, v0

    aput-wide v17, v14, v7

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v4, 0x0

    goto :goto_2

    .line 80
    .end local v7    # "b":I
    :cond_2
    add-int/lit8 v6, v6, 0x1

    .line 81
    add-int/2addr v3, v13

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v4, 0x0

    goto :goto_1

    .line 83
    :cond_3
    if-nez v6, :cond_4

    const/4 v0, 0x0

    return-object v0

    .line 84
    :cond_4
    invoke-virtual {v11}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v0

    new-array v7, v0, [F

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v0, :cond_5

    aget-wide v16, v14, v5

    move v4, v0

    int-to-double v0, v6

    div-double v0, v16, v0

    double-to-float v0, v0

    aput v0, v7, v5

    add-int/lit8 v5, v5, 0x1

    move v0, v4

    goto :goto_3

    .line 86
    .local v7, "out":[F
    :cond_5
    invoke-static {v7}, Lkotlin/collections/ArraysKt;->maxOrNull([F)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_4

    :cond_6
    const/4 v0, 0x0

    :goto_4
    const v1, 0x358637bd    # 1.0E-6f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_7

    const/4 v0, 0x0

    return-object v0

    .line 87
    :cond_7
    new-instance v0, Lcom/multitrack/app/audio/NoiseProfile;

    const/16 v1, 0x800

    move/from16 v16, v3

    .end local v3    # "f":I
    .local v16, "f":I
    move-object v3, v0

    move-object/from16 v4, p4

    move/from16 v5, p3

    move/from16 v17, v6

    .end local v6    # "used":I
    .local v17, "used":I
    move v6, v1

    move-object v1, v8

    .end local v8    # "mono":[F
    .local v1, "mono":[F
    move-object/from16 v8, p5

    invoke-direct/range {v3 .. v8}, Lcom/multitrack/app/audio/NoiseProfile;-><init>(Ljava/lang/String;II[FLjava/lang/String;)V

    return-object v0
.end method
