.class public final Lcom/multitrack/app/audio/Fx;
.super Ljava/lang/Object;
.source "Fx.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/Fx$SilenceSpan;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u000f\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001;B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J6\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u000cJ<\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u0011JP\u0010\u0014\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u0011J\u000e\u0010\u001a\u001a\u00020\u00112\u0006\u0010\u001b\u001a\u00020\u0011J(\u0010\u001c\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0011J<\u0010\u001d\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u001e\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u001f\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u0011J8\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\"0!2\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u00112\u0008\u0008\u0002\u0010#\u001a\u00020\nJ*\u0010$\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0008\u0008\u0002\u0010%\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u0011J8\u0010&\u001a\u00020\u00062\u0006\u0010\u001b\u001a\u00020\u00042\u0006\u0010\'\u001a\u00020\u00112\u0006\u0010(\u001a\u00020\u00112\u0006\u0010)\u001a\u00020\u00112\u0006\u0010*\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0011H\u0002J&\u0010,\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0006\u0010-\u001a\u00020\u0004JF\u0010.\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010/\u001a\u00020\u00112\u0008\u0008\u0002\u00100\u001a\u00020\u00112\u0008\u0008\u0002\u00101\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u0011JD\u00102\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000403\u0012\u0004\u0012\u00020\n032\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u000c\u00104\u001a\u0008\u0012\u0004\u0012\u00020\"0!J \u00105\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0008\u0008\u0002\u00106\u001a\u00020\u0011J*\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004032\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u0011J2\u00108\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\u0008\u0008\u0002\u00109\u001a\u00020\u0011J\u001e\u0010:\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\nR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006<"
    }
    d2 = {
        "Lcom/multitrack/app/audio/Fx;",
        "",
        "()V",
        "GRAPHIC_FREQS",
        "",
        "applyPeaking",
        "",
        "left",
        "right",
        "sr",
        "",
        "f0",
        "",
        "q",
        "gainDb",
        "chorus",
        "rateHz",
        "",
        "depthMs",
        "mix",
        "compressor",
        "thresholdDb",
        "ratio",
        "attackMs",
        "releaseMs",
        "outputGainDb",
        "db",
        "x",
        "deEsser",
        "delay",
        "delayMs",
        "feedback",
        "detectSilence",
        "",
        "Lcom/multitrack/app/audio/Fx$SilenceSpan;",
        "minMs",
        "distort",
        "drive",
        "filterChannel",
        "b0",
        "b1",
        "b2",
        "a1",
        "a2",
        "graphicEq",
        "gains",
        "limiter",
        "ceilingDb",
        "inputBoostDb",
        "lookaheadMs",
        "removeSilence",
        "Lkotlin/Pair;",
        "spans",
        "stereoWiden",
        "amount",
        "stretch",
        "tremolo",
        "depth",
        "vocalEnhance",
        "SilenceSpan",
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
.field public static final $stable:I

.field private static final GRAPHIC_FREQS:[F

.field public static final INSTANCE:Lcom/multitrack/app/audio/Fx;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/Fx;

    invoke-direct {v0}, Lcom/multitrack/app/audio/Fx;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/Fx;->INSTANCE:Lcom/multitrack/app/audio/Fx;

    .line 128
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/multitrack/app/audio/Fx;->GRAPHIC_FREQS:[F

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/Fx;->$stable:I

    return-void

    nop

    :array_0
    .array-data 4
        0x41fc0000    # 31.5f
        0x427c0000    # 63.0f
        0x42fa0000    # 125.0f
        0x437a0000    # 250.0f
        0x43fa0000    # 500.0f
        0x447a0000    # 1000.0f
        0x44fa0000    # 2000.0f
        0x457a0000    # 4000.0f
        0x45fa0000    # 8000.0f
        0x467a0000    # 16000.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic chorus$default(Lcom/multitrack/app/audio/Fx;[F[FIFFFILjava/lang/Object;)V
    .locals 7

    .line 170
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_0

    .line 174
    const p4, 0x3f4ccccd    # 0.8f

    move v4, p4

    goto :goto_0

    .line 170
    :cond_0
    move v4, p4

    :goto_0
    and-int/lit8 p4, p7, 0x10

    if-eqz p4, :cond_1

    .line 175
    const/high16 p5, 0x40400000    # 3.0f

    move v5, p5

    goto :goto_1

    .line 170
    :cond_1
    move v5, p5

    :goto_1
    and-int/lit8 p4, p7, 0x20

    if-eqz p4, :cond_2

    .line 176
    const p6, 0x3eb33333    # 0.35f

    move v6, p6

    goto :goto_2

    .line 170
    :cond_2
    move v6, p6

    :goto_2
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/multitrack/app/audio/Fx;->chorus([F[FIFFF)V

    return-void
.end method

.method public static synthetic compressor$default(Lcom/multitrack/app/audio/Fx;[F[FIFFFFFILjava/lang/Object;)V
    .locals 11

    .line 78
    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_0

    .line 82
    const/high16 v1, -0x3e700000    # -18.0f

    move v6, v1

    goto :goto_0

    .line 78
    :cond_0
    move v6, p4

    :goto_0
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_1

    .line 83
    const/high16 v1, 0x40800000    # 4.0f

    move v7, v1

    goto :goto_1

    .line 78
    :cond_1
    move/from16 v7, p5

    :goto_1
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_2

    .line 84
    const/high16 v1, 0x40a00000    # 5.0f

    move v8, v1

    goto :goto_2

    .line 78
    :cond_2
    move/from16 v8, p6

    :goto_2
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_3

    .line 85
    const/high16 v1, 0x42f00000    # 120.0f

    move v9, v1

    goto :goto_3

    .line 78
    :cond_3
    move/from16 v9, p7

    :goto_3
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_4

    .line 86
    const/4 v0, 0x0

    move v10, v0

    goto :goto_4

    .line 78
    :cond_4
    move/from16 v10, p8

    :goto_4
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    invoke-virtual/range {v2 .. v10}, Lcom/multitrack/app/audio/Fx;->compressor([F[FIFFFFF)V

    return-void
.end method

.method public static synthetic deEsser$default(Lcom/multitrack/app/audio/Fx;[F[FIFILjava/lang/Object;)V
    .locals 0

    .line 209
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/high16 p4, -0x3e300000    # -26.0f

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/Fx;->deEsser([F[FIF)V

    return-void
.end method

.method public static synthetic delay$default(Lcom/multitrack/app/audio/Fx;[F[FIFFFILjava/lang/Object;)V
    .locals 7

    .line 108
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_0

    .line 112
    const/high16 p4, 0x430c0000    # 140.0f

    move v4, p4

    goto :goto_0

    .line 108
    :cond_0
    move v4, p4

    :goto_0
    and-int/lit8 p4, p7, 0x10

    if-eqz p4, :cond_1

    .line 113
    const p5, 0x3e99999a    # 0.3f

    move v5, p5

    goto :goto_1

    .line 108
    :cond_1
    move v5, p5

    :goto_1
    and-int/lit8 p4, p7, 0x20

    if-eqz p4, :cond_2

    .line 114
    const p6, 0x3eb33333    # 0.35f

    move v6, p6

    goto :goto_2

    .line 108
    :cond_2
    move v6, p6

    :goto_2
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/multitrack/app/audio/Fx;->delay([F[FIFFF)V

    return-void
.end method

.method public static synthetic detectSilence$default(Lcom/multitrack/app/audio/Fx;[F[FIFIILjava/lang/Object;)Ljava/util/List;
    .locals 6

    .line 270
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    .line 274
    const/high16 p4, -0x3dcc0000    # -45.0f

    move v4, p4

    goto :goto_0

    .line 270
    :cond_0
    move v4, p4

    :goto_0
    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    .line 275
    const/16 p5, 0xfa

    move v5, p5

    goto :goto_1

    .line 270
    :cond_1
    move v5, p5

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Fx;->detectSilence([F[FIFI)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic distort$default(Lcom/multitrack/app/audio/Fx;[F[FFFILjava/lang/Object;)V
    .locals 0

    .line 248
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    const p3, 0x400ccccd    # 2.2f

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    const p4, 0x3f4ccccd    # 0.8f

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/Fx;->distort([F[FFF)V

    return-void
.end method

.method private final filterChannel([FFFFFF)V
    .locals 9
    .param p1, "x"    # [F
    .param p2, "b0"    # F
    .param p3, "b1"    # F
    .param p4, "b2"    # F
    .param p5, "a1"    # F
    .param p6, "a2"    # F

    .line 158
    const/4 v0, 0x0

    .local v0, "x1":F
    const/4 v1, 0x0

    .local v1, "x2":F
    const/4 v2, 0x0

    .local v2, "y1":F
    const/4 v3, 0x0

    .line 159
    .local v3, "y2":F
    const/4 v4, 0x0

    .local v4, "i":I
    array-length v5, p1

    :goto_0
    if-ge v4, v5, :cond_0

    .line 160
    aget v6, p1, v4

    .line 161
    .local v6, "xi":F
    mul-float v7, p2, v6

    mul-float v8, p3, v0

    add-float/2addr v7, v8

    mul-float v8, p4, v1

    add-float/2addr v7, v8

    mul-float v8, p5, v2

    sub-float/2addr v7, v8

    mul-float v8, p6, v3

    sub-float/2addr v7, v8

    .line 162
    .local v7, "y":F
    move v1, v0

    move v0, v6

    move v3, v2

    move v2, v7

    .line 163
    aput v7, p1, v4

    .line 159
    .end local v6    # "xi":F
    .end local v7    # "y":F
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 165
    .end local v4    # "i":I
    :cond_0
    return-void
.end method

.method public static synthetic limiter$default(Lcom/multitrack/app/audio/Fx;[F[FIFFFFILjava/lang/Object;)V
    .locals 9

    .line 30
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_0

    .line 34
    const/high16 v0, -0x3fc00000    # -3.0f

    move v5, v0

    goto :goto_0

    .line 30
    :cond_0
    move v5, p4

    :goto_0
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_1

    .line 35
    const/4 v0, 0x0

    move v6, v0

    goto :goto_1

    .line 30
    :cond_1
    move v6, p5

    :goto_1
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_2

    .line 36
    const/high16 v0, 0x40a00000    # 5.0f

    move v7, v0

    goto :goto_2

    .line 30
    :cond_2
    move v7, p6

    :goto_2
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_3

    .line 37
    const/high16 v0, 0x42a00000    # 80.0f

    move v8, v0

    goto :goto_3

    .line 30
    :cond_3
    move/from16 v8, p7

    :goto_3
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-virtual/range {v1 .. v8}, Lcom/multitrack/app/audio/Fx;->limiter([F[FIFFFF)V

    return-void
.end method

.method public static synthetic stereoWiden$default(Lcom/multitrack/app/audio/Fx;[F[FFILjava/lang/Object;)V
    .locals 0

    .line 236
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const p3, 0x3fb33333    # 1.4f

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/multitrack/app/audio/Fx;->stereoWiden([F[FF)V

    return-void
.end method

.method public static synthetic tremolo$default(Lcom/multitrack/app/audio/Fx;[F[FIFFILjava/lang/Object;)V
    .locals 6

    .line 197
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    const/high16 p4, 0x40800000    # 4.0f

    :cond_0
    move v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    const p5, 0x3ecccccd    # 0.4f

    :cond_1
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Fx;->tremolo([F[FIFF)V

    return-void
.end method


# virtual methods
.method public final applyPeaking([F[FIDDD)V
    .locals 35
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "f0"    # D
    .param p6, "q"    # D
    .param p8, "gainDb"    # D

    const-string v0, "left"

    move-object/from16 v8, p1

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    move-object/from16 v9, p2

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    const-wide/high16 v0, 0x4044000000000000L    # 40.0

    div-double v0, p8, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    .line 142
    .local v10, "a":D
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v0, v0, p4

    move/from16 v12, p3

    int-to-double v2, v12

    div-double v13, v0, v2

    .line 143
    .local v13, "w0":D
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double v2, v2, p6

    div-double v15, v0, v2

    .line 144
    .local v15, "alpha":D
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v17

    .line 145
    .local v17, "cosw":D
    const/4 v0, 0x1

    int-to-double v0, v0

    mul-double v2, v15, v10

    add-double v19, v0, v2

    .line 146
    .local v19, "b0":D
    const/4 v2, -0x2

    int-to-double v2, v2

    mul-double v21, v2, v17

    .line 147
    .local v21, "b1":D
    mul-double v4, v15, v10

    sub-double v23, v0, v4

    .line 148
    .local v23, "b2":D
    div-double v4, v15, v10

    add-double v25, v0, v4

    .line 149
    .local v25, "a0":D
    mul-double v27, v2, v17

    .line 150
    .local v27, "a1":D
    div-double v2, v15, v10

    sub-double v29, v0, v2

    .line 151
    .local v29, "a2":D
    div-double v0, v19, v25

    double-to-float v0, v0

    .local v0, "nb0":F
    div-double v1, v21, v25

    double-to-float v7, v1

    .local v7, "nb1":F
    div-double v1, v23, v25

    double-to-float v6, v1

    .line 152
    .local v6, "nb2":F
    div-double v1, v27, v25

    double-to-float v5, v1

    .local v5, "na1":F
    div-double v1, v29, v25

    double-to-float v4, v1

    .line 153
    .local v4, "na2":F
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v3, v0

    move/from16 v31, v4

    .end local v4    # "na2":F
    .local v31, "na2":F
    move v4, v7

    move/from16 v32, v5

    .end local v5    # "na1":F
    .local v32, "na1":F
    move v5, v6

    move/from16 v33, v6

    .end local v6    # "nb2":F
    .local v33, "nb2":F
    move/from16 v6, v32

    move/from16 v34, v7

    .end local v7    # "nb1":F
    .local v34, "nb1":F
    move/from16 v7, v31

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/audio/Fx;->filterChannel([FFFFFF)V

    .line 154
    move-object/from16 v2, p2

    move/from16 v4, v34

    move/from16 v5, v33

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/audio/Fx;->filterChannel([FFFFFF)V

    .line 155
    return-void
.end method

.method public final chorus([F[FIFFF)V
    .locals 17
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "rateHz"    # F
    .param p5, "depthMs"    # F
    .param p6, "mix"    # F

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "left"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "right"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 178
    int-to-float v3, v2

    const v4, 0x3c449ba6    # 0.012f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 179
    .local v3, "base":I
    int-to-float v4, v2

    mul-float v4, v4, p5

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    float-to-int v4, v4

    .line 180
    .local v4, "depth":I
    add-int v5, v3, v4

    add-int/lit8 v5, v5, 0x2

    .line 181
    .local v5, "bufSize":I
    array-length v6, v0

    if-lt v5, v6, :cond_0

    return-void

    .line 182
    :cond_0
    new-array v6, v5, [F

    .local v6, "ringL":[F
    new-array v7, v5, [F

    .line 183
    .local v7, "ringR":[F
    const/4 v8, 0x0

    .line 184
    .local v8, "w":I
    const/4 v9, 0x0

    .local v9, "i":I
    array-length v10, v0

    :goto_0
    if-ge v9, v10, :cond_2

    .line 185
    aget v11, v0, v9

    aput v11, v6, v8

    aget v11, v1, v9

    aput v11, v7, v8

    .line 186
    int-to-float v11, v9

    int-to-float v12, v2

    div-float/2addr v11, v12

    mul-float v11, v11, p4

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v11, v12

    const v12, 0x40490fdb    # (float)Math.PI

    mul-float/2addr v11, v12

    .line 187
    .local v11, "phase":F
    float-to-double v12, v11

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v12, v14

    add-double/2addr v12, v14

    int-to-double v14, v4

    mul-double/2addr v12, v14

    double-to-int v12, v12

    add-int/2addr v12, v3

    .line 188
    .local v12, "off":I
    sub-int v13, v8, v12

    .line 189
    .local v13, "ri":I
    if-gez v13, :cond_1

    add-int/2addr v13, v5

    .line 190
    :cond_1
    aget v14, v0, v9

    const/4 v15, 0x1

    int-to-float v15, v15

    sub-float v16, v15, p6

    mul-float v14, v14, v16

    aget v16, v6, v13

    mul-float v16, v16, p6

    add-float v14, v14, v16

    aput v14, v0, v9

    .line 191
    aget v14, v1, v9

    sub-float v15, v15, p6

    mul-float/2addr v14, v15

    aget v15, v7, v13

    mul-float v15, v15, p6

    add-float/2addr v14, v15

    aput v14, v1, v9

    .line 192
    add-int/lit8 v14, v8, 0x1

    rem-int v8, v14, v5

    .line 184
    .end local v11    # "phase":F
    .end local v12    # "off":I
    .end local v13    # "ri":I
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 194
    .end local v9    # "i":I
    :cond_2
    return-void
.end method

.method public final compressor([F[FIFFFFF)V
    .locals 17
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "thresholdDb"    # F
    .param p5, "ratio"    # F
    .param p6, "attackMs"    # F
    .param p7, "releaseMs"    # F
    .param p8, "outputGainDb"    # F

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "left"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "right"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    const/high16 v3, 0x41200000    # 10.0f

    float-to-double v3, v3

    const/high16 v5, 0x41a00000    # 20.0f

    div-float v6, p4, v5

    float-to-double v6, v6

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 89
    .local v6, "thr":F
    int-to-float v7, v2

    mul-float v7, v7, p6

    float-to-double v7, v7

    const-wide v9, 0x408f400000000000L    # 1000.0

    div-double/2addr v7, v9

    const-wide/high16 v11, -0x4010000000000000L    # -1.0

    div-double v7, v11, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    double-to-float v7, v7

    .line 90
    .local v7, "atk":F
    int-to-float v8, v2

    mul-float v8, v8, p7

    float-to-double v13, v8

    div-double/2addr v13, v9

    div-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 91
    .local v8, "rel":F
    div-float v5, p8, v5

    float-to-double v9, v5

    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-float v3, v3

    .line 92
    .local v3, "outGain":F
    const/4 v4, 0x0

    .line 93
    .local v4, "env":F
    const/4 v5, 0x0

    .local v5, "i":I
    array-length v9, v0

    :goto_0
    if-ge v5, v9, :cond_2

    .line 94
    aget v10, v0, v5

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    aget v11, v1, v5

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 95
    .local v10, "a":F
    cmpl-float v11, v10, v4

    const/4 v12, 0x1

    if-lez v11, :cond_0

    mul-float v11, v7, v4

    int-to-float v12, v12

    sub-float/2addr v12, v7

    goto :goto_1

    :cond_0
    mul-float v11, v8, v4

    int-to-float v12, v12

    sub-float/2addr v12, v8

    :goto_1
    mul-float/2addr v12, v10

    add-float/2addr v11, v12

    move v4, v11

    .line 96
    cmpl-float v11, v4, v6

    const/high16 v12, 0x3f800000    # 1.0f

    if-lez v11, :cond_1

    .line 97
    div-float v11, v4, v6

    .line 98
    .local v11, "over":F
    float-to-double v13, v11

    div-float v12, v12, p5

    move v15, v7

    move/from16 v16, v8

    .end local v7    # "atk":F
    .end local v8    # "rel":F
    .local v15, "atk":F
    .local v16, "rel":F
    float-to-double v7, v12

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v7, v6

    div-float v12, v7, v4

    .end local v11    # "over":F
    goto :goto_2

    .line 99
    .end local v15    # "atk":F
    .end local v16    # "rel":F
    .restart local v7    # "atk":F
    .restart local v8    # "rel":F
    :cond_1
    move v15, v7

    move/from16 v16, v8

    .line 96
    .end local v7    # "atk":F
    .end local v8    # "rel":F
    .restart local v15    # "atk":F
    .restart local v16    # "rel":F
    :goto_2
    move v7, v12

    .line 100
    .local v7, "gain":F
    aget v8, v0, v5

    mul-float v11, v7, v3

    mul-float/2addr v8, v11

    aput v8, v0, v5

    .line 101
    aget v8, v1, v5

    mul-float v11, v7, v3

    mul-float/2addr v8, v11

    aput v8, v1, v5

    .line 93
    .end local v7    # "gain":F
    .end local v10    # "a":F
    add-int/lit8 v5, v5, 0x1

    move v7, v15

    move/from16 v8, v16

    goto :goto_0

    .line 103
    .end local v5    # "i":I
    .end local v15    # "atk":F
    .end local v16    # "rel":F
    .local v7, "atk":F
    .restart local v8    # "rel":F
    :cond_2
    return-void
.end method

.method public final db(F)F
    .locals 2
    .param p1, "x"    # F

    .line 354
    const v0, 0x3727c5ac    # 1.0E-5f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    const/high16 v0, -0x3d380000    # -100.0f

    goto :goto_0

    :cond_0
    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method public final deEsser([F[FIF)V
    .locals 18
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "thresholdDb"    # F

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "left"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "right"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 210
    array-length v3, v0

    new-array v3, v3, [F

    .local v3, "hpL":[F
    array-length v4, v1

    new-array v4, v4, [F

    .line 211
    .local v4, "hpR":[F
    const v5, -0x38ecbce3

    int-to-float v6, v2

    div-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    double-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v5, v6, v5

    .line 212
    .local v5, "rc":F
    const/4 v7, 0x0

    .local v7, "lpL":F
    const/4 v8, 0x0

    .line 213
    .local v8, "lpR":F
    const/4 v9, 0x0

    .local v9, "i":I
    array-length v10, v0

    :goto_0
    if-ge v9, v10, :cond_0

    .line 214
    aget v11, v0, v9

    sub-float/2addr v11, v7

    mul-float/2addr v11, v5

    add-float/2addr v7, v11

    aget v11, v1, v9

    sub-float/2addr v11, v8

    mul-float/2addr v11, v5

    add-float/2addr v8, v11

    .line 215
    aget v11, v0, v9

    sub-float/2addr v11, v7

    aput v11, v3, v9

    .line 216
    aget v11, v1, v9

    sub-float/2addr v11, v8

    aput v11, v4, v9

    .line 213
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 218
    .end local v9    # "i":I
    :cond_0
    const/high16 v9, 0x41200000    # 10.0f

    float-to-double v9, v9

    const/high16 v11, 0x41a00000    # 20.0f

    div-float v11, p4, v11

    float-to-double v11, v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    double-to-float v9, v9

    .line 219
    .local v9, "thr":F
    const/4 v10, 0x0

    .line 220
    .local v10, "env":F
    int-to-double v11, v2

    const-wide v13, 0x3f9eb851eb851eb8L    # 0.03

    mul-double/2addr v11, v13

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    div-double/2addr v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    double-to-float v11, v11

    .line 221
    .local v11, "rel":F
    const/4 v12, 0x0

    .local v12, "i":I
    array-length v13, v0

    :goto_1
    if-ge v12, v13, :cond_2

    .line 222
    aget v14, v3, v12

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    aget v15, v4, v12

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    invoke-static {v14, v15}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 223
    .local v14, "a":F
    mul-float v15, v11, v10

    const/4 v6, 0x1

    int-to-float v6, v6

    sub-float v16, v6, v11

    mul-float v16, v16, v14

    add-float v10, v15, v16

    .line 224
    cmpl-float v15, v10, v9

    if-lez v15, :cond_1

    div-float v15, v9, v10

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {v15, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v2

    goto :goto_2

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    .line 225
    .local v2, "g":F
    :goto_2
    aget v15, v0, v12

    aget v16, v3, v12

    sub-float v17, v6, v2

    mul-float v16, v16, v17

    sub-float v15, v15, v16

    aput v15, v0, v12

    .line 226
    aget v15, v1, v12

    aget v16, v4, v12

    sub-float/2addr v6, v2

    mul-float v16, v16, v6

    sub-float v15, v15, v16

    aput v15, v1, v12

    .line 221
    .end local v2    # "g":F
    .end local v14    # "a":F
    add-int/lit8 v12, v12, 0x1

    move/from16 v2, p3

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_1

    .line 228
    .end local v12    # "i":I
    :cond_2
    return-void
.end method

.method public final delay([F[FIFFF)V
    .locals 9
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "delayMs"    # F
    .param p5, "feedback"    # F
    .param p6, "mix"    # F

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    int-to-float v0, p3

    mul-float/2addr v0, p4

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 117
    .local v0, "d":I
    array-length v2, p1

    if-lt v0, v2, :cond_0

    return-void

    .line 118
    :cond_0
    move v2, v0

    .local v2, "i":I
    array-length v3, p1

    :goto_0
    if-ge v2, v3, :cond_1

    .line 119
    aget v4, p1, v2

    sub-int v5, v2, v0

    aget v5, p1, v5

    mul-float/2addr v5, p5

    add-float/2addr v4, v5

    .line 120
    .local v4, "l":F
    aget v5, p2, v2

    sub-int v6, v2, v0

    aget v6, p2, v6

    mul-float/2addr v6, p5

    add-float/2addr v5, v6

    .line 121
    .local v5, "r":F
    aget v6, p1, v2

    int-to-float v7, v1

    sub-float v8, v7, p6

    mul-float/2addr v6, v8

    mul-float v8, v4, p6

    add-float/2addr v6, v8

    aput v6, p1, v2

    .line 122
    aget v6, p2, v2

    sub-float/2addr v7, p6

    mul-float/2addr v6, v7

    mul-float v7, v5, p6

    add-float/2addr v6, v7

    aput v6, p2, v2

    .line 118
    .end local v4    # "l":F
    .end local v5    # "r":F
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 124
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method public final detectSilence([F[FIFI)Ljava/util/List;
    .locals 8
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "thresholdDb"    # F
    .param p5, "minMs"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[FIFI)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/audio/Fx$SilenceSpan;",
            ">;"
        }
    .end annotation

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 277
    const/high16 v0, 0x41200000    # 10.0f

    float-to-double v0, v0

    const/high16 v2, 0x41a00000    # 20.0f

    div-float v2, p4, v2

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 278
    .local v0, "thr":F
    mul-int v1, p3, p5

    div-int/lit16 v1, v1, 0x3e8

    .line 279
    .local v1, "minLen":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 280
    .local v2, "out":Ljava/util/ArrayList;
    const/4 v3, -0x1

    .line 281
    .local v3, "start":I
    const/4 v4, 0x0

    .local v4, "i":I
    array-length v5, p1

    :goto_0
    if-ge v4, v5, :cond_3

    .line 282
    aget v6, p1, v4

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    aget v7, p2, v4

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 283
    .local v6, "a":F
    cmpg-float v7, v6, v0

    if-gez v7, :cond_0

    .line 284
    if-gez v3, :cond_2

    move v3, v4

    goto :goto_1

    .line 285
    :cond_0
    if-ltz v3, :cond_2

    .line 286
    sub-int v7, v4, v3

    if-lt v7, v1, :cond_1

    new-instance v7, Lcom/multitrack/app/audio/Fx$SilenceSpan;

    invoke-direct {v7, v3, v4}, Lcom/multitrack/app/audio/Fx$SilenceSpan;-><init>(II)V

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 287
    :cond_1
    const/4 v3, -0x1

    .line 281
    .end local v6    # "a":F
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 290
    .end local v4    # "i":I
    :cond_3
    if-ltz v3, :cond_4

    array-length v4, p1

    sub-int/2addr v4, v3

    if-lt v4, v1, :cond_4

    new-instance v4, Lcom/multitrack/app/audio/Fx$SilenceSpan;

    array-length v5, p1

    invoke-direct {v4, v3, v5}, Lcom/multitrack/app/audio/Fx$SilenceSpan;-><init>(II)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    :cond_4
    move-object v4, v2

    check-cast v4, Ljava/util/List;

    return-object v4
.end method

.method public final distort([F[FFF)V
    .locals 8
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "drive"    # F
    .param p4, "mix"    # F

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    float-to-double v0, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 250
    .local v0, "norm":F
    const/4 v1, 0x0

    .local v1, "i":I
    array-length v2, p1

    :goto_0
    if-ge v1, v2, :cond_0

    .line 251
    aget v3, p1, v1

    mul-float/2addr v3, p3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v3

    double-to-float v3, v3

    div-float/2addr v3, v0

    .line 252
    .local v3, "l":F
    aget v4, p2, v1

    mul-float/2addr v4, p3

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v4

    double-to-float v4, v4

    div-float/2addr v4, v0

    .line 253
    .local v4, "r":F
    aget v5, p1, v1

    const/4 v6, 0x1

    int-to-float v6, v6

    sub-float v7, v6, p4

    mul-float/2addr v5, v7

    mul-float v7, v3, p4

    add-float/2addr v5, v7

    aput v5, p1, v1

    .line 254
    aget v5, p2, v1

    sub-float/2addr v6, p4

    mul-float/2addr v5, v6

    mul-float v6, v4, p4

    add-float/2addr v5, v6

    aput v5, p2, v1

    .line 250
    .end local v3    # "l":F
    .end local v4    # "r":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 256
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method public final graphicEq([F[FI[F)V
    .locals 16
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "gains"    # [F

    move-object/from16 v0, p4

    const-string v1, "left"

    move-object/from16 v12, p1

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "right"

    move-object/from16 v13, p2

    invoke-static {v13, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "gains"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    const/4 v1, 0x0

    .local v1, "b":I
    sget-object v2, Lcom/multitrack/app/audio/Fx;->GRAPHIC_FREQS:[F

    array-length v14, v2

    :goto_0
    if-ge v1, v14, :cond_2

    .line 133
    array-length v2, v0

    if-ge v1, v2, :cond_0

    aget v2, v0, v1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    move v15, v2

    .line 134
    .local v15, "g":F
    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3d4ccccd    # 0.05f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_1

    .line 135
    sget-object v2, Lcom/multitrack/app/audio/Fx;->GRAPHIC_FREQS:[F

    aget v2, v2, v1

    float-to-double v6, v2

    const-wide v8, 0x3ff6666666666666L    # 1.4

    float-to-double v10, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    invoke-virtual/range {v2 .. v11}, Lcom/multitrack/app/audio/Fx;->applyPeaking([F[FIDDD)V

    .line 132
    .end local v15    # "g":F
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 137
    .end local v1    # "b":I
    :cond_2
    return-void
.end method

.method public final limiter([F[FIFFFF)V
    .locals 23
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "ceilingDb"    # F
    .param p5, "inputBoostDb"    # F
    .param p6, "lookaheadMs"    # F
    .param p7, "releaseMs"    # F

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "left"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "right"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    const/high16 v3, 0x41200000    # 10.0f

    float-to-double v3, v3

    const/high16 v5, 0x41a00000    # 20.0f

    div-float v6, p4, v5

    float-to-double v6, v6

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 40
    .local v6, "ceiling":F
    div-float v5, p5, v5

    float-to-double v7, v5

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-float v3, v3

    .line 41
    .local v3, "boost":F
    int-to-float v4, v2

    mul-float v4, v4, p6

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    float-to-int v4, v4

    const/16 v5, 0x2000

    const/4 v7, 0x1

    invoke-static {v4, v7, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    .line 42
    .local v4, "look":I
    int-to-float v5, v2

    const/high16 v8, 0x3f800000    # 1.0f

    move/from16 v9, p7

    invoke-static {v9, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v10

    mul-float/2addr v5, v10

    float-to-double v10, v5

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v12

    const-wide/high16 v12, -0x4010000000000000L    # -1.0

    div-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    double-to-float v5, v10

    .line 43
    .local v5, "rel":F
    array-length v10, v0

    array-length v11, v1

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 44
    .local v10, "n":I
    if-gtz v10, :cond_0

    return-void

    .line 45
    :cond_0
    new-array v11, v10, [F

    .line 46
    .local v11, "dL":[F
    new-array v12, v10, [F

    .line 47
    .local v12, "dR":[F
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    if-ge v13, v10, :cond_1

    .line 48
    aget v14, v0, v13

    mul-float/2addr v14, v3

    aput v14, v11, v13

    .line 49
    aget v14, v1, v13

    mul-float/2addr v14, v3

    aput v14, v12, v13

    .line 47
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 52
    .end local v13    # "i":I
    :cond_1
    add-int/lit8 v13, v10, 0x1

    new-array v13, v13, [I

    .line 53
    .local v13, "qIdx":[I
    add-int/lit8 v14, v10, 0x1

    new-array v14, v14, [F

    .line 54
    .local v14, "qVal":[F
    const/4 v15, 0x0

    .line 55
    .local v15, "head":I
    const/16 v16, 0x0

    .line 56
    .local v16, "tail":I
    const/high16 v17, 0x3f800000    # 1.0f

    .line 57
    .local v17, "gain":F
    const/16 v18, 0x0

    .local v18, "i":I
    add-int v8, v10, v4

    move/from16 v7, v18

    .end local v18    # "i":I
    .local v7, "i":I
    :goto_1
    if-ge v7, v8, :cond_9

    .line 58
    if-ge v7, v10, :cond_6

    .line 59
    aget v19, v11, v7

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(F)F

    move-result v2

    aget v19, v12, v7

    move/from16 v20, v3

    .end local v3    # "boost":F
    .local v20, "boost":F
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move/from16 v3, v16

    .line 60
    .end local v16    # "tail":I
    .local v2, "peak":F
    .local v3, "tail":I
    :goto_2
    if-le v3, v15, :cond_2

    add-int/lit8 v16, v3, -0x1

    aget v16, v14, v16

    cmpg-float v16, v16, v2

    if-gtz v16, :cond_2

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    .line 61
    :cond_2
    aput v7, v13, v3

    .line 62
    aput v2, v14, v3

    .line 63
    add-int/lit8 v3, v3, 0x1

    .line 64
    :goto_3
    move/from16 v19, v2

    .end local v2    # "peak":F
    .local v19, "peak":F
    aget v2, v13, v15

    sub-int v16, v7, v4

    move/from16 v21, v3

    const/16 v18, 0x1

    .end local v3    # "tail":I
    .local v21, "tail":I
    add-int/lit8 v3, v16, 0x1

    if-ge v2, v3, :cond_3

    add-int/lit8 v15, v15, 0x1

    move/from16 v2, v19

    move/from16 v3, v21

    goto :goto_3

    .line 65
    :cond_3
    aget v2, v14, v15

    .line 66
    .local v2, "maxPeak":F
    cmpl-float v3, v2, v6

    if-lez v3, :cond_4

    div-float v3, v6, v2

    goto :goto_4

    :cond_4
    const/high16 v3, 0x3f800000    # 1.0f

    .line 67
    .local v3, "target":F
    :goto_4
    cmpg-float v16, v3, v17

    if-gez v16, :cond_5

    move/from16 v22, v2

    move/from16 v16, v3

    move/from16 v18, v8

    const/4 v2, 0x1

    goto :goto_5

    :cond_5
    mul-float v16, v5, v17

    move/from16 v22, v2

    move/from16 v18, v8

    const/4 v2, 0x1

    .end local v2    # "maxPeak":F
    .local v22, "maxPeak":F
    int-to-float v8, v2

    sub-float/2addr v8, v5

    mul-float/2addr v8, v3

    add-float v16, v16, v8

    :goto_5
    move/from16 v8, v16

    move/from16 v17, v8

    move/from16 v16, v21

    .end local v17    # "gain":F
    .local v8, "gain":F
    goto :goto_6

    .line 58
    .end local v8    # "gain":F
    .end local v19    # "peak":F
    .end local v20    # "boost":F
    .end local v21    # "tail":I
    .end local v22    # "maxPeak":F
    .local v3, "boost":F
    .restart local v16    # "tail":I
    .restart local v17    # "gain":F
    :cond_6
    move/from16 v20, v3

    move/from16 v18, v8

    const/4 v2, 0x1

    .line 69
    .end local v3    # "boost":F
    .restart local v20    # "boost":F
    :goto_6
    sub-int v3, v7, v4

    .line 70
    .local v3, "src":I
    const/4 v8, 0x0

    if-ltz v3, :cond_7

    if-ge v3, v10, :cond_7

    move v8, v2

    :cond_7
    if-eqz v8, :cond_8

    .line 71
    aget v8, v11, v3

    mul-float v8, v8, v17

    neg-float v2, v6

    invoke-static {v8, v2, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    aput v2, v0, v3

    .line 72
    aget v2, v12, v3

    mul-float v2, v2, v17

    neg-float v8, v6

    invoke-static {v2, v8, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    aput v2, v1, v3

    .line 57
    .end local v3    # "src":I
    :cond_8
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, p3

    move/from16 v8, v18

    move/from16 v3, v20

    goto/16 :goto_1

    .line 75
    .end local v7    # "i":I
    .end local v20    # "boost":F
    .local v3, "boost":F
    :cond_9
    return-void
.end method

.method public final removeSilence([F[FILjava/util/List;)Lkotlin/Pair;
    .locals 18
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "spans"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[FI",
            "Ljava/util/List<",
            "Lcom/multitrack/app/audio/Fx$SilenceSpan;",
            ">;)",
            "Lkotlin/Pair<",
            "Lkotlin/Pair<",
            "[F[F>;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "left"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "right"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "spans"

    move-object/from16 v3, p4

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 301
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static/range {p1 .. p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    array-length v4, v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    return-object v2

    .line 302
    :cond_0
    div-int/lit8 v2, p3, 0x32

    .line 303
    .local v2, "pad":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 304
    .local v4, "keep":Ljava/util/ArrayList;
    const/4 v5, 0x0

    .line 305
    .local v5, "cursor":I
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/multitrack/app/audio/Fx$SilenceSpan;

    .line 306
    .local v7, "s":Lcom/multitrack/app/audio/Fx$SilenceSpan;
    invoke-virtual {v7}, Lcom/multitrack/app/audio/Fx$SilenceSpan;->getStart()I

    move-result v8

    add-int/2addr v8, v2

    array-length v9, v0

    invoke-static {v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v8

    .line 307
    .local v8, "a":I
    invoke-virtual {v7}, Lcom/multitrack/app/audio/Fx$SilenceSpan;->getEnd()I

    move-result v9

    sub-int/2addr v9, v2

    invoke-static {v9, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v9

    .line 308
    .local v9, "b":I
    if-le v8, v5, :cond_1

    invoke-static {v5, v8}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 309
    :cond_1
    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    .end local v7    # "s":Lcom/multitrack/app/audio/Fx$SilenceSpan;
    .end local v8    # "a":I
    .end local v9    # "b":I
    goto :goto_0

    .line 311
    :cond_2
    array-length v6, v0

    if-ge v5, v6, :cond_3

    array-length v6, v0

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 313
    :cond_3
    const/4 v6, 0x0

    .line 314
    .local v6, "total":I
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlin/ranges/IntRange;

    .local v8, "r":Lkotlin/ranges/IntRange;
    invoke-virtual {v8}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v10

    invoke-virtual {v8}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v11

    sub-int/2addr v10, v11

    add-int/2addr v10, v9

    add-int/2addr v6, v10

    .end local v8    # "r":Lkotlin/ranges/IntRange;
    goto :goto_1

    .line 315
    :cond_4
    new-array v7, v6, [F

    .local v7, "nl":[F
    new-array v8, v6, [F

    .line 316
    .local v8, "nr":[F
    const/4 v10, 0x0

    .line 317
    .local v10, "w":I
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lkotlin/ranges/IntRange;

    .line 318
    .local v12, "r":Lkotlin/ranges/IntRange;
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v13

    .local v13, "i":I
    invoke-virtual {v12}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v14

    if-gt v13, v14, :cond_5

    .line 319
    :goto_2
    aget v15, v0, v13

    aput v15, v7, v10

    aget v15, v1, v13

    aput v15, v8, v10

    add-int/2addr v10, v9

    .line 318
    if-eq v13, v14, :cond_5

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 323
    .end local v12    # "r":Lkotlin/ranges/IntRange;
    .end local v13    # "i":I
    :cond_6
    div-int/lit8 v11, p3, 0x64

    invoke-static {v11, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v11

    .line 324
    .local v11, "fade":I
    const/4 v12, 0x0

    .line 325
    .local v12, "pos":I
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lkotlin/ranges/IntRange;

    .line 326
    .local v14, "r":Lkotlin/ranges/IntRange;
    invoke-virtual {v14}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v15

    invoke-virtual {v14}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v16

    sub-int v15, v15, v16

    add-int/2addr v15, v9

    .line 327
    .local v15, "len":I
    const/16 v16, 0x0

    .local v16, "i":I
    invoke-static {v11, v15}, Ljava/lang/Math;->min(II)I

    move-result v9

    move/from16 v0, v16

    .end local v16    # "i":I
    .local v0, "i":I
    :goto_4
    if-ge v0, v9, :cond_7

    .line 328
    int-to-float v1, v0

    move/from16 v16, v2

    .end local v2    # "pad":I
    .local v16, "pad":I
    int-to-float v2, v11

    div-float/2addr v1, v2

    .line 329
    .local v1, "g":F
    add-int v2, v12, v0

    aget v17, v7, v2

    mul-float v17, v17, v1

    aput v17, v7, v2

    .line 330
    add-int v2, v12, v0

    aget v17, v8, v2

    mul-float v17, v17, v1

    aput v17, v8, v2

    .line 327
    .end local v1    # "g":F
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p2

    move/from16 v2, v16

    goto :goto_4

    .end local v16    # "pad":I
    .restart local v2    # "pad":I
    :cond_7
    move/from16 v16, v2

    .line 332
    .end local v0    # "i":I
    .end local v2    # "pad":I
    .restart local v16    # "pad":I
    add-int/2addr v12, v15

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v9, 0x1

    .end local v14    # "r":Lkotlin/ranges/IntRange;
    .end local v15    # "len":I
    goto :goto_3

    .line 334
    .end local v16    # "pad":I
    .restart local v2    # "pad":I
    :cond_8
    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method public final stereoWiden([F[FF)V
    .locals 6
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "amount"    # F

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    const/4 v0, 0x0

    .local v0, "i":I
    array-length v1, p1

    :goto_0
    if-ge v0, v1, :cond_0

    .line 238
    aget v2, p1, v0

    aget v3, p2, v0

    add-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 239
    .local v2, "m":F
    aget v4, p1, v0

    aget v5, p2, v0

    sub-float/2addr v4, v5

    mul-float/2addr v4, v3

    mul-float/2addr v4, p3

    .line 240
    .local v4, "s":F
    add-float v3, v2, v4

    aput v3, p1, v0

    .line 241
    sub-float v3, v2, v4

    aput v3, p2, v0

    .line 237
    .end local v2    # "m":F
    .end local v4    # "s":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 243
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public final stretch([F[FF)Lkotlin/Pair;
    .locals 12
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "ratio"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[FF)",
            "Lkotlin/Pair<",
            "[F[F>;"
        }
    .end annotation

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 341
    array-length v0, p1

    int-to-float v0, v0

    div-float/2addr v0, p3

    float-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 342
    .local v0, "n":I
    new-array v2, v0, [F

    .local v2, "nl":[F
    new-array v3, v0, [F

    .line 343
    .local v3, "nr":[F
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v0, :cond_0

    .line 344
    int-to-float v5, v4

    mul-float/2addr v5, p3

    array-length v6, p1

    sub-int/2addr v6, v1

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-static {v5, v7, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    .line 345
    .local v5, "src":F
    float-to-int v6, v5

    .local v6, "i0":I
    add-int/lit8 v7, v6, 0x1

    array-length v8, p1

    sub-int/2addr v8, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 346
    .local v7, "i1":I
    int-to-float v8, v6

    sub-float v8, v5, v8

    .line 347
    .local v8, "t":F
    aget v9, p1, v6

    int-to-float v10, v1

    sub-float v11, v10, v8

    mul-float/2addr v9, v11

    aget v11, p1, v7

    mul-float/2addr v11, v8

    add-float/2addr v9, v11

    aput v9, v2, v4

    .line 348
    aget v9, p2, v6

    sub-float/2addr v10, v8

    mul-float/2addr v9, v10

    aget v10, p2, v7

    mul-float/2addr v10, v8

    add-float/2addr v9, v10

    aput v9, v3, v4

    .line 343
    .end local v5    # "src":F
    .end local v6    # "i0":I
    .end local v7    # "i1":I
    .end local v8    # "t":F
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 350
    .end local v4    # "i":I
    :cond_0
    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    return-object v1
.end method

.method public final tremolo([F[FIFF)V
    .locals 6
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "rateHz"    # F
    .param p5, "depth"    # F

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    const/4 v0, 0x0

    .local v0, "i":I
    array-length v1, p1

    :goto_0
    if-ge v0, v1, :cond_0

    .line 199
    int-to-double v2, v0

    int-to-double v4, p3

    div-double/2addr v2, v4

    float-to-double v4, p4

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    .line 200
    .local v2, "lfo":D
    double-to-float v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    sub-float/2addr v5, v4

    mul-float/2addr v5, p5

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v5

    .line 201
    .local v4, "g":F
    aget v5, p1, v0

    mul-float/2addr v5, v4

    aput v5, p1, v0

    .line 202
    aget v5, p2, v0

    mul-float/2addr v5, v4

    aput v5, p2, v0

    .line 198
    .end local v2    # "lfo":D
    .end local v4    # "g":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 204
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public final vocalEnhance([F[FI)V
    .locals 14
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I

    const-string v0, "left"

    move-object v12, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    move-object/from16 v13, p2

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 260
    const-wide v7, 0x3ff199999999999aL    # 1.1

    const-wide/high16 v9, 0x4008000000000000L    # 3.0

    const-wide v5, 0x40a3880000000000L    # 2500.0

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    invoke-virtual/range {v1 .. v10}, Lcom/multitrack/app/audio/Fx;->applyPeaking([F[FIDDD)V

    .line 261
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    const-wide v5, 0x40bf400000000000L    # 8000.0

    invoke-virtual/range {v1 .. v10}, Lcom/multitrack/app/audio/Fx;->applyPeaking([F[FIDDD)V

    .line 262
    const/16 v10, 0x80

    const/4 v11, 0x0

    const/high16 v5, -0x3e600000    # -20.0f

    const/high16 v6, 0x40200000    # 2.5f

    const/high16 v7, 0x41000000    # 8.0f

    const/high16 v8, 0x43160000    # 150.0f

    const/4 v9, 0x0

    invoke-static/range {v1 .. v11}, Lcom/multitrack/app/audio/Fx;->compressor$default(Lcom/multitrack/app/audio/Fx;[F[FIFFFFFILjava/lang/Object;)V

    .line 263
    return-void
.end method
