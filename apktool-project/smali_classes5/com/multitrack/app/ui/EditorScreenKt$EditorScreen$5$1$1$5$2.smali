.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;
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
    c = "com.multitrack.app.ui.EditorScreenKt$EditorScreen$5$1$1$5$2"
    f = "EditorScreen.kt"
    i = {}
    l = {
        0xcd,
        0xd8,
        0xda
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $followPlayhead$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $hState:Landroidx/compose/foundation/ScrollState;

.field final synthetic $laneWidthPx:F

.field final synthetic $manualHoldUntil$delegate:Landroidx/compose/runtime/MutableLongState;

.field final synthetic $ppsFollow$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;FLandroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "F",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableLongState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    iput p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$laneWidthPx:F

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$hState:Landroidx/compose/foundation/ScrollState;

    iput-object p4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$followPlayhead$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$manualHoldUntil$delegate:Landroidx/compose/runtime/MutableLongState;

    iput-object p6, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$ppsFollow$delegate:Landroidx/compose/runtime/State;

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

    new-instance v8, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    iget v2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$laneWidthPx:F

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$hState:Landroidx/compose/foundation/ScrollState;

    iget-object v4, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$followPlayhead$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$manualHoldUntil$delegate:Landroidx/compose/runtime/MutableLongState;

    iget-object v6, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$ppsFollow$delegate:Landroidx/compose/runtime/State;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;-><init>(Lcom/multitrack/app/ui/EditorState;FLandroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->label:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v1, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_1
    move-object v1, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_2
    move-object v1, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v3, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getPlaying()Z

    move-result v3

    if-nez v3, :cond_0

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_0
    :goto_0
    iget-object v3, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getPlaying()Z

    move-result v3

    if-eqz v3, :cond_8

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->label:I

    const-wide/16 v4, 0x10

    invoke-static {v4, v5, v3}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_1

    return-object v0

    :cond_1
    :goto_1
    iget-object v3, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getPlaying()Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$followPlayhead$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$7(Landroidx/compose/runtime/MutableState;)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_5

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-object v5, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$manualHoldUntil$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v5}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$10(Landroidx/compose/runtime/MutableLongState;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    iget-object v3, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getDraggingClipId()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_3

    move v3, v2

    goto :goto_2

    :cond_3
    move v3, v4

    :goto_2
    if-nez v3, :cond_0

    iget-object v3, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getSeeking()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_0

    :cond_4
    iget v3, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$laneWidthPx:F

    const/4 v5, 0x0

    cmpg-float v5, v3, v5

    if-lez v5, :cond_0

    iget-object v5, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v5}, Lcom/multitrack/app/ui/EditorState;->getPlayheadFrame()I

    move-result v5

    int-to-float v5, v5

    const v6, 0xac44

    int-to-float v6, v6

    div-float/2addr v5, v6

    iget-object v6, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$ppsFollow$delegate:Landroidx/compose/runtime/State;

    invoke-static {v6}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->access$invoke$lambda$13(Landroidx/compose/runtime/State;)F

    move-result v6

    mul-float/2addr v5, v6

    iget-object v6, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v6}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v6

    int-to-float v6, v6

    nop

    const/high16 v7, 0x3f400000    # 0.75f

    mul-float/2addr v7, v3

    add-float/2addr v7, v6

    cmpl-float v7, v5, v7

    if-lez v7, :cond_6

    iget-object v6, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$hState:Landroidx/compose/foundation/ScrollState;

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v3

    sub-float v7, v5, v7

    float-to-int v7, v7

    iget-object v8, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v8}, Landroidx/compose/foundation/ScrollState;->getMaxValue()I

    move-result v8

    invoke-static {v7, v4, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    const/4 v8, 0x2

    iput v8, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->label:I

    invoke-virtual {v6, v4, v7}, Landroidx/compose/foundation/ScrollState;->scrollTo(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_5

    return-object v0

    :cond_5
    :goto_3
    goto/16 :goto_0

    :cond_6
    const v7, 0x3df5c28f    # 0.12f

    mul-float v8, v3, v7

    add-float/2addr v8, v6

    cmpg-float v8, v5, v8

    if-gez v8, :cond_0

    iget-object v6, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$hState:Landroidx/compose/foundation/ScrollState;

    mul-float/2addr v7, v3

    sub-float v7, v5, v7

    float-to-int v7, v7

    iget-object v8, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->$hState:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v8}, Landroidx/compose/foundation/ScrollState;->getMaxValue()I

    move-result v8

    invoke-static {v7, v4, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    const/4 v8, 0x3

    iput v8, v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$2;->label:I

    invoke-virtual {v6, v4, v7}, Landroidx/compose/foundation/ScrollState;->scrollTo(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_7

    return-object v0

    :cond_7
    :goto_4
    goto/16 :goto_0

    :cond_8
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
