.class final Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;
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
        "Lkotlinx/coroutines/CoroutineScope;",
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
    c = "com.multitrack.app.ui.BarsKt$ResizableWindow$1$1$1"
    f = "Bars.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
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

.field label:I


# direct methods
.method constructor <init>(FFFFLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFF",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxW:F

    iput p2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxH:F

    iput p3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinW:F

    iput p4, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinH:F

    iput-object p5, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v8, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;

    iget v1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxW:F

    iget v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxH:F

    iget v3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinW:F

    iget v4, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinH:F

    iget-object v5, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;-><init>(FFFFLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$1(Landroidx/compose/runtime/MutableState;)F

    move-result v1

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxW:F

    invoke-static {v1, v2}, Landroidx/compose/ui/unit/Dp;->compareTo-0680j_4(FF)I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxW:F

    invoke-static {v1, v2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$2(Landroidx/compose/runtime/MutableState;F)V

    :cond_0
    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$4(Landroidx/compose/runtime/MutableState;)F

    move-result v1

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxH:F

    invoke-static {v1, v2}, Landroidx/compose/ui/unit/Dp;->compareTo-0680j_4(FF)I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$maxH:F

    invoke-static {v1, v2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$5(Landroidx/compose/runtime/MutableState;F)V

    :cond_1
    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$1(Landroidx/compose/runtime/MutableState;)F

    move-result v1

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinW:F

    invoke-static {v1, v2}, Landroidx/compose/ui/unit/Dp;->compareTo-0680j_4(FF)I

    move-result v1

    if-gez v1, :cond_2

    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinW:F

    invoke-static {v1, v2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$2(Landroidx/compose/runtime/MutableState;F)V

    :cond_2
    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$4(Landroidx/compose/runtime/MutableState;)F

    move-result v1

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinH:F

    invoke-static {v1, v2}, Landroidx/compose/ui/unit/Dp;->compareTo-0680j_4(FF)I

    move-result v1

    if-gez v1, :cond_3

    iget-object v1, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    iget v2, v0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$1$1;->$safeMinH:F

    invoke-static {v1, v2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$5(Landroidx/compose/runtime/MutableState;F)V

    :cond_3
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
