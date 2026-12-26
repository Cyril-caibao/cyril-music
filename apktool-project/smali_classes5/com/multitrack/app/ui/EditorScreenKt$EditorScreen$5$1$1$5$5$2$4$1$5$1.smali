.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nEditorScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,940:1\n766#2:941\n857#2,2:942\n1855#2,2:944\n1747#2,3:946\n*S KotlinDebug\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1\n*L\n465#1:941\n465#1:942,2\n495#1:944,2\n502#1:946,3\n*E\n"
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
    c = "com.multitrack.app.ui.EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1"
    f = "EditorScreen.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x1cc,
        0x1d0
    }
    m = "invokeSuspend"
    n = {
        "$this$awaitEachGesture",
        "$this$awaitEachGesture",
        "lastY",
        "lastX"
    }
    s = {
        "L$0",
        "L$0",
        "F$0",
        "F$1"
    }
.end annotation


# instance fields
.field final synthetic $hState:Landroidx/compose/foundation/ScrollState;

.field final synthetic $laneWLatest$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pinching$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field F$0:F

.field F$1:F

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$hState:Landroidx/compose/foundation/ScrollState;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$laneWLatest$delegate:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$pinching$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v6, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$hState:Landroidx/compose/foundation/ScrollState;

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$laneWLatest$delegate:Landroidx/compose/runtime/State;

    iget-object v4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$pinching$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;-><init>(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    move-object/from16 v6, p1

    iget v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->F$1:F

    iget v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->F$0:F

    iget-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->L$0:Ljava/lang/Object;

    check-cast v9, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v9

    move v9, v8

    move v8, v7

    move-object v7, v6

    goto :goto_2

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v6, p1

    iget-object v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->L$0:Ljava/lang/Object;

    check-cast v7, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v6, p1

    iget-object v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->L$0:Ljava/lang/Object;

    check-cast v7, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    sget-object v8, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v9, v2

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->L$0:Ljava/lang/Object;

    iput v4, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->label:I

    invoke-static {v7, v5, v8, v9}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->awaitFirstDown(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;ZLandroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v0, :cond_0

    return-object v0

    :cond_0
    :goto_0
    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, -0x40800000    # -1.0f

    move/from16 v18, v9

    move-object v9, v7

    move/from16 v7, v18

    :goto_1
    nop

    sget-object v10, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v11, v2

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->L$0:Ljava/lang/Object;

    iput v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->F$0:F

    iput v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->F$1:F

    iput v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->label:I

    invoke-interface {v9, v10, v11}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->awaitPointerEvent(Landroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v0, :cond_1

    return-object v0

    :cond_1
    move/from16 v18, v7

    move-object v7, v6

    move-object v6, v10

    move-object v10, v9

    move v9, v8

    move/from16 v8, v18

    :goto_2
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerEvent;

    invoke-virtual {v6}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    const/4 v12, 0x0

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    const/4 v14, 0x0

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :cond_2
    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v16, v11

    check-cast v16, Landroidx/compose/ui/input/pointer/PointerInputChange;

    const/16 v17, 0x0

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-interface {v13, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    nop

    move-object v11, v13

    check-cast v11, Ljava/util/List;

    nop

    nop

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-lt v12, v3, :cond_8

    const/4 v12, 0x0

    invoke-interface {v11, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/compose/ui/input/pointer/PointerInputChange;

    invoke-virtual {v13}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v13

    invoke-static {v13, v14}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v13

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputChange;

    invoke-virtual {v14}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v14

    invoke-static {v14, v15}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v14

    sub-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    invoke-interface {v11, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputChange;

    invoke-virtual {v14}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v14

    invoke-static {v14, v15}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v14

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroidx/compose/ui/input/pointer/PointerInputChange;

    invoke-virtual {v15}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v15

    sub-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/4 v14, 0x0

    cmpl-float v15, v9, v14

    if-lez v15, :cond_5

    cmpl-float v14, v13, v14

    if-lez v14, :cond_5

    sub-float v14, v13, v9

    sub-float v8, v11, v8

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v15

    const/high16 v16, 0x40800000    # 4.0f

    cmpl-float v15, v15, v16

    if-ltz v15, :cond_5

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v8, v14, v8

    if-lez v8, :cond_5

    div-float v8, v13, v9

    const v14, 0x3f666666    # 0.9f

    const v15, 0x3f8ccccd    # 1.1f

    invoke-static {v8, v14, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v9, v8, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v14, 0x3b83126f    # 0.004f

    cmpl-float v9, v9, v14

    if-lez v9, :cond_5

    iget-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$laneWLatest$delegate:Landroidx/compose/runtime/State;

    invoke-static {v9}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$16(Landroidx/compose/runtime/State;)F

    move-result v9

    iget-object v12, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v12}, Lcom/multitrack/app/ui/EditorState;->getSecondsPerScreen()F

    move-result v12

    const v14, 0x3a83126f    # 0.001f

    invoke-static {v12, v14}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v12

    div-float/2addr v9, v12

    iget-object v12, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v12}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v12

    int-to-float v12, v12

    iget-object v15, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$laneWLatest$delegate:Landroidx/compose/runtime/State;

    invoke-static {v15}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$16(Landroidx/compose/runtime/State;)F

    move-result v15

    const/high16 v16, 0x40000000    # 2.0f

    div-float v15, v15, v16

    add-float/2addr v12, v15

    div-float/2addr v12, v9

    iget-object v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v9}, Lcom/multitrack/app/ui/EditorState;->getSecondsPerScreen()F

    move-result v9

    iget-object v15, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v15, v8, v12}, Lcom/multitrack/app/ui/EditorState;->pinchZoom(FF)V

    iget-object v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v8}, Lcom/multitrack/app/ui/EditorState;->getSecondsPerScreen()F

    move-result v8

    sub-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v8, v8, v14

    if-lez v8, :cond_4

    move v8, v4

    goto :goto_4

    :cond_4
    move v8, v5

    :goto_4
    move v12, v8

    :cond_5
    move v8, v13

    move v9, v11

    iget-object v11, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$pinching$delegate:Landroidx/compose/runtime/MutableState;

    if-eqz v12, :cond_6

    move v13, v4

    goto :goto_5

    :cond_6
    move v13, v5

    :goto_5
    invoke-static {v11, v13}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$42$lambda$41$lambda$40$lambda$36$lambda$32(Landroidx/compose/runtime/MutableState;Z)V

    if-eqz v12, :cond_9

    invoke-virtual {v6}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    const/4 v12, 0x0

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_6
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v14, v11

    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputChange;

    const/4 v15, 0x0

    invoke-virtual {v14}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    goto :goto_6

    :cond_7
    nop

    goto :goto_7

    :cond_8
    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, -0x40800000    # -1.0f

    iget-object v11, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$pinching$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v11, v5}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$42$lambda$41$lambda$40$lambda$36$lambda$32(Landroidx/compose/runtime/MutableState;Z)V

    :cond_9
    :goto_7
    invoke-virtual {v6}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v11

    move-object v6, v11

    check-cast v6, Ljava/lang/Iterable;

    const/4 v11, 0x0

    instance-of v12, v6, Ljava/util/Collection;

    if-eqz v12, :cond_a

    move-object v12, v6

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_a

    move v6, v5

    goto :goto_8

    :cond_a
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_b
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Landroidx/compose/ui/input/pointer/PointerInputChange;

    const/4 v14, 0x0

    invoke-virtual {v13}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v13

    if-eqz v13, :cond_b

    move v6, v4

    goto :goto_8

    :cond_c
    move v6, v5

    :goto_8
    if-nez v6, :cond_d

    iget-object v0, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$4$1$5$1;->$pinching$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v5}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$42$lambda$41$lambda$40$lambda$36$lambda$32(Landroidx/compose/runtime/MutableState;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_d
    move-object v6, v7

    move v7, v9

    move-object v9, v10

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
