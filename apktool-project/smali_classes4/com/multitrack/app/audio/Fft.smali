.class public final Lcom/multitrack/app/audio/Fft;
.super Ljava/lang/Object;
.source "Fft.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFft.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Fft.kt\ncom/multitrack/app/audio/Fft\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,218:1\n1#2:219\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0016\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u0006J\u0016\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u0006J \u0010\u0012\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0011\u001a\u00020\u0013H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/multitrack/app/audio/Fft;",
        "",
        "size",
        "",
        "(I)V",
        "cosTable",
        "",
        "levels",
        "rev",
        "",
        "sinTable",
        "getSize",
        "()I",
        "forward",
        "",
        "re",
        "im",
        "inverse",
        "transform",
        "",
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
.field private final cosTable:[F

.field private final levels:I

.field private final rev:[I

.field private final sinTable:[F

.field private final size:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/Fft;->$stable:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 10
    .param p1, "size"    # I

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/audio/Fft;->size:I

    .line 16
    nop

    .line 17
    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

    iget v2, p0, Lcom/multitrack/app/audio/Fft;->size:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    and-int/2addr v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-eqz v3, :cond_4

    .line 18
    nop

    .line 20
    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

    invoke-static {v0}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v0

    iput v0, p0, Lcom/multitrack/app/audio/Fft;->levels:I

    .line 21
    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

    new-array v0, v0, [I

    move-object v2, v0

    .local v2, "table":[I
    const/4 v3, 0x0

    .line 22
    .local v3, "$i$a$-also-Fft$rev$1":I
    const/4 v4, 0x0

    .local v4, "i":I
    iget v5, p0, Lcom/multitrack/app/audio/Fft;->size:I

    :goto_1
    if-ge v4, v5, :cond_1

    invoke-static {v4}, Ljava/lang/Integer;->reverse(I)I

    move-result v6

    iget v7, p0, Lcom/multitrack/app/audio/Fft;->levels:I

    rsub-int/lit8 v7, v7, 0x20

    ushr-int/2addr v6, v7

    aput v6, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 23
    .end local v4    # "i":I
    :cond_1
    nop

    .line 21
    .end local v2    # "table":[I
    .end local v3    # "$i$a$-also-Fft$rev$1":I
    iput-object v0, p0, Lcom/multitrack/app/audio/Fft;->rev:[I

    .line 24
    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

    div-int/lit8 v0, v0, 0x2

    new-array v2, v0, [F

    move v3, v1

    :goto_2
    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    if-ge v3, v0, :cond_2

    int-to-double v6, v3

    mul-double/2addr v6, v4

    iget v4, p0, Lcom/multitrack/app/audio/Fft;->size:I

    int-to-double v4, v4

    div-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    iput-object v2, p0, Lcom/multitrack/app/audio/Fft;->cosTable:[F

    .line 25
    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

    div-int/lit8 v0, v0, 0x2

    new-array v2, v0, [F

    :goto_3
    if-ge v1, v0, :cond_3

    int-to-double v6, v1

    mul-double/2addr v6, v4

    iget v3, p0, Lcom/multitrack/app/audio/Fft;->size:I

    int-to-double v8, v3

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v3, v6

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    iput-object v2, p0, Lcom/multitrack/app/audio/Fft;->sinTable:[F

    .line 14
    return-void

    .line 219
    :cond_4
    const/4 v0, 0x0

    .line 17
    .local v0, "$i$a$-require-Fft$1":I
    iget v1, p0, Lcom/multitrack/app/audio/Fft;->size:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FFT \u957f\u5ea6\u5fc5\u987b\u662f 2 \u7684\u5e42\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v0    # "$i$a$-require-Fft$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final transform([F[FZ)V
    .locals 16
    .param p1, "re"    # [F
    .param p2, "im"    # [F
    .param p3, "inverse"    # Z

    .line 40
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .local v1, "i":I
    iget v2, v0, Lcom/multitrack/app/audio/Fft;->size:I

    :goto_0
    if-ge v1, v2, :cond_1

    .line 41
    iget-object v3, v0, Lcom/multitrack/app/audio/Fft;->rev:[I

    aget v3, v3, v1

    .line 42
    .local v3, "j":I
    if-le v3, v1, :cond_0

    .line 43
    aget v4, p1, v1

    .local v4, "t":F
    aget v5, p1, v3

    aput v5, p1, v1

    aput v4, p1, v3

    .line 44
    aget v4, p2, v1

    aget v5, p2, v3

    aput v5, p2, v1

    aput v4, p2, v3

    .line 40
    .end local v3    # "j":I
    .end local v4    # "t":F
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 47
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x2

    .line 48
    .local v1, "len":I
    :goto_1
    iget v2, v0, Lcom/multitrack/app/audio/Fft;->size:I

    if-gt v1, v2, :cond_7

    .line 49
    div-int/lit8 v2, v1, 0x2

    .line 50
    .local v2, "half":I
    iget v3, v0, Lcom/multitrack/app/audio/Fft;->size:I

    div-int/2addr v3, v1

    .line 51
    .local v3, "step":I
    const/4 v4, 0x0

    iget v5, v0, Lcom/multitrack/app/audio/Fft;->size:I

    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Lkotlin/ranges/IntProgression;

    invoke-static {v4, v1}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v4

    invoke-virtual {v4}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v5

    .local v5, "i":I
    invoke-virtual {v4}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v6

    invoke-virtual {v4}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v4

    if-lez v4, :cond_2

    if-le v5, v6, :cond_3

    :cond_2
    if-gez v4, :cond_6

    if-gt v6, v5, :cond_6

    .line 52
    :cond_3
    :goto_2
    const/4 v7, 0x0

    .line 53
    .local v7, "k":I
    move v8, v5

    .local v8, "j":I
    add-int v9, v5, v2

    :goto_3
    if-ge v8, v9, :cond_5

    .line 54
    iget-object v10, v0, Lcom/multitrack/app/audio/Fft;->cosTable:[F

    aget v10, v10, v7

    .line 55
    .local v10, "c":F
    iget-object v11, v0, Lcom/multitrack/app/audio/Fft;->sinTable:[F

    if-eqz p3, :cond_4

    aget v11, v11, v7

    goto :goto_4

    :cond_4
    aget v11, v11, v7

    neg-float v11, v11

    .line 56
    .local v11, "s":F
    :goto_4
    add-int v12, v8, v2

    .line 57
    .local v12, "a":I
    aget v13, p1, v12

    mul-float/2addr v13, v10

    aget v14, p2, v12

    mul-float/2addr v14, v11

    sub-float/2addr v13, v14

    .line 58
    .local v13, "tr":F
    aget v14, p1, v12

    mul-float/2addr v14, v11

    aget v15, p2, v12

    mul-float/2addr v15, v10

    add-float/2addr v14, v15

    .line 59
    .local v14, "ti":F
    aget v15, p1, v8

    sub-float/2addr v15, v13

    aput v15, p1, v12

    .line 60
    aget v15, p2, v8

    sub-float/2addr v15, v14

    aput v15, p2, v12

    .line 61
    aget v15, p1, v8

    add-float/2addr v15, v13

    aput v15, p1, v8

    .line 62
    aget v15, p2, v8

    add-float/2addr v15, v14

    aput v15, p2, v8

    .line 63
    add-int/2addr v7, v3

    .line 53
    .end local v10    # "c":F
    .end local v11    # "s":F
    .end local v12    # "a":I
    .end local v13    # "tr":F
    .end local v14    # "ti":F
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 51
    .end local v7    # "k":I
    .end local v8    # "j":I
    :cond_5
    if-eq v5, v6, :cond_6

    add-int/2addr v5, v4

    goto :goto_2

    .line 66
    .end local v5    # "i":I
    :cond_6
    shl-int/lit8 v1, v1, 0x1

    .end local v2    # "half":I
    .end local v3    # "step":I
    goto :goto_1

    .line 68
    :cond_7
    return-void
.end method


# virtual methods
.method public final forward([F[F)V
    .locals 1
    .param p1, "re"    # [F
    .param p2, "im"    # [F

    const-string v0, "re"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "im"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/multitrack/app/audio/Fft;->transform([F[FZ)V

    return-void
.end method

.method public final getSize()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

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

    .line 30
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/multitrack/app/audio/Fft;->transform([F[FZ)V

    .line 31
    iget v0, p0, Lcom/multitrack/app/audio/Fft;->size:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    .line 32
    .local v1, "scale":F
    const/4 v0, 0x0

    .local v0, "i":I
    iget v2, p0, Lcom/multitrack/app/audio/Fft;->size:I

    :goto_0
    if-ge v0, v2, :cond_0

    .line 33
    aget v3, p1, v0

    mul-float/2addr v3, v1

    aput v3, p1, v0

    .line 34
    aget v3, p2, v0

    mul-float/2addr v3, v1

    aput v3, p2, v0

    .line 32
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 36
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
