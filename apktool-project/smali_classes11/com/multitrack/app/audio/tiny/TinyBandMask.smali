.class public final Lcom/multitrack/app/audio/tiny/TinyBandMask;
.super Ljava/lang/Object;
.source "TinyBandMask.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/tiny/TinyBandMask$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0019\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\t\u0008\u0007\u0018\u0000 72\u00020\u0001:\u00017B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0010\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\u0003H\u0002J.\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\t2\u0006\u00101\u001a\u00020\t2\u0006\u00102\u001a\u00020\u00032\u0006\u00103\u001a\u00020\t2\u0006\u00104\u001a\u00020\tJ\u0006\u00105\u001a\u00020/J\u0008\u00106\u001a\u00020/H\u0002R\u000e\u0010\u0007\u001a\u00020\u0003X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0003X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00068"
    }
    d2 = {
        "Lcom/multitrack/app/audio/tiny/TinyBandMask;",
        "",
        "sampleRate",
        "",
        "strength",
        "",
        "(IF)V",
        "bandCount",
        "bandGain",
        "",
        "bandOf",
        "",
        "bandWeight",
        "bins",
        "consumed",
        "",
        "energyAvg",
        "fft",
        "Lcom/multitrack/app/audio/Fft;",
        "floorPsd",
        "frameCount",
        "gain",
        "imL",
        "imR",
        "magL",
        "magR",
        "noiseFrac",
        "olaL",
        "olaR",
        "outL",
        "outR",
        "outRead",
        "outWrite",
        "prefix",
        "psd",
        "pushed",
        "reL",
        "reR",
        "ringL",
        "ringR",
        "skirt",
        "smoothed",
        "window",
        "isTonal",
        "",
        "b",
        "process",
        "",
        "left",
        "right",
        "n",
        "dstL",
        "dstR",
        "reset",
        "runFrame",
        "Companion",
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

.field private static final BANDS:I = 0x18

.field public static final Companion:Lcom/multitrack/app/audio/tiny/TinyBandMask$Companion;

.field public static final DEFAULT_STRENGTH:F = 0.5f

.field public static final HOP:I = 0x100

.field public static final LATENCY:I = 0x300

.field private static final NOISE_FRAC:F = 0.25f

.field public static final N_FFT:I = 0x400

.field private static final OLA_NORM:F = 0.6666667f

.field private static final OUT_MASK:J = 0x3fffL

.field private static final OUT_Q:I = 0x4000

.field private static final REF_DECAY:F = 0.9995f

.field private static final RING:I = 0x8000

.field private static final RING_MASK:J = 0x7fffL

.field private static final SKIRT:I = 0x8

.field private static final TONAL_RATIO:F = 4.0f


# instance fields
.field private final bandCount:I

.field private final bandGain:[F

.field private final bandOf:[I

.field private final bandWeight:[F

.field private final bins:I

.field private consumed:J

.field private energyAvg:F

.field private final fft:Lcom/multitrack/app/audio/Fft;

.field private final floorPsd:[F

.field private frameCount:I

.field private final gain:[F

.field private final imL:[F

.field private final imR:[F

.field private final magL:[F

.field private final magR:[F

.field private final noiseFrac:F

.field private final olaL:[F

.field private final olaR:[F

.field private final outL:[F

.field private final outR:[F

.field private outRead:J

.field private outWrite:J

.field private final prefix:[F

.field private final psd:[F

.field private pushed:J

.field private final reL:[F

.field private final reR:[F

.field private final ringL:[F

.field private final ringR:[F

.field private final sampleRate:I

.field private final skirt:[F

.field private final smoothed:[F

.field private final strength:F

.field private final window:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/audio/tiny/TinyBandMask$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/tiny/TinyBandMask$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->Companion:Lcom/multitrack/app/audio/tiny/TinyBandMask$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->$stable:I

    return-void
.end method

.method public constructor <init>(IF)V
    .locals 11
    .param p1, "sampleRate"    # I
    .param p2, "strength"    # F

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->sampleRate:I

    .line 45
    iput p2, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->strength:F

    .line 48
    new-instance v0, Lcom/multitrack/app/audio/Fft;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/Fft;-><init>(I)V

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->fft:Lcom/multitrack/app/audio/Fft;

    .line 51
    new-array v0, v1, [F

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    .line 52
    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v6, v3

    mul-double/2addr v6, v4

    int-to-double v4, v1

    div-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    sub-float/2addr v5, v4

    aput v5, v0, v3

    add-int/lit8 v3, v3, 0x1

    .line 51
    goto :goto_0

    :cond_0
    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->window:[F

    .line 55
    const/16 v0, 0x201

    iput v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    .line 56
    const/16 v0, 0x18

    iput v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    .line 57
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandOf:[I

    .line 58
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandWeight:[F

    .line 59
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandGain:[F

    .line 62
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    .line 63
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imL:[F

    .line 64
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    .line 65
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imR:[F

    .line 66
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magL:[F

    .line 67
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magR:[F

    .line 68
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    .line 69
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->gain:[F

    .line 70
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->smoothed:[F

    .line 71
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->skirt:[F

    .line 72
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    .line 82
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    new-array v3, v0, [F

    move v4, v2

    :goto_1
    if-ge v4, v0, :cond_1

    const v5, 0x3089705f    # 1.0E-9f

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    iput-object v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->floorPsd:[F

    .line 86
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaL:[F

    .line 87
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaR:[F

    .line 90
    const v0, 0x8000

    new-array v3, v0, [F

    iput-object v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringL:[F

    .line 91
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringR:[F

    .line 96
    const/16 v0, 0x4000

    new-array v3, v0, [F

    iput-object v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outL:[F

    .line 97
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outR:[F

    .line 108
    const v0, 0x3f19999a    # 0.6f

    iget v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->strength:F

    mul-float/2addr v3, v0

    const v0, 0x3f4ccccd    # 0.8f

    add-float/2addr v3, v0

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr v3, v0

    iput v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->noiseFrac:F

    .line 111
    nop

    .line 113
    iget v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->sampleRate:I

    int-to-float v0, v0

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v0, v3

    const/high16 v3, 0x467a0000    # 16000.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 114
    .local v0, "fHi":F
    iget v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    add-int/lit8 v3, v3, 0x1

    new-array v3, v3, [I

    .line 115
    .local v3, "edges":[I
    const/4 v4, 0x1

    .local v4, "i":I
    iget v5, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    if-gt v4, v5, :cond_2

    .line 116
    :goto_2
    const/high16 v6, 0x425c0000    # 55.0f

    div-float v7, v0, v6

    float-to-double v7, v7

    int-to-float v9, v4

    iget v10, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    float-to-double v9, v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v7, v6

    .line 117
    .local v7, "f":F
    iget v6, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->sampleRate:I

    int-to-float v6, v6

    div-float v6, v7, v6

    int-to-float v8, v1

    mul-float/2addr v6, v8

    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    iget v8, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    add-int/lit8 v8, v8, -0x1

    invoke-static {v6, v2, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    aput v6, v3, v4

    .line 115
    .end local v7    # "f":F
    if-eq v4, v5, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 119
    .end local v4    # "i":I
    :cond_2
    const/4 v1, 0x1

    .local v1, "i":I
    iget v2, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    if-gt v1, v2, :cond_4

    :goto_3
    aget v4, v3, v1

    add-int/lit8 v5, v1, -0x1

    aget v5, v3, v5

    if-gt v4, v5, :cond_3

    add-int/lit8 v4, v1, -0x1

    aget v4, v3, v4

    add-int/lit8 v4, v4, 0x1

    aput v4, v3, v1

    :cond_3
    if-eq v1, v2, :cond_4

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 120
    .end local v1    # "i":I
    :cond_4
    const/4 v1, 0x0

    .local v1, "b":I
    iget v2, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_4
    if-ge v1, v2, :cond_6

    .line 121
    const/4 v4, 0x0

    .line 122
    .local v4, "band":I
    :goto_5
    iget v5, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_5

    add-int/lit8 v5, v4, 0x1

    aget v5, v3, v5

    if-lt v1, v5, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 123
    :cond_5
    iget-object v5, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandOf:[I

    aput v4, v5, v1

    .line 120
    .end local v4    # "band":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 125
    .end local v0    # "fHi":F
    .end local v1    # "b":I
    .end local v3    # "edges":[I
    :cond_6
    nop

    .line 42
    return-void
.end method

.method public synthetic constructor <init>(IFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 42
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 45
    const/high16 p2, 0x3f000000    # 0.5f

    .line 42
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/audio/tiny/TinyBandMask;-><init>(IF)V

    .line 346
    return-void
.end method

.method private final isTonal(I)Z
    .locals 3
    .param p1, "b"    # I

    .line 172
    iget-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->skirt:[F

    aget v0, v0, p1

    const v1, 0x2b8cbccc    # 1.0E-12f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->smoothed:[F

    aget v0, v0, p1

    iget-object v1, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->skirt:[F

    aget v1, v1, p1

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final runFrame()V
    .locals 21

    .line 177
    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->consumed:J

    .line 180
    .local v1, "base":J
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/16 v4, 0x400

    const/4 v5, 0x0

    if-ge v3, v4, :cond_0

    .line 181
    int-to-long v6, v3

    add-long/2addr v6, v1

    const-wide/16 v8, 0x7fff

    and-long/2addr v6, v8

    long-to-int v4, v6

    .line 182
    .local v4, "idx":I
    iget-object v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->window:[F

    aget v6, v6, v3

    .line 183
    .local v6, "w":F
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringL:[F

    aget v8, v8, v4

    mul-float/2addr v8, v6

    aput v8, v7, v3

    .line 184
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imL:[F

    aput v5, v7, v3

    .line 185
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringR:[F

    aget v8, v8, v4

    mul-float/2addr v8, v6

    aput v8, v7, v3

    .line 186
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imR:[F

    aput v5, v7, v3

    .line 180
    .end local v4    # "idx":I
    .end local v6    # "w":F
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 188
    .end local v3    # "i":I
    :cond_0
    iget-object v3, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imL:[F

    invoke-virtual {v3, v6, v7}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    .line 189
    iget-object v3, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imR:[F

    invoke-virtual {v3, v6, v7}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    .line 190
    const/4 v3, 0x0

    .local v3, "b":I
    iget v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_1
    if-ge v3, v6, :cond_1

    .line 191
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magL:[F

    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    aget v8, v8, v3

    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    aget v9, v9, v3

    mul-float/2addr v8, v9

    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imL:[F

    aget v9, v9, v3

    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imL:[F

    aget v10, v10, v3

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v8, v8

    aput v8, v7, v3

    .line 192
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magR:[F

    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    aget v8, v8, v3

    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    aget v9, v9, v3

    mul-float/2addr v8, v9

    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imR:[F

    aget v9, v9, v3

    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imR:[F

    aget v10, v10, v3

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v8, v8

    aput v8, v7, v3

    .line 190
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 195
    .end local v3    # "b":I
    :cond_1
    const/4 v3, 0x0

    .line 196
    .local v3, "frameEnergy":F
    const/4 v6, 0x0

    .local v6, "b":I
    iget v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_2
    const/high16 v8, 0x3f000000    # 0.5f

    if-ge v6, v7, :cond_2

    .line 197
    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magL:[F

    aget v9, v9, v6

    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magL:[F

    aget v10, v10, v6

    mul-float/2addr v9, v10

    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magR:[F

    aget v10, v10, v6

    iget-object v11, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->magR:[F

    aget v11, v11, v6

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    mul-float/2addr v9, v8

    .line 198
    .local v9, "p":F
    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    aput v9, v8, v6

    .line 199
    add-float/2addr v3, v9

    .line 196
    .end local v9    # "p":F
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 201
    .end local v6    # "b":I
    :cond_2
    iget v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->energyAvg:F

    cmpg-float v6, v6, v5

    const v7, 0x3f666666    # 0.9f

    if-gtz v6, :cond_3

    move v6, v3

    goto :goto_3

    :cond_3
    iget v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->energyAvg:F

    mul-float/2addr v6, v7

    const v9, 0x3dcccccd    # 0.1f

    mul-float/2addr v9, v3

    add-float/2addr v6, v9

    :goto_3
    iput v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->energyAvg:F

    .line 202
    iget v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->energyAvg:F

    cmpl-float v6, v6, v5

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-lez v6, :cond_4

    iget v6, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->energyAvg:F

    const/high16 v11, 0x40c00000    # 6.0f

    mul-float/2addr v6, v11

    cmpl-float v6, v3, v6

    if-lez v6, :cond_4

    move v6, v10

    goto :goto_4

    :cond_4
    move v6, v9

    .line 205
    .local v6, "transient":Z
    :goto_4
    const/4 v11, 0x0

    .line 206
    .local v11, "acc":F
    const/4 v12, 0x0

    .local v12, "b":I
    iget v13, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_5
    if-ge v12, v13, :cond_5

    .line 207
    iget-object v14, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    aput v11, v14, v12

    .line 208
    iget-object v14, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    aget v14, v14, v12

    add-float/2addr v11, v14

    .line 206
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 210
    .end local v12    # "b":I
    :cond_5
    iget-object v12, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    iget v13, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    aput v11, v12, v13

    .line 211
    const/4 v12, 0x0

    .restart local v12    # "b":I
    iget v13, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_6
    if-ge v12, v13, :cond_9

    .line 212
    add-int/lit8 v14, v12, -0x1

    invoke-static {v14, v9}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 213
    .local v14, "lo1":I
    add-int/lit8 v15, v12, 0x1

    iget v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    sub-int/2addr v8, v10

    invoke-static {v15, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 214
    .local v8, "hi1":I
    iget-object v15, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    add-int/lit8 v16, v8, 0x1

    aget v15, v15, v16

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    aget v7, v7, v14

    sub-float/2addr v15, v7

    .line 215
    .local v15, "s3":F
    const/4 v7, 0x0

    .line 216
    .local v7, "ws":F
    const/16 v17, 0x0

    .line 217
    .local v17, "wc":I
    add-int/lit8 v4, v12, -0x8

    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 218
    .local v4, "lo2":I
    add-int/lit8 v9, v12, -0x2

    .line 219
    .local v9, "hi2":I
    if-lt v9, v4, :cond_6

    iget-object v5, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    add-int/lit8 v18, v9, 0x1

    aget v5, v5, v18

    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    aget v10, v10, v4

    sub-float/2addr v5, v10

    add-float/2addr v7, v5

    sub-int v5, v9, v4

    const/4 v10, 0x1

    add-int/2addr v5, v10

    add-int v17, v17, v5

    .line 220
    :cond_6
    add-int/lit8 v5, v12, 0x2

    .line 221
    .local v5, "lo3":I
    add-int/lit8 v10, v12, 0x8

    move-wide/from16 v19, v1

    .end local v1    # "base":J
    .local v19, "base":J
    iget v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 222
    .local v1, "hi3":I
    if-lt v1, v5, :cond_7

    iget-object v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    add-int/lit8 v10, v1, 0x1

    aget v2, v2, v10

    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->prefix:[F

    aget v10, v10, v5

    sub-float/2addr v2, v10

    add-float/2addr v7, v2

    sub-int v2, v1, v5

    const/4 v10, 0x1

    add-int/2addr v2, v10

    add-int v17, v17, v2

    :cond_7
    move/from16 v2, v17

    .line 223
    .end local v17    # "wc":I
    .local v2, "wc":I
    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->smoothed:[F

    aput v15, v10, v12

    .line 224
    iget-object v10, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->skirt:[F

    if-lez v2, :cond_8

    move/from16 v17, v1

    .end local v1    # "hi3":I
    .local v17, "hi3":I
    int-to-float v1, v2

    div-float v1, v7, v1

    goto :goto_7

    .end local v17    # "hi3":I
    .restart local v1    # "hi3":I
    :cond_8
    move/from16 v17, v1

    .end local v1    # "hi3":I
    .restart local v17    # "hi3":I
    move v1, v15

    :goto_7
    aput v1, v10, v12

    .line 211
    .end local v2    # "wc":I
    .end local v4    # "lo2":I
    .end local v5    # "lo3":I
    .end local v7    # "ws":F
    .end local v8    # "hi1":I
    .end local v9    # "hi2":I
    .end local v14    # "lo1":I
    .end local v15    # "s3":F
    .end local v17    # "hi3":I
    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v1, v19

    const/16 v4, 0x400

    const/4 v5, 0x0

    const v7, 0x3f666666    # 0.9f

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x0

    const/4 v10, 0x1

    goto/16 :goto_6

    .end local v19    # "base":J
    .local v1, "base":J
    :cond_9
    move-wide/from16 v19, v1

    .line 230
    .end local v1    # "base":J
    .end local v12    # "b":I
    .restart local v19    # "base":J
    iget v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->frameCount:I

    const/4 v10, 0x1

    add-int/2addr v1, v10

    iput v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->frameCount:I

    .line 231
    const/4 v1, 0x0

    .local v1, "b":I
    iget v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_8
    if-ge v1, v2, :cond_c

    .line 232
    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->floorPsd:[F

    iget v5, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->frameCount:I

    if-ne v5, v10, :cond_a

    iget-object v5, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    aget v5, v5, v1

    goto :goto_9

    :cond_a
    iget-object v5, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    aget v5, v5, v1

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->floorPsd:[F

    aget v7, v7, v1

    const v8, 0x3f7fdf3b    # 0.9995f

    mul-float/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    :goto_9
    aput v5, v4, v1

    .line 236
    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/tiny/TinyBandMask;->isTonal(I)Z

    move-result v4

    if-eqz v4, :cond_b

    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->floorPsd:[F

    iget-object v5, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->floorPsd:[F

    aget v5, v5, v1

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    aget v7, v7, v1

    const v8, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    aput v5, v4, v1

    .line 231
    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 240
    .end local v1    # "b":I
    :cond_c
    const/4 v1, 0x0

    .restart local v1    # "b":I
    iget v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_a
    const v4, 0x2b8cbccc    # 1.0E-12f

    const/high16 v5, 0x3f800000    # 1.0f

    if-ge v1, v2, :cond_d

    .line 241
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->floorPsd:[F

    aget v7, v7, v1

    iget v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->noiseFrac:F

    mul-float/2addr v7, v8

    add-float/2addr v7, v4

    .line 242
    .local v7, "noise":F
    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    aget v4, v4, v1

    div-float/2addr v4, v7

    .line 243
    .local v4, "post":F
    sub-float v8, v4, v5

    const/4 v9, 0x0

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 244
    .local v8, "prior":F
    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->gain:[F

    add-float/2addr v5, v8

    div-float v5, v8, v5

    aput v5, v9, v1

    .line 240
    .end local v4    # "post":F
    .end local v7    # "noise":F
    .end local v8    # "prior":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 248
    .end local v1    # "b":I
    :cond_d
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandWeight:[F

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 249
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandGain:[F

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 250
    const/4 v1, 0x0

    .restart local v1    # "b":I
    iget v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_b
    if-ge v1, v2, :cond_e

    .line 251
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandOf:[I

    aget v7, v7, v1

    .line 252
    .local v7, "band":I
    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->psd:[F

    aget v8, v8, v1

    add-float/2addr v8, v4

    .line 253
    .local v8, "w":F
    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandWeight:[F

    aget v12, v9, v7

    add-float/2addr v12, v8

    aput v12, v9, v7

    .line 254
    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandGain:[F

    aget v12, v9, v7

    iget-object v13, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->gain:[F

    aget v13, v13, v1

    mul-float/2addr v13, v8

    add-float/2addr v12, v13

    aput v12, v9, v7

    .line 250
    .end local v7    # "band":I
    .end local v8    # "w":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 256
    .end local v1    # "b":I
    :cond_e
    const/4 v1, 0x0

    .local v1, "i":I
    iget v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandCount:I

    :goto_c
    if-ge v1, v2, :cond_10

    .line 257
    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandGain:[F

    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandWeight:[F

    aget v8, v8, v1

    cmpl-float v8, v8, v4

    if-lez v8, :cond_f

    iget-object v8, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandGain:[F

    aget v8, v8, v1

    iget-object v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandWeight:[F

    aget v9, v9, v1

    div-float/2addr v8, v9

    goto :goto_d

    :cond_f
    move v8, v5

    :goto_d
    aput v8, v7, v1

    .line 256
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 261
    .end local v1    # "i":I
    :cond_10
    const/4 v1, 0x0

    .local v1, "b":I
    iget v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bins:I

    :goto_e
    if-ge v1, v2, :cond_17

    .line 262
    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandGain:[F

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->bandOf:[I

    aget v7, v7, v1

    aget v4, v4, v7

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v4, v7

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->gain:[F

    aget v7, v7, v1

    const v8, 0x3e99999a    # 0.3f

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    .line 263
    .local v4, "mixed":F
    iget v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->strength:F

    sub-float v8, v5, v4

    mul-float/2addr v7, v8

    sub-float v7, v5, v7

    .line 269
    .local v7, "g":F
    int-to-float v8, v1

    iget v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->sampleRate:I

    int-to-float v9, v9

    mul-float/2addr v8, v9

    const/16 v9, 0x400

    int-to-float v12, v9

    div-float/2addr v8, v12

    .line 274
    .local v8, "freq":F
    iget v9, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->strength:F

    const v12, 0x3f666666    # 0.9f

    cmpl-float v9, v9, v12

    if-ltz v9, :cond_11

    move v9, v10

    goto :goto_f

    :cond_11
    const/4 v9, 0x0

    .line 275
    .local v9, "denoiseMode":Z
    :goto_f
    nop

    .line 277
    const/high16 v12, 0x42f00000    # 120.0f

    cmpg-float v12, v8, v12

    if-gez v12, :cond_13

    if-eqz v9, :cond_12

    const v12, 0x3f4ccccd    # 0.8f

    goto :goto_10

    :cond_12
    const v12, 0x3f733333    # 0.95f

    :goto_10
    invoke-static {v7, v12}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v12, 0x3f666666    # 0.9f

    goto :goto_12

    .line 278
    :cond_13
    const v12, 0x460ca000    # 9000.0f

    cmpl-float v12, v8, v12

    if-lez v12, :cond_15

    if-eqz v9, :cond_14

    const v12, 0x3f0ccccd    # 0.55f

    goto :goto_11

    :cond_14
    const v12, 0x3f6147ae    # 0.88f

    :goto_11
    invoke-static {v7, v12}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v12, 0x3f666666    # 0.9f

    goto :goto_12

    .line 280
    :cond_15
    if-eqz v6, :cond_16

    const v12, 0x3f666666    # 0.9f

    invoke-static {v7, v12}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto :goto_12

    :cond_16
    const v12, 0x3f666666    # 0.9f

    .line 282
    :goto_12
    const/high16 v13, 0x3f000000    # 0.5f

    invoke-static {v7, v13, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    .line 283
    iget-object v14, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->gain:[F

    aput v7, v14, v1

    .line 285
    iget-object v14, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    aget v15, v14, v1

    mul-float/2addr v15, v7

    aput v15, v14, v1

    .line 286
    iget-object v14, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imL:[F

    aget v15, v14, v1

    mul-float/2addr v15, v7

    aput v15, v14, v1

    .line 287
    iget-object v14, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    aget v15, v14, v1

    mul-float/2addr v15, v7

    aput v15, v14, v1

    .line 288
    iget-object v14, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imR:[F

    aget v15, v14, v1

    mul-float/2addr v15, v7

    aput v15, v14, v1

    .line 261
    .end local v4    # "mixed":F
    .end local v7    # "g":F
    .end local v8    # "freq":F
    .end local v9    # "denoiseMode":Z
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_e

    .line 292
    .end local v1    # "b":I
    :cond_17
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imL:[F

    invoke-virtual {v1, v2, v4}, Lcom/multitrack/app/audio/Fft;->inverse([F[F)V

    .line 293
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->imR:[F

    invoke-virtual {v1, v2, v4}, Lcom/multitrack/app/audio/Fft;->inverse([F[F)V

    .line 294
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_13
    const/16 v2, 0x400

    if-ge v1, v2, :cond_18

    .line 295
    iget-object v2, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->window:[F

    aget v2, v2, v1

    .line 296
    .local v2, "w":F
    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaL:[F

    aget v5, v4, v1

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reL:[F

    aget v7, v7, v1

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    aput v5, v4, v1

    .line 297
    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaR:[F

    aget v5, v4, v1

    iget-object v7, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reR:[F

    aget v7, v7, v1

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    aput v5, v4, v1

    .line 294
    .end local v2    # "w":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 301
    .end local v1    # "i":I
    :cond_18
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_14
    const/16 v2, 0x100

    if-ge v1, v2, :cond_19

    .line 302
    iget-wide v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outWrite:J

    const-wide/16 v7, 0x3fff

    and-long/2addr v4, v7

    long-to-int v2, v4

    .line 303
    .local v2, "k":I
    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outL:[F

    iget-object v5, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaL:[F

    aget v5, v5, v1

    const v7, 0x3f2aaaab

    mul-float/2addr v5, v7

    aput v5, v4, v2

    .line 304
    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outR:[F

    iget-object v5, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaR:[F

    aget v5, v5, v1

    mul-float/2addr v5, v7

    aput v5, v4, v2

    .line 305
    iget-wide v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outWrite:J

    const-wide/16 v7, 0x1

    add-long/2addr v4, v7

    iput-wide v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outWrite:J

    .line 301
    .end local v2    # "k":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 307
    .end local v1    # "i":I
    :cond_19
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaL:[F

    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaL:[F

    const/16 v5, 0x300

    const/4 v7, 0x0

    invoke-static {v1, v2, v4, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 308
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaR:[F

    iget-object v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaR:[F

    invoke-static {v1, v2, v4, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 309
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaL:[F

    const/16 v4, 0x400

    const/4 v7, 0x0

    invoke-static {v1, v5, v4, v7}, Ljava/util/Arrays;->fill([FIIF)V

    .line 310
    iget-object v1, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaR:[F

    invoke-static {v1, v5, v4, v7}, Ljava/util/Arrays;->fill([FIIF)V

    .line 312
    iget-wide v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->consumed:J

    int-to-long v1, v2

    add-long/2addr v4, v1

    iput-wide v4, v0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->consumed:J

    .line 313
    return-void
.end method


# virtual methods
.method public final process([F[FI[F[F)V
    .locals 7
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "n"    # I
    .param p4, "dstL"    # [F
    .param p5, "dstR"    # [F

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dstL"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dstR"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    # 4.2.0：后台直接拷贝原始 PCM，不跑 2x1024 FFT / 逐帧 sqrt；回前台恢复并清一次旧缓存
    invoke-static {}, Lcom/cyril/app/CyrPlaybackPerf;->skipMaskInBackground()Z

    move-result v0

    if-eqz v0, :cond_cyr_mask_run

    const/4 v0, 0x0

    invoke-static {p1, v0, p4, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p2, v0, p5, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_cyr_mask_run
    invoke-static {}, Lcom/cyril/app/CyrPlaybackPerf;->consumeMaskReset()Z

    move-result v0

    if-eqz v0, :cond_cyr_mask_go

    invoke-virtual {p0}, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reset()V

    :cond_cyr_mask_go
    .line 129
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const-wide/16 v1, 0x1

    if-ge v0, p3, :cond_0

    .line 130
    iget-wide v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->pushed:J

    const-wide/16 v5, 0x7fff

    and-long/2addr v3, v5

    long-to-int v3, v3

    .line 131
    .local v3, "idx":I
    iget-object v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringL:[F

    aget v5, p1, v0

    aput v5, v4, v3

    .line 132
    iget-object v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringR:[F

    aget v5, p2, v0

    aput v5, v4, v3

    .line 133
    iget-wide v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->pushed:J

    add-long/2addr v4, v1

    iput-wide v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->pushed:J

    .line 129
    .end local v3    # "idx":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 135
    .end local v0    # "i":I
    :cond_0
    :goto_1
    iget-wide v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->pushed:J

    iget-wide v5, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->consumed:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x400

    cmp-long v0, v3, v5

    if-ltz v0, :cond_1

    invoke-direct {p0}, Lcom/multitrack/app/audio/tiny/TinyBandMask;->runFrame()V

    goto :goto_1

    .line 137
    :cond_1
    const/4 v0, 0x0

    .line 138
    .restart local v0    # "i":I
    :goto_2
    if-ge v0, p3, :cond_3

    .line 139
    iget-wide v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outRead:J

    iget-wide v5, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outWrite:J

    cmp-long v3, v3, v5

    if-gez v3, :cond_2

    .line 140
    iget-wide v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outRead:J

    const-wide/16 v5, 0x3fff

    and-long/2addr v3, v5

    long-to-int v3, v3

    .line 141
    .local v3, "k":I
    iget-object v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outL:[F

    aget v4, v4, v3

    aput v4, p4, v0

    .line 142
    iget-object v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outR:[F

    aget v4, v4, v3

    aput v4, p5, v0

    .line 143
    iget-wide v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outRead:J

    add-long/2addr v4, v1

    iput-wide v4, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outRead:J

    .end local v3    # "k":I
    goto :goto_3

    .line 145
    :cond_2
    const/4 v3, 0x0

    aput v3, p4, v0

    .line 146
    aput v3, p5, v0

    .line 148
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 150
    :cond_3
    iget-wide v1, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outWrite:J

    iget-wide v3, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outRead:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x4000

    cmp-long v1, v1, v3

    if-lez v1, :cond_4

    iget-wide v1, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outWrite:J

    const/16 v3, 0x4000

    int-to-long v3, v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outRead:J

    .line 151
    :cond_4
    return-void
.end method

.method public final reset()V
    .locals 4

    .line 154
    iget-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringL:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 155
    iget-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->ringR:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 156
    iget-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaL:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 157
    iget-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->olaR:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 158
    iget-object v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->floorPsd:[F

    const v2, 0x3089705f    # 1.0E-9f

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 159
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->pushed:J

    iput-wide v2, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->consumed:J

    iput-wide v2, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outRead:J

    iput-wide v2, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->outWrite:J

    .line 160
    iput v1, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->energyAvg:F

    .line 161
    const/4 v0, 0x0

    iput v0, p0, Lcom/multitrack/app/audio/tiny/TinyBandMask;->frameCount:I

    .line 162
    return-void
.end method
