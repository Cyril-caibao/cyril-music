.class final Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ArtRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/ArtRepository;->setCustomCover(JLandroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nArtRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository$setCustomCover$2\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,198:1\n116#2,7:199\n124#2,2:207\n1#3:206\n*S KotlinDebug\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository$setCustomCover$2\n*L\n105#1:199,7\n105#1:207,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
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
    c = "com.multitrack.app.player.data.ArtRepository$setCustomCover$2"
    f = "ArtRepository.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xcb
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext",
        "$this$withLock_u24default$iv"
    }
    s = {
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field final synthetic $songId:J

.field final synthetic $uri:Landroid/net/Uri;

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/ArtRepository;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ArtRepository;Landroid/net/Uri;JLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ArtRepository;",
            "Landroid/net/Uri;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iput-object p2, p0, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->$uri:Landroid/net/Uri;

    iput-wide p3, p0, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->$songId:J

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v6, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v2, p0, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->$uri:Landroid/net/Uri;

    iget-wide v3, p0, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->$songId:J

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;Landroid/net/Uri;JLkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    const-string v0, ".jpg"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 104
    move-object/from16 v2, p0

    iget v3, v2, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->label:I

    const/4 v4, 0x1

    packed-switch v3, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v1, p0

    .local v1, "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    const/4 v5, 0x0

    .local v5, "$i$f$withLock":I
    iget-wide v6, v1, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->J$0:J

    iget-object v8, v1, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$3:Ljava/lang/Object;

    check-cast v8, Landroid/net/Uri;

    iget-object v9, v1, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/multitrack/app/player/data/ArtRepository;

    const/4 v10, 0x0

    .local v10, "owner$iv":Ljava/lang/Object;
    iget-object v11, v1, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$1:Ljava/lang/Object;

    check-cast v11, Lkotlinx/coroutines/sync/Mutex;

    .local v11, "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    iget-object v12, v1, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$0:Ljava/lang/Object;

    check-cast v12, Lkotlinx/coroutines/CoroutineScope;

    .local v12, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v5    # "$i$f$withLock":I
    .end local v10    # "owner$iv":Ljava/lang/Object;
    .end local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v12    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p0

    .local v3, "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    move-object/from16 v5, p1

    .local v5, "$result":Ljava/lang/Object;
    iget-object v6, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$0:Ljava/lang/Object;

    move-object v12, v6

    check-cast v12, Lkotlinx/coroutines/CoroutineScope;

    .line 105
    .restart local v12    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v6, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    invoke-static {v6}, Lcom/multitrack/app/player/data/ArtRepository;->access$getLock$p(Lcom/multitrack/app/player/data/ArtRepository;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v11

    .restart local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    iget-object v9, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->this$0:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v8, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->$uri:Landroid/net/Uri;

    iget-wide v6, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->$songId:J

    .line 199
    const/4 v10, 0x0

    .restart local v10    # "owner$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 200
    .local v13, "$i$f$withLock":I
    nop

    .line 203
    move-object v14, v3

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v12, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$0:Ljava/lang/Object;

    iput-object v11, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$1:Ljava/lang/Object;

    iput-object v9, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$2:Ljava/lang/Object;

    iput-object v8, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->L$3:Ljava/lang/Object;

    iput-wide v6, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->J$0:J

    iput v4, v3, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;->label:I

    invoke-interface {v11, v10, v14}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v1, :cond_0

    .line 104
    return-object v1

    .line 203
    :cond_0
    move-object v1, v3

    move-object v3, v5

    move v5, v13

    .line 204
    .end local v13    # "$i$f$withLock":I
    .restart local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .local v3, "$result":Ljava/lang/Object;
    .local v5, "$i$f$withLock":I
    :goto_0
    nop

    .line 205
    const/4 v13, 0x0

    .line 106
    .local v13, "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    nop

    .end local v12    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_0
    sget-object v14, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v14, 0x0

    .line 107
    .local v14, "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    invoke-static {v9}, Lcom/multitrack/app/player/data/ArtRepository;->access$getContext$p(Lcom/multitrack/app/player/data/ArtRepository;)Landroid/content/Context;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    invoke-virtual {v15, v8}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v8

    if-eqz v8, :cond_4

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    :try_start_1
    move-object v15, v8

    check-cast v15, Ljava/io/InputStream;

    .line 206
    .local v15, "it":Ljava/io/InputStream;
    const/16 v16, 0x0

    .line 107
    .local v16, "$i$a$-use-ArtRepository$setCustomCover$2$1$1$bytes$1":I
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v15}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v17
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .end local v15    # "it":Ljava/io/InputStream;
    .end local v16    # "$i$a$-use-ArtRepository$setCustomCover$2$1$1$bytes$1":I
    const/4 v15, 0x0

    :try_start_2
    invoke-static {v8, v15}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v17, :cond_1

    move-object/from16 v18, v1

    move-object/from16 v19, v3

    goto/16 :goto_3

    :cond_1
    move-object/from16 v8, v17

    .line 109
    .local v8, "bytes":[B
    invoke-static {v9, v8}, Lcom/multitrack/app/player/data/ArtRepository;->access$decode(Lcom/multitrack/app/player/data/ArtRepository;[B)Landroid/graphics/Bitmap;

    move-result-object v16

    if-nez v16, :cond_2

    move-object/from16 v18, v1

    move-object/from16 v19, v3

    const/4 v12, 0x0

    .end local v8    # "bytes":[B
    goto/16 :goto_6

    :cond_2
    move-object/from16 v8, v16

    .line 110
    .local v8, "bmp":Landroid/graphics/Bitmap;
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v15

    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    int-to-float v12, v12

    const/high16 v15, 0x44000000    # 512.0f

    div-float/2addr v15, v12

    .line 111
    .local v15, "scale":F
    const/high16 v12, 0x3f800000    # 1.0f

    cmpg-float v12, v15, v12

    if-gez v12, :cond_3

    .line 112
    nop

    .line 113
    :try_start_3
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v15

    float-to-int v12, v12

    invoke-static {v12, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v12

    .line 114
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    int-to-float v4, v4

    mul-float/2addr v4, v15

    float-to-int v4, v4

    move-object/from16 v18, v1

    const/4 v1, 0x1

    .end local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .local v18, "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    :try_start_4
    invoke-static {v4, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 115
    .end local v8    # "bmp":Landroid/graphics/Bitmap;
    .end local v15    # "scale":F
    nop

    .line 111
    invoke-static {v8, v12, v4, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 106
    .end local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v19, v3

    goto/16 :goto_4

    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    :catchall_1
    move-exception v0

    move-object/from16 v18, v1

    move-object/from16 v19, v3

    .end local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    goto/16 :goto_4

    .line 111
    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v8    # "bmp":Landroid/graphics/Bitmap;
    .restart local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    .restart local v15    # "scale":F
    :cond_3
    move-object/from16 v18, v1

    .line 116
    .end local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v15    # "scale":F
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    nop

    .line 111
    .end local v8    # "bmp":Landroid/graphics/Bitmap;
    :goto_1
    :try_start_5
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v8

    .line 117
    .local v1, "out":Landroid/graphics/Bitmap;
    invoke-static {v9}, Lcom/multitrack/app/player/data/ArtRepository;->access$getCustomDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    new-instance v4, Ljava/io/FileOutputStream;

    .line 118
    new-instance v8, Ljava/io/File;

    invoke-static {v9}, Lcom/multitrack/app/player/data/ArtRepository;->access$getCustomDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v8, v12, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v4, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/Closeable;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :try_start_6
    move-object v8, v4

    check-cast v8, Ljava/io/FileOutputStream;

    .local v8, "it":Ljava/io/FileOutputStream;
    const/4 v12, 0x0

    .line 119
    .local v12, "$i$a$-use-ArtRepository$setCustomCover$2$1$1$1":I
    sget-object v15, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v2, v8

    check-cast v2, Ljava/io/OutputStream;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    move-object/from16 v19, v3

    .end local v3    # "$result":Ljava/lang/Object;
    .local v19, "$result":Ljava/lang/Object;
    const/16 v3, 0x5a

    :try_start_7
    invoke-virtual {v1, v15, v3, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 118
    .end local v1    # "out":Landroid/graphics/Bitmap;
    .end local v8    # "it":Ljava/io/FileOutputStream;
    .end local v12    # "$i$a$-use-ArtRepository$setCustomCover$2$1$1$1":I
    const/4 v1, 0x0

    :try_start_8
    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 121
    new-instance v1, Ljava/io/File;

    invoke-static {v9}, Lcom/multitrack/app/player/data/ArtRepository;->access$getDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 122
    invoke-static {v9}, Lcom/multitrack/app/player/data/ArtRepository;->access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-static {v6, v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    invoke-virtual {v9}, Lcom/multitrack/app/player/data/ArtRepository;->getRevision()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-static {v9, v0}, Lcom/multitrack/app/player/data/ArtRepository;->access$setRevision(Lcom/multitrack/app/player/data/ArtRepository;I)V

    .line 124
    nop

    .end local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 106
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_5

    .line 118
    .restart local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    :catchall_2
    move-exception v0

    move-object v1, v0

    goto :goto_2

    .end local v19    # "$result":Ljava/lang/Object;
    .restart local v3    # "$result":Ljava/lang/Object;
    :catchall_3
    move-exception v0

    move-object/from16 v19, v3

    move-object v1, v0

    .end local v3    # "$result":Ljava/lang/Object;
    .end local v5    # "$i$f$withLock":I
    .end local v10    # "owner$iv":Ljava/lang/Object;
    .end local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .end local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    :goto_2
    :try_start_9
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .restart local v5    # "$i$f$withLock":I
    .restart local v10    # "owner$iv":Ljava/lang/Object;
    .restart local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .restart local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .restart local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v19    # "$result":Ljava/lang/Object;
    :catchall_4
    move-exception v0

    move-object v2, v0

    :try_start_a
    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "$i$f$withLock":I
    .end local v10    # "owner$iv":Ljava/lang/Object;
    .end local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v19    # "$result":Ljava/lang/Object;
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .line 106
    .end local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v5    # "$i$f$withLock":I
    .restart local v10    # "owner$iv":Ljava/lang/Object;
    .restart local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .restart local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    :catchall_5
    move-exception v0

    move-object/from16 v19, v3

    .end local v3    # "$result":Ljava/lang/Object;
    .restart local v19    # "$result":Ljava/lang/Object;
    goto :goto_4

    .line 107
    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v19    # "$result":Ljava/lang/Object;
    .local v1, "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    :catchall_6
    move-exception v0

    move-object/from16 v18, v1

    move-object/from16 v19, v3

    move-object v1, v0

    .end local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v5    # "$i$f$withLock":I
    .end local v10    # "owner$iv":Ljava/lang/Object;
    .end local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .end local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    :try_start_b
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .restart local v5    # "$i$f$withLock":I
    .restart local v10    # "owner$iv":Ljava/lang/Object;
    .restart local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .restart local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .restart local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v19    # "$result":Ljava/lang/Object;
    :catchall_7
    move-exception v0

    move-object v2, v0

    :try_start_c
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "$i$f$withLock":I
    .end local v10    # "owner$iv":Ljava/lang/Object;
    .end local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v19    # "$result":Ljava/lang/Object;
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 106
    .end local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    .restart local v5    # "$i$f$withLock":I
    .restart local v10    # "owner$iv":Ljava/lang/Object;
    .restart local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .restart local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v19    # "$result":Ljava/lang/Object;
    :catchall_8
    move-exception v0

    goto :goto_4

    .line 107
    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v19    # "$result":Ljava/lang/Object;
    .restart local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    :cond_4
    move-object/from16 v18, v1

    move-object/from16 v19, v3

    .line 108
    .end local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v19    # "$result":Ljava/lang/Object;
    :goto_3
    const/4 v12, 0x0

    goto :goto_6

    .line 106
    .end local v14    # "$i$a$-runCatching-ArtRepository$setCustomCover$2$1$1":I
    .end local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v19    # "$result":Ljava/lang/Object;
    .restart local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    :catchall_9
    move-exception v0

    move-object/from16 v18, v1

    move-object/from16 v19, v3

    .end local v1    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .restart local v18    # "this":Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;
    .restart local v19    # "$result":Ljava/lang/Object;
    :goto_4
    :try_start_d
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 125
    :goto_5
    const/4 v1, 0x0

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object v0, v1

    :cond_5
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .end local v13    # "$i$a$-withLock$default-ArtRepository$setCustomCover$2$1":I
    :goto_6
    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    .line 205
    nop

    .line 207
    invoke-interface {v11, v10}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 208
    .end local v10    # "owner$iv":Ljava/lang/Object;
    .end local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    move-object v1, v10

    .local v1, "owner$iv":Ljava/lang/Object;
    move-object v2, v11

    .line 204
    .local v2, "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    nop

    .line 105
    .end local v1    # "owner$iv":Ljava/lang/Object;
    .end local v2    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    .end local v5    # "$i$f$withLock":I
    return-object v0

    .line 207
    .restart local v5    # "$i$f$withLock":I
    .restart local v10    # "owner$iv":Ljava/lang/Object;
    .restart local v11    # "$this$withLock_u24default$iv":Lkotlinx/coroutines/sync/Mutex;
    :catchall_a
    move-exception v0

    invoke-interface {v11, v10}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
