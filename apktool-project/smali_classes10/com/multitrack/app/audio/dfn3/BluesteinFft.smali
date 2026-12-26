.class public final Lcom/multitrack/app/audio/dfn3/BluesteinFft;
.super Ljava/lang/Object;
.source "BluesteinFft.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0016\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\u0006J\u0016\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\u0006J\u0016\u0010\u0016\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\u0006R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/multitrack/app/audio/dfn3/BluesteinFft;",
        "",
        "n",
        "",
        "(I)V",
        "aIm",
        "",
        "aRe",
        "chirpIm",
        "chirpRe",
        "inner",
        "Lcom/multitrack/app/audio/Fft;",
        "kernelIm",
        "kernelRe",
        "m",
        "getN",
        "()I",
        "forward",
        "",
        "re",
        "im",
        "inverse",
        "inverseUnnormalized",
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
.field private final aIm:[F

.field private final aRe:[F

.field private final chirpIm:[F

.field private final chirpRe:[F

.field private final inner:Lcom/multitrack/app/audio/Fft;

.field private final kernelIm:[F

.field private final kernelRe:[F

.field private final m:I

.field private final n:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->$stable:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 12
    .param p1, "n"    # I

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    .line 20
    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;

    .local v0, "$this$m_u24lambda_u240":Lcom/multitrack/app/audio/dfn3/BluesteinFft;
    const/4 v1, 0x0

    .line 21
    .local v1, "$i$a$-run-BluesteinFft$m$1":I
    const/4 v2, 0x1

    .line 22
    .local v2, "v":I
    :goto_0
    iget v3, v0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_0

    shl-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 23
    :cond_0
    nop

    .line 20
    .end local v0    # "$this$m_u24lambda_u240":Lcom/multitrack/app/audio/dfn3/BluesteinFft;
    .end local v1    # "$i$a$-run-BluesteinFft$m$1":I
    .end local v2    # "v":I
    iput v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    .line 25
    new-instance v0, Lcom/multitrack/app/audio/Fft;

    iget v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/Fft;-><init>(I)V

    iput-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->inner:Lcom/multitrack/app/audio/Fft;

    .line 28
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpRe:[F

    .line 29
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpIm:[F

    .line 32
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelRe:[F

    .line 33
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelIm:[F

    .line 35
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    .line 36
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    .line 38
    nop

    .line 39
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    int-to-long v0, v0

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    .line 40
    .local v0, "twoN":J
    const/4 v2, 0x0

    .local v2, "i":I
    iget v3, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_1
    if-ge v2, v3, :cond_1

    .line 41
    int-to-long v4, v2

    int-to-long v6, v2

    mul-long/2addr v4, v6

    rem-long/2addr v4, v0

    .line 42
    .local v4, "k":J
    const-wide v6, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    long-to-double v8, v4

    mul-double/2addr v8, v6

    iget v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    int-to-double v6, v6

    div-double/2addr v8, v6

    .line 43
    .local v8, "ang":D
    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpRe:[F

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v7, v10

    aput v7, v6, v2

    .line 44
    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpIm:[F

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v7, v10

    aput v7, v6, v2

    .line 40
    .end local v4    # "k":J
    .end local v8    # "ang":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 46
    .end local v2    # "i":I
    :cond_1
    const/4 v2, 0x0

    .restart local v2    # "i":I
    iget v3, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_2
    if-ge v2, v3, :cond_2

    .line 47
    iget-object v4, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelRe:[F

    iget-object v5, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpRe:[F

    aget v5, v5, v2

    aput v5, v4, v2

    .line 48
    iget-object v4, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelIm:[F

    iget-object v5, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpIm:[F

    aget v5, v5, v2

    neg-float v5, v5

    aput v5, v4, v2

    .line 46
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 50
    .end local v2    # "i":I
    :cond_2
    const/4 v2, 0x1

    .restart local v2    # "i":I
    iget v3, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_3
    if-ge v2, v3, :cond_3

    .line 51
    iget-object v4, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelRe:[F

    iget v5, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    sub-int/2addr v5, v2

    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpRe:[F

    aget v6, v6, v2

    aput v6, v4, v5

    .line 52
    iget-object v4, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelIm:[F

    iget v5, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    sub-int/2addr v5, v2

    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpIm:[F

    aget v6, v6, v2

    neg-float v6, v6

    aput v6, v4, v5

    .line 50
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 54
    .end local v2    # "i":I
    :cond_3
    iget-object v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->inner:Lcom/multitrack/app/audio/Fft;

    iget-object v3, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelRe:[F

    iget-object v4, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelIm:[F

    invoke-virtual {v2, v3, v4}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    .line 55
    .end local v0    # "twoN":J
    nop

    .line 18
    return-void
.end method


# virtual methods
.method public final forward([F[F)V
    .locals 9
    .param p1, "re"    # [F
    .param p2, "im"    # [F

    const-string v0, "re"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "im"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 60
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 61
    const/4 v0, 0x0

    .local v0, "i":I
    iget v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_0
    if-ge v0, v1, :cond_0

    .line 62
    iget-object v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpRe:[F

    aget v2, v2, v0

    .line 63
    .local v2, "cr":F
    iget-object v3, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpIm:[F

    aget v3, v3, v0

    .line 64
    .local v3, "ci":F
    aget v4, p1, v0

    .line 65
    .local v4, "xr":F
    aget v5, p2, v0

    .line 66
    .local v5, "xi":F
    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    mul-float v7, v4, v2

    mul-float v8, v5, v3

    sub-float/2addr v7, v8

    aput v7, v6, v0

    .line 67
    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    mul-float v7, v4, v3

    mul-float v8, v5, v2

    add-float/2addr v7, v8

    aput v7, v6, v0

    .line 61
    .end local v2    # "cr":F
    .end local v3    # "ci":F
    .end local v4    # "xr":F
    .end local v5    # "xi":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 69
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->inner:Lcom/multitrack/app/audio/Fft;

    iget-object v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    iget-object v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    invoke-virtual {v0, v1, v2}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    .line 70
    const/4 v0, 0x0

    .local v0, "k":I
    iget v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->m:I

    :goto_1
    if-ge v0, v1, :cond_1

    .line 71
    iget-object v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelRe:[F

    aget v2, v2, v0

    .line 72
    .local v2, "br":F
    iget-object v3, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->kernelIm:[F

    aget v3, v3, v0

    .line 73
    .local v3, "bi":F
    iget-object v4, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    aget v4, v4, v0

    .line 74
    .local v4, "ar":F
    iget-object v5, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    aget v5, v5, v0

    .line 75
    .local v5, "ai":F
    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    mul-float v7, v4, v2

    mul-float v8, v5, v3

    sub-float/2addr v7, v8

    aput v7, v6, v0

    .line 76
    iget-object v6, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    mul-float v7, v4, v3

    mul-float v8, v5, v2

    add-float/2addr v7, v8

    aput v7, v6, v0

    .line 70
    .end local v2    # "br":F
    .end local v3    # "bi":F
    .end local v4    # "ar":F
    .end local v5    # "ai":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 78
    .end local v0    # "k":I
    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->inner:Lcom/multitrack/app/audio/Fft;

    iget-object v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    iget-object v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    invoke-virtual {v0, v1, v2}, Lcom/multitrack/app/audio/Fft;->inverse([F[F)V

    .line 79
    const/4 v0, 0x0

    .local v0, "i":I
    iget v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_2
    if-ge v0, v1, :cond_2

    .line 80
    iget-object v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpRe:[F

    aget v2, v2, v0

    .line 81
    .local v2, "cr":F
    iget-object v3, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->chirpIm:[F

    aget v3, v3, v0

    .line 82
    .local v3, "ci":F
    iget-object v4, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aRe:[F

    aget v4, v4, v0

    .line 83
    .restart local v4    # "ar":F
    iget-object v5, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->aIm:[F

    aget v5, v5, v0

    .line 84
    .restart local v5    # "ai":F
    mul-float v6, v4, v2

    mul-float v7, v5, v3

    sub-float/2addr v6, v7

    aput v6, p1, v0

    .line 85
    mul-float v6, v4, v3

    mul-float v7, v5, v2

    add-float/2addr v6, v7

    aput v6, p2, v0

    .line 79
    .end local v2    # "cr":F
    .end local v3    # "ci":F
    .end local v4    # "ar":F
    .end local v5    # "ai":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 87
    .end local v0    # "i":I
    :cond_2
    return-void
.end method

.method public final getN()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    return v0
.end method

.method public final inverse([F[F)V
    .locals 4
    .param p1, "re"    # [F
    .param p2, "im"    # [F

    const-string v0, "re"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "im"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->inverseUnnormalized([F[F)V

    .line 92
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    .line 93
    .local v1, "s":F
    const/4 v0, 0x0

    .local v0, "i":I
    iget v2, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_0
    if-ge v0, v2, :cond_0

    .line 94
    aget v3, p1, v0

    mul-float/2addr v3, v1

    aput v3, p1, v0

    .line 95
    aget v3, p2, v0

    mul-float/2addr v3, v1

    aput v3, p2, v0

    .line 93
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 97
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public final inverseUnnormalized([F[F)V
    .locals 3
    .param p1, "re"    # [F
    .param p2, "im"    # [F

    const-string v0, "re"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "im"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    const/4 v0, 0x0

    .local v0, "i":I
    iget v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_0
    if-ge v0, v1, :cond_0

    aget v2, p2, v0

    neg-float v2, v2

    aput v2, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 109
    .end local v0    # "i":I
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->forward([F[F)V

    .line 110
    const/4 v0, 0x0

    .restart local v0    # "i":I
    iget v1, p0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->n:I

    :goto_1
    if-ge v0, v1, :cond_1

    aget v2, p2, v0

    neg-float v2, v2

    aput v2, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 111
    .end local v0    # "i":I
    :cond_1
    return-void
.end method
