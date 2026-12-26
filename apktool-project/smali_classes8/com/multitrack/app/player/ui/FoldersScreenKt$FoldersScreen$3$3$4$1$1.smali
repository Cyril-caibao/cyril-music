.class final Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FoldersScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->invoke()V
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
    value = "SMAP\nFoldersScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FoldersScreen.kt\ncom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,321:1\n1#2:322\n*E\n"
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
    c = "com.multitrack.app.player.ui.FoldersScreenKt$FoldersScreen$3$3$4$1$1"
    f = "FoldersScreen.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0xe0,
        0xe1,
        0xe6,
        0xe9
    }
    m = "invokeSuspend"
    n = {
        "folder",
        "folder",
        "activeId"
    }
    s = {
        "L$0",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $current:Lcom/multitrack/app/player/data/FolderEntity;

.field final synthetic $onPlayed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/FolderEntity;Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$current:Lcom/multitrack/app/player/data/FolderEntity;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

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

    new-instance v6, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$current:Lcom/multitrack/app/player/data/FolderEntity;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;-><init>(Lcom/multitrack/app/player/data/FolderEntity;Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->label:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_1
    move-object v1, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v1

    move-object v1, p1

    goto/16 :goto_4

    :pswitch_2
    move-object v1, p0

    const/4 v4, 0x0

    iget-object v5, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    iget-object v6, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/multitrack/app/player/data/FolderEntity;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v9, v4

    move-object v4, v1

    move-object v1, p1

    goto :goto_1

    :pswitch_3
    move-object v1, p0

    iget-object v4, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/multitrack/app/player/data/FolderEntity;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v4

    move-object v4, v1

    move-object v1, p1

    goto :goto_0

    :pswitch_4
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v4, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$current:Lcom/multitrack/app/player/data/FolderEntity;

    if-nez v4, :cond_0

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_0
    iget-object v5, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v5}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object v5

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v4, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$0:Ljava/lang/Object;

    iput v2, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->label:I

    invoke-virtual {v5, v6}, Lcom/multitrack/app/player/data/QueueRepository;->activeQueueIdOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_1

    return-object v0

    :cond_1
    move-object v6, v4

    move-object v4, v1

    move-object v1, p1

    move-object p1, v5

    :goto_0
    move-object v5, p1

    check-cast v5, Ljava/lang/Long;

    if-eqz v5, :cond_3

    iget-object p1, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    const/4 v9, 0x0

    invoke-virtual {p1}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object p1

    iput-object v6, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$0:Ljava/lang/Object;

    iput-object v5, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$1:Ljava/lang/Object;

    const/4 v10, 0x2

    iput v10, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->label:I

    invoke-virtual {p1, v7, v8, v4}, Lcom/multitrack/app/player/data/QueueRepository;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_1
    check-cast p1, Lcom/multitrack/app/player/data/QueueEntity;

    goto :goto_2

    :cond_3
    move-object p1, v3

    :goto_2
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceType()Ljava/lang/String;

    move-result-object v7

    const-string v8, "folder"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceId()J

    move-result-wide v7

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/FolderEntity;->getId()J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-nez v7, :cond_4

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    :goto_3
    move p1, v2

    if-eqz p1, :cond_5

    move-object p1, v1

    goto :goto_5

    :cond_5
    iget-object p1, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {p1}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object p1

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/FolderEntity;->getId()J

    move-result-wide v7

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/FolderEntity;->getName()Ljava/lang/String;

    move-result-object v2

    move-object v5, v4

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v3, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$0:Ljava/lang/Object;

    iput-object v3, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$1:Ljava/lang/Object;

    const/4 v9, 0x3

    iput v9, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->label:I

    invoke-virtual {p1, v7, v8, v2, v5}, Lcom/multitrack/app/player/data/QueueRepository;->createFromFolder(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_4
    move-object v5, p1

    check-cast v5, Ljava/lang/Long;

    move-object p1, v1

    :goto_5
    move-object v1, v5

    if-eqz v1, :cond_8

    iget-object v2, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v2}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-object v2, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v8

    invoke-static {v8, v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v10

    move-object v11, v4

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v3, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$0:Ljava/lang/Object;

    iput-object v3, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v4, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->label:I

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v12, 0x4

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Lcom/multitrack/app/player/playback/PlaybackManager;->activate$default(Lcom/multitrack/app/player/playback/PlaybackManager;JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_7

    return-object v0

    :cond_7
    move-object v0, v4

    :goto_6
    iget-object v1, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-object v4, v0

    :cond_8
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
