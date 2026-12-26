.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;
.super Ljava/lang/Object;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u008a@\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "sec",
        "",
        "emit",
        "(Ljava/lang/Float;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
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

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$hState:Landroidx/compose/foundation/ScrollState;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$laneWLatest$delegate:Landroidx/compose/runtime/State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Float;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Float;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;

    iget v1, v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;

    invoke-direct {v0, p0, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;-><init>(Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    iget-object v0, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->label:I

    const/4 v3, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_1
    iget p1, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->I$0:I

    iget-object v2, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_2
    iget p1, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->I$0:I

    iget-object v2, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    if-nez p1, :cond_1

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :cond_1
    iget-object v4, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v4}, Lcom/multitrack/app/ui/EditorState;->consumeScrollRequest()Ljava/lang/Float;

    iget-object v4, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v4}, Lcom/multitrack/app/ui/EditorState;->getSecondsPerScreen()F

    move-result v4

    const v5, 0x3a83126f    # 0.001f

    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v4

    iget-object v5, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$laneWLatest$delegate:Landroidx/compose/runtime/State;

    invoke-static {v5}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$16(Landroidx/compose/runtime/State;)F

    move-result v5

    div-float/2addr v5, v4

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v4

    mul-float/2addr v4, v5

    float-to-int p1, v4

    iget-object v4, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$hState:Landroidx/compose/foundation/ScrollState;

    iget-object v5, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v5}, Landroidx/compose/foundation/ScrollState;->getMaxValue()I

    move-result v5

    invoke-static {p1, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    iput-object v2, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->L$0:Ljava/lang/Object;

    iput p1, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->I$0:I

    const/4 v6, 0x1

    iput v6, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->label:I

    invoke-virtual {v4, v5, p2}, Landroidx/compose/foundation/ScrollState;->scrollTo(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_2

    return-object v1

    :cond_2
    :goto_1
    iput-object v2, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->L$0:Ljava/lang/Object;

    iput p1, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->I$0:I

    const/4 v4, 0x2

    iput v4, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->label:I

    const-wide/16 v4, 0x10

    invoke-static {v4, v5, p2}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_3

    return-object v1

    :cond_3
    :goto_2
    iget-object v4, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$hState:Landroidx/compose/foundation/ScrollState;

    iget-object v5, v2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v5}, Landroidx/compose/foundation/ScrollState;->getMaxValue()I

    move-result v5

    invoke-static {p1, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    const/4 v5, 0x0

    iput-object v5, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->L$0:Ljava/lang/Object;

    const/4 v5, 0x3

    iput v5, p2, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2$emit$1;->label:I

    invoke-virtual {v4, v3, p2}, Landroidx/compose/foundation/ScrollState;->scrollTo(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {p0, v0, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$4$2;->emit(Ljava/lang/Float;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
