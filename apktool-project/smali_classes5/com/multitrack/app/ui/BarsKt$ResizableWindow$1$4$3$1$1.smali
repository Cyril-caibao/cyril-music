.class final Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Bars.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    c = "com.multitrack.app.ui.BarsKt$ResizableWindow$1$4$3$1$1"
    f = "Bars.kt"
    i = {}
    l = {
        0x30b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $density:F

.field final synthetic $hDp$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $maxH:F

.field final synthetic $maxW:F

.field final synthetic $onSizeChange:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/unit/Dp;",
            "Landroidx/compose/ui/unit/Dp;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $safeMinH:F

.field final synthetic $safeMinW:F

.field final synthetic $wDp$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(FFFFFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFFF",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/ui/unit/Dp;",
            "-",
            "Landroidx/compose/ui/unit/Dp;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$density:F

    iput p2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$safeMinW:F

    iput p3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$maxW:F

    iput p4, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$safeMinH:F

    iput p5, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$maxH:F

    iput-object p6, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$onSizeChange:Lkotlin/jvm/functions/Function2;

    iput-object p7, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v10, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;

    iget v1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$density:F

    iget v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$safeMinW:F

    iget v3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$maxW:F

    iget v4, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$safeMinH:F

    iget v5, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$maxH:F

    iget-object v6, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$onSizeChange:Lkotlin/jvm/functions/Function2;

    iget-object v7, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v10

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;-><init>(FFFFFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v10, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->L$0:Ljava/lang/Object;

    check-cast v10, Lkotlin/coroutines/Continuation;

    return-object v10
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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->label:I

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

    iget-object v2, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputScope;

    new-instance v12, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;

    iget v4, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$density:F

    iget v5, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$safeMinW:F

    iget v6, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$maxW:F

    iget v7, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$safeMinH:F

    iget v8, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$maxH:F

    iget-object v9, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$onSizeChange:Lkotlin/jvm/functions/Function2;

    iget-object v10, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;-><init>(FFFFFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    move-object v7, v12

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, v1, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->label:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x7

    const/4 v10, 0x0

    move-object v3, v2

    invoke-static/range {v3 .. v10}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGestures$default(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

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
