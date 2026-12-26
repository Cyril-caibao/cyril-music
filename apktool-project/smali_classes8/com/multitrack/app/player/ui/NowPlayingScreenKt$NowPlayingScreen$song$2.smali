.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;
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
        "Lcom/multitrack/app/player/data/SongEntity;",
        ">;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/runtime/ProduceStateScope;",
        "Lcom/multitrack/app/player/data/SongEntity;"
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
    c = "com.multitrack.app.player.ui.NowPlayingScreenKt$NowPlayingScreen$song$2"
    f = "NowPlayingScreen.kt"
    i = {}
    l = {
        0x72
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $playback$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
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
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->$playback$delegate:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->$container:Lcom/multitrack/app/player/AppContainer;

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

    new-instance v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->$playback$delegate:Landroidx/compose/runtime/State;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;-><init>(Landroidx/compose/runtime/State;Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/ProduceStateScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/ProduceStateScope<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/runtime/ProduceStateScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->invoke(Landroidx/compose/runtime/ProduceStateScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->label:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    const/4 v1, 0x0

    iget-object v3, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->L$0:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/runtime/ProduceStateScope;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v6, v1

    move-object v1, v0

    move-object v0, p1

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v3, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->L$0:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/runtime/ProduceStateScope;

    iget-object v4, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->$playback$delegate:Landroidx/compose/runtime/State;

    invoke-static {v4}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$NowPlayingScreen$lambda$0(Landroidx/compose/runtime/State;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v4

    invoke-virtual {v4}, Lcom/multitrack/app/player/playback/PlaybackUi;->getSongId()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_0

    goto :goto_4

    :cond_0
    iget-object v4, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v5, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->$playback$delegate:Landroidx/compose/runtime/State;

    :try_start_1
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v6, 0x0

    invoke-virtual {v4}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v4

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/PlayerDb;->songDao()Lcom/multitrack/app/player/data/SongDao;

    move-result-object v4

    invoke-static {v5}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$NowPlayingScreen$lambda$0(Landroidx/compose/runtime/State;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v5

    invoke-virtual {v5}, Lcom/multitrack/app/player/playback/PlaybackUi;->getSongId()J

    move-result-wide v7

    iput-object v3, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->L$0:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, v1, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$song$2;->label:I

    invoke-interface {v4, v7, v8, v1}, Lcom/multitrack/app/player/data/SongDao;->byId(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ne v4, v0, :cond_1

    return-object v0

    :cond_1
    move-object v0, p1

    move-object p1, v4

    :goto_0
    :try_start_2
    check-cast p1, Lcom/multitrack/app/player/data/SongEntity;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v9, v1

    move-object v1, p1

    move-object p1, v0

    move-object v0, v9

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v9, v1

    move-object v1, v0

    move-object v0, v9

    :goto_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v0

    move-object v0, p1

    move-object p1, v1

    move-object v1, v9

    :goto_2
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_3

    :cond_2
    move-object v2, p1

    :goto_3
    check-cast v2, Lcom/multitrack/app/player/data/SongEntity;

    move-object p1, v0

    :goto_4
    invoke-interface {v3, v2}, Landroidx/compose/runtime/ProduceStateScope;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
