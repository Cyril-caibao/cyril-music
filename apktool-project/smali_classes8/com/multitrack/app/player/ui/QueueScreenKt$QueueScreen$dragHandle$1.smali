.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt;->QueueScreen$dragHandle(ZLjava/lang/Long;Ljava/lang/Long;Ljava/util/List;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;FI)Landroidx/compose/ui/Modifier;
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
    c = "com.multitrack.app.player.ui.QueueScreenKt$QueueScreen$dragHandle$1"
    f = "QueueScreen.kt"
    i = {}
    l = {
        0x92
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $currentId:Ljava/lang/Long;

.field final synthetic $dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $index:I

.field final synthetic $itemId:Ljava/lang/Long;

.field final synthetic $localEntries$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $pendingOrder$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $rowHeightPx:F

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $serverEntries$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Ljava/lang/Long;Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;FLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;",
            "Lcom/multitrack/app/player/AppContainer;",
            "F",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$index:I

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$currentId:Ljava/lang/Long;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$itemId:Ljava/lang/Long;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p10, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput p12, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$rowHeightPx:F

    const/4 v0, 0x2

    invoke-direct {p0, v0, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 16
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

    move-object/from16 v0, p0

    new-instance v15, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;

    iget v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$index:I

    iget-object v3, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$currentId:Ljava/lang/Long;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$itemId:Ljava/lang/Long;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget v13, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$rowHeightPx:F

    move-object v1, v15

    move-object/from16 v14, p2

    invoke-direct/range {v1 .. v14}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;-><init>(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Ljava/lang/Long;Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;FLkotlin/coroutines/Continuation;)V

    move-object/from16 v1, p1

    iput-object v1, v15, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->L$0:Ljava/lang/Object;

    check-cast v15, Lkotlin/coroutines/Continuation;

    return-object v15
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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->L$0:Ljava/lang/Object;

    check-cast v4, Landroidx/compose/ui/input/pointer/PointerInputScope;

    iget-object v12, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$itemId:Ljava/lang/Long;

    new-instance v13, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;

    iget v6, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$index:I

    iget-object v7, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iget-object v8, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object v5, v13

    invoke-direct/range {v5 .. v12}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;-><init>(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Ljava/lang/Long;)V

    move-object v6, v13

    check-cast v6, Lkotlin/jvm/functions/Function1;

    new-instance v5, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$2;

    iget-object v8, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$currentId:Ljava/lang/Long;

    iget-object v9, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v10, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iget-object v12, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v14, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v15, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v16, v7

    move-object v7, v5

    invoke-direct/range {v7 .. v16}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$2;-><init>(Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;)V

    move-object v7, v5

    check-cast v7, Lkotlin/jvm/functions/Function0;

    new-instance v5, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;

    iget-object v9, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$currentId:Ljava/lang/Long;

    iget-object v10, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iget-object v13, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v15, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v16, v8

    move-object v8, v5

    move-object/from16 v17, v1

    invoke-direct/range {v8 .. v17}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;-><init>(Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;)V

    move-object v8, v5

    check-cast v8, Lkotlin/jvm/functions/Function0;

    new-instance v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;

    iget v5, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$rowHeightPx:F

    iget-object v9, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v10, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v1, v5, v9, v10, v11}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;-><init>(FLandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x1

    iput v1, v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->label:I

    move-object v5, v4

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGestures(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    return-object v0

    :cond_0
    move-object v0, v2

    move-object v2, v3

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
