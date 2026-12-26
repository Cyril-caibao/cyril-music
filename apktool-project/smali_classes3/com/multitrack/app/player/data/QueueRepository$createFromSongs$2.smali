.class final Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueRepository;->createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/Long;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$createFromSongs$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,222:1\n1559#2:223\n1590#2,4:224\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository$createFromSongs$2\n*L\n56#1:223\n56#1:224,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\t\u0010\u0000\u001a\u00020\u0001H\u008a@"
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
    c = "com.multitrack.app.player.data.QueueRepository$createFromSongs$2"
    f = "QueueRepository.kt"
    i = {
        0x1
    }
    l = {
        0x37,
        0x38
    }
    m = "invokeSuspend"
    n = {
        "id"
    }
    s = {
        "J$0"
    }
.end annotation


# instance fields
.field final synthetic $name:Ljava/lang/String;

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $sourceId:J

.field final synthetic $sourceType:Ljava/lang/String;

.field J$0:J

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueRepository;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueRepository;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object p2, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$name:Ljava/lang/String;

    iput-object p3, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$sourceType:Ljava/lang/String;

    iput-wide p4, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$sourceId:J

    iput-object p6, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$songs:Ljava/util/List;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v8, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    iget-object v2, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$name:Ljava/lang/String;

    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$sourceType:Ljava/lang/String;

    iget-wide v4, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$sourceId:J

    iget-object v6, p0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$songs:Ljava/util/List;

    move-object v0, v8

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 54
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-wide v3, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->J$0:J

    .local v3, "id":J
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "id":J
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;
    .end local v3    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;
    move-object/from16 v3, p1

    .line 55
    .restart local v3    # "$result":Ljava/lang/Object;
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    new-instance v15, Lcom/multitrack/app/player/data/QueueEntity;

    move-object v5, v15

    iget-object v8, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$name:Ljava/lang/String;

    iget-object v9, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$sourceType:Ljava/lang/String;

    iget-wide v10, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$sourceId:J

    const/16 v20, 0x3f1

    const/16 v21, 0x0

    const-wide/16 v6, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v22, v15

    move/from16 v15, v16

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    invoke-direct/range {v5 .. v21}, Lcom/multitrack/app/player/data/QueueEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v5, v2

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v6, 0x1

    iput v6, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->label:I

    move-object/from16 v6, v22

    invoke-interface {v4, v6, v5}, Lcom/multitrack/app/player/data/QueueDao;->insertQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_0

    .line 54
    return-object v0

    .line 55
    :cond_0
    :goto_0
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .line 56
    .local v14, "id":J
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->this$0:Lcom/multitrack/app/player/data/QueueRepository;

    invoke-static {v4}, Lcom/multitrack/app/player/data/QueueRepository;->access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v4

    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->$songs:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 223
    .local v16, "$i$f$mapIndexed":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v5, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v6

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .local v13, "destination$iv$iv":Ljava/util/Collection;
    const/16 v17, 0x0

    .line 224
    .local v17, "$i$f$mapIndexedTo":I
    const/4 v6, 0x0

    .line 225
    .local v6, "index$iv$iv":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    move v12, v6

    .end local v5    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "index$iv$iv":I
    .local v12, "index$iv$iv":I
    :goto_1
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .line 226
    .local v19, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v20, v12, 0x1

    .end local v12    # "index$iv$iv":I
    .local v20, "index$iv$iv":I
    if-gez v12, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object/from16 v5, v19

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v21

    .local v12, "i":I
    .local v21, "s":J
    const/16 v23, 0x0

    .line 56
    .local v23, "$i$a$-mapIndexed-QueueRepository$createFromSongs$2$1":I
    new-instance v10, Lcom/multitrack/app/player/data/QueueItemEntity;

    const/16 v24, 0x1

    const/16 v25, 0x0

    const-wide/16 v6, 0x0

    move-object v5, v10

    move-wide v8, v14

    move-object/from16 v26, v10

    move-wide/from16 v10, v21

    move-object/from16 v27, v13

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .local v27, "destination$iv$iv":Ljava/util/Collection;
    move/from16 v13, v24

    move-object/from16 v24, v0

    move-wide v0, v14

    .end local v14    # "id":J
    .local v0, "id":J
    move-object/from16 v14, v25

    invoke-direct/range {v5 .. v14}, Lcom/multitrack/app/player/data/QueueItemEntity;-><init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 226
    .end local v12    # "i":I
    .end local v21    # "s":J
    .end local v23    # "$i$a$-mapIndexed-QueueRepository$createFromSongs$2$1":I
    move-object/from16 v6, v26

    move-object/from16 v5, v27

    .end local v27    # "destination$iv$iv":Ljava/util/Collection;
    .local v5, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-wide v14, v0

    move-object v13, v5

    move/from16 v12, v20

    move-object/from16 v0, v24

    move-object/from16 v1, p0

    goto :goto_1

    .line 227
    .end local v0    # "id":J
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v19    # "item$iv$iv":Ljava/lang/Object;
    .end local v20    # "index$iv$iv":I
    .local v12, "index$iv$iv":I
    .restart local v13    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v14    # "id":J
    :cond_2
    move-object/from16 v24, v0

    move-object v5, v13

    move-wide v0, v14

    .end local v12    # "index$iv$iv":I
    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "id":J
    .end local v17    # "$i$f$mapIndexedTo":I
    .restart local v0    # "id":J
    check-cast v5, Ljava/util/List;

    .line 223
    nop

    .end local v16    # "$i$f$mapIndexed":I
    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 56
    iput-wide v0, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->J$0:J

    const/4 v7, 0x2

    iput v7, v2, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;->label:I

    invoke-interface {v4, v5, v6}, Lcom/multitrack/app/player/data/QueueDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v5, v24

    if-ne v4, v5, :cond_3

    .line 54
    return-object v5

    .line 56
    :cond_3
    move-wide/from16 v28, v0

    move-object v0, v2

    move-object v2, v3

    move-wide/from16 v3, v28

    .line 57
    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;
    .local v2, "$result":Ljava/lang/Object;
    .local v3, "id":J
    :goto_2
    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
