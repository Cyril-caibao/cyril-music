.class final Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WavCodec.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/audio/WavCodec;->decodeWav([B)Lcom/multitrack/app/audio/PcmBuffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "from",
        "",
        "to",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $buckets:I

.field final synthetic $left:[F

.field final synthetic $lp:[F

.field final synthetic $monoP:[F

.field final synthetic $right:[F

.field final synthetic $rp:[F


# direct methods
.method constructor <init>(I[F[F[F[F[F)V
    .locals 1

    iput p1, p0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$buckets:I

    iput-object p2, p0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$left:[F

    iput-object p3, p0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$right:[F

    iput-object p4, p0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$monoP:[F

    iput-object p5, p0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$lp:[F

    iput-object p6, p0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$rp:[F

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 71
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->invoke(II)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(II)V
    .locals 17
    .param p1, "from"    # I
    .param p2, "to"    # I

    .line 72
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    div-int/lit16 v3, v1, 0x200

    .line 73
    .local v3, "b0":I
    iget v4, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$buckets:I

    add-int/lit8 v4, v4, -0x1

    add-int/lit8 v5, v2, -0x1

    div-int/lit16 v5, v5, 0x200

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 74
    .local v4, "b1":I
    move v5, v3

    .local v5, "b":I
    if-gt v5, v4, :cond_9

    .line 75
    :goto_0
    mul-int/lit16 v6, v5, 0x200

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 76
    .local v6, "s0":I
    add-int/lit8 v7, v5, 0x1

    mul-int/lit16 v7, v7, 0x200

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 77
    .local v7, "s1":I
    const/4 v8, 0x0

    .local v8, "mn":F
    const/4 v9, 0x0

    .local v9, "mx":F
    const/4 v10, 0x0

    .local v10, "mnL":F
    const/4 v11, 0x0

    .local v11, "mxL":F
    const/4 v12, 0x0

    .local v12, "mnR":F
    const/4 v13, 0x0

    .line 78
    .local v13, "mxR":F
    move v14, v6

    .local v14, "i":I
    :goto_1
    if-ge v14, v7, :cond_8

    .line 79
    iget-object v15, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$left:[F

    aget v15, v15, v14

    .local v15, "l":F
    iget-object v1, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$right:[F

    aget v1, v1, v14

    .line 80
    .local v1, "r":F
    cmpg-float v16, v15, v10

    if-gez v16, :cond_0

    move v10, v15

    :cond_0
    cmpl-float v16, v15, v11

    if-lez v16, :cond_1

    move v11, v15

    .line 81
    :cond_1
    cmpg-float v16, v1, v12

    if-gez v16, :cond_2

    move v12, v1

    :cond_2
    cmpl-float v16, v1, v13

    if-lez v16, :cond_3

    move v13, v1

    .line 82
    :cond_3
    cmpg-float v16, v15, v8

    if-gez v16, :cond_4

    move v8, v15

    :cond_4
    cmpl-float v16, v15, v9

    if-lez v16, :cond_5

    move v9, v15

    .line 83
    :cond_5
    cmpg-float v16, v1, v8

    if-gez v16, :cond_6

    move v8, v1

    :cond_6
    cmpl-float v16, v1, v9

    if-lez v16, :cond_7

    move v9, v1

    .line 78
    .end local v1    # "r":F
    .end local v15    # "l":F
    :cond_7
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, p1

    goto :goto_1

    .line 85
    .end local v14    # "i":I
    :cond_8
    iget-object v1, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$monoP:[F

    mul-int/lit8 v14, v5, 0x2

    aput v8, v1, v14

    iget-object v1, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$monoP:[F

    mul-int/lit8 v14, v5, 0x2

    add-int/lit8 v14, v14, 0x1

    aput v9, v1, v14

    .line 86
    iget-object v1, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$lp:[F

    mul-int/lit8 v14, v5, 0x2

    aput v10, v1, v14

    iget-object v1, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$lp:[F

    mul-int/lit8 v14, v5, 0x2

    add-int/lit8 v14, v14, 0x1

    aput v11, v1, v14

    .line 87
    iget-object v1, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$rp:[F

    mul-int/lit8 v14, v5, 0x2

    aput v12, v1, v14

    iget-object v1, v0, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;->$rp:[F

    mul-int/lit8 v14, v5, 0x2

    add-int/lit8 v14, v14, 0x1

    aput v13, v1, v14

    .line 74
    .end local v6    # "s0":I
    .end local v7    # "s1":I
    .end local v8    # "mn":F
    .end local v9    # "mx":F
    .end local v10    # "mnL":F
    .end local v11    # "mxL":F
    .end local v12    # "mnR":F
    .end local v13    # "mxR":F
    if-eq v5, v4, :cond_9

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p1

    goto :goto_0

    .line 89
    .end local v5    # "b":I
    :cond_9
    return-void
.end method
