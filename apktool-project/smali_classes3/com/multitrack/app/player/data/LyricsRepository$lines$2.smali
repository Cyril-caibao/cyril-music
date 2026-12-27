.class final Lcom/multitrack/app/player/data/LyricsRepository$lines$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LyricsRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/LyricsRepository;->lines(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLyricsRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LyricsRepository.kt\ncom/multitrack/app/player/data/LyricsRepository$lines$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,166:1\n1#2:167\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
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
    c = "com.multitrack.app.player.data.LyricsRepository$lines$2"
    f = "LyricsRepository.kt"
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

.field final synthetic this$0:Lcom/multitrack/app/player/data/LyricsRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/LyricsRepository;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/LyricsRepository;",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/LyricsRepository$lines$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->this$0:Lcom/multitrack/app/player/data/LyricsRepository;

    iput-object p2, p0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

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

    new-instance v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->this$0:Lcom/multitrack/app/player/data/LyricsRepository;

    iget-object v2, p0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;-><init>(Lcom/multitrack/app/player/data/LyricsRepository;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 31
    iget v0, p0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/LyricsRepository$lines$2;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v1, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .line 32
    .local v1, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v2, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->this$0:Lcom/multitrack/app/player/data/LyricsRepository;

    invoke-static {v2}, Lcom/multitrack/app/player/data/LyricsRepository;->access$getCache$p(Lcom/multitrack/app/player/data/LyricsRepository;)Landroid/util/LruCache;

    move-result-object v2

    iget-object v3, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_0

    .end local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    move-object v1, v2

    .line 167
    .local v1, "it":Ljava/util/List;
    const/4 v2, 0x0

    .line 32
    .local v2, "$i$a$-let-LyricsRepository$lines$2$1":I
    return-object v1

    .line 33
    .end local v2    # "$i$a$-let-LyricsRepository$lines$2$1":I
    .local v1, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_0
    iget-object v2, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->this$0:Lcom/multitrack/app/player/data/LyricsRepository;

    iget-object v3, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    .end local v1    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 167
    const/4 v1, 0x0

    .line 33
    .local v1, "$i$a$-runCatching-LyricsRepository$lines$2$parsed$1":I
    invoke-static {v2, v3}, Lcom/multitrack/app/player/data/LyricsRepository;->access$sidecar(Lcom/multitrack/app/player/data/LyricsRepository;Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;

    move-result-object v4

    # 4.0.78：不只看 null，空列表也算没歌词，继续下一级回退
    invoke-static {v4}, Lcom/cyril/app/CyrLrcBridge;->hasLines(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cyr_lyr_try_full

    goto :cond_1

    :cyr_lyr_try_full
    # 4.0.72：同目录 sidecar 未命中时，若开启全盘扫描则先找全盘匹配的 .lrc（反射调用 parseOf 返回同类型 Line）
    invoke-static {v2, v3}, Lcom/cyril/app/CyrLrcBridge;->fullScanLyrics(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/cyril/app/CyrLrcBridge;->hasLines(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cyr_lyr_try_embed

    goto :cond_1

    :cyr_lyr_try_embed
    invoke-static {v2, v3}, Lcom/multitrack/app/player/data/LyricsRepository;->access$embedded(Lcom/multitrack/app/player/data/LyricsRepository;Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/cyril/app/CyrLrcBridge;->hasLines(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cyr_lyr_try_ai

    goto :cond_1

    :cyr_lyr_try_ai
    # 4.0.76/4.0.78：没有任何常规歌词时，回退读取离线模型生成的私有目录 AI 歌词，让播放页能显示
    invoke-static {v2, v3}, Lcom/cyril/app/CyrLrcBridge;->aiLyrics(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .end local v1    # "$i$a$-runCatching-LyricsRepository$lines$2$parsed$1":I
    :cond_1
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v1, 0x0

    :cond_2
    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_3

    iget-object v1, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->this$0:Lcom/multitrack/app/player/data/LyricsRepository;

    invoke-static {v1}, Lcom/multitrack/app/player/data/LyricsRepository;->access$getEmpty$p(Lcom/multitrack/app/player/data/LyricsRepository;)Ljava/util/List;

    move-result-object v1

    .line 34
    .local v1, "parsed":Ljava/util/List;
    :cond_3
    # 4.0.86：runCatching 内部任何一级（sidecar/全盘/内嵌）抛异常或返回空时，都在协程 IO 线程内再兜底读一次 AI 私有歌词。
    # 注意不能放在 LyricsRepository.lines() 外层（那里的 move-result-object 可能是 COROUTINE_SUSPENDED 令牌，
    # 4.0.85 误把 AI 列表当作同步返回结果会破坏协程状态机，触发 CoroutinesInternalError 闪退）。
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cyr_ll2_has_lines

    iget-object v2, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->this$0:Lcom/multitrack/app/player/data/LyricsRepository;

    iget-object v3, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-static {v2, v3}, Lcom/cyril/app/CyrLrcBridge;->aiLyrics(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/cyril/app/CyrLrcBridge;->hasLines(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cyr_ll2_has_lines

    move-object v1, v2

    :cyr_ll2_has_lines
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->this$0:Lcom/multitrack/app/player/data/LyricsRepository;

    invoke-static {v2}, Lcom/multitrack/app/player/data/LyricsRepository;->access$getCache$p(Lcom/multitrack/app/player/data/LyricsRepository;)Landroid/util/LruCache;

    move-result-object v2

    iget-object v3, v0, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_4
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
