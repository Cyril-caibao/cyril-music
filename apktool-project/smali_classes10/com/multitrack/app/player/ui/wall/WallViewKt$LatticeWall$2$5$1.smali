.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWallView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,953:1\n288#2,2:954\n*S KotlinDebug\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1\n*L\n265#1:954,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;"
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
    c = "com.multitrack.app.player.ui.wall.WallViewKt$LatticeWall$2$5$1"
    f = "WallView.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xff,
        0x108
    }
    m = "invokeSuspend"
    n = {
        "$this$awaitEachGesture",
        "$this$awaitEachGesture",
        "down",
        "tracker",
        "dragging",
        "travelled",
        "last"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "I$0",
        "J$0",
        "J$1"
    }
.end annotation


# instance fields
.field final synthetic $camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

.field final synthetic $density:F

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

.field I$0:I

.field J$0:J

.field J$1:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/ui/wall/WallCamera;FLkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/WallCamera;",
            "F",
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
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iput p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    iput-object p3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$hit:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$tapCard:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$tapBlank:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v8, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$hit:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$tapCard:Landroidx/compose/runtime/State;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$tapBlank:Landroidx/compose/runtime/State;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;-><init>(Lcom/multitrack/app/player/ui/wall/WallCamera;FLkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public final invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 254
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;
    move-object/from16 v5, p1

    .local v5, "$result":Ljava/lang/Object;
    iget-wide v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->J$1:J

    .local v6, "last":J
    iget-wide v8, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->J$0:J

    .local v8, "travelled":J
    iget v10, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->I$0:I

    .local v10, "dragging":Z
    iget-object v11, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$2:Ljava/lang/Object;

    check-cast v11, Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    .local v11, "tracker":Landroidx/compose/ui/input/pointer/util/VelocityTracker;
    iget-object v12, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$1:Ljava/lang/Object;

    check-cast v12, Landroidx/compose/ui/input/pointer/PointerInputChange;

    .local v12, "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    iget-object v13, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$0:Ljava/lang/Object;

    check-cast v13, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    .local v13, "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move v11, v10

    move-wide v9, v8

    move-wide v7, v6

    move-object v6, v5

    goto/16 :goto_2

    .end local v2    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v6    # "last":J
    .end local v8    # "travelled":J
    .end local v10    # "dragging":Z
    .end local v11    # "tracker":Landroidx/compose/ui/input/pointer/util/VelocityTracker;
    .end local v12    # "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .end local v13    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    :pswitch_1
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;
    move-object/from16 v5, p1

    .restart local v5    # "$result":Ljava/lang/Object;
    iget-object v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$0:Ljava/lang/Object;

    check-cast v6, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    .local v6, "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v6

    move-object v6, v5

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v6    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;
    move-object/from16 v5, p1

    .restart local v5    # "$result":Ljava/lang/Object;
    iget-object v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$0:Ljava/lang/Object;

    check-cast v6, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    .line 255
    .restart local v6    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$0:Ljava/lang/Object;

    iput v3, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->label:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object v7, v6

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->awaitFirstDown$default(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;ZLandroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_0

    .line 254
    return-object v0

    .line 255
    :cond_0
    move-object/from16 v19, v6

    move-object v6, v5

    move-object v5, v7

    move-object/from16 v7, v19

    .line 254
    .end local v5    # "$result":Ljava/lang/Object;
    .local v6, "$result":Ljava/lang/Object;
    .local v7, "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    :goto_0
    check-cast v5, Landroidx/compose/ui/input/pointer/PointerInputChange;

    .line 256
    .local v5, "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    invoke-virtual {v5}, Landroidx/compose/ui/input/pointer/PointerInputChange;->isConsumed()Z

    move-result v8

    if-eqz v8, :cond_1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 257
    :cond_1
    iget-object v8, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v8}, Lcom/multitrack/app/player/ui/wall/WallCamera;->stop()V

    .line 258
    new-instance v8, Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    invoke-direct {v8}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;-><init>()V

    .line 259
    .local v8, "tracker":Landroidx/compose/ui/input/pointer/util/VelocityTracker;
    invoke-virtual {v5}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v9

    invoke-virtual {v5}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v11

    invoke-virtual {v8, v9, v10, v11, v12}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;->addPosition-Uv8p0NA(JJ)V

    .line 260
    const/4 v9, 0x0

    .line 261
    .local v9, "dragging":Z
    sget-object v10, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v10}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v10

    .line 262
    .local v10, "travelled":J
    invoke-virtual {v5}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v12

    move-wide/from16 v19, v12

    move-object v12, v5

    move-object v5, v6

    move-object v13, v7

    move-wide/from16 v6, v19

    move-wide/from16 v21, v10

    move-object v11, v8

    move v10, v9

    move-wide/from16 v8, v21

    .line 263
    .end local v7    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    .end local v9    # "dragging":Z
    .local v5, "$result":Ljava/lang/Object;
    .local v6, "last":J
    .local v8, "travelled":J
    .local v10, "dragging":Z
    .restart local v11    # "tracker":Landroidx/compose/ui/input/pointer/util/VelocityTracker;
    .restart local v12    # "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .restart local v13    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    :goto_1
    nop

    .line 264
    move-object v14, v2

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v13, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$0:Ljava/lang/Object;

    iput-object v12, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$1:Ljava/lang/Object;

    iput-object v11, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->L$2:Ljava/lang/Object;

    iput v10, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->I$0:I

    iput-wide v8, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->J$0:J

    iput-wide v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->J$1:J

    const/4 v15, 0x2

    iput v15, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->label:I

    invoke-static {v13, v4, v14, v3, v4}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->awaitPointerEvent$default(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Landroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v0, :cond_2

    .line 254
    return-object v0

    .line 264
    :cond_2
    move-wide/from16 v19, v6

    move-object v6, v5

    move-object v5, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move v11, v10

    move-wide v9, v8

    move-wide/from16 v7, v19

    .line 254
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v8    # "travelled":J
    .end local v10    # "dragging":Z
    .local v6, "$result":Ljava/lang/Object;
    .local v7, "last":J
    .local v9, "travelled":J
    .local v11, "dragging":Z
    .local v12, "tracker":Landroidx/compose/ui/input/pointer/util/VelocityTracker;
    .local v13, "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .local v14, "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    :goto_2
    check-cast v5, Landroidx/compose/ui/input/pointer/PointerEvent;

    .line 265
    .local v5, "event":Landroidx/compose/ui/input/pointer/PointerEvent;
    invoke-virtual {v5}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v15

    move-object v5, v15

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 954
    .local v15, "$i$f$firstOrNull":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    .end local v5    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object/from16 v17, v5

    check-cast v17, Landroidx/compose/ui/input/pointer/PointerInputChange;

    .local v17, "it":Landroidx/compose/ui/input/pointer/PointerInputChange;
    const/16 v18, 0x0

    .line 265
    .local v18, "$i$a$-firstOrNull-WallViewKt$LatticeWall$2$5$1$change$1":I
    invoke-virtual/range {v17 .. v17}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v3

    move-object/from16 p1, v0

    invoke-virtual {v13}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v0

    invoke-static {v3, v4, v0, v1}, Landroidx/compose/ui/input/pointer/PointerId;->equals-impl0(JJ)Z

    move-result v0

    .line 954
    .end local v17    # "it":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .end local v18    # "$i$a$-firstOrNull-WallViewKt$LatticeWall$2$5$1$change$1":I
    if-eqz v0, :cond_3

    goto :goto_4

    :cond_3
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto :goto_3

    .line 955
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_4
    move-object/from16 p1, v0

    const/4 v5, 0x0

    .line 265
    .end local v15    # "$i$f$firstOrNull":I
    :goto_4
    check-cast v5, Landroidx/compose/ui/input/pointer/PointerInputChange;

    if-nez v5, :cond_5

    move-object v1, v6

    .end local v7    # "last":J
    .end local v9    # "travelled":J
    .end local v14    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    goto/16 :goto_6

    .restart local v7    # "last":J
    .restart local v9    # "travelled":J
    .restart local v14    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    :cond_5
    move-object v0, v5

    .line 266
    .local v0, "change":Landroidx/compose/ui/input/pointer/PointerInputChange;
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->isConsumed()Z

    move-result v1

    if-nez v1, :cond_9

    .line 267
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v3

    invoke-static {v3, v4, v7, v8}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v3

    .line 268
    .end local v7    # "last":J
    .local v3, "delta":J
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v7

    .line 269
    .restart local v7    # "last":J
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 270
    if-nez v11, :cond_6

    .line 271
    invoke-static {v9, v10, v3, v4}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v9

    .line 272
    invoke-static {v9, v10}, Landroidx/compose/ui/geometry/Offset;->getDistance-impl(J)F

    move-result v1

    invoke-interface {v14}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->getViewConfiguration()Landroidx/compose/ui/platform/ViewConfiguration;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/ui/platform/ViewConfiguration;->getTouchSlop()F

    move-result v5

    cmpl-float v1, v1, v5

    if-lez v1, :cond_6

    const/4 v1, 0x1

    move v11, v1

    .line 274
    :cond_6
    if-eqz v11, :cond_7

    .line 275
    move-object v1, v6

    .end local v6    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v5

    move-wide v15, v7

    .end local v7    # "last":J
    .local v15, "last":J
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v7

    invoke-virtual {v12, v5, v6, v7, v8}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;->addPosition-Uv8p0NA(JJ)V

    .line 276
    iget-object v5, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v6

    iget v7, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    div-float/2addr v6, v7

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v7

    iget v8, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    div-float/2addr v7, v8

    invoke-virtual {v5, v6, v7}, Lcom/multitrack/app/player/ui/wall/WallCamera;->move(FF)V

    .line 277
    .end local v3    # "delta":J
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    .end local v0    # "change":Landroidx/compose/ui/input/pointer/PointerInputChange;
    goto :goto_5

    .line 274
    .end local v1    # "$result":Ljava/lang/Object;
    .end local v15    # "last":J
    .restart local v0    # "change":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .restart local v3    # "delta":J
    .restart local v6    # "$result":Ljava/lang/Object;
    .restart local v7    # "last":J
    :cond_7
    move-object v1, v6

    move-wide v15, v7

    .line 263
    .end local v0    # "change":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .end local v3    # "delta":J
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "last":J
    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local v15    # "last":J
    :goto_5
    move-object/from16 v0, p1

    move-object v5, v1

    move-wide v8, v9

    move v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-wide v6, v15

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_1

    .line 269
    .end local v1    # "$result":Ljava/lang/Object;
    .end local v15    # "last":J
    .restart local v0    # "change":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .restart local v3    # "delta":J
    .restart local v6    # "$result":Ljava/lang/Object;
    .restart local v7    # "last":J
    :cond_8
    move-object v1, v6

    move-wide v15, v7

    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "last":J
    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local v15    # "last":J
    goto :goto_6

    .line 266
    .end local v1    # "$result":Ljava/lang/Object;
    .end local v3    # "delta":J
    .end local v15    # "last":J
    .restart local v6    # "$result":Ljava/lang/Object;
    .restart local v7    # "last":J
    :cond_9
    move-object v1, v6

    .line 280
    .end local v0    # "change":Landroidx/compose/ui/input/pointer/PointerInputChange;
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "last":J
    .end local v9    # "travelled":J
    .end local v14    # "$this$awaitEachGesture":Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_6
    if-eqz v11, :cond_a

    .line 281
    .end local v11    # "dragging":Z
    .end local v13    # "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    invoke-virtual {v12}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;->calculateVelocity-9UxMQ8M()J

    move-result-wide v3

    .line 282
    .end local v12    # "tracker":Landroidx/compose/ui/input/pointer/util/VelocityTracker;
    .local v3, "v":J
    invoke-static {v3, v4}, Landroidx/compose/ui/unit/Velocity;->getX-impl(J)F

    move-result v0

    float-to-double v5, v0

    invoke-static {v3, v4}, Landroidx/compose/ui/unit/Velocity;->getY-impl(J)F

    move-result v0

    float-to-double v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v0, v5

    const/high16 v5, 0x42b40000    # 90.0f

    iget v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    mul-float/2addr v6, v5

    cmpl-float v0, v0, v6

    if-lez v0, :cond_c

    .line 283
    iget-object v0, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget-object v5, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v3, v4}, Landroidx/compose/ui/unit/Velocity;->getX-impl(J)F

    move-result v6

    iget v7, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    div-float/2addr v6, v7

    invoke-static {v3, v4}, Landroidx/compose/ui/unit/Velocity;->getY-impl(J)F

    move-result v7

    iget v8, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    div-float/2addr v7, v8

    invoke-virtual {v0, v5, v6, v7}, Lcom/multitrack/app/player/ui/wall/WallCamera;->fling(Lkotlinx/coroutines/CoroutineScope;FF)V

    .end local v3    # "v":J
    goto :goto_7

    .line 287
    .restart local v13    # "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    :cond_a
    iget-object v0, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$hit:Landroidx/compose/runtime/State;

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    .line 288
    invoke-virtual {v13}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v4

    invoke-virtual {v13}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v5

    .line 289
    .end local v13    # "down":Landroidx/compose/ui/input/pointer/PointerInputChange;
    iget v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$density:F

    iget-object v0, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getX()F

    move-result v7

    iget-object v0, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getY()F

    move-result v8

    .line 286
    invoke-static/range {v3 .. v8}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->hitInstance(Ljava/util/List;FFFFF)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v0

    .line 291
    .local v0, "target":Lcom/multitrack/app/player/ui/wall/WallInstance;
    if-eqz v0, :cond_b

    iget-object v3, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$tapCard:Landroidx/compose/runtime/State;

    invoke-interface {v3}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/jvm/functions/Function1;

    invoke-interface {v3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .end local v0    # "target":Lcom/multitrack/app/player/ui/wall/WallInstance;
    :cond_b
    iget-object v0, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$5$1;->$tapBlank:Landroidx/compose/runtime/State;

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 293
    :cond_c
    :goto_7
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
