.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.multitrack.app.player.ui.wall.WallViewKt$LatticeWall$2$3"
    f = "WallView.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $active:Lcom/multitrack/app/player/ui/wall/WallInstance;

.field final synthetic $camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

.field final synthetic $geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

.field final synthetic $metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

.field final synthetic $reduceMotion:Z

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $total:I

.field final synthetic $vh:F

.field final synthetic $vw:F

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/ui/wall/WallInstance;Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallMetrics;FFZLcom/multitrack/app/player/ui/wall/WallCamera;Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "I",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            "FFZ",
            "Lcom/multitrack/app/player/ui/wall/WallCamera;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iput p3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$total:I

    iput-object p4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iput p5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$vw:F

    iput p6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$vh:F

    iput-boolean p7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$reduceMotion:Z

    iput-object p8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v11, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$total:I

    iget-object v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iget v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$vw:F

    iget v6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$vh:F

    iget-boolean v7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$reduceMotion:Z

    iget-object v8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget-object v9, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    move-object v0, v11

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;-><init>(Lcom/multitrack/app/player/ui/wall/WallInstance;Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallMetrics;FFZLcom/multitrack/app/player/ui/wall/WallCamera;Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/coroutines/Continuation;

    return-object v11
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 201
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    .line 202
    .local v0, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    if-nez v1, :cond_0

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 203
    .local v1, "current":Lcom/multitrack/app/player/ui/wall/WallInstance;
    :cond_0
    iget-object v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$total:I

    iget-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    invoke-static {v2, v3, v1, v4}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->layoutExpandedBlock(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallInstance;Lcom/multitrack/app/player/ui/wall/WallMetrics;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/ui/wall/WallRect;

    .end local v1    # "current":Lcom/multitrack/app/player/ui/wall/WallInstance;
    if-nez v2, :cond_1

    .line 204
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 203
    :cond_1
    move-object v1, v2

    .line 205
    .local v1, "rect":Lcom/multitrack/app/player/ui/wall/WallRect;
    iget v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$vw:F

    iget v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$vh:F

    invoke-static {v1, v2, v3}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->cameraToCenter(Lcom/multitrack/app/player/ui/wall/WallRect;FF)Lkotlin/Pair;

    move-result-object v2

    .end local v1    # "rect":Lcom/multitrack/app/player/ui/wall/WallRect;
    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .local v1, "tx":F
    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 206
    .local v2, "ty":F
    iget-boolean v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$reduceMotion:Z

    if-eqz v3, :cond_2

    iget-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v3, v1, v2}, Lcom/multitrack/app/player/ui/wall/WallCamera;->set(FF)V

    goto :goto_0

    .line 207
    :cond_2
    iget-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Landroidx/compose/animation/core/CubicBezierEasing;

    const v6, 0x3e6147ae    # 0.22f

    const v7, 0x3eb851ec    # 0.36f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v8, v7, v8}, Landroidx/compose/animation/core/CubicBezierEasing;-><init>(FFFF)V

    check-cast v5, Landroidx/compose/animation/core/Easing;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/16 v8, 0x1a4

    const/4 v9, 0x0

    invoke-static {v8, v9, v5, v6, v7}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v5

    check-cast v5, Landroidx/compose/animation/core/AnimationSpec;

    invoke-virtual {v3, v4, v1, v2, v5}, Lcom/multitrack/app/player/ui/wall/WallCamera;->panTo(Lkotlinx/coroutines/CoroutineScope;FFLandroidx/compose/animation/core/AnimationSpec;)V

    .line 208
    .end local v1    # "tx":F
    .end local v2    # "ty":F
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
