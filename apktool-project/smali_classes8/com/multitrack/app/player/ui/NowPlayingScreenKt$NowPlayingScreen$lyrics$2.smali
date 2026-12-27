.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->NowPlayingScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/ProduceStateScope<",
        "Ljava/util/List<",
        "+",
        "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
        ">;>;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNowPlayingScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NowPlayingScreen.kt\ncom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,869:1\n1#2:870\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u00030\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/runtime/ProduceStateScope;",
        "",
        "Lcom/multitrack/app/player/data/LyricsRepository$Line;"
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
    c = "com.multitrack.app.player.ui.NowPlayingScreenKt$NowPlayingScreen$lyrics$2"
    f = "NowPlayingScreen.kt"
    i = {}
    l = {
        0x80
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $song$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/State;Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->$song$delegate:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->$container:Lcom/multitrack/app/player/AppContainer;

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

    new-instance v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->$song$delegate:Landroidx/compose/runtime/State;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;-><init>(Landroidx/compose/runtime/State;Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/ProduceStateScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/ProduceStateScope<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/runtime/ProduceStateScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->invoke(Landroidx/compose/runtime/ProduceStateScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    const/4 v1, 0x0

    iget-object v2, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/runtime/ProduceStateScope;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v5, v1

    move-object v1, v0

    move-object v0, p1

    goto :goto_0

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v2, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/runtime/ProduceStateScope;

    iget-object v3, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->$song$delegate:Landroidx/compose/runtime/State;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$NowPlayingScreen$lambda$1(Landroidx/compose/runtime/State;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v4, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v5, 0x0

    invoke-virtual {v4}, Lcom/multitrack/app/player/AppContainer;->getLyrics()Lcom/multitrack/app/player/data/LyricsRepository;

    move-result-object v4

    iput-object v2, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->L$0:Ljava/lang/Object;

    const/4 v6, 0x1

    iput v6, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$lyrics$2;->label:I

    invoke-virtual {v4, v3, v1}, Lcom/multitrack/app/player/data/LyricsRepository;->lines(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_0

    return-object v0

    :cond_0
    move-object v0, p1

    move-object p1, v3

    :goto_0
    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_2

    move-object p1, v0

    :cond_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    move-object v7, v0

    move-object v0, p1

    move-object p1, v7

    :cond_2
    # 4.0.79：撤回 4.0.78 在 Compose produceState 里直接读 AI 歌词的注入，恢复原版最短路径，
    # AI 歌词统一由 LyricsRepository$lines$2 的 hasLines 回退提供，避免打开播放页闪退。
    invoke-interface {v2, p1}, Landroidx/compose/runtime/ProduceStateScope;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
