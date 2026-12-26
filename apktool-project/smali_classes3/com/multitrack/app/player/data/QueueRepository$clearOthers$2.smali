.class final Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->clearOthers(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$clearOthers$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,222:1\n766#2:223\n857#2,2:224\n1855#2,2:226\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$clearOthers$2\n*L\n174#1:223\n174#1:224,2\n174#1:226,2\n*E\n"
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
    c = "com.multitrack.app.player.data.QueueRepository$clearOthers$2"
    f = "QueueRepository.kt"
    i = {
        0x1
    }
    l = {
        0xae,
        0xaf,
        0xb0
    }
    m = "invokeSuspend"
    n = {
        "it"
    }
    s = {
        "L$2"
    }
.end annotation


# instance fields
.field final synthetic $keepId:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueRepository;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-wide p2, p0, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->$keepId:J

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

    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->$keepId:J

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 173
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->label:I

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "$i$f$forEach":I
    const/4 v5, 0x0

    .local v5, "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/util/Iterator;

    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v16, v6

    move v6, v4

    move-object v4, v7

    move-object/from16 v7, v16

    goto/16 :goto_5

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "$i$f$forEach":I
    .end local v5    # "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    :pswitch_1
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
    move-object/from16 v3, p1

    .restart local v3    # "$result":Ljava/lang/Object;
    const/4 v4, 0x0

    .restart local v4    # "$i$f$forEach":I
    const/4 v5, 0x0

    .restart local v5    # "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    iget-object v6, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$2:Ljava/lang/Object;

    check-cast v6, Lcom/multitrack/app/player/data/QueueEntity;

    .local v6, "it":Lcom/multitrack/app/player/data/QueueEntity;
    iget-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    iget-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "$i$f$forEach":I
    .end local v5    # "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    .end local v6    # "it":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
    move-object/from16 v4, p1

    .local v4, "$result":Ljava/lang/Object;
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v4

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
    .end local v4    # "$result":Ljava/lang/Object;
    :pswitch_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;
    move-object/from16 v4, p1

    .line 174
    .restart local v4    # "$result":Ljava/lang/Object;
    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v5}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v5

    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v3, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->label:I

    invoke-interface {v5, v6}, Lcom/multitrack/app/player/data/QueueDao;->queuesOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_0

    .line 173
    return-object v0

    .line 174
    :cond_0
    move-object/from16 v16, v5

    move-object v5, v4

    move-object/from16 v4, v16

    .line 173
    .end local v4    # "$result":Ljava/lang/Object;
    .local v5, "$result":Ljava/lang/Object;
    :goto_0
    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    iget-wide v6, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->$keepId:J

    const/4 v8, 0x0

    .line 223
    .local v8, "$i$f$filter":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v9, "destination$iv$iv":Ljava/util/Collection;
    const/4 v10, 0x0

    .line 224
    .local v10, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_1
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v4

    check-cast v12, Lcom/multitrack/app/player/data/QueueEntity;

    .local v12, "it":Lcom/multitrack/app/player/data/QueueEntity;
    const/4 v13, 0x0

    .line 174
    .local v13, "$i$a$-filter-QueueRepository$clearOthers$2$1":I
    invoke-virtual {v12}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v14

    cmp-long v14, v14, v6

    if-eqz v14, :cond_2

    move v12, v3

    goto :goto_2

    .end local v12    # "it":Lcom/multitrack/app/player/data/QueueEntity;
    :cond_2
    const/4 v12, 0x0

    .line 224
    .end local v13    # "$i$a$-filter-QueueRepository$clearOthers$2$1":I
    :goto_2
    if-eqz v12, :cond_1

    invoke-interface {v9, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 225
    .end local v4    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$i$f$filterTo":I
    move-object v3, v9

    check-cast v3, Ljava/util/List;

    .line 223
    nop

    .end local v8    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 174
    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    const/4 v6, 0x0

    .line 226
    .local v6, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    check-cast v3, Lcom/multitrack/app/player/data/QueueEntity;

    .local v3, "it":Lcom/multitrack/app/player/data/QueueEntity;
    const/4 v8, 0x0

    .line 175
    .local v8, "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v9

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v10

    iput-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$1:Ljava/lang/Object;

    iput-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$2:Ljava/lang/Object;

    const/4 v12, 0x2

    iput v12, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->label:I

    invoke-interface {v9, v10, v11, v2}, Lcom/multitrack/app/player/data/QueueDao;->clearItems(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v0, :cond_4

    .line 173
    return-object v0

    .line 175
    :cond_4
    move/from16 v16, v6

    move-object v6, v3

    move-object v3, v5

    move v5, v8

    move-object v8, v4

    move/from16 v4, v16

    .line 176
    .end local v8    # "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    .local v3, "$result":Ljava/lang/Object;
    .local v4, "$i$f$forEach":I
    .local v5, "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    .local v6, "it":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_4
    invoke-static {v8}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v9

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v10

    iput-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$1:Ljava/lang/Object;

    const/4 v12, 0x0

    iput-object v12, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->L$2:Ljava/lang/Object;

    const/4 v12, 0x3

    iput v12, v2, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;->label:I

    invoke-interface {v9, v10, v11, v2}, Lcom/multitrack/app/player/data/QueueDao;->deleteQueue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    .end local v6    # "it":Lcom/multitrack/app/player/data/QueueEntity;
    if-ne v6, v0, :cond_5

    .line 173
    return-object v0

    .line 176
    :cond_5
    move v6, v4

    move-object v4, v8

    .line 177
    .end local v4    # "$i$f$forEach":I
    .local v6, "$i$f$forEach":I
    :goto_5
    nop

    .line 226
    .end local v5    # "$i$a$-forEach-QueueRepository$clearOthers$2$2":I
    move-object v5, v3

    goto :goto_3

    .line 227
    .end local v3    # "$result":Ljava/lang/Object;
    .local v5, "$result":Ljava/lang/Object;
    :cond_6
    nop

    .line 178
    .end local v6    # "$i$f$forEach":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
