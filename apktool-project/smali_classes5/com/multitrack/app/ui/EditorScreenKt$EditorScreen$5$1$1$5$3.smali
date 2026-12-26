.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEditorScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3\n+ 2 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,940:1\n179#2,2:941\n*S KotlinDebug\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3\n*L\n245#1:941,2\n*E\n"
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
    c = "com.multitrack.app.ui.EditorScreenKt$EditorScreen$5$1$1$5$3"
    f = "EditorScreen.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0xed
    }
    m = "invokeSuspend"
    n = {
        "edgeH",
        "edgeV",
        "dirHoldMs"
    }
    s = {
        "F$0",
        "F$1",
        "J$0"
    }
.end annotation


# instance fields
.field final synthetic $density:F

.field final synthetic $hState:Landroidx/compose/foundation/ScrollState;

.field final synthetic $laneWNow$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $sppNow$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field final synthetic $vState:Landroidx/compose/foundation/ScrollState;

.field F$0:F

.field F$1:F

.field J$0:J

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;FLandroidx/compose/foundation/ScrollState;Landroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "F",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iput p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$density:F

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$hState:Landroidx/compose/foundation/ScrollState;

    iput-object p4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$vState:Landroidx/compose/foundation/ScrollState;

    iput-object p5, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$laneWNow$delegate:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$sppNow$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v8, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iget v2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$density:F

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$hState:Landroidx/compose/foundation/ScrollState;

    iget-object v4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$vState:Landroidx/compose/foundation/ScrollState;

    iget-object v5, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$laneWNow$delegate:Landroidx/compose/runtime/State;

    iget-object v6, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$sppNow$delegate:Landroidx/compose/runtime/State;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;-><init>(Lcom/multitrack/app/ui/EditorState;FLandroidx/compose/foundation/ScrollState;Landroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    move-object/from16 v5, p1

    iget-wide v6, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->J$0:J

    iget v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->F$1:F

    iget v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->F$0:F

    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v5, p1

    iget-object v6, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v6}, Lcom/multitrack/app/ui/EditorState;->getDraggingClipId()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_0

    move v6, v3

    goto :goto_0

    :cond_0
    move v6, v4

    :goto_0
    if-eqz v6, :cond_1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_1
    const/high16 v6, 0x42080000    # 34.0f

    iget v7, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$density:F

    mul-float/2addr v7, v6

    const/high16 v6, 0x41e00000    # 28.0f

    iget v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$density:F

    mul-float/2addr v8, v6

    const-wide/16 v9, 0x5a

    move-wide/from16 v18, v9

    move v9, v7

    move-wide/from16 v6, v18

    :goto_1
    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10}, Lcom/multitrack/app/ui/EditorState;->getDraggingClipId()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-lez v10, :cond_2

    move v10, v3

    goto :goto_2

    :cond_2
    move v10, v4

    :goto_2
    if-eqz v10, :cond_11

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput v9, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->F$0:F

    iput v8, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->F$1:F

    iput-wide v6, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->J$0:J

    iput v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->label:I

    const-wide/16 v11, 0x10

    invoke-static {v11, v12, v10}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v0, :cond_3

    return-object v0

    :cond_3
    :goto_3
    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$laneWNow$delegate:Landroidx/compose/runtime/State;

    invoke-static {v10}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$14(Landroidx/compose/runtime/State;)F

    move-result v10

    const/4 v11, 0x0

    cmpg-float v12, v10, v11

    if-lez v12, :cond_10

    sget-object v12, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v12}, Lcom/multitrack/app/model/Project;->getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v12

    sget-object v13, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3$clip$1;->INSTANCE:Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3$clip$1;

    check-cast v13, Lkotlin/jvm/functions/Function1;

    invoke-static {v12, v13}, Lkotlin/sequences/SequencesKt;->flatMap(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v12

    iget-object v13, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v14, 0x0

    invoke-interface {v12}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_4
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v16, v12

    check-cast v16, Lcom/multitrack/app/model/Clip;

    const/16 v17, 0x0

    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/model/Clip;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13}, Lcom/multitrack/app/ui/EditorState;->getDraggingClipId()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_5

    :cond_4
    const/4 v3, 0x1

    const/4 v11, 0x0

    goto :goto_4

    :cond_5
    const/4 v12, 0x0

    :goto_5
    check-cast v12, Lcom/multitrack/app/model/Clip;

    move-object v3, v12

    if-nez v3, :cond_6

    iget-object v0, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    const-string v3, ""

    invoke-virtual {v0, v3}, Lcom/multitrack/app/ui/EditorState;->setDraggingClipId(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0, v4}, Lcom/multitrack/app/ui/EditorState;->setDragActive(Z)V

    goto/16 :goto_e

    :cond_6
    invoke-virtual {v3}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$sppNow$delegate:Landroidx/compose/runtime/State;

    invoke-static {v12}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$15(Landroidx/compose/runtime/State;)F

    move-result v12

    div-float/2addr v11, v12

    iget-object v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getDragDx()F

    move-result v3

    add-float/2addr v11, v3

    iget-object v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getDragGrabX()F

    move-result v3

    add-float/2addr v11, v3

    iget-object v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v3}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v11, v3

    iget-object v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getViewportHeightPx()F

    move-result v3

    const/4 v12, 0x0

    cmpl-float v13, v3, v12

    if-lez v13, :cond_7

    iget-object v12, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v12}, Lcom/multitrack/app/ui/EditorState;->getDragPointerY()F

    move-result v12

    iget-object v13, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v13}, Lcom/multitrack/app/ui/EditorState;->getViewportTopPx()F

    move-result v13

    sub-float/2addr v12, v13

    goto :goto_6

    :cond_7
    const/4 v12, 0x0

    :goto_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    iget-object v15, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v15}, Lcom/multitrack/app/ui/EditorState;->getDragDirAtMs()J

    move-result-wide v15

    sub-long/2addr v13, v15

    cmp-long v13, v13, v6

    if-gtz v13, :cond_8

    const/4 v13, 0x1

    goto :goto_7

    :cond_8
    move v13, v4

    :goto_7
    if-eqz v13, :cond_9

    iget-object v14, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v14}, Lcom/multitrack/app/ui/EditorState;->getDragDirX()F

    move-result v14

    goto :goto_8

    :cond_9
    const/4 v14, 0x0

    :goto_8
    if-eqz v13, :cond_a

    iget-object v15, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v15}, Lcom/multitrack/app/ui/EditorState;->getDragDirY()F

    move-result v15

    goto :goto_9

    :cond_a
    const/4 v15, 0x0

    :goto_9
    move v13, v15

    sget-object v15, Lcom/multitrack/app/ui/EdgeScroll;->INSTANCE:Lcom/multitrack/app/ui/EdgeScroll;

    invoke-virtual {v15, v11, v10, v9, v14}, Lcom/multitrack/app/ui/EdgeScroll;->horizontal(FFFF)F

    move-result v10

    const/4 v11, 0x0

    cmpg-float v14, v10, v11

    if-nez v14, :cond_b

    const/4 v11, 0x1

    goto :goto_a

    :cond_b
    move v11, v4

    :goto_a
    if-nez v11, :cond_d

    iget-object v11, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v11, v10}, Landroidx/compose/foundation/ScrollState;->dispatchRawDelta(F)F

    move-result v10

    const/4 v11, 0x0

    cmpg-float v14, v10, v11

    if-nez v14, :cond_c

    const/4 v11, 0x1

    goto :goto_b

    :cond_c
    move v11, v4

    :goto_b
    if-nez v11, :cond_d

    iget-object v11, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v11}, Lcom/multitrack/app/ui/EditorState;->getDragScrollComp()F

    move-result v14

    add-float/2addr v14, v10

    invoke-virtual {v11, v14}, Lcom/multitrack/app/ui/EditorState;->setDragScrollComp(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v11, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v11}, Lcom/multitrack/app/ui/EditorState;->getDragRootDeltaX()F

    move-result v11

    iget-object v14, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v14}, Lcom/multitrack/app/ui/EditorState;->getDragScrollComp()F

    move-result v14

    add-float/2addr v11, v14

    invoke-virtual {v10, v11}, Lcom/multitrack/app/ui/EditorState;->setDragDx(F)V

    :cond_d
    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10}, Lcom/multitrack/app/ui/EditorState;->getDragCrossTrack()Z

    move-result v10

    if-eqz v10, :cond_10

    const/4 v10, 0x0

    cmpl-float v11, v3, v10

    if-lez v11, :cond_10

    sget-object v11, Lcom/multitrack/app/ui/EdgeScroll;->INSTANCE:Lcom/multitrack/app/ui/EdgeScroll;

    invoke-virtual {v11, v12, v3, v8, v13}, Lcom/multitrack/app/ui/EdgeScroll;->vertical(FFFF)F

    move-result v3

    cmpg-float v11, v3, v10

    if-nez v11, :cond_e

    const/4 v10, 0x1

    goto :goto_c

    :cond_e
    move v10, v4

    :goto_c
    if-nez v10, :cond_10

    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$vState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v10, v3}, Landroidx/compose/foundation/ScrollState;->dispatchRawDelta(F)F

    move-result v3

    const/4 v10, 0x0

    cmpg-float v10, v3, v10

    if-nez v10, :cond_f

    const/4 v10, 0x1

    goto :goto_d

    :cond_f
    move v10, v4

    :goto_d
    if-nez v10, :cond_10

    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10}, Lcom/multitrack/app/ui/EditorState;->getDragScrollCompY()F

    move-result v11

    add-float/2addr v11, v3

    invoke-virtual {v10, v11}, Lcom/multitrack/app/ui/EditorState;->setDragScrollCompY(F)V

    iget-object v3, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v10, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10}, Lcom/multitrack/app/ui/EditorState;->getDragRootDeltaY()F

    move-result v10

    iget-object v11, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v11}, Lcom/multitrack/app/ui/EditorState;->getDragScrollCompY()F

    move-result v11

    add-float/2addr v10, v11

    invoke-virtual {v3, v10}, Lcom/multitrack/app/ui/EditorState;->setDragDy(F)V

    :cond_10
    const/4 v3, 0x1

    goto/16 :goto_1

    :cond_11
    :goto_e
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
