.class final Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CoverWallScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/CoverWallScreenKt;->CoverWallScreen$playSong(Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/SongEntity;)V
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
    value = "SMAP\nCoverWallScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CoverWallScreen.kt\ncom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,251:1\n350#2,7:252\n1549#2:259\n1620#2,3:260\n350#2,7:263\n*S KotlinDebug\n*F\n+ 1 CoverWallScreen.kt\ncom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1\n*L\n110#1:252,7\n119#1:259\n119#1:260,3\n122#1:263,7\n*E\n"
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
    c = "com.multitrack.app.player.ui.CoverWallScreenKt$CoverWallScreen$playSong$1"
    f = "CoverWallScreen.kt"
    i = {
        0x0
    }
    l = {
        0x6d,
        0x70,
        0x76,
        0x7b
    }
    m = "invokeSuspend"
    n = {
        "qid"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $queueId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;

.field final synthetic $songs$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/SongEntity;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v6, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;-><init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/SongEntity;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->label:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v4, p1

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v4

    goto/16 :goto_6

    :pswitch_2
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_3
    move-object/from16 v2, p0

    move-object/from16 v7, p1

    iget-object v8, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->L$0:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Long;

    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v7

    goto :goto_0

    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v7, p1

    iget-object v8, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v8}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/Long;

    move-result-object v8

    if-eqz v8, :cond_5

    iget-object v9, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v9}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object v9

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    move-object v12, v2

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v8, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->L$0:Ljava/lang/Object;

    iput v6, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->label:I

    invoke-virtual {v9, v10, v11, v12}, Lcom/multitrack/app/player/data/QueueRepository;->songs(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v0, :cond_0

    return-object v0

    :cond_0
    :goto_0
    check-cast v9, Ljava/util/List;

    iget-object v10, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/multitrack/app/player/data/SongEntity;

    const/4 v14, 0x0

    invoke-virtual {v9}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v15

    invoke-virtual {v10}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v17

    cmp-long v15, v15, v17

    if-nez v15, :cond_1

    move v9, v6

    goto :goto_2

    :cond_1
    move v9, v5

    :goto_2
    if-eqz v9, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_3
    move v12, v3

    :goto_3
    move v9, v12

    if-ltz v9, :cond_5

    iget-object v3, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v3}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v14

    iget-object v3, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v5

    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v15

    move-object/from16 v16, v2

    check-cast v16, Lkotlin/coroutines/Continuation;

    iput-object v4, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->L$0:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->label:I

    const/4 v13, 0x1

    invoke-virtual/range {v10 .. v16}, Lcom/multitrack/app/player/playback/PlaybackManager;->activate(JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_4

    return-object v0

    :cond_4
    move-object v0, v2

    move-object v2, v7

    :goto_4
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :cond_5
    iget-object v8, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v8}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object v9

    iget-object v8, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v8}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    const/4 v10, 0x0

    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v8, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    const/4 v12, 0x0

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, Lcom/multitrack/app/player/data/SongEntity;

    const/4 v15, 0x0

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v14

    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v11, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    nop

    move-object v14, v11

    check-cast v14, Ljava/util/List;

    nop

    move-object v15, v2

    check-cast v15, Lkotlin/coroutines/Continuation;

    iput-object v4, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->L$0:Ljava/lang/Object;

    const/4 v4, 0x3

    iput v4, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->label:I

    const-string v10, "\u5168\u90e8\u6b4c\u66f2"

    const-string v11, "manual"

    const-wide/16 v12, 0x0

    invoke-virtual/range {v9 .. v15}, Lcom/multitrack/app/player/data/QueueRepository;->createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_7

    return-object v0

    :cond_7
    move-object/from16 v19, v7

    move-object v7, v4

    move-object/from16 v4, v19

    :goto_6
    check-cast v7, Ljava/lang/Long;

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iget-object v7, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v9, v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Long;)V

    iget-object v7, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v7

    iget-object v8, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_7
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/multitrack/app/player/data/SongEntity;

    const/4 v14, 0x0

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v15

    invoke-virtual {v8}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v17

    cmp-long v15, v15, v17

    if-nez v15, :cond_8

    move v7, v6

    goto :goto_8

    :cond_8
    move v7, v5

    :goto_8
    if-eqz v7, :cond_9

    move v3, v12

    goto :goto_9

    :cond_9
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    :cond_a
    nop

    :goto_9
    invoke-static {v3, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    iget-object v5, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v5}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v8

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    iget-object v5, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v5

    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v13

    move-object v14, v2

    check-cast v14, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x4

    iput v3, v2, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$playSong$1;->label:I

    const/4 v11, 0x1

    invoke-virtual/range {v8 .. v14}, Lcom/multitrack/app/player/playback/PlaybackManager;->activate(JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_b

    return-object v0

    :cond_b
    move-object v0, v2

    move-object v2, v4

    :goto_a
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :cond_c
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
