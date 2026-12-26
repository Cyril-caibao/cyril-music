.class final Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Dsp.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/audio/DspKt;->resampleToRate([F[FII)Lcom/multitrack/app/audio/StereoBuffer;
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
        "a",
        "",
        "b",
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
.field final synthetic $left:[F

.field final synthetic $nl:[F

.field final synthetic $nr:[F

.field final synthetic $ratio:D

.field final synthetic $right:[F


# direct methods
.method constructor <init>(D[F[F[F[F)V
    .locals 1

    iput-wide p1, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$ratio:D

    iput-object p3, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$left:[F

    iput-object p4, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$nl:[F

    iput-object p5, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$nr:[F

    iput-object p6, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$right:[F

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 48
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->invoke(II)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(II)V
    .locals 10
    .param p1, "a"    # I
    .param p2, "b"    # I

    .line 49
    move v0, p1

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_0

    .line 50
    int-to-double v1, v0

    iget-wide v3, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$ratio:D

    div-double/2addr v1, v3

    .line 51
    .local v1, "src":D
    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 52
    .local v3, "i0":I
    add-int/lit8 v4, v3, 0x1

    iget-object v5, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$left:[F

    array-length v5, v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 53
    .local v4, "i1":I
    int-to-double v7, v3

    sub-double v7, v1, v7

    double-to-float v5, v7

    .line 54
    .local v5, "frac":F
    iget-object v7, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$nl:[F

    iget-object v8, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$left:[F

    aget v8, v8, v3

    int-to-float v6, v6

    sub-float v9, v6, v5

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$left:[F

    aget v9, v9, v4

    mul-float/2addr v9, v5

    add-float/2addr v8, v9

    aput v8, v7, v0

    .line 55
    iget-object v7, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$nr:[F

    iget-object v8, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$right:[F

    aget v8, v8, v3

    sub-float/2addr v6, v5

    mul-float/2addr v8, v6

    iget-object v6, p0, Lcom/multitrack/app/audio/DspKt$resampleToRate$work$1;->$right:[F

    aget v6, v6, v4

    mul-float/2addr v6, v5

    add-float/2addr v8, v6

    aput v8, v7, v0

    .line 49
    .end local v1    # "src":D
    .end local v3    # "i0":I
    .end local v4    # "i1":I
    .end local v5    # "frac":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 57
    .end local v0    # "i":I
    :cond_0
    return-void
.end method
