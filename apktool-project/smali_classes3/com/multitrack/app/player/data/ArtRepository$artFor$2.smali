.class final Lcom/multitrack/app/player/data/ArtRepository$artFor$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ArtRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/ArtRepository;->artFor(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/io/File;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nArtRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository$artFor$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,198:1\n1#2:199\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Ljava/io/File;",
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
    c = "com.multitrack.app.player.data.ArtRepository$artFor$2"
    f = "ArtRepository.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/ArtRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ArtRepository;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ArtRepository;",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/ArtRepository$artFor$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iput-object p2, p0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v2, p0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 59
    iget v0, p0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/ArtRepository$artFor$2;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v1, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .line 60
    .local v1, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v2, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v2}, Lcom/multitrack/app/player/data/ArtRepository;->access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;

    if-eqz v2, :cond_0

    .end local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    move-object v1, v2

    .line 199
    .local v1, "it":Lcom/multitrack/app/player/data/ArtRepository$CachedArt;
    const/4 v2, 0x0

    .line 60
    .local v2, "$i$a$-let-ArtRepository$artFor$2$1":I
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;->getFile()Ljava/io/File;

    move-result-object v3

    return-object v3

    .line 62
    .end local v2    # "$i$a$-let-ArtRepository$artFor$2$1":I
    .local v1, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_0
    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v3}, Lcom/multitrack/app/player/data/ArtRepository;->access$getCustomDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;

    move-result-object v3

    iget-object v4, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".jpg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    .local v2, "custom":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const-wide/16 v6, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v3, v3, v6

    if-lez v3, :cond_1

    .line 64
    .end local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v1}, Lcom/multitrack/app/player/data/ArtRepository;->access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iget-object v3, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    new-instance v4, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;

    invoke-direct {v4, v2}, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;-><init>(Ljava/io/File;)V

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    return-object v2

    .line 67
    .end local v2    # "custom":Ljava/io/File;
    .restart local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_1
    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v3}, Lcom/multitrack/app/player/data/ArtRepository;->access$getDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;

    move-result-object v3

    iget-object v4, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v8

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    .local v2, "target":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v3, v3, v6

    if-lez v3, :cond_2

    .line 69
    .end local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v1}, Lcom/multitrack/app/player/data/ArtRepository;->access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iget-object v3, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    new-instance v4, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;

    invoke-direct {v4, v2}, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;-><init>(Ljava/io/File;)V

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    return-object v2

    .line 72
    .restart local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_2
    iget-object v3, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v4, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    .end local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 199
    const/4 v1, 0x0

    .line 72
    .local v1, "$i$a$-runCatching-ArtRepository$artFor$2$ok$1":I
    invoke-static {v3, v4, v2}, Lcom/multitrack/app/player/data/ArtRepository;->access$extract(Lcom/multitrack/app/player/data/ArtRepository;Lcom/multitrack/app/player/data/SongEntity;Ljava/io/File;)Z

    move-result v3

    .end local v1    # "$i$a$-runCatching-ArtRepository$artFor$2$ok$1":I
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    const/4 v3, 0x0

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    move-object v1, v3

    :cond_3
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 73
    .local v1, "ok":Z
    if-eqz v1, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v3, v3, v6

    if-lez v3, :cond_4

    goto :goto_1

    .end local v1    # "ok":Z
    .end local v2    # "target":Ljava/io/File;
    :cond_4
    const/4 v2, 0x0

    :goto_1
    move-object v1, v2

    .line 74
    .local v1, "found":Ljava/io/File;
    iget-object v2, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v2}, Lcom/multitrack/app/player/data/ArtRepository;->access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    iget-object v3, v0, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    new-instance v4, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;

    invoke-direct {v4, v1}, Lcom/multitrack/app/player/data/ArtRepository$CachedArt;-><init>(Ljava/io/File;)V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
