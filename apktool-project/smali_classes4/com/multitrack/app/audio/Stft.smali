.class public final Lcom/multitrack/app/audio/Stft;
.super Ljava/lang/Object;
.source "Fft.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0014\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\n\n\u0002\u0010\u0007\n\u0002\u0008\t\u0008\u0007\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0005J(\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000f2\u0006\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\u000f2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u000fJ.\u0010\u001b\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000f2\u0006\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u000f2\u0006\u0010\u001d\u001a\u00020\u000f2\u0006\u0010\u0019\u001a\u00020\u000fJ\u000e\u0010\u001e\u001a\u00020\u00032\u0006\u0010\u001f\u001a\u00020\u0003J\u001e\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020\u000f2\u0006\u0010#\u001a\u00020\u000f2\u0006\u0010\u001f\u001a\u00020\u0003J&\u0010$\u001a\u00020\u00162\u0006\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020\u000f2\u0006\u0010%\u001a\u00020\u000fJ&\u0010&\u001a\u00020\u00162\u0006\u0010\u0018\u001a\u00020\u00032\u0006\u0010\'\u001a\u00020\u000f2\u0006\u0010(\u001a\u00020\u000f2\u0006\u0010%\u001a\u00020\u000fJ\u000e\u0010)\u001a\u00020\u000f2\u0006\u0010\u001f\u001a\u00020\u0003R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0008R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0008R\u0011\u0010\u0012\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006*"
    }
    d2 = {
        "Lcom/multitrack/app/audio/Stft;",
        "",
        "size",
        "",
        "hop",
        "(II)V",
        "bins",
        "getBins",
        "()I",
        "fft",
        "Lcom/multitrack/app/audio/Fft;",
        "getFft",
        "()Lcom/multitrack/app/audio/Fft;",
        "getHop",
        "im",
        "",
        "re",
        "getSize",
        "window",
        "getWindow",
        "()[F",
        "analyse",
        "",
        "samples",
        "index",
        "mag",
        "phase",
        "analyseSpectrum",
        "reOut",
        "imOut",
        "frameCount",
        "frames",
        "normaliseOverlapAdd",
        "",
        "wet",
        "dry",
        "synthesise",
        "out",
        "synthesiseSpectrum",
        "reIn",
        "imIn",
        "windowSum",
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


# instance fields
.field private final bins:I

.field private final fft:Lcom/multitrack/app/audio/Fft;

.field private final hop:I

.field private final im:[F

.field private final re:[F

.field private final size:I

.field private final window:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/Stft;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v0, v1}, Lcom/multitrack/app/audio/Stft;-><init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 7
    .param p1, "size"    # I
    .param p2, "hop"    # I

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/audio/Stft;->size:I

    iput p2, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    .line 79
    new-instance v0, Lcom/multitrack/app/audio/Fft;

    iget v1, p0, Lcom/multitrack/app/audio/Stft;->size:I

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/Fft;-><init>(I)V

    iput-object v0, p0, Lcom/multitrack/app/audio/Stft;->fft:Lcom/multitrack/app/audio/Fft;

    .line 80
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->size:I

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 82
    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v5, v2

    mul-double/2addr v5, v3

    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    int-to-double v3, v3

    div-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v3, v5

    sub-double/2addr v5, v3

    double-to-float v3, v5

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    .line 80
    goto :goto_0

    :cond_0
    iput-object v1, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    .line 84
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/multitrack/app/audio/Stft;->bins:I

    .line 87
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->size:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    .line 88
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->size:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    .line 77
    return-void
.end method

.method public synthetic constructor <init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 77
    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    const/16 p1, 0x800

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/16 p2, 0x200

    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/audio/Stft;-><init>(II)V

    .line 217
    return-void
.end method


# virtual methods
.method public final analyse([FI[F[F)V
    .locals 9
    .param p1, "samples"    # [F
    .param p2, "index"    # I
    .param p3, "mag"    # [F
    .param p4, "phase"    # [F

    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mag"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 98
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 99
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    mul-int/2addr v0, p2

    iget v1, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 100
    .local v0, "start":I
    const/4 v1, 0x0

    .local v1, "i":I
    iget v2, p0, Lcom/multitrack/app/audio/Stft;->size:I

    :goto_0
    if-ge v1, v2, :cond_2

    .line 101
    add-int v3, v0, v1

    .line 102
    .local v3, "p":I
    const/4 v4, 0x0

    if-ltz v3, :cond_0

    array-length v5, p1

    if-ge v3, v5, :cond_0

    const/4 v4, 0x1

    :cond_0
    if-eqz v4, :cond_1

    .line 103
    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v5, p1, v3

    iget-object v6, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    aget v6, v6, v1

    mul-float/2addr v5, v6

    aput v5, v4, v1

    .line 100
    .end local v3    # "p":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 106
    .end local v1    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/multitrack/app/audio/Stft;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    invoke-virtual {v1, v2, v3}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    .line 107
    const/4 v1, 0x0

    .local v1, "b":I
    iget v2, p0, Lcom/multitrack/app/audio/Stft;->bins:I

    :goto_1
    if-ge v1, v2, :cond_4

    .line 108
    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v3, v3, v1

    .line 109
    .local v3, "r":F
    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    aget v4, v4, v1

    .line 110
    .local v4, "q":F
    mul-float v5, v3, v3

    mul-float v6, v4, v4

    add-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v5, v5

    aput v5, p3, v1

    .line 111
    if-eqz p4, :cond_3

    float-to-double v5, v4

    float-to-double v7, v3

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v5

    double-to-float v5, v5

    aput v5, p4, v1

    .line 107
    .end local v3    # "r":F
    .end local v4    # "q":F
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 113
    .end local v1    # "b":I
    :cond_4
    return-void
.end method

.method public final analyseSpectrum([FI[F[F[F)V
    .locals 7
    .param p1, "samples"    # [F
    .param p2, "index"    # I
    .param p3, "reOut"    # [F
    .param p4, "imOut"    # [F
    .param p5, "mag"    # [F

    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reOut"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "imOut"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mag"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 123
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 124
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    mul-int/2addr v0, p2

    iget v1, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 125
    .local v0, "start":I
    const/4 v1, 0x0

    .local v1, "i":I
    iget v2, p0, Lcom/multitrack/app/audio/Stft;->size:I

    :goto_0
    if-ge v1, v2, :cond_2

    .line 126
    add-int v3, v0, v1

    .line 127
    .local v3, "p":I
    const/4 v4, 0x0

    if-ltz v3, :cond_0

    array-length v5, p1

    if-ge v3, v5, :cond_0

    const/4 v4, 0x1

    :cond_0
    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v5, p1, v3

    iget-object v6, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    aget v6, v6, v1

    mul-float/2addr v5, v6

    aput v5, v4, v1

    .line 125
    .end local v3    # "p":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 129
    .end local v1    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/multitrack/app/audio/Stft;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    invoke-virtual {v1, v2, v3}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    .line 130
    const/4 v1, 0x0

    .local v1, "b":I
    iget v2, p0, Lcom/multitrack/app/audio/Stft;->bins:I

    :goto_1
    if-ge v1, v2, :cond_3

    .line 131
    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v3, v3, v1

    aput v3, p3, v1

    .line 132
    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    aget v3, v3, v1

    aput v3, p4, v1

    .line 133
    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v3, v3, v1

    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v4, v4, v1

    mul-float/2addr v3, v4

    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    aget v4, v4, v1

    iget-object v5, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    aget v5, v5, v1

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    aput v3, p5, v1

    .line 130
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 135
    .end local v1    # "b":I
    :cond_3
    return-void
.end method

.method public final frameCount(I)I
    .locals 2
    .param p1, "frames"    # I

    .line 90
    if-gtz p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x2

    :goto_0
    return v0
.end method

.method public final getBins()I
    .locals 1

    .line 84
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->bins:I

    return v0
.end method

.method public final getFft()Lcom/multitrack/app/audio/Fft;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->fft:Lcom/multitrack/app/audio/Fft;

    return-object v0
.end method

.method public final getHop()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    return v0
.end method

.method public final getSize()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->size:I

    return v0
.end method

.method public final getWindow()[F
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    return-object v0
.end method

.method public final normaliseOverlapAdd([F[FI)F
    .locals 10
    .param p1, "wet"    # [F
    .param p2, "dry"    # [F
    .param p3, "frames"    # I

    const-string v0, "wet"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dry"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    invoke-virtual {p0, p3}, Lcom/multitrack/app/audio/Stft;->windowSum(I)[F

    move-result-object v0

    .line 207
    .local v0, "wsum":[F
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->maxOrNull([F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const v3, 0x358637bd    # 1.0E-6f

    invoke-static {v1, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v1

    .line 208
    .local v1, "steady":F
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-ge v4, p3, :cond_3

    .line 209
    aget v5, v0, v4

    .line 210
    .local v5, "w":F
    cmpg-float v6, v5, v3

    if-lez v6, :cond_2

    .line 211
    div-float v6, v5, v1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v2, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    .line 212
    .local v6, "cover":F
    aget v8, p1, v4

    div-float/2addr v8, v5

    .line 213
    .local v8, "v":F
    cmpl-float v9, v6, v7

    if-ltz v9, :cond_1

    move v9, v8

    goto :goto_2

    :cond_1
    aget v9, p2, v4

    sub-float/2addr v7, v6

    mul-float/2addr v9, v7

    mul-float v7, v8, v6

    add-float/2addr v9, v7

    :goto_2
    aput v9, p2, v4

    .line 208
    .end local v5    # "w":F
    .end local v6    # "cover":F
    .end local v8    # "v":F
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 215
    .end local v4    # "i":I
    :cond_3
    return v1
.end method

.method public final synthesise(I[F[F[F)V
    .locals 8
    .param p1, "index"    # I
    .param p2, "mag"    # [F
    .param p3, "phase"    # [F
    .param p4, "out"    # [F

    const-string v0, "mag"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "phase"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "out"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 159
    const/4 v0, 0x0

    .local v0, "b":I
    iget v1, p0, Lcom/multitrack/app/audio/Stft;->bins:I

    :goto_0
    if-ge v0, v1, :cond_0

    .line 160
    aget v2, p3, v0

    .line 161
    .local v2, "p":F
    aget v3, p2, v0

    .line 162
    .local v3, "m":F
    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v3

    aput v5, v4, v0

    .line 163
    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v3

    aput v5, v4, v0

    .line 159
    .end local v2    # "p":F
    .end local v3    # "m":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 166
    .end local v0    # "b":I
    :cond_0
    const/4 v0, 0x1

    .restart local v0    # "b":I
    iget v1, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v1, v1, 0x2

    :goto_1
    if-ge v0, v1, :cond_1

    .line 167
    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    sub-int/2addr v3, v0

    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v4, v4, v0

    aput v4, v2, v3

    .line 168
    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    sub-int/2addr v3, v0

    iget-object v4, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    aget v4, v4, v0

    neg-float v4, v4

    aput v4, v2, v3

    .line 166
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 170
    .end local v0    # "b":I
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    .line 171
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v3, v3, 0x2

    aput v2, v0, v3

    .line 172
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    invoke-virtual {v0, v2, v3}, Lcom/multitrack/app/audio/Fft;->inverse([F[F)V

    .line 173
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    mul-int/2addr v0, p1

    iget v2, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    .line 174
    .local v0, "start":I
    const/4 v2, 0x0

    .local v2, "i":I
    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    :goto_2
    if-ge v2, v3, :cond_4

    .line 175
    add-int v4, v0, v2

    .line 176
    .local v4, "p":I
    if-ltz v4, :cond_2

    array-length v5, p4

    if-ge v4, v5, :cond_2

    const/4 v5, 0x1

    goto :goto_3

    :cond_2
    move v5, v1

    :goto_3
    if-eqz v5, :cond_3

    aget v5, p4, v4

    iget-object v6, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v6, v6, v2

    iget-object v7, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    aget v7, v7, v2

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    aput v5, p4, v4

    .line 174
    .end local v4    # "p":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 178
    .end local v2    # "i":I
    :cond_4
    return-void
.end method

.method public final synthesiseSpectrum(I[F[F[F)V
    .locals 8
    .param p1, "index"    # I
    .param p2, "reIn"    # [F
    .param p3, "imIn"    # [F
    .param p4, "out"    # [F

    const-string v0, "reIn"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "imIn"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "out"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    const/4 v0, 0x0

    .local v0, "b":I
    iget v1, p0, Lcom/multitrack/app/audio/Stft;->bins:I

    :goto_0
    if-ge v0, v1, :cond_0

    .line 140
    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v3, p2, v0

    aput v3, v2, v0

    .line 141
    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    aget v3, p3, v0

    aput v3, v2, v0

    .line 139
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 143
    .end local v0    # "b":I
    :cond_0
    const/4 v0, 0x1

    .restart local v0    # "b":I
    iget v1, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v1, v1, 0x2

    :goto_1
    if-ge v0, v1, :cond_1

    .line 144
    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    sub-int/2addr v3, v0

    aget v4, p2, v0

    aput v4, v2, v3

    .line 145
    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    sub-int/2addr v3, v0

    aget v4, p3, v0

    neg-float v4, v4

    aput v4, v2, v3

    .line 143
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 147
    .end local v0    # "b":I
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    .line 148
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v3, v3, 0x2

    aput v2, v0, v3

    .line 149
    iget-object v0, p0, Lcom/multitrack/app/audio/Stft;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v2, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    iget-object v3, p0, Lcom/multitrack/app/audio/Stft;->im:[F

    invoke-virtual {v0, v2, v3}, Lcom/multitrack/app/audio/Fft;->inverse([F[F)V

    .line 150
    iget v0, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    mul-int/2addr v0, p1

    iget v2, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    .line 151
    .local v0, "start":I
    const/4 v2, 0x0

    .local v2, "i":I
    iget v3, p0, Lcom/multitrack/app/audio/Stft;->size:I

    :goto_2
    if-ge v2, v3, :cond_4

    .line 152
    add-int v4, v0, v2

    .line 153
    .local v4, "p":I
    if-ltz v4, :cond_2

    array-length v5, p4

    if-ge v4, v5, :cond_2

    const/4 v5, 0x1

    goto :goto_3

    :cond_2
    move v5, v1

    :goto_3
    if-eqz v5, :cond_3

    aget v5, p4, v4

    iget-object v6, p0, Lcom/multitrack/app/audio/Stft;->re:[F

    aget v6, v6, v2

    iget-object v7, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    aget v7, v7, v2

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    aput v5, p4, v4

    .line 151
    .end local v4    # "p":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 155
    .end local v2    # "i":I
    :cond_4
    return-void
.end method

.method public final windowSum(I)[F
    .locals 10
    .param p1, "frames"    # I

    .line 182
    new-array v0, p1, [F

    .line 183
    .local v0, "sum":[F
    invoke-virtual {p0, p1}, Lcom/multitrack/app/audio/Stft;->frameCount(I)I

    move-result v1

    .line 184
    .local v1, "n":I
    const/4 v2, 0x0

    .local v2, "f":I
    :goto_0
    if-ge v2, v1, :cond_3

    .line 185
    iget v3, p0, Lcom/multitrack/app/audio/Stft;->hop:I

    mul-int/2addr v3, v2

    iget v4, p0, Lcom/multitrack/app/audio/Stft;->size:I

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    .line 186
    .local v3, "start":I
    const/4 v4, 0x0

    .local v4, "i":I
    iget v5, p0, Lcom/multitrack/app/audio/Stft;->size:I

    :goto_1
    if-ge v4, v5, :cond_2

    .line 187
    add-int v6, v3, v4

    .line 188
    .local v6, "p":I
    const/4 v7, 0x0

    if-ltz v6, :cond_0

    if-ge v6, p1, :cond_0

    const/4 v7, 0x1

    :cond_0
    if-eqz v7, :cond_1

    aget v7, v0, v6

    iget-object v8, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    aget v8, v8, v4

    iget-object v9, p0, Lcom/multitrack/app/audio/Stft;->window:[F

    aget v9, v9, v4

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    aput v7, v0, v6

    .line 186
    .end local v6    # "p":I
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 184
    .end local v3    # "start":I
    .end local v4    # "i":I
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 191
    .end local v2    # "f":I
    :cond_3
    return-object v0
.end method
