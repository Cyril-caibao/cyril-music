.class final Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->removeSong(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$removeSong$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,222:1\n288#2,2:223\n766#2:225\n857#2,2:226\n1864#2,3:228\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$removeSong$2\n*L\n103#1:223,2\n105#1:225\n105#1:226,2\n106#1:228,3\n*E\n"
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
    c = "com.multitrack.app.player.data.QueueRepository$removeSong$2"
    f = "QueueRepository.kt"
    i = {
        0x1,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x65,
        0x66,
        0x68,
        0x6a,
        0x70
    }
    m = "invokeSuspend"
    n = {
        "queue",
        "queue",
        "items",
        "target",
        "queue",
        "target",
        "shifted",
        "index$iv"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "I$0"
    }
.end annotation


# instance fields
.field final synthetic $queueId:J

.field final synthetic $songId:J

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueRepository;JJLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueRepository;",
            "JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$queueId:J

    iput-wide p4, p0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$songId:J

    const/4 v0, 0x1

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$queueId:J

    iget-wide v4, p0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$songId:J

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JJLkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 100
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->label:I

    const/4 v5, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    move-object/from16 v6, p1

    .local v6, "$result":Ljava/lang/Object;
    const/4 v7, 0x0

    .local v7, "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .local v8, "$i$a$-forEachIndexed-QueueRepository$removeSong$2$1":I
    iget v9, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->I$0:I

    .local v9, "index$iv":I
    iget-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$4:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$3:Ljava/lang/Object;

    check-cast v11, Lcom/multitrack/app/player/data/QueueRepository;

    iget-object v12, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    .local v12, "shifted":Ljava/util/List;
    iget-object v13, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$1:Ljava/lang/Object;

    check-cast v13, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v13, "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    iget-object v14, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$0:Ljava/lang/Object;

    check-cast v14, Lcom/multitrack/app/player/data/QueueEntity;

    .local v14, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "$i$a$-forEachIndexed-QueueRepository$removeSong$2$1":I
    .end local v9    # "index$iv":I
    .end local v12    # "shifted":Ljava/util/List;
    .end local v13    # "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local v14    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    move-object/from16 v6, p1

    .restart local v6    # "$result":Ljava/lang/Object;
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$2:Ljava/lang/Object;

    check-cast v7, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v7, "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    iget-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    .local v8, "items":Ljava/util/List;
    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/multitrack/app/player/data/QueueEntity;

    .local v9, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local v8    # "items":Ljava/util/List;
    .end local v9    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_3
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    move-object/from16 v6, p1

    .restart local v6    # "$result":Ljava/lang/Object;
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/multitrack/app/player/data/QueueEntity;

    .local v7, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v7

    move-object v7, v6

    goto :goto_1

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_4
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    move-object/from16 v6, p1

    .restart local v6    # "$result":Ljava/lang/Object;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v6

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .end local v6    # "$result":Ljava/lang/Object;
    :pswitch_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    move-object/from16 v6, p1

    .line 101
    .restart local v6    # "$result":Ljava/lang/Object;
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v7}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v7

    iget-wide v8, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$queueId:J

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput v5, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->label:I

    invoke-interface {v7, v8, v9, v10}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_0

    .line 100
    return-object v0

    .line 101
    :cond_0
    move-object/from16 v20, v7

    move-object v7, v6

    move-object/from16 v6, v20

    .end local v6    # "$result":Ljava/lang/Object;
    .local v7, "$result":Ljava/lang/Object;
    :goto_0
    check-cast v6, Lcom/multitrack/app/player/data/QueueEntity;

    if-nez v6, :cond_1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 102
    .local v6, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :cond_1
    iget-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v8}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v8

    iget-wide v9, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$queueId:J

    move-object v11, v2

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$0:Ljava/lang/Object;

    const/4 v12, 0x2

    iput v12, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->label:I

    invoke-interface {v8, v9, v10, v11}, Lcom/multitrack/app/player/data/QueueDao;->items(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v0, :cond_2

    .line 100
    return-object v0

    .line 102
    :cond_2
    move-object v9, v6

    move-object v6, v8

    .line 100
    .end local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .restart local v9    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_1
    move-object v8, v6

    check-cast v8, Ljava/util/List;

    .line 103
    .restart local v8    # "items":Ljava/util/List;
    move-object v6, v8

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    iget-wide v10, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$songId:J

    const/4 v12, 0x0

    .line 223
    .local v12, "$i$f$firstOrNull":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v6    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v14, v6

    check-cast v14, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v14, "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    const/4 v15, 0x0

    .line 103
    .local v15, "$i$a$-firstOrNull-QueueRepository$removeSong$2$target$1":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueItemEntity;->getSongId()J

    move-result-wide v16

    cmp-long v16, v16, v10

    if-nez v16, :cond_4

    move v14, v5

    goto :goto_2

    :cond_4
    const/4 v14, 0x0

    .line 223
    .end local v14    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local v15    # "$i$a$-firstOrNull-QueueRepository$removeSong$2$target$1":I
    :goto_2
    if-eqz v14, :cond_3

    goto :goto_3

    .line 224
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_5
    const/4 v6, 0x0

    .line 103
    .end local v12    # "$i$f$firstOrNull":I
    :goto_3
    check-cast v6, Lcom/multitrack/app/player/data/QueueItemEntity;

    if-nez v6, :cond_6

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 104
    .local v6, "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    :cond_6
    iget-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v10}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v11

    iget-wide v12, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$queueId:J

    iget-wide v14, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$songId:J

    move-object/from16 v16, v2

    check-cast v16, Lkotlin/coroutines/Continuation;

    iput-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$0:Ljava/lang/Object;

    iput-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$1:Ljava/lang/Object;

    iput-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$2:Ljava/lang/Object;

    const/4 v10, 0x3

    iput v10, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->label:I

    invoke-interface/range {v11 .. v16}, Lcom/multitrack/app/player/data/QueueDao;->removeSong(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v0, :cond_7

    .line 100
    return-object v0

    .line 104
    :cond_7
    move-object/from16 v20, v7

    move-object v7, v6

    move-object/from16 v6, v20

    .line 105
    .local v6, "$result":Ljava/lang/Object;
    .local v7, "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    :goto_4
    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 225
    .local v10, "$i$f$filter":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .local v8, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v11, "destination$iv$iv":Ljava/util/Collection;
    const/4 v12, 0x0

    .line 226
    .local v12, "$i$f$filterTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_8
    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v8

    check-cast v14, Lcom/multitrack/app/player/data/QueueItemEntity;

    .restart local v14    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    const/4 v15, 0x0

    .line 105
    .local v15, "$i$a$-filter-QueueRepository$removeSong$2$shifted$1":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v16

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v18

    cmp-long v16, v16, v18

    if-eqz v16, :cond_9

    move v14, v5

    goto :goto_6

    :cond_9
    const/4 v14, 0x0

    .line 226
    .end local v14    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local v15    # "$i$a$-filter-QueueRepository$removeSong$2$shifted$1":I
    :goto_6
    if-eqz v14, :cond_8

    invoke-interface {v11, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 227
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_a
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$i$f$filterTo":I
    move-object v8, v11

    check-cast v8, Ljava/util/List;

    .line 225
    nop

    .line 105
    .end local v10    # "$i$f$filter":I
    nop

    .line 106
    .local v8, "shifted":Ljava/util/List;
    move-object v10, v8

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-object v11, v2, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    const/4 v12, 0x0

    .line 228
    .local v12, "$i$f$forEachIndexed":I
    const/4 v13, 0x0

    .line 229
    .local v13, "index$iv":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    move-object v10, v14

    move-object v14, v9

    move-object/from16 v20, v2

    move-object v2, v0

    move-object/from16 v0, v20

    move-object/from16 v21, v8

    move-object v8, v7

    move v7, v12

    move-object/from16 v12, v21

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .end local v9    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v10    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .local v7, "$i$f$forEachIndexed":I
    .local v8, "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    .local v12, "shifted":Ljava/util/List;
    .local v14, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "item$iv":Ljava/lang/Object;
    add-int/lit8 v15, v13, 0x1

    .end local v13    # "index$iv":I
    .local v15, "index$iv":I
    if-gez v13, :cond_b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_b
    move-object/from16 v16, v9

    check-cast v16, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v16, "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    move v9, v13

    .local v9, "i":I
    const/4 v13, 0x0

    .line 106
    .local v13, "$i$a$-forEachIndexed-QueueRepository$removeSong$2$1":I
    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/player/data/QueueItemEntity;->getOrder()I

    move-result v4

    if-eq v4, v9, :cond_d

    invoke-static {v11}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    move-object/from16 p1, v6

    .end local v6    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v5

    iput-object v14, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$1:Ljava/lang/Object;

    iput-object v12, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$2:Ljava/lang/Object;

    iput-object v11, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$3:Ljava/lang/Object;

    iput-object v10, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$4:Ljava/lang/Object;

    iput v15, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->I$0:I

    const/4 v3, 0x4

    iput v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->label:I

    invoke-interface {v4, v5, v6, v9, v0}, Lcom/multitrack/app/player/data/QueueDao;->setOrder(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .end local v9    # "i":I
    .end local v16    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    if-ne v3, v2, :cond_c

    .line 100
    return-object v2

    .line 106
    :cond_c
    move-object/from16 v6, p1

    move v9, v15

    move-object/from16 v20, v2

    move-object v2, v0

    move-object/from16 v0, v20

    move/from16 v21, v13

    move-object v13, v8

    move/from16 v8, v21

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .end local v15    # "index$iv":I
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .restart local v6    # "$result":Ljava/lang/Object;
    .local v8, "$i$a$-forEachIndexed-QueueRepository$removeSong$2$1":I
    .local v9, "index$iv":I
    .local v13, "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    :goto_8
    move-object v8, v13

    move v13, v9

    move-object/from16 v20, v2

    move-object v2, v0

    move-object/from16 v0, v20

    goto :goto_9

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;
    .local v8, "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    .local v9, "i":I
    .local v13, "$i$a$-forEachIndexed-QueueRepository$removeSong$2$1":I
    .restart local v15    # "index$iv":I
    .restart local v16    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    :cond_d
    move-object/from16 p1, v6

    .end local v6    # "$result":Ljava/lang/Object;
    .restart local p1    # "$result":Ljava/lang/Object;
    move v13, v15

    .line 229
    .end local v9    # "i":I
    .end local v15    # "index$iv":I
    .end local v16    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v6    # "$result":Ljava/lang/Object;
    .local v13, "index$iv":I
    :goto_9
    const/4 v5, 0x1

    goto :goto_7

    .line 230
    :cond_e
    move-object/from16 p1, v6

    .line 107
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v13    # "index$iv":I
    .restart local p1    # "$result":Ljava/lang/Object;
    nop

    .line 108
    invoke-virtual {v8}, Lcom/multitrack/app/player/data/QueueItemEntity;->getOrder()I

    move-result v3

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v4

    if-ge v3, v4, :cond_f

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    move v7, v3

    goto :goto_a

    .line 109
    :cond_f
    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v8}, Lcom/multitrack/app/player/data/QueueItemEntity;->getOrder()I

    move-result v3

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v6

    if-ne v3, v6, :cond_10

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v3

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-static {v6, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    move v7, v3

    goto :goto_a

    .line 110
    .end local v8    # "target":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local v12    # "shifted":Ljava/util/List;
    :cond_10
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v3

    move v7, v3

    .line 107
    .end local v14    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_a
    nop

    .line 112
    .local v7, "cursor":I
    iget-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    iget-wide v5, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->$queueId:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    move-object v12, v0

    check-cast v12, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x0

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$1:Ljava/lang/Object;

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$2:Ljava/lang/Object;

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$3:Ljava/lang/Object;

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->L$4:Ljava/lang/Object;

    const/4 v3, 0x5

    iput v3, v0, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;->label:I

    const-wide/16 v8, 0x0

    invoke-interface/range {v4 .. v12}, Lcom/multitrack/app/player/data/QueueDao;->saveCursor(JIJJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .end local v7    # "cursor":I
    if-ne v3, v2, :cond_11

    .line 100
    return-object v2

    .line 112
    :cond_11
    move-object/from16 v2, p1

    .line 113
    .end local p1    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    :goto_b
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
