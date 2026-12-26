.class final Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->replaceExternal(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$replaceExternal$3\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,222:1\n1559#2:223\n1590#2,4:224\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$replaceExternal$3\n*L\n203#1:223\n203#1:224,4\n*E\n"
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
    c = "com.multitrack.app.player.data.QueueRepository$replaceExternal$3"
    f = "QueueRepository.kt"
    i = {}
    l = {
        0xca,
        0xcb,
        0xcc,
        0xcd
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $existing:Lcom/multitrack/app/player/data/QueueEntity;

.field final synthetic $songIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueRepository;Lcom/multitrack/app/player/data/QueueEntity;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueRepository;",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object p2, p0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$existing:Lcom/multitrack/app/player/data/QueueEntity;

    iput-object p3, p0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$songIds:Ljava/util/List;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-object v2, p0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$existing:Lcom/multitrack/app/player/data/QueueEntity;

    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$songIds:Ljava/util/List;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lcom/multitrack/app/player/data/QueueEntity;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 201
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    .end local v3    # "$result":Ljava/lang/Object;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    move-object/from16 v3, p1

    .restart local v3    # "$result":Ljava/lang/Object;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    .end local v3    # "$result":Ljava/lang/Object;
    :pswitch_3
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    move-object/from16 v3, p1

    .restart local v3    # "$result":Ljava/lang/Object;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    .end local v3    # "$result":Ljava/lang/Object;
    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    move-object/from16 v3, p1

    .line 202
    .restart local v3    # "$result":Ljava/lang/Object;
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$existing:Lcom/multitrack/app/player/data/QueueEntity;

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v5

    move-object v7, v2

    check-cast v7, Lkotlin/coroutines/Continuation;

    const/4 v8, 0x1

    iput v8, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->label:I

    invoke-interface {v4, v5, v6, v7}, Lcom/multitrack/app/player/data/QueueDao;->clearItems(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_0

    .line 201
    return-object v0

    .line 203
    :cond_0
    :goto_0
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$songIds:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$existing:Lcom/multitrack/app/player/data/QueueEntity;

    const/4 v7, 0x0

    .line 223
    .local v7, "$i$f$mapIndexed":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v5, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v5, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .local v8, "destination$iv$iv":Ljava/util/Collection;
    const/4 v9, 0x0

    .line 224
    .local v9, "$i$f$mapIndexedTo":I
    const/4 v10, 0x0

    .line 225
    .local v10, "index$iv$iv":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move/from16 v19, v10

    .end local v5    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "index$iv$iv":I
    .local v19, "index$iv$iv":I
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 226
    .local v5, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v10, v19, 0x1

    .end local v19    # "index$iv$iv":I
    .restart local v10    # "index$iv$iv":I
    if-gez v19, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v12, v5

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v22

    .local v19, "i":I
    .local v22, "s":J
    const/16 v24, 0x0

    .line 203
    .local v24, "$i$a$-mapIndexed-QueueRepository$replaceExternal$3$1":I
    new-instance v15, Lcom/multitrack/app/player/data/QueueItemEntity;

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v16

    const/16 v20, 0x1

    const/16 v21, 0x0

    const-wide/16 v13, 0x0

    move-object v12, v15

    move-object/from16 v25, v15

    move-wide/from16 v15, v16

    move-wide/from16 v17, v22

    invoke-direct/range {v12 .. v21}, Lcom/multitrack/app/player/data/QueueItemEntity;-><init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 226
    .end local v19    # "i":I
    .end local v22    # "s":J
    .end local v24    # "$i$a$-mapIndexed-QueueRepository$replaceExternal$3$1":I
    move-object/from16 v12, v25

    invoke-interface {v8, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v19, v10

    goto :goto_1

    .line 227
    .end local v5    # "item$iv$iv":Ljava/lang/Object;
    .end local v10    # "index$iv$iv":I
    .local v19, "index$iv$iv":I
    :cond_2
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$i$f$mapIndexedTo":I
    .end local v19    # "index$iv$iv":I
    move-object v5, v8

    check-cast v5, Ljava/util/List;

    .line 223
    nop

    .end local v7    # "$i$f$mapIndexed":I
    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 203
    const/4 v7, 0x2

    iput v7, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->label:I

    invoke-interface {v4, v5, v6}, Lcom/multitrack/app/player/data/QueueDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    .line 201
    return-object v0

    .line 204
    :cond_3
    :goto_2
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v5

    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$existing:Lcom/multitrack/app/player/data/QueueEntity;

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    move-object v13, v2

    check-cast v13, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x3

    iput v4, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->label:I

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-interface/range {v5 .. v13}, Lcom/multitrack/app/player/data/QueueDao;->saveCursor(JIJJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_4

    .line 201
    return-object v0

    .line 205
    :cond_4
    :goto_3
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    .line 206
    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->$existing:Lcom/multitrack/app/player/data/QueueEntity;

    .line 207
    nop

    .line 208
    nop

    .line 206
    nop

    .line 209
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 206
    const/16 v20, 0x1cf

    const/16 v21, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v5 .. v21}, Lcom/multitrack/app/player/data/QueueEntity;->copy$default(Lcom/multitrack/app/player/data/QueueEntity;JLjava/lang/String;Ljava/lang/String;JIJIIZJILjava/lang/Object;)Lcom/multitrack/app/player/data/QueueEntity;

    move-result-object v5

    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 205
    const/4 v7, 0x4

    iput v7, v2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;->label:I

    invoke-interface {v4, v5, v6}, Lcom/multitrack/app/player/data/QueueDao;->updateQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_5

    .line 201
    return-object v0

    .line 205
    :cond_5
    move-object v0, v2

    move-object v2, v3

    .line 212
    .end local v3    # "$result":Ljava/lang/Object;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;
    .local v2, "$result":Ljava/lang/Object;
    :goto_4
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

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
