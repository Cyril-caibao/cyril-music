.class final Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->RulerView(Lcom/multitrack/app/ui/Geom;IFLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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
    c = "com.multitrack.app.ui.TimelineViewsKt$RulerView$4$1"
    f = "TimelineViews.kt"
    i = {}
    l = {
        0x68
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $latestScroll$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onSeek:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onSeekEnd:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onSeekStart:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pxPerSecond:F

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;FLandroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;F",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeekStart:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeekEnd:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeek:Lkotlin/jvm/functions/Function1;

    iput p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$pxPerSecond:F

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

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

    new-instance v7, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeekStart:Lkotlin/jvm/functions/Function0;

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeekEnd:Lkotlin/jvm/functions/Function0;

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeek:Lkotlin/jvm/functions/Function1;

    iget v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$pxPerSecond:F

    iget-object v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;FLandroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->label:I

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

    iget-object v2, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputScope;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$1;

    iget-object v4, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeekStart:Lkotlin/jvm/functions/Function0;

    invoke-direct {v3, v4}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$1;-><init>(Lkotlin/jvm/functions/Function0;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function1;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$2;

    iget-object v5, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeekEnd:Lkotlin/jvm/functions/Function0;

    invoke-direct {v3, v5}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$2;-><init>(Lkotlin/jvm/functions/Function0;)V

    move-object v5, v3

    check-cast v5, Lkotlin/jvm/functions/Function0;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$3;

    iget-object v6, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeekEnd:Lkotlin/jvm/functions/Function0;

    invoke-direct {v3, v6}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$3;-><init>(Lkotlin/jvm/functions/Function0;)V

    move-object v6, v3

    check-cast v6, Lkotlin/jvm/functions/Function0;

    new-instance v3, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$4;

    iget-object v7, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$onSeek:Lkotlin/jvm/functions/Function1;

    iget v8, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$pxPerSecond:F

    iget-object v9, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->$latestScroll$delegate:Landroidx/compose/runtime/State;

    invoke-direct {v3, v7, v8, v9}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1$4;-><init>(Lkotlin/jvm/functions/Function1;FLandroidx/compose/runtime/State;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, v1, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$4$1;->label:I

    move-object v3, v2

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGestures(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    return-object v0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
