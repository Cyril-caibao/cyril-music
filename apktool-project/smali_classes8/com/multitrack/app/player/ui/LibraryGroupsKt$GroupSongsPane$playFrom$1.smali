.class final Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LibraryGroups.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/LibraryGroupsKt;->GroupSongsPane$playFrom(Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function0;Ljava/lang/Long;)V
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
    value = "SMAP\nLibraryGroups.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LibraryGroups.kt\ncom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,437:1\n1549#2:438\n1620#2,3:439\n*S KotlinDebug\n*F\n+ 1 LibraryGroups.kt\ncom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1\n*L\n271#1:438\n271#1:439,3\n*E\n"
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
    c = "com.multitrack.app.player.ui.LibraryGroupsKt$GroupSongsPane$playFrom$1"
    f = "LibraryGroups.kt"
    i = {}
    l = {
        0x10f,
        0x111
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $onPlayed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $sourceType:Ljava/lang/String;

.field final synthetic $startId:Ljava/lang/Long;

.field final synthetic $title:Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Long;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Ljava/lang/Long;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$sourceType:Ljava/lang/String;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$songs:Ljava/util/List;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$startId:Ljava/lang/Long;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v8, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$title:Ljava/lang/String;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$sourceType:Ljava/lang/String;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$songs:Ljava/util/List;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$startId:Ljava/lang/Long;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;-><init>(Lcom/multitrack/app/player/AppContainer;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Long;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_1
    move-object v1, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v1

    move-object v1, p1

    goto :goto_1

    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v2, v1, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v2}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object v3

    iget-object v4, v1, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$title:Ljava/lang/String;

    iget-object v5, v1, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$sourceType:Ljava/lang/String;

    iget-object v2, v1, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$songs:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    const/4 v6, 0x0

    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v2, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    const/4 v8, 0x0

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/multitrack/app/player/data/SongEntity;

    const/4 v11, 0x0

    invoke-virtual {v10}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v10

    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    nop

    move-object v8, v7

    check-cast v8, Ljava/util/List;

    nop

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x1

    iput v2, v1, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->label:I

    const-wide/16 v6, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/multitrack/app/player/data/QueueRepository;->createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_1

    return-object v0

    :cond_1
    move-object v13, v1

    move-object v1, p1

    move-object p1, v2

    move-object v2, v13

    :goto_1
    check-cast p1, Ljava/lang/Long;

    if-eqz p1, :cond_3

    iget-object v3, v2, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v3}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    iget-object v9, v2, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$startId:Ljava/lang/Long;

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x2

    iput v3, v2, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->label:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    invoke-static/range {v4 .. v12}, Lcom/multitrack/app/player/playback/PlaybackManager;->activate$default(Lcom/multitrack/app/player/playback/PlaybackManager;JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    move-object p1, v1

    move-object v0, v2

    :goto_2
    iget-object v1, v0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$playFrom$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-object v1, p1

    move-object v2, v0

    :cond_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
