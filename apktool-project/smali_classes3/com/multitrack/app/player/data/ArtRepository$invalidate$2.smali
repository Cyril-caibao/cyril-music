.class final Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ArtRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/ArtRepository;->invalidate(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nArtRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository$invalidate$2\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,198:1\n116#2,7:199\n124#2,2:207\n1#3:206\n*S KotlinDebug\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository$invalidate$2\n*L\n80#1:199,7\n80#1:207,2\n*E\n"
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
    c = "com.multitrack.app.player.data.ArtRepository$invalidate$2"
    f = "ArtRepository.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xcb
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "$this$withLock_u24default$iv"
    }
    s = {
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field final synthetic $songId:J

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/ArtRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ArtRepository;JLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ArtRepository;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->$songId:J

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->$songId:J

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;JLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 79
    iget v1, p0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->label:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;
    .local p1, "$result":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "$i$f$withLock":I
    iget-wide v3, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->J$0:J

    iget-object v5, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$2:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/ArtRepository;

    const/4 v6, 0x0

    .local v6, "owner$iv":Ljava/lang/Object;
    iget-object v7, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/sync/Mutex;

    .local v7, "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    iget-object v8, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    .local v8, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v0    # "this":Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;
    .end local v1    # "$i$f$withLock":I
    .end local v6    # "owner$iv":Ljava/lang/Object;
    .end local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v8    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v3, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$0:Ljava/lang/Object;

    move-object v8, v3

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    .line 80
    .restart local v8    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v3, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v3}, Lcom/multitrack/app/player/data/ArtRepository;->access$getLock$p(Lcom/multitrack/app/player/data/ArtRepository;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v7

    .restart local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    iget-object v5, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iget-wide v3, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->$songId:J

    .line 199
    const/4 v6, 0x0

    .restart local v6    # "owner$iv":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 200
    .local v9, "$i$f$withLock":I
    nop

    .line 203
    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v8, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$0:Ljava/lang/Object;

    iput-object v7, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->L$2:Ljava/lang/Object;

    iput-wide v3, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->J$0:J

    iput v2, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;->label:I

    invoke-interface {v7, v6, v10}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v0, :cond_0

    .line 79
    return-object v0

    .line 203
    :cond_0
    move-object v0, v1

    move v1, v9

    .line 204
    .end local v9    # "$i$f$withLock":I
    .restart local v0    # "this":Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;
    .local v1, "$i$f$withLock":I
    :goto_0
    nop

    .line 205
    const/4 v9, 0x0

    .line 81
    .local v9, "$i$a$-withLock$default-ArtRepository$invalidate$2$1":I
    :try_start_0
    invoke-static {v5}, Lcom/multitrack/app/player/data/ArtRepository;->access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v10

    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 82
    nop

    .end local v8    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_1
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 206
    const/4 v8, 0x0

    .line 82
    .local v8, "$i$a$-runCatching-ArtRepository$invalidate$2$1$1":I
    new-instance v10, Ljava/io/File;

    invoke-static {v5}, Lcom/multitrack/app/player/data/ArtRepository;->access$getDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v10, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v3

    .end local v8    # "$i$a$-runCatching-ArtRepository$invalidate$2$1$1":I
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    :try_start_2
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    :goto_1
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/ArtRepository;->getRevision()I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v5, v3}, Lcom/multitrack/app/player/data/ArtRepository;->access$setRevision(Lcom/multitrack/app/player/data/ArtRepository;I)V

    .line 84
    nop

    .line 85
    nop

    .end local v9    # "$i$a$-withLock$default-ArtRepository$invalidate$2$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 205
    nop

    .line 207
    invoke-interface {v7, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 208
    .end local v6    # "owner$iv":Ljava/lang/Object;
    .end local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    move-object v2, v6

    .local v2, "owner$iv":Ljava/lang/Object;
    move-object v3, v7

    .line 204
    .local v3, "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    nop

    .line 86
    .end local v1    # "$i$f$withLock":I
    .end local v2    # "owner$iv":Ljava/lang/Object;
    .end local v3    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 207
    .restart local v1    # "$i$f$withLock":I
    .restart local v6    # "owner$iv":Ljava/lang/Object;
    .restart local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    :catchall_1
    move-exception v2

    invoke-interface {v7, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
