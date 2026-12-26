.class final Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->TrackHeaderView(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;Landroidx/compose/runtime/Composer;I)V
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
    c = "com.multitrack.app.ui.TimelineViewsKt$TrackHeaderView$3"
    f = "TimelineViews.kt"
    i = {}
    l = {
        0xa0
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $dragDy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field final synthetic $track:Lcom/multitrack/app/model/Track;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/Geom;Lcom/multitrack/app/ui/EditorState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Lcom/multitrack/app/model/Track;",
            "Lcom/multitrack/app/ui/Geom;",
            "Lcom/multitrack/app/ui/EditorState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$track:Lcom/multitrack/app/model/Track;

    iput-object p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$geom:Lcom/multitrack/app/ui/Geom;

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$state:Lcom/multitrack/app/ui/EditorState;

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

    new-instance v7, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$track:Lcom/multitrack/app/model/Track;

    iget-object v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$geom:Lcom/multitrack/app/ui/Geom;

    iget-object v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$state:Lcom/multitrack/app/ui/EditorState;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/Geom;Lcom/multitrack/app/ui/EditorState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v2, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputScope;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$1;

    iget-object v4, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v3, v4, v5}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$1;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function1;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;

    iget-object v6, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$track:Lcom/multitrack/app/model/Track;

    iget-object v7, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$geom:Lcom/multitrack/app/ui/Geom;

    iget-object v8, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v9, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;-><init>(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/Geom;Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    move-object v5, v3

    check-cast v5, Lkotlin/jvm/functions/Function0;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$3;

    iget-object v6, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v3, v6, v7}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$3;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    move-object v6, v3

    check-cast v6, Lkotlin/jvm/functions/Function0;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$4;

    iget-object v7, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v3, v7}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$4;-><init>(Landroidx/compose/runtime/MutableState;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, v1, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->label:I

    move-object v3, v2

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGesturesAfterLongPress(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    return-object v0

    :cond_0
    move-object v0, v1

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
