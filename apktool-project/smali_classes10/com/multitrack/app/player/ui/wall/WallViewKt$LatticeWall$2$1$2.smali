.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;
.super Ljava/lang/Object;
.source "WallView.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0012\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0003H\u008a@\u00a2\u0006\u0004\u0008\u0005\u0010\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "cam",
        "Lkotlin/Pair;",
        "",
        "emit",
        "(Lkotlin/Pair;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"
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
.field final synthetic $geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

.field final synthetic $instances$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $keepX:F

.field final synthetic $keepY:F

.field final synthetic $lastX:Lkotlin/jvm/internal/Ref$FloatRef;

.field final synthetic $lastY:Lkotlin/jvm/internal/Ref$FloatRef;

.field final synthetic $metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

.field final synthetic $overscanX:F

.field final synthetic $overscanY:F

.field final synthetic $stepX:F

.field final synthetic $stepY:F

.field final synthetic $store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

.field final synthetic $total:I

.field final synthetic $vh:F

.field final synthetic $vw:F


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$FloatRef;FLkotlin/jvm/internal/Ref$FloatRef;FFFLcom/multitrack/app/player/ui/wall/LatticeGeometry;IFFLcom/multitrack/app/player/ui/wall/WallMetrics;FFLcom/multitrack/app/player/ui/wall/WallInstanceStore;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$FloatRef;",
            "F",
            "Lkotlin/jvm/internal/Ref$FloatRef;",
            "FFF",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "IFF",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            "FF",
            "Lcom/multitrack/app/player/ui/wall/WallInstanceStore;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$lastX:Lkotlin/jvm/internal/Ref$FloatRef;

    iput p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$stepX:F

    iput-object p3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$lastY:Lkotlin/jvm/internal/Ref$FloatRef;

    iput p4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$stepY:F

    iput p5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$vw:F

    iput p6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$vh:F

    iput-object p7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iput p8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$total:I

    iput p9, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$overscanX:F

    iput p10, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$overscanY:F

    iput-object p11, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iput p12, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$keepX:F

    iput p13, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$keepY:F

    iput-object p14, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

    iput-object p15, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$instances$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 169
    move-object v0, p1

    check-cast v0, Lkotlin/Pair;

    invoke-virtual {p0, v0, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->emit(Lkotlin/Pair;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final emit(Lkotlin/Pair;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .param p1, "cam"    # Lkotlin/Pair;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$lastX:Lkotlin/jvm/internal/Ref$FloatRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    .line 171
    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$lastX:Lkotlin/jvm/internal/Ref$FloatRef;

    iget v1, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$stepX:F

    cmpl-float v0, v0, v1

    if-gez v0, :cond_1

    invoke-virtual {p1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$lastY:Lkotlin/jvm/internal/Ref$FloatRef;

    iget v1, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$stepY:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 170
    :goto_1
    nop

    .line 172
    .local v0, "due":Z
    if-nez v0, :cond_2

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 173
    :cond_2
    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$lastX:Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 174
    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$lastY:Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-virtual {p1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 175
    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {p1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$vw:F

    iget v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$vh:F

    invoke-static {v1, v2, v3, v4}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->worldBounds(FFFF)Lcom/multitrack/app/player/ui/wall/WallBounds;

    move-result-object v1

    .line 176
    .local v1, "view":Lcom/multitrack/app/player/ui/wall/WallBounds;
    iget-object v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$total:I

    iget v8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$overscanX:F

    iget v9, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$overscanY:F

    iget-object v10, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    move-object v7, v1

    invoke-static/range {v5 .. v10}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->layoutLattice(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallBounds;FFLcom/multitrack/app/player/ui/wall/WallMetrics;)Ljava/util/List;

    move-result-object v2

    .line 177
    .local v2, "fresh":Ljava/util/List;
    new-instance v3, Lcom/multitrack/app/player/ui/wall/WallBounds;

    .line 178
    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getLeft()F

    move-result v4

    iget v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$keepX:F

    sub-float/2addr v4, v5

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getTop()F

    move-result v5

    iget v6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$keepY:F

    sub-float/2addr v5, v6

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getRight()F

    move-result v6

    iget v7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$keepX:F

    add-float/2addr v6, v7

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getBottom()F

    move-result v7

    iget v8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$keepY:F

    add-float/2addr v7, v8

    .line 177
    invoke-direct {v3, v4, v5, v6, v7}, Lcom/multitrack/app/player/ui/wall/WallBounds;-><init>(FFFF)V

    .line 180
    .local v3, "keep":Lcom/multitrack/app/player/ui/wall/WallBounds;
    iget-object v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

    invoke-virtual {v4, v2, v3}, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->merge(Ljava/util/List;Lcom/multitrack/app/player/ui/wall/WallBounds;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$instances$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;->$store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

    invoke-virtual {v5}, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->snapshot()Ljava/util/List;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2;->access$invoke$lambda$6(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    .line 181
    :cond_3
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v4
.end method
