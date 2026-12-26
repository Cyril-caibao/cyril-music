.class public final Lcom/cyril/codec/Fft;
.super Ljava/lang/Object;
.source "Fft.java"


# instance fields
.field private final cosT:[F

.field public final n:I

.field private final rev:[I

.field private final sinT:[F


# direct methods
.method public constructor <init>(I)V
    .locals 8

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    invoke-static {p1}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 11
    iput p1, p0, Lcom/cyril/codec/Fft;->n:I

    .line 12
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/cyril/codec/Fft;->rev:[I

    .line 13
    invoke-static {p1}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v0

    .line 14
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_0

    iget-object v3, p0, Lcom/cyril/codec/Fft;->rev:[I

    invoke-static {v2}, Ljava/lang/Integer;->reverse(I)I

    move-result v4

    rsub-int/lit8 v5, v0, 0x20

    ushr-int/2addr v4, v5

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 15
    :cond_0
    div-int/lit8 v0, p1, 0x2

    new-array v2, v0, [F

    iput-object v2, p0, Lcom/cyril/codec/Fft;->cosT:[F

    .line 16
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/cyril/codec/Fft;->sinT:[F

    .line 17
    nop

    :goto_1
    if-ge v1, v0, :cond_1

    .line 18
    const-wide v2, -0x3fe6de04abbbd2e8L    # -6.283185307179586

    int-to-double v4, v1

    mul-double/2addr v4, v2

    int-to-double v2, p1

    div-double/2addr v4, v2

    .line 19
    iget-object v2, p0, Lcom/cyril/codec/Fft;->cosT:[F

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v3, v6

    aput v3, v2, v1

    .line 20
    iget-object v2, p0, Lcom/cyril/codec/Fft;->sinT:[F

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    aput v3, v2, v1

    .line 17
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 22
    :cond_1
    return-void

    .line 10
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "power of 2 required"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private transform([F[FZ)V
    .locals 14

    .line 35
    move-object v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget v3, v0, Lcom/cyril/codec/Fft;->n:I

    if-ge v2, v3, :cond_1

    .line 36
    iget-object v3, v0, Lcom/cyril/codec/Fft;->rev:[I

    aget v3, v3, v2

    .line 37
    if-le v3, v2, :cond_0

    .line 38
    aget v4, p1, v2

    aget v5, p1, v3

    aput v5, p1, v2

    aput v4, p1, v3

    .line 39
    aget v4, p2, v2

    aget v5, p2, v3

    aput v5, p2, v2

    aput v4, p2, v3

    .line 35
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 42
    :cond_1
    const/4 v2, 0x2

    :goto_1
    iget v3, v0, Lcom/cyril/codec/Fft;->n:I

    if-gt v2, v3, :cond_5

    .line 43
    shr-int/lit8 v3, v2, 0x1

    iget v4, v0, Lcom/cyril/codec/Fft;->n:I

    div-int/2addr v4, v2

    .line 44
    move v5, v1

    :goto_2
    iget v6, v0, Lcom/cyril/codec/Fft;->n:I

    if-ge v5, v6, :cond_4

    .line 45
    nop

    .line 46
    move v6, v1

    move v7, v6

    :goto_3
    if-ge v6, v3, :cond_3

    .line 47
    iget-object v8, v0, Lcom/cyril/codec/Fft;->cosT:[F

    aget v8, v8, v7

    iget-object v9, v0, Lcom/cyril/codec/Fft;->sinT:[F

    if-eqz p3, :cond_2

    aget v9, v9, v7

    neg-float v9, v9

    goto :goto_4

    :cond_2
    aget v9, v9, v7

    .line 48
    :goto_4
    add-int v10, v5, v6

    add-int v11, v10, v3

    .line 49
    aget v12, p1, v11

    mul-float/2addr v12, v8

    aget v13, p2, v11

    mul-float/2addr v13, v9

    sub-float/2addr v12, v13

    .line 50
    aget v13, p1, v11

    mul-float/2addr v13, v9

    aget v9, p2, v11

    mul-float/2addr v9, v8

    add-float/2addr v13, v9

    .line 51
    aget v8, p1, v10

    sub-float/2addr v8, v12

    aput v8, p1, v11

    aget v8, p2, v10

    sub-float/2addr v8, v13

    aput v8, p2, v11

    .line 52
    aget v8, p1, v10

    add-float/2addr v8, v12

    aput v8, p1, v10

    aget v8, p2, v10

    add-float/2addr v8, v13

    aput v8, p2, v10

    .line 46
    add-int/lit8 v6, v6, 0x1

    add-int/2addr v7, v4

    goto :goto_3

    .line 44
    :cond_3
    add-int/2addr v5, v2

    goto :goto_2

    .line 42
    :cond_4
    shl-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 56
    :cond_5
    return-void
.end method


# virtual methods
.method public forward([F[F)V
    .locals 1

    .line 25
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/cyril/codec/Fft;->transform([F[FZ)V

    return-void
.end method

.method public inverse([F[F)V
    .locals 3

    .line 29
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/cyril/codec/Fft;->transform([F[FZ)V

    .line 30
    iget v0, p0, Lcom/cyril/codec/Fft;->n:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    .line 31
    const/4 v0, 0x0

    :goto_0
    iget v2, p0, Lcom/cyril/codec/Fft;->n:I

    if-ge v0, v2, :cond_0

    aget v2, p1, v0

    mul-float/2addr v2, v1

    aput v2, p1, v0

    aget v2, p2, v0

    mul-float/2addr v2, v1

    aput v2, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 32
    :cond_0
    return-void
.end method
