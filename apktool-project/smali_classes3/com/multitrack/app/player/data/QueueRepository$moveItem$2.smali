.class final Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->moveItem(JIILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$moveItem$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,222:1\n1864#2,3:223\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$moveItem$2\n*L\n120#1:223,3\n*E\n"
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
    c = "com.multitrack.app.player.data.QueueRepository$moveItem$2"
    f = "QueueRepository.kt"
    i = {
        0x1,
        0x1,
        0x2
    }
    l = {
        0x74,
        0x78,
        0x79,
        0x7a
    }
    m = "invokeSuspend"
    n = {
        "items",
        "index$iv",
        "items"
    }
    s = {
        "L$0",
        "I$0",
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $from:I

.field final synthetic $queueId:J

.field final synthetic $to:I

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueRepository;JIILkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueRepository;",
            "JII",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$queueId:J

    iput p4, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$from:I

    iput p5, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$to:I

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

    new-instance v7, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$queueId:J

    iget v4, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$from:I

    iget v5, p0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$to:I

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JIILkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 115
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    move-object/from16 v6, p1

    .local v6, "$result":Ljava/lang/Object;
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$0:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    .local v7, "items":Ljava/util/List;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v6

    move-object/from16 v25, v2

    move-object v2, v0

    move-object/from16 v0, v25

    goto/16 :goto_5

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "items":Ljava/util/List;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    move-object/from16 v6, p1

    .restart local v6    # "$result":Ljava/lang/Object;
    const/4 v7, 0x0

    .local v7, "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .local v8, "$i$a$-forEachIndexed-QueueRepository$moveItem$2$1":I
    iget v9, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->I$0:I

    .local v9, "index$iv":I
    iget-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$2:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$1:Ljava/lang/Object;

    check-cast v11, Lcom/multitrack/app/player/data/QueueRepository;

    iget-object v12, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$0:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    .local v12, "items":Ljava/util/List;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v25, v11

    move v11, v9

    move-object/from16 v9, v25

    goto/16 :goto_4

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "$i$a$-forEachIndexed-QueueRepository$moveItem$2$1":I
    .end local v9    # "index$iv":I
    .end local v12    # "items":Ljava/util/List;
    :pswitch_3
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    move-object/from16 v6, p1

    .restart local v6    # "$result":Ljava/lang/Object;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v6

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .end local v6    # "$result":Ljava/lang/Object;
    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    move-object/from16 v6, p1

    .line 116
    .restart local v6    # "$result":Ljava/lang/Object;
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v7}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v7

    iget-wide v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$queueId:J

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput v4, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->label:I

    invoke-interface {v7, v8, v9, v10}, Lcom/multitrack/app/player/data/QueueDao;->items(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_0

    .line 115
    return-object v0

    .line 116
    :cond_0
    move-object/from16 v25, v7

    move-object v7, v6

    move-object/from16 v6, v25

    .end local v6    # "$result":Ljava/lang/Object;
    .local v7, "$result":Ljava/lang/Object;
    :goto_0
    check-cast v6, Ljava/util/Collection;

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v6

    .line 117
    .local v6, "items":Ljava/util/List;
    iget v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$from:I

    if-ltz v8, :cond_1

    iget v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$from:I

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_1

    move v8, v4

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_a

    iget v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$to:I

    if-ltz v8, :cond_2

    iget v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$to:I

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_2

    move v8, v4

    goto :goto_2

    :cond_2
    const/4 v8, 0x0

    :goto_2
    if-eqz v8, :cond_a

    iget v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$from:I

    iget v9, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$to:I

    if-ne v8, v9, :cond_3

    goto/16 :goto_8

    .line 118
    :cond_3
    iget v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$from:I

    invoke-interface {v6, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/multitrack/app/player/data/QueueItemEntity;

    .line 119
    .local v8, "moved":Lcom/multitrack/app/player/data/QueueItemEntity;
    iget v9, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$to:I

    invoke-interface {v6, v9, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 120
    .end local v8    # "moved":Lcom/multitrack/app/player/data/QueueItemEntity;
    move-object v8, v6

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    const/4 v10, 0x0

    .line 223
    .local v10, "$i$f$forEachIndexed":I
    const/4 v11, 0x0

    .line 224
    .local v11, "index$iv":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move-object v8, v6

    move-object v6, v7

    move v7, v10

    move-object v10, v12

    .end local v10    # "$i$f$forEachIndexed":I
    .local v6, "$result":Ljava/lang/Object;
    .local v7, "$i$f$forEachIndexed":I
    .local v8, "items":Ljava/util/List;
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "item$iv":Ljava/lang/Object;
    add-int/lit8 v13, v11, 0x1

    .end local v11    # "index$iv":I
    .local v13, "index$iv":I
    if-gez v11, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_4
    move-object v14, v12

    check-cast v14, Lcom/multitrack/app/player/data/QueueItemEntity;

    .end local v12    # "item$iv":Ljava/lang/Object;
    .local v11, "i":I
    .local v14, "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    const/4 v12, 0x0

    .line 120
    .local v12, "$i$a$-forEachIndexed-QueueRepository$moveItem$2$1":I
    invoke-static {v9}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v15

    move-object/from16 p1, v6

    .end local v6    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueItemEntity;->getId()J

    move-result-wide v5

    iput-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$1:Ljava/lang/Object;

    iput-object v10, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$2:Ljava/lang/Object;

    iput v13, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->I$0:I

    const/4 v4, 0x2

    iput v4, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->label:I

    invoke-interface {v15, v5, v6, v11, v2}, Lcom/multitrack/app/player/data/QueueDao;->setOrder(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    .end local v11    # "i":I
    .end local v14    # "it":Lcom/multitrack/app/player/data/QueueItemEntity;
    if-ne v4, v0, :cond_5

    .line 115
    return-object v0

    .line 120
    :cond_5
    move-object/from16 v6, p1

    move v11, v13

    move/from16 v25, v12

    move-object v12, v8

    move/from16 v8, v25

    .end local v13    # "index$iv":I
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v6    # "$result":Ljava/lang/Object;
    .local v8, "$i$a$-forEachIndexed-QueueRepository$moveItem$2$1":I
    .local v11, "index$iv":I
    .local v12, "items":Ljava/util/List;
    :goto_4
    nop

    .line 224
    .end local v8    # "$i$a$-forEachIndexed-QueueRepository$moveItem$2$1":I
    move-object v8, v12

    const/4 v4, 0x1

    goto :goto_3

    .line 225
    .end local v12    # "items":Ljava/util/List;
    .local v8, "items":Ljava/util/List;
    :cond_6
    move-object/from16 p1, v6

    .line 121
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v11    # "index$iv":I
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    iget-wide v5, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$queueId:J

    move-object v7, v2

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$1:Ljava/lang/Object;

    iput-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$2:Ljava/lang/Object;

    const/4 v9, 0x3

    iput v9, v2, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->label:I

    invoke-interface {v4, v5, v6, v7}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_7

    .line 115
    return-object v0

    .line 121
    :cond_7
    move-object v4, v6

    move-object v7, v8

    move-object/from16 v6, p1

    move-object/from16 v25, v2

    move-object v2, v0

    move-object/from16 v0, v25

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .end local v8    # "items":Ljava/util/List;
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .restart local v6    # "$result":Ljava/lang/Object;
    .local v7, "items":Ljava/util/List;
    :goto_5
    check-cast v4, Lcom/multitrack/app/player/data/QueueEntity;

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v4

    goto :goto_6

    :cond_8
    const/4 v4, 0x0

    .line 122
    .local v4, "cursor":I
    :goto_6
    iget-object v5, v0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v5}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v16

    iget-wide v8, v0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->$queueId:J

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v5

    const/4 v10, 0x1

    sub-int/2addr v5, v10

    const/4 v10, 0x0

    invoke-static {v5, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-static {v4, v10, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v19

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    move-object/from16 v24, v0

    check-cast v24, Lkotlin/coroutines/Continuation;

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->L$0:Ljava/lang/Object;

    const/4 v3, 0x4

    iput v3, v0, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;->label:I

    const-wide/16 v20, 0x0

    move-wide/from16 v17, v8

    invoke-interface/range {v16 .. v24}, Lcom/multitrack/app/player/data/QueueDao;->saveCursor(JIJJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .end local v4    # "cursor":I
    .end local v7    # "items":Ljava/util/List;
    if-ne v3, v2, :cond_9

    .line 115
    return-object v2

    .line 122
    :cond_9
    move-object v2, v6

    .line 123
    .end local v6    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    :goto_7
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    .line 117
    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;
    .local v7, "$result":Ljava/lang/Object;
    :cond_a
    :goto_8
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
