.class final Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->reorderItems(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$reorderItems$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,222:1\n1194#2,2:223\n1222#2,4:225\n1549#2:229\n1620#2,3:230\n1864#2,3:233\n350#2,7:236\n1#3:243\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$reorderItems$2\n*L\n140#1:223,2\n140#1:225,4\n142#1:229\n142#1:230,3\n144#1:233,3\n145#1:236,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\u008a@"
    }
    d2 = {
        "<anonymous>",
        ""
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
    c = "com.multitrack.app.player.data.QueueRepository$reorderItems$2"
    f = "QueueRepository.kt"
    i = {
        0x1,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x89,
        0x8a,
        0x90,
        0x93
    }
    m = "invokeSuspend"
    n = {
        "queue",
        "queue",
        "ordered",
        "playingItemId",
        "index$iv"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "I$0"
    }
.end annotation


# instance fields
.field final synthetic $orderedItemIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $queueId:J

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueRepository;JLjava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueRepository;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$queueId:J

    iput-object p4, p0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$orderedItemIds:Ljava/util/List;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v6, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$queueId:J

    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$orderedItemIds:Ljava/util/List;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 136
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->label:I

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_f

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    move-object/from16 v5, p1

    .local v5, "$result":Ljava/lang/Object;
    const/4 v6, 0x0

    .local v6, "$i$f$forEachIndexed":I
    const/4 v7, 0x0

    .local v7, "$i$a$-forEachIndexed-QueueRepository$reorderItems$2$1":I
    iget v8, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->I$0:I

    .local v8, "index$iv":I
    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$3:Ljava/lang/Object;

    check-cast v10, Lcom/multitrack/app/player/data/QueueRepository;

    iget-object v11, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Long;

    .local v11, "playingItemId":Ljava/lang/Long;
    iget-object v12, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    .local v12, "ordered":Ljava/util/List;
    iget-object v13, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$0:Ljava/lang/Object;

    check-cast v13, Lcom/multitrack/app/player/data/QueueEntity;

    .local v13, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v6    # "$i$f$forEachIndexed":I
    .end local v7    # "$i$a$-forEachIndexed-QueueRepository$reorderItems$2$1":I
    .end local v8    # "index$iv":I
    .end local v11    # "playingItemId":Ljava/lang/Long;
    .end local v12    # "ordered":Ljava/util/List;
    .end local v13    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    move-object/from16 v5, p1

    .restart local v5    # "$result":Ljava/lang/Object;
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/multitrack/app/player/data/QueueEntity;

    .local v6, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v6

    move-object v6, v5

    goto :goto_1

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_3
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    move-object/from16 v5, p1

    .restart local v5    # "$result":Ljava/lang/Object;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v5

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .end local v5    # "$result":Ljava/lang/Object;
    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    move-object/from16 v5, p1

    .line 137
    .restart local v5    # "$result":Ljava/lang/Object;
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v6}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v6

    iget-wide v7, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$queueId:J

    move-object v9, v2

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput v3, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->label:I

    invoke-interface {v6, v7, v8, v9}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_0

    .line 136
    return-object v0

    .line 137
    :cond_0
    move-object/from16 v26, v6

    move-object v6, v5

    move-object/from16 v5, v26

    .end local v5    # "$result":Ljava/lang/Object;
    .local v6, "$result":Ljava/lang/Object;
    :goto_0
    check-cast v5, Lcom/multitrack/app/player/data/QueueEntity;

    if-nez v5, :cond_1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 138
    .local v5, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :cond_1
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v7}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v7

    iget-wide v8, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$queueId:J

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$0:Ljava/lang/Object;

    const/4 v11, 0x2

    iput v11, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->label:I

    invoke-interface {v7, v8, v9, v10}, Lcom/multitrack/app/player/data/QueueDao;->items(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_2

    .line 136
    return-object v0

    .line 138
    :cond_2
    move-object/from16 v26, v7

    move-object v7, v5

    move-object/from16 v5, v26

    .line 136
    .end local v5    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v7, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_1
    check-cast v5, Ljava/util/List;

    .line 139
    .local v5, "items":Ljava/util/List;
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$orderedItemIds:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-eq v8, v9, :cond_3

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 140
    :cond_3
    move-object v8, v5

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 223
    .local v9, "$i$f$associateBy":I
    const/16 v10, 0xa

    invoke-static {v8, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-static {v11}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v11

    const/16 v12, 0x10

    invoke-static {v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v11

    .line 224
    .local v11, "capacity$iv":I
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12, v11}, Ljava/util/LinkedHashMap;-><init>(I)V

    move-object v11, v12

    check-cast v11, Ljava/util/Map;

    .local v8, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .local v11, "destination$iv$iv":Ljava/util/Map;
    const/4 v12, 0x0

    .line 225
    .local v12, "$i$f$associateByTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v8    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 226
    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v8

    check-cast v14, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v14, "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    const/4 v15, 0x0

    .line 140
    .local v15, "$i$a$-associateBy-QueueRepository$reorderItems$2$byId$1":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v14

    .end local v14    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local v15    # "$i$a$-associateBy-QueueRepository$reorderItems$2$byId$1":I
    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v14

    .line 226
    invoke-interface {v11, v14, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 228
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .line 224
    .end local v11    # "destination$iv$iv":Ljava/util/Map;
    .end local v12    # "$i$f$associateByTo":I
    nop

    .line 140
    .end local v9    # "$i$f$associateBy":I
    move-object v8, v11

    .line 142
    .local v8, "byId":Ljava/util/Map;
    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$orderedItemIds:Ljava/util/List;

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 229
    .local v11, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v9, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v12, v10}, Ljava/util/ArrayList;-><init>(I)V

    move-object v10, v12

    check-cast v10, Ljava/util/Collection;

    .local v9, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v10, "destination$iv$iv":Ljava/util/Collection;
    const/4 v12, 0x0

    .line 230
    .local v12, "$i$f$mapTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 231
    .local v9, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v9

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .local v14, "it":J
    const/16 v16, 0x0

    .line 142
    .local v16, "$i$a$-map-QueueRepository$reorderItems$2$ordered$1":I
    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/player/data/QueueItemEntity;

    if-nez v4, :cond_5

    .end local v5    # "items":Ljava/util/List;
    .end local v7    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v8    # "byId":Ljava/util/Map;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 231
    .end local v14    # "it":J
    .end local v16    # "$i$a$-map-QueueRepository$reorderItems$2$ordered$1":I
    .restart local v5    # "items":Ljava/util/List;
    .restart local v7    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .restart local v8    # "byId":Ljava/util/Map;
    :cond_5
    invoke-interface {v10, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 232
    .end local v8    # "byId":Ljava/util/Map;
    .end local v9    # "item$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$i$f$mapTo":I
    move-object v4, v10

    check-cast v4, Ljava/util/List;

    .line 229
    nop

    .line 142
    .end local v11    # "$i$f$map":I
    nop

    .line 143
    .local v4, "ordered":Ljava/util/List;
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v8

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/multitrack/app/player/data/QueueItemEntity;

    .end local v5    # "items":Ljava/util/List;
    if-eqz v8, :cond_7

    invoke-virtual {v8}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v8

    invoke-static {v8, v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v5

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    .line 144
    .local v5, "playingItemId":Ljava/lang/Long;
    :goto_4
    move-object v8, v4

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    const/4 v10, 0x0

    .line 233
    .local v10, "$i$f$forEachIndexed":I
    const/4 v11, 0x0

    .line 234
    .local v11, "index$iv":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move-object v13, v7

    move-object/from16 v26, v2

    move-object v2, v0

    move-object/from16 v0, v26

    move-object/from16 v27, v12

    move-object v12, v4

    move-object v4, v9

    move-object/from16 v9, v27

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .end local v4    # "ordered":Ljava/util/List;
    .end local v7    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v8    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .local v12, "ordered":Ljava/util/List;
    .restart local v13    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "item$iv":Ljava/lang/Object;
    add-int/lit8 v8, v11, 0x1

    .end local v11    # "index$iv":I
    .local v8, "index$iv":I
    if-gez v11, :cond_8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_8
    move-object v14, v7

    check-cast v14, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v14, "item":Lcom/multitrack/app/player/data/QueueItemEntity;
    move v7, v11

    .local v7, "i":I
    const/4 v11, 0x0

    .line 144
    .local v11, "$i$a$-forEachIndexed-QueueRepository$reorderItems$2$1":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueItemEntity;->getOrder()I

    move-result v15

    if-eq v15, v7, :cond_a

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v15

    move-object/from16 p1, v4

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v3

    iput-object v13, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$0:Ljava/lang/Object;

    iput-object v12, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$1:Ljava/lang/Object;

    iput-object v5, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$2:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$3:Ljava/lang/Object;

    iput-object v9, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$4:Ljava/lang/Object;

    iput v8, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->I$0:I

    const/4 v1, 0x3

    iput v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->label:I

    invoke-interface {v15, v3, v4, v7, v0}, Lcom/multitrack/app/player/data/QueueDao;->setOrder(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v7    # "i":I
    .end local v14    # "item":Lcom/multitrack/app/player/data/QueueItemEntity;
    if-ne v1, v2, :cond_9

    .line 136
    return-object v2

    .line 144
    :cond_9
    move v7, v11

    move-object v11, v5

    move-object v5, v6

    move v6, v10

    move-object/from16 v10, p1

    move-object/from16 v26, v2

    move-object v2, v0

    move-object/from16 v0, v26

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .end local v10    # "$i$f$forEachIndexed":I
    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .local v5, "$result":Ljava/lang/Object;
    .local v6, "$i$f$forEachIndexed":I
    .local v7, "$i$a$-forEachIndexed-QueueRepository$reorderItems$2$1":I
    .local v11, "playingItemId":Ljava/lang/Long;
    :goto_6
    move-object v4, v10

    move v10, v6

    move-object v6, v5

    move-object v5, v11

    move v11, v8

    move-object/from16 v26, v2

    move-object v2, v0

    move-object/from16 v0, v26

    goto :goto_7

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;
    .local v5, "playingItemId":Ljava/lang/Long;
    .local v6, "$result":Ljava/lang/Object;
    .local v7, "i":I
    .restart local v10    # "$i$f$forEachIndexed":I
    .local v11, "$i$a$-forEachIndexed-QueueRepository$reorderItems$2$1":I
    .restart local v14    # "item":Lcom/multitrack/app/player/data/QueueItemEntity;
    :cond_a
    move-object/from16 p1, v4

    move v11, v8

    .line 234
    .end local v7    # "i":I
    .end local v8    # "index$iv":I
    .end local v14    # "item":Lcom/multitrack/app/player/data/QueueItemEntity;
    .local v11, "index$iv":I
    :goto_7
    move-object/from16 v1, p0

    const/4 v3, 0x1

    goto :goto_5

    .line 235
    :cond_b
    nop

    .line 145
    .end local v10    # "$i$f$forEachIndexed":I
    .end local v11    # "index$iv":I
    move-object v1, v12

    .local v1, "$this$indexOfFirst$iv":Ljava/util/List;
    const/4 v3, 0x0

    .line 236
    .local v3, "$i$f$indexOfFirst":I
    const/4 v4, 0x0

    .line 237
    .local v4, "index$iv":I
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v1    # "$this$indexOfFirst$iv":Ljava/util/List;
    :goto_8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v8, 0x0

    if-eqz v1, :cond_f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 238
    .local v1, "item$iv":Ljava/lang/Object;
    check-cast v1, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v1, "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    const/4 v9, 0x0

    .line 145
    .local v9, "$i$a$-indexOfFirst-QueueRepository$reorderItems$2$cursor$1":I
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v10

    if-nez v5, :cond_c

    goto :goto_9

    .end local v1    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    :cond_c
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v1, v10, v14

    if-nez v1, :cond_d

    const/4 v1, 0x1

    goto :goto_a

    :cond_d
    :goto_9
    move v1, v8

    .line 238
    .end local v9    # "$i$a$-indexOfFirst-QueueRepository$reorderItems$2$cursor$1":I
    :goto_a
    if-eqz v1, :cond_e

    .line 239
    .end local v5    # "playingItemId":Ljava/lang/Long;
    goto :goto_b

    .line 240
    .restart local v5    # "playingItemId":Ljava/lang/Long;
    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 242
    .end local v5    # "playingItemId":Ljava/lang/Long;
    :cond_f
    const/4 v1, -0x1

    move v4, v1

    .line 145
    .end local v3    # "$i$f$indexOfFirst":I
    .end local v4    # "index$iv":I
    :goto_b
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 243
    .local v3, "it":I
    const/4 v4, 0x0

    .line 145
    .local v4, "$i$a$-takeIf-QueueRepository$reorderItems$2$cursor$2":I
    if-ltz v3, :cond_10

    const/4 v3, 0x1

    goto :goto_c

    :cond_10
    move v3, v8

    .end local v3    # "it":I
    .end local v4    # "$i$a$-takeIf-QueueRepository$reorderItems$2$cursor$2":I
    :goto_c
    if-eqz v3, :cond_11

    goto :goto_d

    :cond_11
    const/4 v1, 0x0

    :goto_d
    if-eqz v1, :cond_12

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v20, v1

    goto :goto_e

    .line 146
    :cond_12
    invoke-virtual {v13}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v1

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-static {v3, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    invoke-static {v1, v8, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    move/from16 v20, v1

    .line 145
    .end local v12    # "ordered":Ljava/util/List;
    :goto_e
    nop

    .line 147
    .local v20, "cursor":I
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v1}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v17

    iget-wide v3, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->$queueId:J

    invoke-virtual {v13}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorPositionMs()J

    move-result-wide v21

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    move-object/from16 v25, v0

    check-cast v25, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$0:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$1:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$2:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$3:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->L$4:Ljava/lang/Object;

    const/4 v1, 0x4

    iput v1, v0, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;->label:I

    move-wide/from16 v18, v3

    invoke-interface/range {v17 .. v25}, Lcom/multitrack/app/player/data/QueueDao;->saveCursor(JIJJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v13    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v20    # "cursor":I
    if-ne v1, v2, :cond_13

    .line 136
    return-object v2

    .line 147
    :cond_13
    move-object v2, v6

    .line 148
    .end local v6    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    :goto_f
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
