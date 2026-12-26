.class final Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->insertAfterCursor(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,222:1\n1855#2,2:223\n1559#2:225\n1590#2,4:226\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2\n*L\n92#1:223,2\n93#1:225\n93#1:226,4\n*E\n"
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
    c = "com.multitrack.app.player.data.QueueRepository$insertAfterCursor$2"
    f = "QueueRepository.kt"
    i = {
        0x1,
        0x2,
        0x2,
        0x3
    }
    l = {
        0x58,
        0x59,
        0x5c,
        0x5d,
        0x5e
    }
    m = "invokeSuspend"
    n = {
        "queue",
        "queue",
        "next",
        "queue"
    }
    s = {
        "L$0",
        "L$0",
        "I$0",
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

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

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
            "Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$queueId:J

    iput-object p4, p0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$songIds:Ljava/util/List;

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

    new-instance v6, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$queueId:J

    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$songIds:Ljava/util/List;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 36

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 87
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->label:I

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    move-object/from16 v4, p1

    .local v4, "$result":Ljava/lang/Object;
    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/QueueEntity;

    .local v5, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, v0

    move-object v0, v2

    move-object v2, v4

    goto/16 :goto_5

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    .end local v4    # "$result":Ljava/lang/Object;
    .end local v5    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    move-object/from16 v4, p1

    .restart local v4    # "$result":Ljava/lang/Object;
    const/4 v5, 0x0

    .local v5, "$i$f$forEach":I
    const/4 v6, 0x0

    .local v6, "$i$a$-forEach-QueueRepository$insertAfterCursor$2$1":I
    iget v7, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->I$0:I

    .local v7, "next":I
    iget-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/multitrack/app/player/data/QueueRepository;

    iget-object v11, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/multitrack/app/player/data/QueueEntity;

    .local v11, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v35, v8

    move v8, v7

    move-object v7, v11

    move-object/from16 v11, v35

    goto/16 :goto_3

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    .end local v4    # "$result":Ljava/lang/Object;
    .end local v5    # "$i$f$forEach":I
    .end local v6    # "$i$a$-forEach-QueueRepository$insertAfterCursor$2$1":I
    .end local v7    # "next":I
    .end local v11    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_3
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    move-object/from16 v5, p1

    .local v5, "$result":Ljava/lang/Object;
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/multitrack/app/player/data/QueueEntity;

    .local v6, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v6

    move-object v6, v5

    goto :goto_1

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_4
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    move-object/from16 v5, p1

    .restart local v5    # "$result":Ljava/lang/Object;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v5

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    .end local v5    # "$result":Ljava/lang/Object;
    :pswitch_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    move-object/from16 v5, p1

    .line 88
    .restart local v5    # "$result":Ljava/lang/Object;
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v6}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v6

    iget-wide v7, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$queueId:J

    move-object v9, v2

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput v4, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->label:I

    invoke-interface {v6, v7, v8, v9}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_0

    .line 87
    return-object v0

    .line 88
    :cond_0
    move-object/from16 v35, v6

    move-object v6, v5

    move-object/from16 v5, v35

    .end local v5    # "$result":Ljava/lang/Object;
    .local v6, "$result":Ljava/lang/Object;
    :goto_0
    check-cast v5, Lcom/multitrack/app/player/data/QueueEntity;

    if-nez v5, :cond_1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 89
    .local v5, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :cond_1
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v7}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v7

    iget-wide v8, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$queueId:J

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v10

    add-int/2addr v10, v4

    move-object v11, v2

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$0:Ljava/lang/Object;

    const/4 v12, 0x2

    iput v12, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->label:I

    invoke-interface {v7, v8, v9, v10, v11}, Lcom/multitrack/app/player/data/QueueDao;->itemsFrom(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_2

    .line 87
    return-object v0

    .line 89
    :cond_2
    move-object/from16 v35, v7

    move-object v7, v5

    move-object/from16 v5, v35

    .line 87
    .end local v5    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v7, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_1
    check-cast v5, Ljava/util/List;

    .line 90
    .local v5, "tail":Ljava/util/List;
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v8

    add-int/2addr v8, v4

    .line 92
    .local v8, "next":I
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asReversed(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$songIds:Ljava/util/List;

    .end local v5    # "tail":Ljava/util/List;
    const/4 v5, 0x0

    .line 223
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move-object v4, v6

    move-object/from16 v35, v10

    move-object v10, v9

    move-object/from16 v9, v35

    .end local v6    # "$result":Ljava/lang/Object;
    .local v4, "$result":Ljava/lang/Object;
    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    check-cast v6, Lcom/multitrack/app/player/data/QueueItemEntity;

    .local v6, "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    const/4 v12, 0x0

    .line 92
    .local v12, "$i$a$-forEach-QueueRepository$insertAfterCursor$2$1":I
    invoke-static {v10}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v13

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v14

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueItemEntity;->getOrder()I

    move-result v16

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v17

    add-int v3, v16, v17

    iput-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$0:Ljava/lang/Object;

    iput-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$1:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$2:Ljava/lang/Object;

    iput-object v11, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$3:Ljava/lang/Object;

    iput v8, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->I$0:I

    const/4 v1, 0x3

    iput v1, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->label:I

    invoke-interface {v13, v14, v15, v3, v2}, Lcom/multitrack/app/player/data/QueueDao;->setOrder(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v6    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    if-ne v1, v0, :cond_3

    .line 87
    return-object v0

    .line 92
    :cond_3
    move v6, v12

    .end local v12    # "$i$a$-forEach-QueueRepository$insertAfterCursor$2$1":I
    .local v6, "$i$a$-forEach-QueueRepository$insertAfterCursor$2$1":I
    :goto_3
    nop

    .line 223
    .end local v6    # "$i$a$-forEach-QueueRepository$insertAfterCursor$2$1":I
    move-object/from16 v1, p0

    goto :goto_2

    .line 224
    :cond_4
    nop

    .line 93
    .end local v5    # "$i$f$forEach":I
    iget-object v1, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v1}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v1

    iget-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$songIds:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    iget-wide v5, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->$queueId:J

    const/4 v9, 0x0

    .line 225
    .local v9, "$i$f$mapIndexed":I
    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v3, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .local v3, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .local v10, "destination$iv$iv":Ljava/util/Collection;
    const/4 v11, 0x0

    .line 226
    .local v11, "$i$f$mapIndexedTo":I
    const/4 v12, 0x0

    .line 227
    .local v12, "index$iv$iv":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v3    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 228
    .local v3, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v14, v12, 0x1

    .end local v12    # "index$iv$iv":I
    .local v14, "index$iv$iv":I
    if-gez v12, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_5
    move-object v15, v3

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    .local v12, "i":I
    .local v15, "s":J
    const/16 v17, 0x0

    .line 93
    .local v17, "$i$a$-mapIndexed-QueueRepository$insertAfterCursor$2$2":I
    move-object/from16 p1, v3

    .end local v3    # "item$iv$iv":Ljava/lang/Object;
    .local p1, "item$iv$iv":Ljava/lang/Object;
    new-instance v3, Lcom/multitrack/app/player/data/QueueItemEntity;

    add-int v25, v8, v12

    const/16 v26, 0x1

    const/16 v27, 0x0

    const-wide/16 v19, 0x0

    move-object/from16 v18, v3

    move-wide/from16 v21, v5

    move-wide/from16 v23, v15

    invoke-direct/range {v18 .. v27}, Lcom/multitrack/app/player/data/QueueItemEntity;-><init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 228
    .end local v12    # "i":I
    .end local v15    # "s":J
    .end local v17    # "$i$a$-mapIndexed-QueueRepository$insertAfterCursor$2$2":I
    invoke-interface {v10, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v12, v14

    goto :goto_4

    .line 229
    .end local v8    # "next":I
    .end local v14    # "index$iv$iv":I
    .end local p1    # "item$iv$iv":Ljava/lang/Object;
    .local v12, "index$iv$iv":I
    :cond_6
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$i$f$mapIndexedTo":I
    .end local v12    # "index$iv$iv":I
    move-object v3, v10

    check-cast v3, Ljava/util/List;

    .line 225
    nop

    .end local v9    # "$i$f$mapIndexed":I
    move-object v5, v2

    check-cast v5, Lkotlin/coroutines/Continuation;

    .line 93
    iput-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$0:Ljava/lang/Object;

    const/4 v6, 0x0

    iput-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$1:Ljava/lang/Object;

    iput-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$2:Ljava/lang/Object;

    iput-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$3:Ljava/lang/Object;

    const/4 v6, 0x4

    iput v6, v2, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->label:I

    invoke-interface {v1, v3, v5}, Lcom/multitrack/app/player/data/QueueDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_7

    .line 87
    return-object v0

    .line 93
    :cond_7
    move-object v1, v0

    move-object v0, v2

    move-object v2, v4

    move-object v5, v7

    .line 94
    .end local v4    # "$result":Ljava/lang/Object;
    .end local v7    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;
    .local v2, "$result":Ljava/lang/Object;
    .local v5, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_5
    iget-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v31

    const/16 v33, 0x1ff

    const/16 v34, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v18, v5

    invoke-static/range {v18 .. v34}, Lcom/multitrack/app/player/data/QueueEntity;->copy$default(Lcom/multitrack/app/player/data/QueueEntity;JLjava/lang/String;Ljava/lang/String;JIJIIZJILjava/lang/Object;)Lcom/multitrack/app/player/data/QueueEntity;

    move-result-object v4

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v7, 0x0

    iput-object v7, v0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->L$0:Ljava/lang/Object;

    const/4 v7, 0x5

    iput v7, v0, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;->label:I

    invoke-interface {v3, v4, v6}, Lcom/multitrack/app/player/data/QueueDao;->updateQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .end local v5    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    if-ne v3, v1, :cond_8

    .line 87
    return-object v1

    .line 95
    :cond_8
    :goto_6
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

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
