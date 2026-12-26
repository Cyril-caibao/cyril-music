.class final Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MediaScanner.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/MediaScanner;->importUri(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/multitrack/app/player/data/SongEntity;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaScanner.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaScanner.kt\ncom/multitrack/app/player/data/MediaScanner$importUri$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,247:1\n1#2:248\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lcom/multitrack/app/player/data/SongEntity;",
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
    c = "com.multitrack.app.player.data.MediaScanner$importUri$2"
    f = "MediaScanner.kt"
    i = {}
    l = {
        0x69,
        0x73
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $uri:Landroid/net/Uri;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/MediaScanner;


# direct methods
.method public static synthetic $r8$lambda$GWnlS8FzGoZRbvfiV0hy6-Johtk(Ljava/util/concurrent/CountDownLatch;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->invokeSuspend$lambda$3$lambda$2$lambda$1(Ljava/util/concurrent/CountDownLatch;Ljava/lang/String;Landroid/net/Uri;)V

    return-void
.end method

.method constructor <init>(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/MediaScanner;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/MediaScanner$importUri$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    iput-object p2, p0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->$uri:Landroid/net/Uri;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$3$lambda$2$lambda$1(Ljava/util/concurrent/CountDownLatch;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0
    .param p0, "$latch"    # Ljava/util/concurrent/CountDownLatch;

    .line 110
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    iget-object v2, p0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->$uri:Landroid/net/Uri;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;-><init>(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 104
    iget v1, p0, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .local p1, "$result":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "$i$a$-let-MediaScanner$importUri$2$3":I
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v4, v1

    move-object v1, v0

    move-object v0, p1

    goto/16 :goto_2

    .end local v0    # "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .end local v1    # "$i$a$-let-MediaScanner$importUri$2$3":I
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object v0, p0

    .restart local v0    # "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "$i$a$-let-MediaScanner$importUri$2$1":I
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p1

    goto :goto_0

    .end local v0    # "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .end local v1    # "$i$a$-let-MediaScanner$importUri$2$1":I
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 105
    .local v2, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v3, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    iget-object v4, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->$uri:Landroid/net/Uri;

    invoke-static {v3, v4}, Lcom/multitrack/app/player/data/MediaScanner;->access$findSong(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    iget-object v5, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    .end local v2    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    move-object v2, v3

    .line 248
    .local v2, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v3, 0x0

    .line 105
    .local v3, "$i$a$-let-MediaScanner$importUri$2$1":I
    iput v4, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->label:I

    invoke-static {v5, v2, v1}, Lcom/multitrack/app/player/data/MediaScanner;->access$persistOne(Lcom/multitrack/app/player/data/MediaScanner;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "it":Lcom/multitrack/app/player/data/SongEntity;
    if-ne v2, v0, :cond_0

    .line 104
    return-object v0

    .line 105
    :cond_0
    move-object v0, v1

    move v1, v3

    .line 107
    .end local v3    # "$i$a$-let-MediaScanner$importUri$2$1":I
    .restart local v0    # "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .local v1, "$i$a$-let-MediaScanner$importUri$2$1":I
    :goto_0
    return-object v2

    .end local v0    # "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .local v1, "this":Lcom/multitrack/app/player/data/MediaScanner$importUri$2;
    .local v2, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_1
    iget-object v3, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    iget-object v5, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->$uri:Landroid/net/Uri;

    invoke-static {v3, v5}, Lcom/multitrack/app/player/data/MediaScanner;->access$pathOf(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    iget-object v6, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    .local v3, "path":Ljava/lang/String;
    const/4 v7, 0x0

    .line 108
    .local v7, "$i$a$-let-MediaScanner$importUri$2$2":I
    nop

    .end local v2    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v2, 0x0

    .line 109
    .local v2, "$i$a$-runCatching-MediaScanner$importUri$2$2$1":I
    new-instance v8, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v8, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 110
    .local v8, "latch":Ljava/util/concurrent/CountDownLatch;
    invoke-static {v6}, Lcom/multitrack/app/player/data/MediaScanner;->access$getContext$p(Lcom/multitrack/app/player/data/MediaScanner;)Landroid/content/Context;

    move-result-object v6

    new-array v4, v4, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v3, v4, v9

    new-instance v9, Lcom/multitrack/app/player/data/MediaScanner$importUri$2$$ExternalSyntheticLambda0;

    invoke-direct {v9, v8}, Lcom/multitrack/app/player/data/MediaScanner$importUri$2$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v6, v4, v5, v9}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 111
    .end local v3    # "path":Ljava/lang/String;
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x2

    invoke-virtual {v8, v9, v10, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 112
    nop

    .line 113
    nop

    .end local v2    # "$i$a$-runCatching-MediaScanner$importUri$2$2$1":I
    .end local v8    # "latch":Ljava/util/concurrent/CountDownLatch;
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 108
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .end local v7    # "$i$a$-let-MediaScanner$importUri$2$2":I
    :goto_1
    invoke-static {v2}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 107
    nop

    .line 115
    :cond_2
    iget-object v2, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    iget-object v3, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->$uri:Landroid/net/Uri;

    invoke-static {v2, v3}, Lcom/multitrack/app/player/data/MediaScanner;->access$findSong(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v3, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    .line 248
    .local v2, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v4, 0x0

    .line 115
    .local v4, "$i$a$-let-MediaScanner$importUri$2$3":I
    const/4 v5, 0x2

    iput v5, v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;->label:I

    invoke-static {v3, v2, v1}, Lcom/multitrack/app/player/data/MediaScanner;->access$persistOne(Lcom/multitrack/app/player/data/MediaScanner;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "it":Lcom/multitrack/app/player/data/SongEntity;
    if-ne v2, v0, :cond_3

    .line 104
    return-object v0

    .line 115
    :cond_3
    move-object v0, p1

    move-object p1, v2

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_2
    move-object v5, p1

    check-cast v5, Lcom/multitrack/app/player/data/SongEntity;

    move-object p1, v0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local v4    # "$i$a$-let-MediaScanner$importUri$2$3":I
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_4
    return-object v5

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
