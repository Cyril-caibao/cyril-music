.class final Lcom/multitrack/app/player/data/QueueRepository$activate$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->activate(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lcom/multitrack/app/player/data/QueueEntity;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lcom/multitrack/app/player/data/QueueEntity;"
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
    c = "com.multitrack.app.player.data.QueueRepository$activate$2"
    f = "QueueRepository.kt"
    i = {}
    l = {
        0xb5,
        0xb6,
        0xb7
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $queueId:J

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueRepository;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueRepository$activate$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->$queueId:J

    const/4 v0, 0x1

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$activate$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->$queueId:J

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/multitrack/app/player/data/QueueRepository$activate$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$activate$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 180
    iget v1, p0, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .local p1, "$result":Ljava/lang/Object;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p1

    goto :goto_2

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local v1    # "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    move-object v1, p0

    .restart local v1    # "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .line 181
    .restart local v1    # "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v2}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v3

    iget-wide v4, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->$queueId:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x1

    iput v2, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->label:I

    invoke-interface/range {v3 .. v8}, Lcom/multitrack/app/player/data/QueueDao;->activate(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    .line 180
    return-object v0

    .line 182
    :cond_0
    :goto_0
    iget-object v2, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v2}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v2

    iget-wide v3, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->$queueId:J

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v6, 0x2

    iput v6, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->label:I

    invoke-interface {v2, v3, v4, v5}, Lcom/multitrack/app/player/data/QueueDao;->deactivateOthers(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_1

    .line 180
    return-object v0

    .line 183
    :cond_1
    :goto_1
    iget-object v2, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v2}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v2

    iget-wide v3, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->$queueId:J

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v6, 0x3

    iput v6, v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;->label:I

    invoke-interface {v2, v3, v4, v5}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_2

    .line 180
    return-object v0

    .line 183
    :cond_2
    move-object v0, v1

    .end local v1    # "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$activate$2;
    :goto_2
    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
