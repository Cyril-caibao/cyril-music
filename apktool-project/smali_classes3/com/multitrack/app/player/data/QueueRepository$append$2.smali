.class final Lcom/multitrack/app/player/data/QueueRepository$append$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->append(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$append$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,222:1\n1549#2:223\n1620#2,3:224\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$append$2\n*L\n82#1:223\n82#1:224,3\n*E\n"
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
    c = "com.multitrack.app.player.data.QueueRepository$append$2"
    f = "QueueRepository.kt"
    i = {
        0x0
    }
    l = {
        0x51,
        0x52,
        0x53,
        0x53
    }
    m = "invokeSuspend"
    n = {
        "next"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $queueId:J

.field final synthetic $songIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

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
            "Lcom/multitrack/app/player/data/QueueRepository$append$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$append$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$queueId:J

    iput-object p4, p0, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$songIds:Ljava/util/List;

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

    new-instance v6, Lcom/multitrack/app/player/data/QueueRepository$append$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$append$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$queueId:J

    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$songIds:Ljava/util/List;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/data/QueueRepository$append$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$append$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$append$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$append$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$append$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 80
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$append$2;->label:I

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    move-object/from16 v4, p1

    .local v4, "$result":Ljava/lang/Object;
    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/QueueDao;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v4

    goto/16 :goto_4

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    .end local v4    # "$result":Ljava/lang/Object;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    move-object/from16 v4, p1

    .restart local v4    # "$result":Ljava/lang/Object;
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    .end local v4    # "$result":Ljava/lang/Object;
    :pswitch_3
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    move-object/from16 v5, p1

    .local v5, "$result":Ljava/lang/Object;
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/internal/Ref$IntRef;

    .local v7, "next":Lkotlin/jvm/internal/Ref$IntRef;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v7

    move-object v7, v5

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v7    # "next":Lkotlin/jvm/internal/Ref$IntRef;
    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    move-object/from16 v5, p1

    .line 81
    .restart local v5    # "$result":Ljava/lang/Object;
    new-instance v6, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .local v6, "next":Lkotlin/jvm/internal/Ref$IntRef;
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v7}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v7

    iget-wide v8, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$queueId:J

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$0:Ljava/lang/Object;

    iput-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$1:Ljava/lang/Object;

    iput v4, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->label:I

    invoke-interface {v7, v8, v9, v10}, Lcom/multitrack/app/player/data/QueueDao;->maxOrder(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_0

    .line 80
    return-object v0

    .line 81
    :cond_0
    move-object v8, v6

    .end local v6    # "next":Lkotlin/jvm/internal/Ref$IntRef;
    .local v8, "next":Lkotlin/jvm/internal/Ref$IntRef;
    :goto_0
    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_1

    :cond_1
    const/4 v7, -0x1

    :goto_1
    add-int/2addr v7, v4

    iput v7, v6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 82
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$songIds:Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$map$iv":Ljava/lang/Iterable;
    iget-wide v14, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$queueId:J

    const/4 v7, 0x0

    .line 223
    .local v7, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v6, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    move-object v12, v9

    check-cast v12, Ljava/util/Collection;

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v12, "destination$iv$iv":Ljava/util/Collection;
    const/16 v19, 0x0

    .line 224
    .local v19, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_2
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 225
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v6

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v21

    .local v21, "it":J
    const/16 v23, 0x0

    .line 82
    .local v23, "$i$a$-map-QueueRepository$append$2$1":I
    new-instance v13, Lcom/multitrack/app/player/data/QueueItemEntity;

    iget v10, v8, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/lit8 v9, v10, 0x1

    iput v9, v8, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/16 v17, 0x1

    const/16 v18, 0x0

    const-wide/16 v24, 0x0

    move-object v9, v13

    move/from16 v16, v10

    move-wide/from16 v10, v24

    move-object v3, v12

    move-object/from16 v26, v13

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-wide v12, v14

    move-wide/from16 v27, v14

    move-wide/from16 v14, v21

    invoke-direct/range {v9 .. v18}, Lcom/multitrack/app/player/data/QueueItemEntity;-><init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 225
    .end local v21    # "it":J
    .end local v23    # "$i$a$-map-QueueRepository$append$2$1":I
    move-object/from16 v9, v26

    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v12, v3

    move-wide/from16 v14, v27

    goto :goto_2

    .line 224
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    .restart local v12    # "destination$iv$iv":Ljava/util/Collection;
    :cond_2
    move-object v3, v12

    .line 226
    .end local v8    # "next":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v19    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 223
    nop

    .end local v7    # "$i$f$map":I
    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 82
    const/4 v7, 0x0

    iput-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$1:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->label:I

    invoke-interface {v4, v3, v6}, Lcom/multitrack/app/player/data/QueueDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_3

    .line 80
    return-object v0

    .line 82
    :cond_3
    move-object v4, v5

    .line 83
    .end local v5    # "$result":Ljava/lang/Object;
    .restart local v4    # "$result":Ljava/lang/Object;
    :goto_3
    iget-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v5

    iget-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v3

    iget-wide v6, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->$queueId:J

    move-object v8, v2

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$0:Ljava/lang/Object;

    const/4 v9, 0x3

    iput v9, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->label:I

    invoke-interface {v3, v6, v7, v8}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_4

    .line 80
    return-object v0

    .line 83
    :cond_4
    :goto_4
    move-object v6, v3

    check-cast v6, Lcom/multitrack/app/player/data/QueueEntity;

    if-eqz v6, :cond_7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    const/16 v21, 0x1ff

    const/16 v22, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v6 .. v22}, Lcom/multitrack/app/player/data/QueueEntity;->copy$default(Lcom/multitrack/app/player/data/QueueEntity;JLjava/lang/String;Ljava/lang/String;JIJIIZJILjava/lang/Object;)Lcom/multitrack/app/player/data/QueueEntity;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_6

    :cond_5
    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v7, 0x0

    iput-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->L$0:Ljava/lang/Object;

    const/4 v7, 0x4

    iput v7, v2, Lcom/multitrack/app/player/data/QueueRepository$append$2;->label:I

    invoke-interface {v5, v3, v6}, Lcom/multitrack/app/player/data/QueueDao;->updateQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_6

    .line 80
    return-object v0

    .line 83
    :cond_6
    move-object v0, v2

    move-object v2, v4

    .line 84
    .end local v4    # "$result":Ljava/lang/Object;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    .local v2, "$result":Ljava/lang/Object;
    :goto_5
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    .line 83
    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$append$2;
    .restart local v4    # "$result":Ljava/lang/Object;
    :cond_7
    :goto_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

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
