.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nEditorScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,940:1\n288#2,2:941\n*S KotlinDebug\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1\n*L\n406#1:941,2\n*E\n"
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
    c = "com.multitrack.app.ui.EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1"
    f = "EditorScreen.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x189,
        0x195
    }
    m = "invokeSuspend"
    n = {
        "$this$awaitEachGesture",
        "$this$awaitEachGesture",
        "down",
        "mode",
        "slop"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "I$0",
        "F$0"
    }
.end annotation


# instance fields
.field final synthetic $hitRadius:F

.field final synthetic $latestLineX$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $latestPps$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $latestScroll$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field F$0:F

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(FLcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$hitRadius:F

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestLineX$delegate:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestPps$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$frameAt(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;F)I"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invokeSuspend$secAt(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)F

    move-result v0

    const v1, 0xac44

    int-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private static final invokeSuspend$secAt(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)F
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;F)F"
        }
    .end annotation

    invoke-static {p0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$42$lambda$41$lambda$26(Landroidx/compose/runtime/State;)F

    move-result v0

    add-float/2addr v0, p2

    invoke-static {p1}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$42$lambda$41$lambda$27(Landroidx/compose/runtime/State;)F

    move-result v1

    div-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v0

    return v0
.end method

.method private static final invokeSuspend$seekToX(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;F)V"
        }
    .end annotation

    invoke-static {p1, p2, p3}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invokeSuspend$secAt(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->seekTo(F)V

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

    new-instance v7, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;

    iget v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$hitRadius:F

    iget-object v2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestLineX$delegate:Landroidx/compose/runtime/State;

    iget-object v4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestPps$delegate:Landroidx/compose/runtime/State;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;-><init>(FLcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    move-object/from16 v6, p1

    iget v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->F$0:F

    iget v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->I$0:I

    iget-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$1:Ljava/lang/Object;

    check-cast v9, Landroidx/compose/ui/input/pointer/PointerInputChange;

    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$0:Ljava/lang/Object;

    check-cast v10, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v11, v10

    move-object v10, v9

    move v9, v8

    move v8, v7

    move-object v7, v6

    goto/16 :goto_2

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v6, p1

    iget-object v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$0:Ljava/lang/Object;

    check-cast v7, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v7

    move-object v7, v6

    goto :goto_0

    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v6, p1

    iget-object v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$0:Ljava/lang/Object;

    check-cast v7, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    sget-object v8, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v9, v2

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->label:I

    invoke-static {v7, v4, v8, v9}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->awaitFirstDown(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;ZLandroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v0, :cond_0

    return-object v0

    :cond_0
    move-object/from16 v17, v7

    move-object v7, v6

    move-object v6, v8

    move-object/from16 v8, v17

    :goto_0
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputChange;

    invoke-virtual {v6}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v9

    invoke-static {v9, v10}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v9

    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestLineX$delegate:Landroidx/compose/runtime/State;

    invoke-static {v10}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$42$lambda$41$lambda$25(Landroidx/compose/runtime/State;)F

    move-result v10

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    iget v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$hitRadius:F

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_1
    invoke-virtual {v6}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    iget-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v9, v5}, Lcom/multitrack/app/ui/EditorState;->setSeeking(Z)V

    iget-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    iget-object v11, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestPps$delegate:Landroidx/compose/runtime/State;

    invoke-virtual {v6}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v12

    invoke-static {v12, v13}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v12

    invoke-static {v9, v10, v11, v12}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invokeSuspend$seekToX(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)V

    const/4 v9, 0x0

    invoke-interface {v8}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->getViewConfiguration()Landroidx/compose/ui/platform/ViewConfiguration;

    move-result-object v10

    invoke-interface {v10}, Landroidx/compose/ui/platform/ViewConfiguration;->getTouchSlop()F

    move-result v10

    move/from16 v17, v9

    move-object v9, v6

    move-object v6, v7

    move v7, v10

    move-object v10, v8

    move/from16 v8, v17

    :goto_1
    nop

    sget-object v11, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v12, v2

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->L$1:Ljava/lang/Object;

    iput v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->I$0:I

    iput v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->F$0:F

    iput v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->label:I

    invoke-interface {v10, v11, v12}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->awaitPointerEvent(Landroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v0, :cond_2

    return-object v0

    :cond_2
    move/from16 v17, v7

    move-object v7, v6

    move-object v6, v11

    move-object v11, v10

    move-object v10, v9

    move v9, v8

    move/from16 v8, v17

    :goto_2
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerEvent;

    invoke-virtual {v6}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v12

    move-object v6, v12

    check-cast v6, Ljava/lang/Iterable;

    const/4 v12, 0x0

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v14, v6

    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputChange;

    const/4 v15, 0x0

    move-object/from16 p1, v6

    invoke-virtual {v14}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v5

    invoke-virtual {v10}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v3

    invoke-static {v5, v6, v3, v4}, Landroidx/compose/ui/input/pointer/PointerId;->equals-impl0(JJ)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object/from16 v6, p1

    goto :goto_4

    :cond_3
    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    :goto_4
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputChange;

    if-nez v6, :cond_5

    goto :goto_5

    :cond_5
    move-object v3, v6

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    :goto_5
    iget-object v0, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lcom/multitrack/app/ui/EditorState;->setSeeking(Z)V

    const/4 v5, 0x2

    if-ne v9, v5, :cond_6

    iget-object v0, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lcom/multitrack/app/ui/EditorState;->setPlayheadTouched(Z)V

    :cond_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_7
    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    nop

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v12

    invoke-static {v12, v13}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v12

    invoke-virtual {v10}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v13

    invoke-static {v13, v14}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v13

    sub-float/2addr v12, v13

    float-to-double v12, v12

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v14

    invoke-static {v14, v15}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v14

    invoke-virtual {v10}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v15

    sub-float/2addr v14, v15

    float-to-double v14, v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    nop

    if-nez v9, :cond_9

    cmpl-float v13, v12, v8

    if-lez v13, :cond_8

    const/4 v9, 0x1

    goto :goto_6

    :cond_8
    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v12

    invoke-virtual {v10}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v14

    sub-long/2addr v12, v14

    const-wide/16 v14, 0x1a4

    cmp-long v12, v12, v14

    if-ltz v12, :cond_9

    const/4 v9, 0x2

    iget-object v12, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v13, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    iget-object v14, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestPps$delegate:Landroidx/compose/runtime/State;

    invoke-virtual {v10}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v15

    invoke-static {v13, v14, v15}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invokeSuspend$frameAt(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/multitrack/app/ui/EditorState;->beginSelection(I)V

    :cond_9
    :goto_6
    packed-switch v9, :pswitch_data_1

    goto :goto_7

    :pswitch_3
    iget-object v12, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v13, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    iget-object v14, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestPps$delegate:Landroidx/compose/runtime/State;

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v15

    invoke-static {v13, v14, v15}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invokeSuspend$frameAt(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/multitrack/app/ui/EditorState;->updateSelection(I)V

    goto :goto_7

    :pswitch_4
    iget-object v12, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v13, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    iget-object v14, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->$latestPps$delegate:Landroidx/compose/runtime/State;

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v15

    invoke-static {v12, v13, v14, v15}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$3$1;->invokeSuspend$seekToX(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)V

    goto :goto_8

    :goto_7
    nop

    :goto_8
    move v3, v5

    move v5, v6

    move-object v6, v7

    move v7, v8

    move v8, v9

    move-object v9, v10

    move-object v10, v11

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method
