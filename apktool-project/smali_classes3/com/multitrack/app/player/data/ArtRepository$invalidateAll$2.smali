.class final Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ArtRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/ArtRepository;->invalidateAll(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nArtRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository$invalidateAll$2\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,198:1\n116#2,7:199\n124#2,2:208\n13309#3,2:206\n*S KotlinDebug\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository$invalidateAll$2\n*L\n93#1:199,7\n93#1:208,2\n96#1:206,2\n*E\n"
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
    c = "com.multitrack.app.player.data.ArtRepository$invalidateAll$2"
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
.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/ArtRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ArtRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance v0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-direct {v0, v1, p2}, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 92
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->label:I

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "$i$f$withLock":I
    iget-object v5, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$2:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/ArtRepository;

    const/4 v6, 0x0

    .local v6, "owner$iv":Ljava/lang/Object;
    iget-object v7, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$1:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/sync/Mutex;

    .local v7, "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    iget-object v8, v0, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    .local v8, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v9, v4

    move-object v4, v2

    move-object v2, v0

    goto :goto_0

    .end local v0    # "this":Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v4    # "$i$f$withLock":I
    .end local v6    # "owner$iv":Ljava/lang/Object;
    .end local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v8    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;
    move-object/from16 v4, p1

    .local v4, "$result":Ljava/lang/Object;
    iget-object v5, v2, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$0:Ljava/lang/Object;

    move-object v8, v5

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    .line 93
    .restart local v8    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v5, v2, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v5}, Lcom/multitrack/app/player/data/ArtRepository;->access$getLock$p(Lcom/multitrack/app/player/data/ArtRepository;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v7

    .restart local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    iget-object v5, v2, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    const/4 v6, 0x0

    .restart local v6    # "owner$iv":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 200
    .local v9, "$i$f$withLock":I
    nop

    .line 203
    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v8, v2, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$1:Ljava/lang/Object;

    iput-object v5, v2, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->L$2:Ljava/lang/Object;

    iput v3, v2, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;->label:I

    invoke-interface {v7, v6, v10}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v0, :cond_0

    .line 92
    return-object v0

    .line 204
    :cond_0
    :goto_0
    nop

    .line 205
    const/4 v10, 0x0

    .line 94
    .local v10, "$i$a$-withLock$default-ArtRepository$invalidateAll$2$1":I
    :try_start_0
    invoke-static {v5}, Lcom/multitrack/app/player/data/ArtRepository;->access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 95
    nop

    .end local v8    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v0, 0x0

    .line 96
    .local v0, "$i$a$-runCatching-ArtRepository$invalidateAll$2$1$1":I
    invoke-static {v5}, Lcom/multitrack/app/player/data/ArtRepository;->access$getDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_2

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .local v8, "$this$forEach$iv":[Ljava/lang/Object;
    const/4 v11, 0x0

    .line 206
    .local v11, "$i$f$forEach":I
    array-length v12, v8

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v12, :cond_1

    aget-object v14, v8, v13

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "it":Ljava/io/File;
    const/16 v16, 0x0

    .line 96
    .local v16, "$i$a$-forEach-ArtRepository$invalidateAll$2$1$1$1":I
    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 206
    nop

    .end local v14    # "element$iv":Ljava/lang/Object;
    .end local v15    # "it":Ljava/io/File;
    .end local v16    # "$i$a$-forEach-ArtRepository$invalidateAll$2$1$1$1":I
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 207
    :cond_1
    nop

    .end local v8    # "$this$forEach$iv":[Ljava/lang/Object;
    .end local v11    # "$i$f$forEach":I
    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    .line 96
    :cond_2
    const/4 v8, 0x0

    .line 95
    .end local v0    # "$i$a$-runCatching-ArtRepository$invalidateAll$2$1$1":I
    :goto_2
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :goto_3
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/ArtRepository;->getRevision()I

    move-result v0

    add-int/2addr v0, v3

    invoke-static {v5, v0}, Lcom/multitrack/app/player/data/ArtRepository;->access$setRevision(Lcom/multitrack/app/player/data/ArtRepository;I)V

    .line 99
    nop

    .line 100
    nop

    .end local v10    # "$i$a$-withLock$default-ArtRepository$invalidateAll$2$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 205
    nop

    .line 208
    invoke-interface {v7, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 209
    .end local v6    # "owner$iv":Ljava/lang/Object;
    .end local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    move-object v0, v6

    .local v0, "owner$iv":Ljava/lang/Object;
    move-object v3, v7

    .line 204
    .local v3, "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    nop

    .line 101
    .end local v0    # "owner$iv":Ljava/lang/Object;
    .end local v3    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v9    # "$i$f$withLock":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 208
    .restart local v6    # "owner$iv":Ljava/lang/Object;
    .restart local v7    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .restart local v9    # "$i$f$withLock":I
    :catchall_1
    move-exception v0

    invoke-interface {v7, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
