.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3;->invoke()V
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
    c = "com.multitrack.app.player.ui.QueueScreenKt$QueueScreen$4$4$3$1$1"
    f = "QueueScreen.kt"
    i = {}
    l = {
        0x128
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $id:J

.field final synthetic $playback$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;JLandroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "J",
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-wide p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$id:J

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$playback$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v6, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-wide v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$id:J

    iget-object v4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$playback$delegate:Landroidx/compose/runtime/State;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;JLandroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->label:I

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

    iget-object v2, v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v2}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object v3

    iget-wide v4, v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$id:J

    iget-object v2, v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$playback$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$1(Landroidx/compose/runtime/State;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackUi;->getIndex()I

    move-result v6

    iget-object v2, v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->$playback$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$1(Landroidx/compose/runtime/State;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackUi;->getPositionMs()J

    move-result-wide v7

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x1

    iput v2, v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$4$3$1$1;->label:I

    invoke-virtual/range {v3 .. v9}, Lcom/multitrack/app/player/data/QueueRepository;->saveCursor(JIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
