.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;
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
        "Landroidx/compose/ui/input/pointer/PointerInputScope;",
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
        "Landroidx/compose/ui/input/pointer/PointerInputScope;"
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
    c = "com.multitrack.app.player.ui.wall.WallViewKt$LatticeWall$2$5"
    f = "WallView.kt"
    i = {}
    l = {
        0xfe
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

.field final synthetic $hit:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lcom/multitrack/app/player/ui/wall/WallRect;",
            ">;>;>;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $tapBlank:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $tapCard:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/ui/wall/WallCamera;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/WallCamera;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lcom/multitrack/app/player/ui/wall/WallRect;",
            ">;>;>;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$hit:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$tapCard:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$tapBlank:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$hit:Landroidx/compose/runtime/State;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$tapCard:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$tapBlank:Landroidx/compose/runtime/State;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;-><init>(Lcom/multitrack/app/player/ui/wall/WallCamera;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 249
    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;
    .local p1, "$result":Ljava/lang/Object;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputScope;

    .line 253
    .local v2, "$this$pointerInput":Landroidx/compose/ui/input/pointer/PointerInputScope;
    invoke-interface {v2}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getDensity()F

    move-result v11

    .line 254
    .local v11, "density":F
    new-instance v12, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;

    iget-object v4, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget-object v6, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v7, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$hit:Landroidx/compose/runtime/State;

    iget-object v8, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$tapCard:Landroidx/compose/runtime/State;

    iget-object v9, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->$tapBlank:Landroidx/compose/runtime/State;

    const/4 v10, 0x0

    move-object v3, v12

    move v5, v11

    invoke-direct/range {v3 .. v10}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;-><init>(Lcom/multitrack/app/player/ui/wall/WallCamera;FLkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v12, Lkotlin/jvm/functions/Function2;

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x1

    iput v4, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->label:I

    invoke-static {v2, v12, v3}, Landroidx/compose/foundation/gestures/ForEachGestureKt;->awaitEachGesture(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "$this$pointerInput":Landroidx/compose/ui/input/pointer/PointerInputScope;
    .end local v11    # "density":F
    if-ne v2, v0, :cond_0

    .line 249
    return-object v0

    .line 254
    :cond_0
    move-object v0, v1

    .line 294
    .end local v1    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;
    .restart local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
