.class final Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nTimelineViews.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TimelineViews.kt\ncom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,817:1\n288#2,2:818\n350#2,7:820\n*S KotlinDebug\n*F\n+ 1 TimelineViews.kt\ncom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1\n*L\n464#1:818,2\n448#1:820,7\n*E\n"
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
    c = "com.multitrack.app.ui.TimelineViewsKt$WaveClipView$3$1"
    f = "TimelineViews.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x177,
        0x1cf
    }
    m = "invokeSuspend"
    n = {
        "$this$awaitEachGesture",
        "$this$awaitEachGesture",
        "down",
        "mode",
        "settled",
        "downRootX",
        "downRootY",
        "slop",
        "lastRootX",
        "lastRootY"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "F$0",
        "F$1",
        "F$2",
        "F$3",
        "F$4"
    }
.end annotation


# instance fields
.field final synthetic $clip:Lcom/multitrack/app/model/Clip;

.field final synthetic $coordsRef:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/layout/LayoutCoordinates;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $ghostX$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ghostY$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $originX$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $originY$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field F$0:F

.field F$1:F

.field F$2:F

.field F$3:F

.field F$4:F

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/Geom;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Lcom/multitrack/app/model/Clip;",
            "Lcom/multitrack/app/ui/Geom;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/layout/LayoutCoordinates;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$geom:Lcom/multitrack/app/ui/Geom;

    iput-object p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$coordsRef:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originX$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originY$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostX$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostY$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p9}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$resetDragState(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragDx(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragDy(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragRootDeltaX(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragRootDeltaY(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragPointerX(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragPointerY(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragScrollComp(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragScrollCompY(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragDirX(F)V

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorState;->setDragDirY(F)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/multitrack/app/ui/EditorState;->setDragCrossTrack(Z)V

    invoke-virtual {p0, v1}, Lcom/multitrack/app/ui/EditorState;->setDragActive(Z)V

    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/multitrack/app/ui/EditorState;->setDraggingClipId(Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$WaveClipView$lambda$34(Landroidx/compose/runtime/MutableState;F)V

    invoke-static {p2, v0}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$WaveClipView$lambda$37(Landroidx/compose/runtime/MutableState;F)V

    return-void
.end method

.method private static final invokeSuspend$settleDrag(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/Geom;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lcom/multitrack/app/ui/EditorState;",
            "Lcom/multitrack/app/model/Clip;",
            "Lcom/multitrack/app/ui/Geom;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    const/4 v5, 0x1

    move-object/from16 v6, p0

    iput-boolean v5, v6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/ui/EditorState;->getDraggingClipId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-static {v0, v3, v4}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->invokeSuspend$resetDragState(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    return-void

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/ui/EditorState;->getDragDx()F

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/ui/EditorState;->getDragDy()F

    move-result v8

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/ui/Geom;->getSpp()F

    move-result v10

    mul-float/2addr v10, v7

    add-float/2addr v9, v10

    const/4 v10, 0x0

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-static {v9}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v9

    iget v10, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v11, 0x0

    const/4 v12, 0x3

    if-ne v10, v12, :cond_3

    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/ui/Geom;->getLanePx()F

    move-result v10

    div-float v10, v8, v10

    invoke-static {v10}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v10

    if-eqz v10, :cond_3

    sget-object v13, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v13}, Lcom/multitrack/app/model/Project;->getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Ljava/util/List;

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_2

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v19, v18

    check-cast v19, Lcom/multitrack/app/model/Track;

    const/16 v20, 0x0

    invoke-virtual/range {v19 .. v19}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v12

    invoke-virtual {v12, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    goto :goto_1

    :cond_1
    nop

    add-int/lit8 v16, v16, 0x1

    const/4 v12, 0x3

    goto :goto_0

    :cond_2
    const/4 v12, -0x1

    move/from16 v16, v12

    :goto_1
    move/from16 v12, v16

    if-ltz v12, :cond_3

    add-int v14, v12, v10

    invoke-virtual {v13}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v15

    sub-int/2addr v15, v5

    invoke-static {v14, v11, v15}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    if-eq v14, v12, :cond_3

    sget-object v15, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v13, v14}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Lcom/multitrack/app/model/Track;

    invoke-virtual {v15, v1, v5}, Lcom/multitrack/app/model/Project;->moveClipToTrack(Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/model/Track;)V

    :cond_3
    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/ui/Geom;->getSpp()F

    move-result v5

    mul-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v10, 0x3f000000    # 0.5f

    cmpl-float v5, v5, v10

    if-ltz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_2

    :cond_4
    move v5, v11

    :goto_2
    iget v10, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-eqz v10, :cond_6

    if-nez v5, :cond_5

    iget v10, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v11, 0x3

    if-ne v10, v11, :cond_6

    :cond_5
    invoke-virtual {v0, v1, v9}, Lcom/multitrack/app/ui/EditorState;->moveClip(Lcom/multitrack/app/model/Clip;I)V

    :cond_6
    invoke-static {v0, v3, v4}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->invokeSuspend$resetDragState(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v10, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$geom:Lcom/multitrack/app/ui/Geom;

    iget-object v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$coordsRef:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originX$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originY$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostX$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostY$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v10

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;-><init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/Geom;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v10, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$0:Ljava/lang/Object;

    check-cast v10, Lkotlin/coroutines/Continuation;

    return-object v10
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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->label:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    move-object/from16 v7, p1

    iget v8, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$4:F

    iget v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$3:F

    iget v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$2:F

    iget v11, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$1:F

    iget v12, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$0:F

    iget-object v13, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$3:Ljava/lang/Object;

    check-cast v13, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v14, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$2:Ljava/lang/Object;

    check-cast v14, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v15, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$1:Ljava/lang/Object;

    check-cast v15, Landroidx/compose/ui/input/pointer/PointerInputChange;

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$0:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    :try_start_0
    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v7

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    move-object v3, v0

    move-object v0, v13

    move-object v1, v14

    goto/16 :goto_13

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v7, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$0:Ljava/lang/Object;

    check-cast v7, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v7

    move-object v7, v3

    goto :goto_0

    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v7, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$0:Ljava/lang/Object;

    check-cast v7, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    sget-object v8, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v9, v2

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v7, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->label:I

    invoke-static {v7, v4, v8, v9}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->awaitFirstDown(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;ZLandroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v0, :cond_0

    return-object v0

    :cond_0
    move-object/from16 v25, v7

    move-object v7, v3

    move-object v3, v8

    move-object/from16 v8, v25

    :goto_0
    check-cast v3, Landroidx/compose/ui/input/pointer/PointerInputChange;

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->isConsumed()Z

    move-result v9

    if-eqz v9, :cond_1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_1
    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v9}, Lcom/multitrack/app/ui/EditorState;->getDraggingClipId()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_2

    move v9, v5

    goto :goto_1

    :cond_2
    move v9, v4

    :goto_1
    if-eqz v9, :cond_3

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const-string v10, ""

    invoke-virtual {v9, v10}, Lcom/multitrack/app/ui/EditorState;->setDraggingClipId(Ljava/lang/String;)V

    :cond_3
    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v9, v4}, Lcom/multitrack/app/ui/EditorState;->setDragActive(Z)V

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    invoke-virtual {v9, v10}, Lcom/multitrack/app/ui/EditorState;->selectClip(Lcom/multitrack/app/model/Clip;)V

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    invoke-virtual {v10}, Lcom/multitrack/app/model/Clip;->getId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/multitrack/app/ui/EditorState;->setDraggingClipId(Ljava/lang/String;)V

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v10

    invoke-static {v10, v11}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v10

    invoke-virtual {v9, v10}, Lcom/multitrack/app/ui/EditorState;->setDragGrabX(F)V

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$coordsRef:Landroidx/compose/runtime/MutableState;

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originX$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originY$delegate:Landroidx/compose/runtime/MutableState;

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v12

    invoke-static {v9, v10, v11, v12, v13}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$WaveClipView$rootOf(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;J)J

    move-result-wide v9

    invoke-static {v9, v10}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v11

    invoke-static {v9, v10}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v9

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v11}, Lcom/multitrack/app/ui/EditorState;->setDragPointerX(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v9}, Lcom/multitrack/app/ui/EditorState;->setDragPointerY(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragScrollComp(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragScrollCompY(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragDx(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragDy(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragRootDeltaX(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragRootDeltaY(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragDirX(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v6}, Lcom/multitrack/app/ui/EditorState;->setDragDirY(F)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const-wide/16 v12, 0x0

    invoke-virtual {v10, v12, v13}, Lcom/multitrack/app/ui/EditorState;->setDragDirAtMs(J)V

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v10, v4}, Lcom/multitrack/app/ui/EditorState;->setDragCrossTrack(Z)V

    invoke-interface {v8}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->getViewConfiguration()Landroidx/compose/ui/platform/ViewConfiguration;

    move-result-object v10

    invoke-interface {v10}, Landroidx/compose/ui/platform/ViewConfiguration;->getTouchSlop()F

    move-result v10

    new-instance v12, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v12}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    nop

    nop

    move v13, v11

    move v14, v9

    new-instance v15, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v15}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    move-object/from16 v25, v15

    move-object v15, v3

    move-object v3, v8

    move v8, v14

    move-object v14, v12

    move v12, v11

    move v11, v9

    move v9, v13

    move-object/from16 v13, v25

    :goto_2
    nop

    :try_start_1
    sget-object v4, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v5, v2

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$0:Ljava/lang/Object;

    iput-object v15, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$1:Ljava/lang/Object;

    iput-object v14, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$2:Ljava/lang/Object;

    iput-object v13, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->L$3:Ljava/lang/Object;

    iput v12, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$0:F

    iput v11, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$1:F

    iput v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$2:F

    iput v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$3:F

    iput v8, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->F$4:F

    const/4 v6, 0x2

    iput v6, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->label:I

    invoke-interface {v3, v4, v5}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->awaitPointerEvent(Landroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v4, v0, :cond_4

    return-object v0

    :cond_4
    move-object/from16 v25, v7

    move-object v7, v4

    move-object/from16 v4, v25

    :goto_3
    :try_start_2
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerEvent;

    move-object v5, v7

    invoke-virtual {v5}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    move-object v5, v6

    const/4 v6, 0x0

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v17, v5

    check-cast v17, Landroidx/compose/ui/input/pointer/PointerInputChange;

    const/16 v18, 0x0

    move-object/from16 p1, v0

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object/from16 v19, v3

    move-object/from16 v24, v4

    :try_start_3
    invoke-virtual {v15}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v3

    invoke-static {v0, v1, v3, v4}, Landroidx/compose/ui/input/pointer/PointerId;->equals-impl0(JJ)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_5

    :cond_5
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v3, v19

    move-object/from16 v4, v24

    goto :goto_4

    :cond_6
    move-object/from16 p1, v0

    move-object/from16 v19, v3

    move-object/from16 v24, v4

    const/4 v5, 0x0

    :goto_5
    check-cast v5, Landroidx/compose/ui/input/pointer/PointerInputChange;

    if-nez v5, :cond_7

    goto/16 :goto_12

    :cond_7
    move-object v0, v5

    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$coordsRef:Landroidx/compose/runtime/MutableState;

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originX$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$originY$delegate:Landroidx/compose/runtime/MutableState;

    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v5

    invoke-static {v1, v3, v4, v5, v6}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$WaveClipView$rootOf(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v1

    sub-float/2addr v1, v9

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v5

    sub-float/2addr v5, v8

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v6

    move v9, v6

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v6

    move v8, v6

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v6

    sub-float/2addr v6, v12

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v7

    sub-float/2addr v7, v11

    move/from16 v17, v8

    iget v8, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    move/from16 v18, v9

    const/4 v9, 0x2

    if-eq v8, v9, :cond_9

    iget v8, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_8

    goto :goto_6

    :cond_8
    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lcom/multitrack/app/ui/EditorState;->setDragDirX(F)V

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v1, v5}, Lcom/multitrack/app/ui/EditorState;->setDragDirY(F)V

    move/from16 v23, v10

    const/4 v8, 0x0

    goto :goto_a

    :cond_9
    :goto_6
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v9, 0x3f000000    # 0.5f

    cmpl-float v8, v8, v9

    const/high16 v21, 0x3f800000    # 1.0f

    const/high16 v22, -0x40800000    # -1.0f

    if-lez v8, :cond_b

    iget-object v8, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/16 v16, 0x0

    cmpl-float v23, v1, v16

    if-lez v23, :cond_a

    move/from16 v1, v21

    goto :goto_7

    :cond_a
    move/from16 v1, v22

    :goto_7
    invoke-virtual {v8, v1}, Lcom/multitrack/app/ui/EditorState;->setDragDirX(F)V

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    move/from16 v23, v10

    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/multitrack/app/ui/EditorState;->setDragDirAtMs(J)V

    goto :goto_8

    :cond_b
    move/from16 v23, v10

    :goto_8
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v8, 0x3f000000    # 0.5f

    cmpl-float v1, v1, v8

    if-lez v1, :cond_d

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v8, 0x0

    cmpl-float v9, v5, v8

    if-lez v9, :cond_c

    move/from16 v5, v21

    goto :goto_9

    :cond_c
    move/from16 v5, v22

    :goto_9
    invoke-virtual {v1, v5}, Lcom/multitrack/app/ui/EditorState;->setDragDirY(F)V

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/multitrack/app/ui/EditorState;->setDragDirAtMs(J)V

    goto :goto_a

    :cond_d
    const/4 v8, 0x0

    :goto_a
    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v9

    invoke-virtual {v15}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v21

    sub-long v9, v9, v21

    iget v0, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-nez v0, :cond_13

    const-wide/16 v0, 0x1c2

    cmp-long v0, v9, v0

    if-ltz v0, :cond_e

    float-to-double v0, v6

    float-to-double v9, v7

    invoke-static {v0, v1, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    cmpg-float v0, v0, v23

    if-gez v0, :cond_e

    const/4 v0, 0x3

    iput v0, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/EditorState;->lockSpan()V

    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    invoke-virtual {v1}, Lcom/multitrack/app/model/Clip;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState;->setDraggingClipId(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState;->setDragCrossTrack(Z)V

    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState;->setDragActive(Z)V

    goto :goto_e

    :cond_e
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v23

    if-gtz v0, :cond_f

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v23

    if-lez v0, :cond_13

    :cond_f
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v23

    if-lez v0, :cond_10

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3f866666    # 1.05f

    mul-float/2addr v1, v5

    cmpl-float v0, v0, v1

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_b

    :cond_10
    const/4 v0, 0x0

    :goto_b
    nop

    if-eqz v0, :cond_11

    const/4 v1, 0x3

    goto :goto_c

    :cond_11
    const/4 v1, 0x2

    :goto_c
    iput v1, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v1}, Lcom/multitrack/app/ui/EditorState;->lockSpan()V

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_d

    :cond_12
    const/4 v0, 0x0

    :goto_d
    invoke-virtual {v1, v0}, Lcom/multitrack/app/ui/EditorState;->setDragCrossTrack(Z)V

    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState;->setDragActive(Z)V

    :cond_13
    :goto_e
    iget v0, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_14

    iget v0, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v5, 0x3

    if-ne v0, v5, :cond_18

    :cond_14
    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v0

    int-to-float v0, v0

    neg-float v0, v0

    iget-object v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$geom:Lcom/multitrack/app/ui/Geom;

    invoke-virtual {v5}, Lcom/multitrack/app/ui/Geom;->getSpp()F

    move-result v5

    div-float/2addr v0, v5

    invoke-static {v6, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v5

    move v0, v5

    iget-object v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostX$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5, v0}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$WaveClipView$lambda$34(Landroidx/compose/runtime/MutableState;F)V

    iget-object v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostY$delegate:Landroidx/compose/runtime/MutableState;

    iget v6, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v9, 0x3

    if-ne v6, v9, :cond_15

    move v6, v7

    goto :goto_f

    :cond_15
    move v6, v8

    :goto_f
    invoke-static {v5, v6}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$WaveClipView$lambda$37(Landroidx/compose/runtime/MutableState;F)V

    iget-object v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v6

    invoke-virtual {v5, v6}, Lcom/multitrack/app/ui/EditorState;->setDragPointerX(F)V

    iget-object v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v6

    invoke-virtual {v5, v6}, Lcom/multitrack/app/ui/EditorState;->setDragPointerY(F)V

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3, v0}, Lcom/multitrack/app/ui/EditorState;->setDragRootDeltaX(F)V

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget v4, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_16

    move v5, v7

    goto :goto_10

    :cond_16
    move v5, v8

    :goto_10
    invoke-virtual {v3, v5}, Lcom/multitrack/app/ui/EditorState;->setDragRootDeltaY(F)V

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v4, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v4}, Lcom/multitrack/app/ui/EditorState;->getDragScrollComp()F

    move-result v4

    add-float/2addr v4, v0

    invoke-virtual {v3, v4}, Lcom/multitrack/app/ui/EditorState;->setDragDx(F)V

    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget v3, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_17

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getDragScrollCompY()F

    move-result v3

    add-float v5, v7, v3

    goto :goto_11

    :cond_17
    move v5, v8

    :goto_11
    invoke-virtual {v0, v5}, Lcom/multitrack/app/ui/EditorState;->setDragDy(F)V

    :cond_18
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move v6, v8

    move/from16 v8, v17

    move/from16 v9, v18

    move-object/from16 v3, v19

    move/from16 v10, v23

    move-object/from16 v7, v24

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto/16 :goto_2

    :cond_19
    move/from16 v23, v10

    :goto_12
    iget v0, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    iput-boolean v0, v13, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    :cond_1a
    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$geom:Lcom/multitrack/app/ui/Geom;

    iget-object v4, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostX$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostY$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v17, v13

    move-object/from16 v18, v0

    move-object/from16 v19, v1

    move-object/from16 v20, v3

    move-object/from16 v21, v14

    move-object/from16 v22, v4

    move-object/from16 v23, v5

    invoke-static/range {v17 .. v23}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->invokeSuspend$settleDrag(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/Geom;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    iget-boolean v0, v13, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_1b

    iget-object v0, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v1, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    iget-object v3, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$geom:Lcom/multitrack/app/ui/Geom;

    iget-object v4, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostX$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostY$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v17, v13

    move-object/from16 v18, v0

    move-object/from16 v19, v1

    move-object/from16 v20, v3

    move-object/from16 v21, v14

    move-object/from16 v22, v4

    move-object/from16 v23, v5

    invoke-static/range {v17 .. v23}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->invokeSuspend$settleDrag(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/Geom;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    :cond_1b
    nop

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catchall_1
    move-exception v0

    move-object v3, v0

    move-object v0, v13

    move-object v1, v14

    move-object/from16 v7, v24

    goto :goto_13

    :catchall_2
    move-exception v0

    move-object/from16 v24, v4

    move-object v3, v0

    move-object v0, v13

    move-object v1, v14

    move-object/from16 v7, v24

    :goto_13
    iget-boolean v4, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v4, :cond_1c

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$clip:Lcom/multitrack/app/model/Clip;

    iget-object v11, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$geom:Lcom/multitrack/app/ui/Geom;

    iget-object v13, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostX$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v2, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->$ghostY$delegate:Landroidx/compose/runtime/MutableState;

    move-object v8, v0

    move-object v12, v1

    invoke-static/range {v8 .. v14}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$3$1;->invokeSuspend$settleDrag(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/Geom;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    :cond_1c
    throw v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
