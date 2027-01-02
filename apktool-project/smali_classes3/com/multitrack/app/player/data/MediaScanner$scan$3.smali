.class final Lcom/multitrack/app/player/data/MediaScanner$scan$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MediaScanner.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/MediaScanner;->scan(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/Integer;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaScanner.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaScanner.kt\ncom/multitrack/app/player/data/MediaScanner$scan$3\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,247:1\n1194#2,2:248\n1222#2,4:250\n766#2:254\n857#2,2:255\n1549#2:257\n1620#2,3:258\n1855#2,2:261\n1855#2,2:263\n*S KotlinDebug\n*F\n+ 1 MediaScanner.kt\ncom/multitrack/app/player/data/MediaScanner$scan$3\n*L\n34#1:248,2\n34#1:250,4\n46#1:254\n46#1:255,2\n46#1:257\n46#1:258,3\n49#1:261,2\n50#1:263,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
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
    c = "com.multitrack.app.player.data.MediaScanner$scan$3"
    f = "MediaScanner.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x2,
        0x3,
        0x4
    }
    l = {
        0x22,
        0x31,
        0x32,
        0x35,
        0x36
    }
    m = "invokeSuspend"
    n = {
        "found",
        "found",
        "missing",
        "found",
        "found",
        "found"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$0",
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $onStep:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/MediaScanner;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/MediaScanner;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/MediaScanner;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/MediaScanner$scan$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    iput-object p2, p0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->$onStep:Lkotlin/jvm/functions/Function1;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;

    iget-object v1, p0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    iget-object v2, p0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->$onStep:Lkotlin/jvm/functions/Function1;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/data/MediaScanner$scan$3;-><init>(Lcom/multitrack/app/player/data/MediaScanner;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 26
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->label:I

    const/16 v3, 0x190

    const/4 v4, 0x2

    const/4 v5, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v3, v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .local v3, "found":Ljava/util/List;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b

    .end local v0    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "found":Ljava/util/List;
    :pswitch_1
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    iget-object v4, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    .local v4, "found":Ljava/util/List;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v2

    move-object v2, v0

    move-object/from16 v0, v20

    goto/16 :goto_a

    .end local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "found":Ljava/util/List;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    move-object/from16 v3, p1

    .restart local v3    # "$result":Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "$i$f$forEach":I
    const/4 v5, 0x0

    .local v5, "$i$a$-forEach-MediaScanner$scan$3$2":I
    iget-object v6, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/util/Iterator;

    iget-object v7, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$1:Ljava/lang/Object;

    check-cast v7, Lcom/multitrack/app/player/data/MediaScanner;

    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    .local v8, "found":Ljava/util/List;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    .end local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "$i$f$forEach":I
    .end local v5    # "$i$a$-forEach-MediaScanner$scan$3$2":I
    .end local v8    # "found":Ljava/util/List;
    :pswitch_3
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    move-object/from16 v5, p1

    .local v5, "$result":Ljava/lang/Object;
    const/4 v6, 0x0

    .local v6, "$i$f$forEach":I
    const/4 v7, 0x0

    .local v7, "$i$a$-forEach-MediaScanner$scan$3$1":I
    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    iget-object v9, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/multitrack/app/player/data/MediaScanner;

    iget-object v10, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    .local v10, "missing":Ljava/util/List;
    iget-object v11, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    .local v11, "found":Ljava/util/List;
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    .end local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    .end local v5    # "$result":Ljava/lang/Object;
    .end local v6    # "$i$f$forEach":I
    .end local v7    # "$i$a$-forEach-MediaScanner$scan$3$1":I
    .end local v10    # "missing":Ljava/util/List;
    .end local v11    # "found":Ljava/util/List;
    :pswitch_4
    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    move-object/from16 v6, p1

    .local v6, "$result":Ljava/lang/Object;
    iget-object v7, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    .local v7, "found":Ljava/util/List;
    invoke-static {v6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v7

    move-object v7, v6

    goto :goto_0

    .end local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    .end local v6    # "$result":Ljava/lang/Object;
    .end local v7    # "found":Ljava/util/List;
    :pswitch_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    move-object/from16 v6, p1

    .line 29
    .restart local v6    # "$result":Ljava/lang/Object;
    new-instance v7, Lcom/multitrack/app/player/data/ScanSettingsStore;

    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v8}, Lcom/multitrack/app/player/data/MediaScanner;->access$getContext$p(Lcom/multitrack/app/player/data/MediaScanner;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/multitrack/app/player/data/ScanSettingsStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/ScanSettingsStore;->load()Lcom/multitrack/app/player/data/ScanSettingsStore$Options;

    move-result-object v7

    .line 30
    .local v7, "opts":Lcom/multitrack/app/player/data/ScanSettingsStore$Options;
    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->$onStep:Lkotlin/jvm/functions/Function1;

    const-string v9, "\u8bfb\u53d6\u5a92\u4f53\u5e93\u2026"

    invoke-interface {v8, v9}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v8, v7}, Lcom/multitrack/app/player/data/MediaScanner;->access$queryMediaStore(Lcom/multitrack/app/player/data/MediaScanner;Lcom/multitrack/app/player/data/ScanSettingsStore$Options;)Ljava/util/List;

    move-result-object v7

    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v8}, Lcom/multitrack/app/player/data/MediaScanner;->access$getContext$p(Lcom/multitrack/app/player/data/MediaScanner;)Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v7}, Lcom/cyril/app/CyrDedupe;->filter(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    .line 32
    .local v7, "found":Ljava/util/List;
    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->$onStep:Lkotlin/jvm/functions/Function1;

    const-string v9, "\u6bd4\u5bf9\u7d22\u5f15\u2026"

    invoke-interface {v8, v9}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    iget-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v8}, Lcom/multitrack/app/player/data/MediaScanner;->access$getSongDao$p(Lcom/multitrack/app/player/data/MediaScanner;)Lcom/multitrack/app/player/data/SongDao;

    move-result-object v8

    move-object v9, v2

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v7, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->label:I

    invoke-interface {v8, v9}, Lcom/multitrack/app/player/data/SongDao;->pathMeta(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v0, :cond_0

    .line 26
    return-object v0

    .line 34
    :cond_0
    move-object/from16 v20, v7

    move-object v7, v6

    move-object v6, v8

    move-object/from16 v8, v20

    .line 26
    .end local v6    # "$result":Ljava/lang/Object;
    .local v7, "$result":Ljava/lang/Object;
    .restart local v8    # "found":Ljava/util/List;
    :goto_0
    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 248
    .local v9, "$i$f$associateBy":I
    const/16 v10, 0xa

    invoke-static {v6, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-static {v11}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v11

    const/16 v12, 0x10

    invoke-static {v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v11

    .line 249
    .local v11, "capacity$iv":I
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12, v11}, Ljava/util/LinkedHashMap;-><init>(I)V

    move-object v11, v12

    check-cast v11, Ljava/util/Map;

    .local v6, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .local v11, "destination$iv$iv":Ljava/util/Map;
    const/4 v12, 0x0

    .line 250
    .local v12, "$i$f$associateByTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v6    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 251
    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v6

    check-cast v14, Lcom/multitrack/app/player/data/SongPathMeta;

    .local v14, "it":Lcom/multitrack/app/player/data/SongPathMeta;
    const/4 v15, 0x0

    .line 34
    .local v15, "$i$a$-associateBy-MediaScanner$scan$3$existing$1":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/SongPathMeta;->getPath()Ljava/lang/String;

    move-result-object v14

    .line 251
    .end local v14    # "it":Lcom/multitrack/app/player/data/SongPathMeta;
    .end local v15    # "$i$a$-associateBy-MediaScanner$scan$3$existing$1":I
    invoke-interface {v11, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 253
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .line 249
    .end local v11    # "destination$iv$iv":Ljava/util/Map;
    .end local v12    # "$i$f$associateByTo":I
    nop

    .line 34
    .end local v9    # "$i$f$associateBy":I
    move-object v6, v11

    .line 35
    .local v6, "existing":Ljava/util/Map;
    new-instance v9, Ljava/util/ArrayList;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 36
    .local v9, "toWrite":Ljava/util/ArrayList;
    new-instance v11, Ljava/util/HashSet;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v12

    mul-int/2addr v12, v4

    invoke-direct {v11, v12}, Ljava/util/HashSet;-><init>(I)V

    .line 37
    .local v11, "seenIds":Ljava/util/HashSet;
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_2
    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/multitrack/app/player/data/SongEntity;

    .line 38
    .local v13, "s":Lcom/multitrack/app/player/data/SongEntity;
    invoke-virtual {v13}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v14

    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 39
    invoke-virtual {v13}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/multitrack/app/player/data/SongPathMeta;

    .line 40
    .local v14, "old":Lcom/multitrack/app/player/data/SongPathMeta;
    if-eqz v14, :cond_3

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/SongPathMeta;->getSizeBytes()J

    move-result-wide v15

    invoke-virtual {v13}, Lcom/multitrack/app/player/data/SongEntity;->getSizeBytes()J

    move-result-wide v17

    cmp-long v15, v15, v17

    if-nez v15, :cond_3

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/SongPathMeta;->getMtime()J

    move-result-wide v15

    invoke-virtual {v13}, Lcom/multitrack/app/player/data/SongEntity;->getMtime()J

    move-result-wide v17

    cmp-long v15, v15, v17

    if-eqz v15, :cond_2

    .line 44
    :cond_3
    if-eqz v14, :cond_4

    iget-object v15, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v15, v13}, Lcom/multitrack/app/player/data/MediaScanner;->access$mergeFileTags(Lcom/multitrack/app/player/data/MediaScanner;Lcom/multitrack/app/player/data/SongEntity;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v15

    move-object v13, v15

    nop

    .end local v13    # "s":Lcom/multitrack/app/player/data/SongEntity;
    .end local v14    # "old":Lcom/multitrack/app/player/data/SongPathMeta;
    :cond_4
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 46
    :cond_5
    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v12

    move-object v6, v12

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 254
    .local v12, "$i$f$filter":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v13, "destination$iv$iv":Ljava/util/Collection;
    const/4 v14, 0x0

    .line 255
    .local v14, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v6

    check-cast v16, Lcom/multitrack/app/player/data/SongPathMeta;

    .local v16, "it":Lcom/multitrack/app/player/data/SongPathMeta;
    const/16 v17, 0x0

    .line 46
    .local v17, "$i$a$-filter-MediaScanner$scan$3$missing$1":I
    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/player/data/SongPathMeta;->getId()J

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v11, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const/4 v5, 0x1

    goto :goto_4

    .end local v16    # "it":Lcom/multitrack/app/player/data/SongPathMeta;
    :cond_6
    const/4 v5, 0x0

    .line 255
    .end local v17    # "$i$a$-filter-MediaScanner$scan$3$missing$1":I
    :goto_4
    if-eqz v5, :cond_7

    invoke-interface {v13, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_7
    const/4 v5, 0x1

    goto :goto_3

    .line 256
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .end local v11    # "seenIds":Ljava/util/HashSet;
    :cond_8
    nop

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$i$f$filterTo":I
    move-object v5, v13

    check-cast v5, Ljava/util/List;

    .line 254
    nop

    .end local v12    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 46
    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 257
    .local v6, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-static {v5, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v11, v10}, Ljava/util/ArrayList;-><init>(I)V

    move-object v10, v11

    check-cast v10, Ljava/util/Collection;

    .local v5, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v10, "destination$iv$iv":Ljava/util/Collection;
    const/4 v11, 0x0

    .line 258
    .local v11, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .end local v5    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 259
    .local v5, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v5

    check-cast v13, Lcom/multitrack/app/player/data/SongPathMeta;

    .local v13, "it":Lcom/multitrack/app/player/data/SongPathMeta;
    const/4 v14, 0x0

    .line 46
    .local v14, "$i$a$-map-MediaScanner$scan$3$missing$2":I
    invoke-virtual {v13}, Lcom/multitrack/app/player/data/SongPathMeta;->getId()J

    move-result-wide v13

    .end local v13    # "it":Lcom/multitrack/app/player/data/SongPathMeta;
    .end local v14    # "$i$a$-map-MediaScanner$scan$3$missing$2":I
    invoke-static {v13, v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v13

    .line 259
    invoke-interface {v10, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 260
    .end local v5    # "item$iv$iv":Ljava/lang/Object;
    :cond_9
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$i$f$mapTo":I
    move-object v5, v10

    check-cast v5, Ljava/util/List;

    .line 257
    nop

    .line 46
    .end local v6    # "$i$f$map":I
    nop

    .line 48
    .local v5, "missing":Ljava/util/List;
    iget-object v6, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->$onStep:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u5199\u5165 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u9996\u2026"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v6, v10}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    move-object v6, v9

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6, v3}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v10, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    .end local v9    # "toWrite":Ljava/util/ArrayList;
    const/4 v9, 0x0

    .line 261
    .local v9, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v6, v9

    move-object v9, v10

    move-object v10, v5

    move-object v5, v7

    move-object/from16 v20, v11

    move-object v11, v8

    move-object/from16 v8, v20

    .end local v7    # "$result":Ljava/lang/Object;
    .end local v8    # "found":Ljava/util/List;
    .end local v9    # "$i$f$forEach":I
    .local v5, "$result":Ljava/lang/Object;
    .local v6, "$i$f$forEach":I
    .local v10, "missing":Ljava/util/List;
    .local v11, "found":Ljava/util/List;
    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    check-cast v7, Ljava/util/List;

    .local v7, "it":Ljava/util/List;
    const/4 v12, 0x0

    .line 49
    .local v12, "$i$a$-forEach-MediaScanner$scan$3$1":I
    invoke-static {v9}, Lcom/multitrack/app/player/data/MediaScanner;->access$getSongDao$p(Lcom/multitrack/app/player/data/MediaScanner;)Lcom/multitrack/app/player/data/SongDao;

    move-result-object v13

    iput-object v11, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    iput-object v10, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$1:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$2:Ljava/lang/Object;

    iput-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$3:Ljava/lang/Object;

    iput v4, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->label:I

    invoke-interface {v13, v7, v2}, Lcom/multitrack/app/player/data/SongDao;->upsert(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    .end local v7    # "it":Ljava/util/List;
    if-ne v7, v0, :cond_a

    .line 26
    return-object v0

    .line 49
    :cond_a
    move v7, v12

    .end local v12    # "$i$a$-forEach-MediaScanner$scan$3$1":I
    .local v7, "$i$a$-forEach-MediaScanner$scan$3$1":I
    :goto_7
    nop

    .line 261
    .end local v7    # "$i$a$-forEach-MediaScanner$scan$3$1":I
    goto :goto_6

    .line 262
    :cond_b
    nop

    .line 50
    .end local v6    # "$i$f$forEach":I
    # 4.2.4：删除前过滤——队列/快照引用的歌曲、文件仍在磁盘的歌曲不删，整库缺失时整批放弃
    invoke-static {v10}, Lcom/cyril/app/CyrPlaybackGuard;->filterDeletable(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4, v3}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v4, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    .end local v10    # "missing":Ljava/util/List;
    const/4 v6, 0x0

    .line 263
    .restart local v6    # "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v3, v5

    move-object v8, v11

    move-object/from16 v20, v7

    move-object v7, v4

    move v4, v6

    move-object/from16 v6, v20

    .end local v5    # "$result":Ljava/lang/Object;
    .end local v6    # "$i$f$forEach":I
    .end local v11    # "found":Ljava/util/List;
    .local v3, "$result":Ljava/lang/Object;
    .restart local v4    # "$i$f$forEach":I
    .restart local v8    # "found":Ljava/util/List;
    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v9, 0x0

    if-eqz v5, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    check-cast v5, Ljava/util/List;

    .local v5, "it":Ljava/util/List;
    const/4 v10, 0x0

    .line 50
    .local v10, "$i$a$-forEach-MediaScanner$scan$3$2":I
    invoke-static {v7}, Lcom/multitrack/app/player/data/MediaScanner;->access$getSongDao$p(Lcom/multitrack/app/player/data/MediaScanner;)Lcom/multitrack/app/player/data/SongDao;

    move-result-object v11

    iput-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$1:Ljava/lang/Object;

    iput-object v6, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$2:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$3:Ljava/lang/Object;

    const/4 v9, 0x3

    iput v9, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->label:I

    invoke-interface {v11, v5, v2}, Lcom/multitrack/app/player/data/SongDao;->deleteByIds(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    .end local v5    # "it":Ljava/util/List;
    if-ne v5, v0, :cond_c

    .line 26
    return-object v0

    .line 50
    :cond_c
    move v5, v10

    .end local v10    # "$i$a$-forEach-MediaScanner$scan$3$2":I
    .local v5, "$i$a$-forEach-MediaScanner$scan$3$2":I
    :goto_9
    nop

    .line 263
    .end local v5    # "$i$a$-forEach-MediaScanner$scan$3$2":I
    goto :goto_8

    .line 264
    :cond_d
    nop

    .line 52
    .end local v4    # "$i$f$forEach":I
    iget-object v4, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->$onStep:Lkotlin/jvm/functions/Function1;

    const-string v5, "\u6574\u7406\u6587\u4ef6\u5939\u2026"

    invoke-interface {v4, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    iget-object v4, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v4}, Lcom/multitrack/app/player/data/MediaScanner;->access$getFolderDao$p(Lcom/multitrack/app/player/data/MediaScanner;)Lcom/multitrack/app/player/data/FolderDao;

    move-result-object v4

    move-object v5, v2

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v8, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$1:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$2:Ljava/lang/Object;

    iput-object v9, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$3:Ljava/lang/Object;

    const/4 v6, 0x4

    iput v6, v2, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->label:I

    invoke-interface {v4, v5}, Lcom/multitrack/app/player/data/FolderDao;->clear(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_e

    .line 26
    return-object v0

    .line 53
    :cond_e
    move-object v4, v8

    move-object/from16 v20, v2

    move-object v2, v0

    move-object/from16 v0, v20

    .line 54
    .end local v2    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    .end local v8    # "found":Ljava/util/List;
    .restart local v0    # "this":Lcom/multitrack/app/player/data/MediaScanner$scan$3;
    .local v4, "found":Ljava/util/List;
    :goto_a
    iget-object v5, v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v5}, Lcom/multitrack/app/player/data/MediaScanner;->access$getFolderDao$p(Lcom/multitrack/app/player/data/MediaScanner;)Lcom/multitrack/app/player/data/FolderDao;

    move-result-object v5

    iget-object v6, v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->this$0:Lcom/multitrack/app/player/data/MediaScanner;

    invoke-static {v6, v4}, Lcom/multitrack/app/player/data/MediaScanner;->access$buildFolders(Lcom/multitrack/app/player/data/MediaScanner;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v4, v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->L$0:Ljava/lang/Object;

    const/4 v8, 0x5

    iput v8, v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->label:I

    invoke-interface {v5, v6, v7}, Lcom/multitrack/app/player/data/FolderDao;->upsert(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v2, :cond_f

    .line 26
    return-object v2

    .line 54
    :cond_f
    move-object v2, v3

    move-object v3, v4

    .line 56
    .end local v4    # "found":Ljava/util/List;
    .local v2, "$result":Ljava/lang/Object;
    .local v3, "found":Ljava/util/List;
    :goto_b
    iget-object v4, v0, Lcom/multitrack/app/player/data/MediaScanner$scan$3;->$onStep:Lkotlin/jvm/functions/Function1;

    const-string v5, "\u5b8c\u6210"

    invoke-interface {v4, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    return-object v4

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
