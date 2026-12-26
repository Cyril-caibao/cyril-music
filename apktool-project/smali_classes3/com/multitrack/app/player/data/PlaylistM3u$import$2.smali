.class final Lcom/multitrack/app/player/data/PlaylistM3u$import$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlaylistM3u.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/PlaylistM3u;->import(Landroid/content/Context;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/multitrack/app/player/data/SongEntity;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlaylistM3u.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaylistM3u.kt\ncom/multitrack/app/player/data/PlaylistM3u$import$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,53:1\n1#2:54\n1194#3,2:55\n1222#3,4:57\n1477#3:61\n1502#3,3:62\n1505#3,3:72\n372#4,7:65\n*S KotlinDebug\n*F\n+ 1 PlaylistM3u.kt\ncom/multitrack/app/player/data/PlaylistM3u$import$2\n*L\n37#1:55,2\n37#1:57,4\n38#1:61\n38#1:62,3\n38#1:72,3\n38#1:65,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/multitrack/app/player/data/SongEntity;",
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
    c = "com.multitrack.app.player.data.PlaylistM3u$import$2"
    f = "PlaylistM3u.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $uri:Landroid/net/Uri;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/PlaylistM3u$import$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$all:Ljava/util/List;

    iput-object p2, p0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$uri:Landroid/net/Uri;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$all:Ljava/util/List;

    iget-object v2, p0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$uri:Landroid/net/Uri;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;-><init>(Ljava/util/List;Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 32
    move-object/from16 v1, p0

    iget v0, v1, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/PlaylistM3u$import$2;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    iget-object v0, v2, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->L$0:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    .line 33
    .local v4, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v0, v2, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$context:Landroid/content/Context;

    iget-object v5, v2, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$uri:Landroid/net/Uri;

    const/4 v6, 0x0

    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v7, 0x0

    .line 34
    .local v7, "$i$a$-runCatching-PlaylistM3u$import$2$text$1":I
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-direct {v8, v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v8, Ljava/io/Reader;

    instance-of v0, v8, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v8, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v5, 0x2000

    invoke-direct {v0, v8, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v8, v0

    :goto_0
    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v8

    check-cast v0, Ljava/io/BufferedReader;

    .line 54
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 34
    .local v5, "$i$a$-use-PlaylistM3u$import$2$text$1$1":I
    move-object v9, v0

    check-cast v9, Ljava/io/Reader;

    invoke-static {v9}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-PlaylistM3u$import$2$text$1$1":I
    :try_start_2
    invoke-static {v8, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v2    # "this":Lcom/multitrack/app/player/data/PlaylistM3u$import$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    .end local v7    # "$i$a$-runCatching-PlaylistM3u$import$2$text$1":I
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v2    # "this":Lcom/multitrack/app/player/data/PlaylistM3u$import$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v4    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    .restart local v7    # "$i$a$-runCatching-PlaylistM3u$import$2$text$1":I
    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_4
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "this":Lcom/multitrack/app/player/data/PlaylistM3u$import$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    throw v9

    .restart local v2    # "this":Lcom/multitrack/app/player/data/PlaylistM3u$import$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v4    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_1
    move-object v9, v6

    .line 33
    .end local v7    # "$i$a$-runCatching-PlaylistM3u$import$2$text$1":I
    :goto_1
    invoke-static {v9}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 35
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v0, v6

    :cond_2
    check-cast v0, Ljava/lang/String;

    .line 33
    if-nez v0, :cond_3

    .line 35
    .end local v4    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 37
    .local v0, "text":Ljava/lang/String;
    .restart local v4    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_3
    iget-object v5, v2, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$all:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 55
    .local v7, "$i$f$associateBy":I
    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v8

    const/16 v9, 0x10

    invoke-static {v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    .line 56
    .local v8, "capacity$iv":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9, v8}, Ljava/util/LinkedHashMap;-><init>(I)V

    move-object v8, v9

    check-cast v8, Ljava/util/Map;

    .local v5, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .local v8, "destination$iv$iv":Ljava/util/Map;
    const/4 v9, 0x0

    .line 57
    .local v9, "$i$f$associateByTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .end local v5    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 58
    .local v5, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v5

    check-cast v11, Lcom/multitrack/app/player/data/SongEntity;

    .local v11, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v12, 0x0

    .line 37
    .local v12, "$i$a$-associateBy-PlaylistM3u$import$2$byPath$1":I
    invoke-virtual {v11}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v11

    .line 58
    .end local v11    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v12    # "$i$a$-associateBy-PlaylistM3u$import$2$byPath$1":I
    invoke-interface {v8, v11, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 60
    .end local v5    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .line 56
    .end local v8    # "destination$iv$iv":Ljava/util/Map;
    .end local v9    # "$i$f$associateByTo":I
    nop

    .line 37
    .end local v7    # "$i$f$associateBy":I
    move-object v5, v8

    .line 38
    .local v5, "byPath":Ljava/util/Map;
    iget-object v7, v2, Lcom/multitrack/app/player/data/PlaylistM3u$import$2;->$all:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$groupBy$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 61
    .local v8, "$i$f$groupBy":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v9, Ljava/util/Map;

    .local v7, "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    .local v9, "destination$iv$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 62
    .local v10, "$i$f$groupByTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .end local v7    # "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/16 v12, 0x2f

    const/4 v13, 0x2

    if-eqz v7, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 63
    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v7

    check-cast v14, Lcom/multitrack/app/player/data/SongEntity;

    .local v14, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v15, 0x0

    .line 38
    .local v15, "$i$a$-groupBy-PlaylistM3u$import$2$byName$1":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v12, v6, v13, v6}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 63
    .end local v14    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v15    # "$i$a$-groupBy-PlaylistM3u$import$2$byName$1":I
    nop

    .line 64
    .local v1, "key$iv$iv":Ljava/lang/Object;
    move-object v12, v9

    .local v12, "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    const/4 v13, 0x0

    .line 65
    .local v13, "$i$f$getOrPut":I
    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 66
    .local v14, "value$iv$iv$iv":Ljava/lang/Object;
    if-nez v14, :cond_5

    .line 67
    .end local v14    # "value$iv$iv$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 64
    .local v14, "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/List;

    .line 67
    .end local v14    # "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    move-object v14, v15

    .line 68
    .local v14, "answer$iv$iv$iv":Ljava/lang/Object;
    invoke-interface {v12, v1, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .end local v1    # "key$iv$iv":Ljava/lang/Object;
    .end local v12    # "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    nop

    .end local v14    # "answer$iv$iv$iv":Ljava/lang/Object;
    goto :goto_5

    .line 71
    .local v14, "value$iv$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .line 66
    .end local v14    # "value$iv$iv$iv":Ljava/lang/Object;
    :goto_5
    nop

    .line 64
    .end local v13    # "$i$f$getOrPut":I
    move-object v1, v14

    check-cast v1, Ljava/util/List;

    .line 72
    .local v1, "list$iv$iv":Ljava/util/List;
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p0

    goto :goto_4

    .line 74
    .end local v1    # "list$iv$iv":Ljava/util/List;
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .line 61
    .end local v9    # "destination$iv$iv":Ljava/util/Map;
    .end local v10    # "$i$f$groupByTo":I
    nop

    .line 38
    .end local v8    # "$i$f$groupBy":I
    move-object v1, v9

    .line 40
    .local v1, "byName":Ljava/util/Map;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 41
    .local v7, "out":Ljava/util/ArrayList;
    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v8

    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .end local v0    # "text":Ljava/lang/String;
    :cond_7
    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 42
    .local v0, "raw":Ljava/lang/String;
    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 43
    .end local v0    # "raw":Ljava/lang/String;
    .local v9, "line":Ljava/lang/String;
    move-object v0, v9

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v10, 0x0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_7

    :cond_8
    move v0, v10

    :goto_7
    if-nez v0, :cond_7

    const-string v0, "#"

    invoke-static {v9, v0, v10, v13, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .end local v9    # "line":Ljava/lang/String;
    goto :goto_6

    .line 44
    .restart local v9    # "line":Ljava/lang/String;
    :cond_9
    :try_start_5
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 54
    const/4 v0, 0x0

    .line 44
    .local v0, "$i$a$-runCatching-PlaylistM3u$import$2$decoded$1":I
    invoke-static {v9}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .end local v0    # "$i$a$-runCatching-PlaylistM3u$import$2$decoded$1":I
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_8

    :catchall_3
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_8
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    goto :goto_9

    :cond_a
    move-object v9, v0

    .end local v9    # "line":Ljava/lang/String;
    :goto_9
    move-object v0, v9

    check-cast v0, Ljava/lang/String;

    .line 45
    .local v0, "decoded":Ljava/lang/String;
    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/multitrack/app/player/data/SongEntity;

    if-nez v9, :cond_c

    .line 46
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v18, 0x4

    const/16 v19, 0x0

    const/16 v15, 0x5c

    const/16 v16, 0x2f

    const/16 v17, 0x0

    move-object v14, v0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/multitrack/app/player/data/SongEntity;

    .line 45
    if-nez v9, :cond_c

    .line 47
    invoke-static {v0, v12, v6, v13, v6}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .end local v0    # "decoded":Ljava/lang/String;
    if-eqz v9, :cond_b

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/multitrack/app/player/data/SongEntity;

    goto :goto_a

    :cond_b
    move-object v9, v6

    .line 45
    :cond_c
    :goto_a
    move-object v0, v9

    .line 48
    .local v0, "hit":Lcom/multitrack/app/player/data/SongEntity;
    if-eqz v0, :cond_7

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 50
    .end local v0    # "hit":Lcom/multitrack/app/player/data/SongEntity;
    :cond_d
    return-object v7

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
