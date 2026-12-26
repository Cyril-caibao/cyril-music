.class final Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AnalysisScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/AnalysisScreenKt;->AnalysisScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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
    c = "com.multitrack.app.player.ui.AnalysisScreenKt$AnalysisScreen$2$1"
    f = "AnalysisScreen.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $clipL$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $clipN$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $clipR$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12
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

    new-instance v11, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v7, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object v0, v11

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/coroutines/Continuation;

    return-object v11
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$32(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$35(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$38(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/high16 v2, -0x3d100000    # -120.0f

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$8(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$11(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$14(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$17(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$20(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$2$1;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$23(Landroidx/compose/runtime/MutableFloatState;F)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
