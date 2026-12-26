.class final Lcom/multitrack/app/player/data/TagWriter$write$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TagWriter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/TagWriter;->write-0E7RQCE(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/TagWriter$Edits;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/Result<",
        "+",
        "Ljava/lang/String;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTagWriter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TagWriter.kt\ncom/multitrack/app/player/data/TagWriter$write$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,205:1\n1#2:206\n1064#3,2:207\n*S KotlinDebug\n*F\n+ 1 TagWriter.kt\ncom/multitrack/app/player/data/TagWriter$write$2\n*L\n51#1:207,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Result;",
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
    c = "com.multitrack.app.player.data.TagWriter$write$2"
    f = "TagWriter.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $edits:Lcom/multitrack/app/player/data/TagWriter$Edits;

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/data/TagWriter;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/TagWriter;Lcom/multitrack/app/player/data/TagWriter$Edits;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lcom/multitrack/app/player/data/TagWriter;",
            "Lcom/multitrack/app/player/data/TagWriter$Edits;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/TagWriter$write$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/data/TagWriter$write$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iput-object p2, p0, Lcom/multitrack/app/player/data/TagWriter$write$2;->this$0:Lcom/multitrack/app/player/data/TagWriter;

    iput-object p3, p0, Lcom/multitrack/app/player/data/TagWriter$write$2;->$edits:Lcom/multitrack/app/player/data/TagWriter$Edits;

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

    new-instance v0, Lcom/multitrack/app/player/data/TagWriter$write$2;

    iget-object v1, p0, Lcom/multitrack/app/player/data/TagWriter$write$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-object v2, p0, Lcom/multitrack/app/player/data/TagWriter$write$2;->this$0:Lcom/multitrack/app/player/data/TagWriter;

    iget-object v3, p0, Lcom/multitrack/app/player/data/TagWriter$write$2;->$edits:Lcom/multitrack/app/player/data/TagWriter$Edits;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/player/data/TagWriter$write$2;-><init>(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/TagWriter;Lcom/multitrack/app/player/data/TagWriter$Edits;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/data/TagWriter$write$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/TagWriter$write$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/TagWriter$write$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/TagWriter$write$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/TagWriter$write$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    const-string v0, "mp3"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 45
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/data/TagWriter$write$2;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    iget-object v4, v2, Lcom/multitrack/app/player/data/TagWriter$write$2;->L$0:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    .line 46
    .local v4, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v5, v2, Lcom/multitrack/app/player/data/TagWriter$write$2;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-object v6, v2, Lcom/multitrack/app/player/data/TagWriter$write$2;->this$0:Lcom/multitrack/app/player/data/TagWriter;

    iget-object v7, v2, Lcom/multitrack/app/player/data/TagWriter$write$2;->$edits:Lcom/multitrack/app/player/data/TagWriter$Edits;

    .end local v4    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_0
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .local v4, "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    const/4 v8, 0x0

    .line 47
    .local v8, "$i$a$-runCatching-TagWriter$write$2$1":I
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getUri()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    .line 50
    .local v9, "uri":Landroid/net/Uri;
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v10

    const-string v11, ""

    const/16 v12, 0x2e

    invoke-static {v10, v12, v11}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 51
    move-object v11, v10

    .line 206
    .local v11, "it":Ljava/lang/String;
    const/4 v13, 0x0

    .line 51
    .local v13, "$i$a$-takeIf-TagWriter$write$2$1$ext$1":I
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1c

    const/4 v15, 0x2

    if-gt v15, v14, :cond_0

    const/4 v12, 0x6

    if-ge v14, v12, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_0
    if-eqz v12, :cond_3

    :try_start_1
    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    move-object v11, v12

    .local v11, "$this$all$iv":Ljava/lang/CharSequence;
    const/4 v12, 0x0

    .line 207
    .local v12, "$i$f$all":I
    const/4 v14, 0x0

    :goto_1
    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v15

    if-ge v14, v15, :cond_2

    invoke-interface {v11, v14}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .local v15, "element$iv":C
    int-to-char v1, v15

    .local v1, "ch":C
    const/16 v19, 0x0

    .line 51
    .local v19, "$i$a$-all-TagWriter$write$2$1$ext$1$1":I
    move-object/from16 v20, v2

    .end local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .local v20, "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    int-to-char v2, v1

    :try_start_2
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    .line 207
    .end local v1    # "ch":C
    .end local v19    # "$i$a$-all-TagWriter$write$2$1$ext$1$1":I
    if-nez v2, :cond_1

    const/4 v1, 0x0

    goto :goto_2

    .end local v15    # "element$iv":C
    :cond_1
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, v20

    const/4 v15, 0x2

    goto :goto_1

    .line 208
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    :cond_2
    move-object/from16 v20, v2

    .end local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    const/4 v1, 0x1

    .end local v11    # "$this$all$iv":Ljava/lang/CharSequence;
    .end local v12    # "$i$f$all":I
    :goto_2
    if-eqz v1, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    .line 46
    .end local v4    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v13    # "$i$a$-takeIf-TagWriter$write$2$1$ext$1":I
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    :catchall_0
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    .end local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    goto/16 :goto_20

    .line 51
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v4    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v9    # "uri":Landroid/net/Uri;
    .local v11, "it":Ljava/lang/String;
    .restart local v13    # "$i$a$-takeIf-TagWriter$write$2$1$ext$1":I
    :cond_3
    move-object/from16 v20, v2

    .line 208
    .end local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v11    # "it":Ljava/lang/String;
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    :cond_4
    const/4 v1, 0x0

    .line 51
    :goto_3
    nop

    .end local v13    # "$i$a$-takeIf-TagWriter$write$2$1$ext$1":I
    const/4 v2, 0x0

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move-object v10, v2

    .line 50
    :goto_4
    const/4 v1, 0x5

    if-nez v10, :cond_7

    .line 52
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getUri()Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x2e

    invoke-static {v10, v11, v0}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 206
    const/4 v10, 0x0

    .line 52
    .local v10, "$i$a$-ifBlank-TagWriter$write$2$1$ext$2":I
    nop

    .end local v10    # "$i$a$-ifBlank-TagWriter$write$2$1$ext$2":I
    goto :goto_5

    :cond_6
    move-object v0, v10

    :goto_5
    move-object v10, v0

    check-cast v10, Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    .line 46
    .end local v4    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v9    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v0

    move-object/from16 v21, v3

    goto/16 :goto_20

    .line 50
    .restart local v4    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v9    # "uri":Landroid/net/Uri;
    :cond_7
    :goto_6
    nop

    .line 53
    .local v10, "ext":Ljava/lang/String;
    :try_start_3
    new-instance v0, Ljava/io/File;

    invoke-static {v6}, Lcom/multitrack/app/player/data/TagWriter;->access$getContext$p(Lcom/multitrack/app/player/data/TagWriter;)Landroid/content/Context;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "tag_"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v11, v0

    .line 54
    .local v11, "tmp":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1b

    if-eqz v0, :cond_8

    :try_start_4
    invoke-virtual {v11}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 56
    :cond_8
    :try_start_5
    invoke-static {v6}, Lcom/multitrack/app/player/data/TagWriter;->access$getContext$p(Lcom/multitrack/app/player/data/TagWriter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_39

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1b

    :try_start_6
    move-object v0, v12

    check-cast v0, Ljava/io/InputStream;

    .local v0, "input":Ljava/io/InputStream;
    const/4 v13, 0x0

    .local v13, "$i$a$-use-TagWriter$write$2$1$1":I
    new-instance v14, Ljava/io/FileOutputStream;

    .line 57
    invoke-direct {v14, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v14, Ljava/io/Closeable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_18

    :try_start_7
    move-object v15, v14

    check-cast v15, Ljava/io/FileOutputStream;

    .line 206
    .local v15, "it":Ljava/io/FileOutputStream;
    const/16 v19, 0x0

    .line 57
    .local v19, "$i$a$-use-TagWriter$write$2$1$1$1":I
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v15

    check-cast v1, Ljava/io/OutputStream;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_15

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    const/4 v3, 0x2

    const/4 v4, 0x0

    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .local v21, "$result":Ljava/lang/Object;
    .local v22, "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    :try_start_8
    invoke-static {v0, v1, v4, v3, v2}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_14

    .end local v0    # "input":Ljava/io/InputStream;
    .end local v15    # "it":Ljava/io/FileOutputStream;
    .end local v19    # "$i$a$-use-TagWriter$write$2$1$1$1":I
    :try_start_9
    invoke-static {v14, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_13

    .line 56
    .end local v13    # "$i$a$-use-TagWriter$write$2$1$1":I
    :try_start_a
    invoke-static {v12, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 60
    invoke-static {v11}, Lorg/jaudiotagger/audio/AudioFileIO;->read(Ljava/io/File;)Lorg/jaudiotagger/audio/AudioFile;

    move-result-object v0

    move-object v1, v0

    .line 61
    .local v1, "audio":Lorg/jaudiotagger/audio/AudioFile;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/AudioFile;->getTag()Lorg/jaudiotagger/tag/Tag;

    move-result-object v0

    if-nez v0, :cond_9

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/AudioFile;->createDefaultTag()Lorg/jaudiotagger/tag/Tag;

    move-result-object v0

    move-object v3, v0

    .line 206
    .local v3, "it":Lorg/jaudiotagger/tag/Tag;
    const/4 v4, 0x0

    .line 61
    .local v4, "$i$a$-also-TagWriter$write$2$1$tag$1":I
    invoke-virtual {v1, v3}, Lorg/jaudiotagger/audio/AudioFile;->setTag(Lorg/jaudiotagger/tag/Tag;)V

    .end local v3    # "it":Lorg/jaudiotagger/tag/Tag;
    .end local v4    # "$i$a$-also-TagWriter$write$2$1$tag$1":I
    :cond_9
    move-object v3, v0

    .line 63
    .local v3, "tag":Lorg/jaudiotagger/tag/Tag;
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 206
    .local v0, "it":Ljava/lang/String;
    const/4 v4, 0x0

    .line 63
    .local v4, "$i$a$-let-TagWriter$write$2$1$2":I
    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->TITLE:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v0, v14, v13

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":Ljava/lang/String;
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 64
    :cond_a
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getArtist()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 206
    .restart local v0    # "it":Ljava/lang/String;
    const/4 v4, 0x0

    .line 64
    .local v4, "$i$a$-let-TagWriter$write$2$1$3":I
    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->ARTIST:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v0, v14, v13

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":Ljava/lang/String;
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$3":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 65
    :cond_b
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbum()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 206
    .restart local v0    # "it":Ljava/lang/String;
    const/4 v4, 0x0

    .line 65
    .local v4, "$i$a$-let-TagWriter$write$2$1$4":I
    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->ALBUM:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v0, v14, v13

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":Ljava/lang/String;
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 66
    :cond_c
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbumArtist()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 206
    .restart local v0    # "it":Ljava/lang/String;
    const/4 v4, 0x0

    .line 66
    .local v4, "$i$a$-let-TagWriter$write$2$1$5":I
    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->ALBUM_ARTIST:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v0, v14, v13

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":Ljava/lang/String;
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$5":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 67
    :cond_d
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getGenre()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 206
    .restart local v0    # "it":Ljava/lang/String;
    const/4 v4, 0x0

    .line 67
    .local v4, "$i$a$-let-TagWriter$write$2$1$6":I
    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->GENRE:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v0, v14, v13

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":Ljava/lang/String;
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$6":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 68
    :cond_e
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getYear()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_10

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 206
    .local v0, "it":I
    const/4 v4, 0x0

    .line 68
    .local v4, "$i$a$-let-TagWriter$write$2$1$7":I
    if-lez v0, :cond_f

    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->YEAR:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x0

    aput-object v13, v14, v15

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":I
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$7":I
    :cond_f
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 69
    :cond_10
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getTrack()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_12

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 206
    .restart local v0    # "it":I
    const/4 v4, 0x0

    .line 69
    .local v4, "$i$a$-let-TagWriter$write$2$1$8":I
    if-lez v0, :cond_11

    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x0

    aput-object v13, v14, v15

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":I
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$8":I
    :cond_11
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 70
    :cond_12
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getDisc()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_14

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 206
    .restart local v0    # "it":I
    const/4 v4, 0x0

    .line 70
    .local v4, "$i$a$-let-TagWriter$write$2$1$9":I
    if-lez v0, :cond_13

    sget-object v12, Lorg/jaudiotagger/tag/FieldKey;->DISC_NO:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x0

    aput-object v13, v14, v15

    invoke-interface {v3, v12, v14}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":I
    .end local v4    # "$i$a$-let-TagWriter$write$2$1$9":I
    :cond_13
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 71
    :cond_14
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getLyrics()Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1a

    if-eqz v0, :cond_15

    .line 206
    .local v0, "it":Ljava/lang/String;
    const/4 v4, 0x0

    .line 71
    .local v4, "$i$a$-let-TagWriter$write$2$1$10":I
    :try_start_b
    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 206
    const/4 v12, 0x0

    .line 71
    .local v12, "$i$a$-runCatching-TagWriter$write$2$1$10$1":I
    sget-object v13, Lorg/jaudiotagger/tag/FieldKey;->LYRICS:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v14, 0x1

    new-array v15, v14, [Ljava/lang/String;

    const/4 v14, 0x0

    aput-object v0, v15, v14

    invoke-interface {v3, v13, v15}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .end local v0    # "it":Ljava/lang/String;
    .end local v12    # "$i$a$-runCatching-TagWriter$write$2$1$10$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    :try_start_c
    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .end local v4    # "$i$a$-let-TagWriter$write$2$1$10":I
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 73
    :cond_15
    new-instance v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v4, v0

    .line 74
    .local v4, "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    new-instance v0, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    move-object v12, v0

    .line 75
    .local v12, "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getCover()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1c

    .local v0, "coverUri":Landroid/net/Uri;
    const/4 v14, 0x0

    .line 80
    .local v14, "$i$a$-let-TagWriter$write$2$1$11":I
    invoke-static {v6}, Lcom/multitrack/app/player/data/TagWriter;->access$getContext$p(Lcom/multitrack/app/player/data/TagWriter;)Landroid/content/Context;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    invoke-virtual {v15, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v15

    if-eqz v15, :cond_1b

    check-cast v15, Ljava/io/Closeable;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1a

    .end local v0    # "coverUri":Landroid/net/Uri;
    :try_start_d
    move-object v0, v15

    check-cast v0, Ljava/io/InputStream;

    .line 206
    .local v0, "it":Ljava/io/InputStream;
    const/16 v19, 0x0

    .line 80
    .local v19, "$i$a$-use-TagWriter$write$2$1$11$raw$1":I
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v23
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .end local v0    # "it":Ljava/io/InputStream;
    .end local v19    # "$i$a$-use-TagWriter$write$2$1$11$raw$1":I
    :try_start_e
    invoke-static {v15, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-eqz v23, :cond_1a

    move-object/from16 v0, v23

    .line 82
    .local v0, "raw":[B
    new-instance v15, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v15}, Ljava/io/ByteArrayOutputStream;-><init>()V

    check-cast v15, Ljava/io/Closeable;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1a

    :try_start_f
    move-object/from16 v19, v15

    check-cast v19, Ljava/io/ByteArrayOutputStream;

    .local v19, "bos":Ljava/io/ByteArrayOutputStream;
    const/16 v23, 0x0

    .line 83
    .local v23, "$i$a$-use-TagWriter$write$2$1$11$jpeg$1":I
    array-length v13, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v13}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v13

    if-eqz v13, :cond_19

    .end local v0    # "raw":[B
    move-object v0, v13

    .line 85
    .local v0, "src":Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 86
    .local v2, "sw":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 87
    .local v13, "sh":I
    if-le v2, v13, :cond_16

    move/from16 v24, v2

    goto :goto_8

    :cond_16
    move/from16 v24, v13

    :goto_8
    move/from16 v25, v24

    .line 88
    .local v25, "longSide":I
    move/from16 v24, v8

    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .local v24, "$i$a$-runCatching-TagWriter$write$2$1":I
    const/16 v8, 0x3e8

    .line 89
    .local v8, "maxSide":I
    move/from16 v26, v14

    move/from16 v14, v25

    .end local v25    # "longSide":I
    .local v14, "longSide":I
    .local v26, "$i$a$-let-TagWriter$write$2$1$11":I
    if-le v14, v8, :cond_18

    .line 90
    move-object/from16 v25, v5

    int-to-float v5, v8

    move/from16 v27, v8

    .end local v8    # "maxSide":I
    .local v27, "maxSide":I
    int-to-float v8, v14

    div-float/2addr v5, v8

    .line 92
    .end local v14    # "longSide":I
    .end local v27    # "maxSide":I
    .local v5, "k":F
    nop

    .line 93
    int-to-float v8, v2

    mul-float/2addr v8, v5

    float-to-int v8, v8

    const/4 v14, 0x1

    :try_start_10
    invoke-static {v8, v14}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    .line 94
    .end local v2    # "sw":I
    int-to-float v2, v13

    mul-float/2addr v2, v5

    float-to-int v2, v2

    invoke-static {v2, v14}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 95
    .end local v5    # "k":F
    .end local v13    # "sh":I
    nop

    .line 91
    invoke-static {v0, v8, v2, v14}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 96
    move-object v5, v2

    .line 206
    .local v5, "it":Landroid/graphics/Bitmap;
    const/4 v8, 0x0

    .line 96
    .local v8, "$i$a$-also-TagWriter$write$2$1$11$jpeg$1$bmp$1":I
    if-eq v5, v0, :cond_17

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .end local v0    # "src":Landroid/graphics/Bitmap;
    .end local v5    # "it":Landroid/graphics/Bitmap;
    .end local v8    # "$i$a$-also-TagWriter$write$2$1$11$jpeg$1$bmp$1":I
    :cond_17
    move-object v0, v2

    goto :goto_9

    .line 89
    .restart local v0    # "src":Landroid/graphics/Bitmap;
    .restart local v2    # "sw":I
    .local v8, "maxSide":I
    .restart local v13    # "sh":I
    .restart local v14    # "longSide":I
    :cond_18
    move-object/from16 v25, v5

    move/from16 v27, v8

    .line 97
    .end local v2    # "sw":I
    .end local v8    # "maxSide":I
    .end local v13    # "sh":I
    .end local v14    # "longSide":I
    nop

    .line 89
    .end local v0    # "src":Landroid/graphics/Bitmap;
    :goto_9
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 98
    .local v0, "bmp":Landroid/graphics/Bitmap;
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object/from16 v5, v19

    check-cast v5, Ljava/io/OutputStream;

    const/16 v8, 0x5c

    invoke-virtual {v0, v2, v8, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 99
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 100
    invoke-virtual/range {v19 .. v19}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    .line 82
    .end local v0    # "bmp":Landroid/graphics/Bitmap;
    .end local v19    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v23    # "$i$a$-use-TagWriter$write$2$1$11$jpeg$1":I
    const/4 v5, 0x0

    :try_start_11
    invoke-static {v15, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1a

    .line 102
    .local v2, "jpeg":[B
    nop

    .line 103
    :try_start_12
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 206
    const/4 v0, 0x0

    .line 103
    .local v0, "$i$a$-runCatching-TagWriter$write$2$1$11$1":I
    invoke-interface {v3}, Lorg/jaudiotagger/tag/Tag;->deleteArtworkField()V

    .end local v0    # "$i$a$-runCatching-TagWriter$write$2$1$11$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    goto :goto_a

    :catchall_3
    move-exception v0

    :try_start_13
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    :goto_a
    invoke-static {}, Lorg/jaudiotagger/tag/images/ArtworkFactory;->getNew()Lorg/jaudiotagger/tag/images/Artwork;

    move-result-object v0

    .line 105
    .local v0, "art":Lorg/jaudiotagger/tag/images/Artwork;
    invoke-interface {v0, v2}, Lorg/jaudiotagger/tag/images/Artwork;->setBinaryData([B)V

    .line 106
    .end local v2    # "jpeg":[B
    const-string v2, "image/jpeg"

    invoke-interface {v0, v2}, Lorg/jaudiotagger/tag/images/Artwork;->setMimeType(Ljava/lang/String;)V

    .line 107
    const/4 v2, 0x3

    invoke-interface {v0, v2}, Lorg/jaudiotagger/tag/images/Artwork;->setPictureType(I)V

    .line 108
    invoke-interface {v3, v0}, Lorg/jaudiotagger/tag/Tag;->setField(Lorg/jaudiotagger/tag/images/Artwork;)V

    .line 109
    const/4 v2, 0x1

    iput-boolean v2, v12, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_0
    .catchall {:try_start_13 .. :try_end_13} :catchall_1a

    .end local v0    # "art":Lorg/jaudiotagger/tag/images/Artwork;
    goto :goto_b

    .line 110
    :catch_0
    move-exception v0

    .line 113
    :try_start_14
    const-string v0, "\u5c01\u9762\u672a\u80fd\u5199\u8fdb\u6587\u4ef6\uff08\u6b64\u683c\u5f0f\u4e0d\u652f\u6301\u5185\u5d4c\u5c01\u9762\uff09\uff0c\u5df2\u4fdd\u5b58\u4e3a\u5e94\u7528\u5185\u5c01\u9762"

    iput-object v0, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 115
    :goto_b
    nop

    .line 75
    .end local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1a

    goto :goto_e

    .line 83
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .local v0, "raw":[B
    .local v8, "$i$a$-runCatching-TagWriter$write$2$1":I
    .local v14, "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v19    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v23    # "$i$a$-use-TagWriter$write$2$1$11$jpeg$1":I
    :cond_19
    move/from16 v24, v8

    move/from16 v26, v14

    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    :try_start_15
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 84
    .end local v0    # "raw":[B
    .end local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .end local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "ext":Ljava/lang/String;
    .end local v11    # "tmp":Ljava/io/File;
    .end local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v19    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    const-string v0, "\u5c01\u9762\u56fe\u7247\u65e0\u6cd5\u89e3\u7801\uff08\u683c\u5f0f\u4e0d\u652f\u6301\uff09"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    throw v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_4

    .line 82
    .end local v23    # "$i$a$-use-TagWriter$write$2$1$11$jpeg$1":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    :catchall_4
    move-exception v0

    move-object v1, v0

    goto :goto_c

    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    :catchall_5
    move-exception v0

    move/from16 v24, v8

    move/from16 v26, v14

    move-object v1, v0

    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    :goto_c
    :try_start_16
    throw v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    :catchall_6
    move-exception v0

    move-object v2, v0

    :try_start_17
    invoke-static {v15, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v2
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_1a

    .line 80
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .restart local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "ext":Ljava/lang/String;
    .restart local v11    # "tmp":Ljava/io/File;
    .restart local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    :cond_1a
    move/from16 v24, v8

    move/from16 v26, v14

    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    goto :goto_d

    .end local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .end local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "ext":Ljava/lang/String;
    .end local v11    # "tmp":Ljava/io/File;
    .end local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    :catchall_7
    move-exception v0

    move/from16 v24, v8

    move/from16 v26, v14

    move-object v1, v0

    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    :try_start_18
    throw v1
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_8

    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    :catchall_8
    move-exception v0

    move-object v2, v0

    :try_start_19
    invoke-static {v15, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v2

    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    .local v0, "coverUri":Landroid/net/Uri;
    .restart local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .restart local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "ext":Ljava/lang/String;
    .restart local v11    # "tmp":Ljava/io/File;
    .restart local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    :cond_1b
    move/from16 v24, v8

    move/from16 v26, v14

    .end local v0    # "coverUri":Landroid/net/Uri;
    .end local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .end local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "ext":Ljava/lang/String;
    .end local v11    # "tmp":Ljava/io/File;
    .end local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v14    # "$i$a$-let-TagWriter$write$2$1$11":I
    .end local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    :goto_d
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 81
    const-string v1, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u5c01\u9762"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_1a

    .line 75
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v26    # "$i$a$-let-TagWriter$write$2$1$11":I
    .restart local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .restart local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "ext":Ljava/lang/String;
    .restart local v11    # "tmp":Ljava/io/File;
    .restart local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    :cond_1c
    move-object/from16 v25, v5

    move/from16 v24, v8

    .line 117
    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :goto_e
    nop

    .line 118
    :try_start_1a
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/AudioFile;->commit()V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_1
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1a

    .end local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .end local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    goto :goto_10

    .line 119
    .restart local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .restart local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    :catch_1
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 120
    .local v0, "e":Ljava/lang/Exception;
    :try_start_1b
    iget-boolean v2, v12, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_1a

    if-eqz v2, :cond_38

    .line 123
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    :try_start_1c
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 206
    const/4 v0, 0x0

    .line 123
    .local v0, "$i$a$-runCatching-TagWriter$write$2$1$12":I
    invoke-interface {v3}, Lorg/jaudiotagger/tag/Tag;->deleteArtworkField()V

    .end local v0    # "$i$a$-runCatching-TagWriter$write$2$1$12":I
    .end local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_9

    goto :goto_f

    :catchall_9
    move-exception v0

    :try_start_1d
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :goto_f
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/AudioFile;->commit()V

    .line 125
    .end local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    const-string v0, "\u5c01\u9762\u672a\u80fd\u5199\u8fdb\u6587\u4ef6\uff08\u6b64\u683c\u5f0f\u5199\u5165\u5c01\u9762\u5931\u8d25\uff09\uff0c\u5df2\u4fdd\u5b58\u4e3a\u5e94\u7528\u5185\u5c01\u9762"

    iput-object v0, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 128
    :goto_10
    invoke-static {v6}, Lcom/multitrack/app/player/data/TagWriter;->access$getContext$p(Lcom/multitrack/app/player/data/TagWriter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "wt"

    invoke-virtual {v0, v9, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_37

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_1a

    :try_start_1e
    move-object v0, v1

    check-cast v0, Ljava/io/OutputStream;

    .local v0, "out":Ljava/io/OutputStream;
    const/4 v2, 0x0

    .local v2, "$i$a$-use-TagWriter$write$2$1$13":I
    new-instance v3, Ljava/io/FileInputStream;

    .line 129
    invoke-direct {v3, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/Closeable;
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    :try_start_1f
    move-object v5, v3

    check-cast v5, Ljava/io/FileInputStream;

    .line 206
    .local v5, "it":Ljava/io/FileInputStream;
    const/4 v8, 0x0

    .line 129
    .local v8, "$i$a$-use-TagWriter$write$2$1$13$1":I
    move-object v12, v5

    check-cast v12, Ljava/io/InputStream;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v13, 0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static {v12, v0, v15, v13, v14}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_f

    .end local v0    # "out":Ljava/io/OutputStream;
    .end local v5    # "it":Ljava/io/FileInputStream;
    .end local v8    # "$i$a$-use-TagWriter$write$2$1$13$1":I
    :try_start_20
    invoke-static {v3, v14}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_11

    .line 128
    .end local v2    # "$i$a$-use-TagWriter$write$2$1$13":I
    :try_start_21
    invoke-static {v1, v14}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 132
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 137
    nop

    .end local v11    # "tmp":Ljava/io/File;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v0

    .line 139
    .local v1, "notes":Ljava/util/ArrayList;
    const/4 v2, 0x5

    new-array v0, v2, [Lkotlin/Pair;

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getTitle()Ljava/lang/String;

    move-result-object v2
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_1a

    const-string v3, "\u6807\u9898"

    if-eqz v2, :cond_1d

    .line 206
    .local v2, "it":Ljava/lang/String;
    const/4 v5, 0x0

    .line 139
    .local v5, "$i$a$-let-TagWriter$write$2$1$textEdits$1":I
    :try_start_22
    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    .end local v2    # "it":Ljava/lang/String;
    .end local v5    # "$i$a$-let-TagWriter$write$2$1$textEdits$1":I
    goto :goto_11

    :cond_1d
    const/4 v8, 0x0

    :goto_11
    const/4 v2, 0x0

    aput-object v8, v0, v2

    .line 140
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getArtist()Ljava/lang/String;

    move-result-object v2
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_1a

    const-string v5, "\u6b4c\u624b"

    if-eqz v2, :cond_1e

    .line 206
    .restart local v2    # "it":Ljava/lang/String;
    const/4 v8, 0x0

    .line 140
    .local v8, "$i$a$-let-TagWriter$write$2$1$textEdits$2":I
    :try_start_23
    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    .end local v2    # "it":Ljava/lang/String;
    .end local v8    # "$i$a$-let-TagWriter$write$2$1$textEdits$2":I
    goto :goto_12

    :cond_1e
    const/4 v11, 0x0

    :goto_12
    const/4 v2, 0x1

    aput-object v11, v0, v2

    .line 139
    nop

    .line 141
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbum()Ljava/lang/String;

    move-result-object v2
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_1a

    const-string v8, "\u4e13\u8f91"

    if-eqz v2, :cond_1f

    .line 206
    .restart local v2    # "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 141
    .local v11, "$i$a$-let-TagWriter$write$2$1$textEdits$3":I
    :try_start_24
    invoke-static {v8, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    .end local v2    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-let-TagWriter$write$2$1$textEdits$3":I
    goto :goto_13

    :cond_1f
    const/4 v12, 0x0

    :goto_13
    const/4 v2, 0x2

    aput-object v12, v0, v2

    .line 139
    nop

    .line 142
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbumArtist()Ljava/lang/String;

    move-result-object v2
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_1a

    const-string v11, "\u4e13\u8f91\u827a\u672f\u5bb6"

    if-eqz v2, :cond_20

    .line 206
    .restart local v2    # "it":Ljava/lang/String;
    const/4 v12, 0x0

    .line 142
    .local v12, "$i$a$-let-TagWriter$write$2$1$textEdits$4":I
    :try_start_25
    invoke-static {v11, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    .end local v2    # "it":Ljava/lang/String;
    .end local v12    # "$i$a$-let-TagWriter$write$2$1$textEdits$4":I
    goto :goto_14

    :cond_20
    const/4 v13, 0x0

    :goto_14
    const/4 v2, 0x3

    aput-object v13, v0, v2

    .line 139
    nop

    .line 143
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getGenre()Ljava/lang/String;

    move-result-object v2
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_1a

    const-string v12, "\u6d41\u6d3e"

    if-eqz v2, :cond_21

    .line 206
    .restart local v2    # "it":Ljava/lang/String;
    const/4 v13, 0x0

    .line 143
    .local v13, "$i$a$-let-TagWriter$write$2$1$textEdits$5":I
    :try_start_26
    invoke-static {v12, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    .end local v2    # "it":Ljava/lang/String;
    .end local v13    # "$i$a$-let-TagWriter$write$2$1$textEdits$5":I
    goto :goto_15

    :cond_21
    const/4 v14, 0x0

    :goto_15
    const/4 v2, 0x4

    aput-object v14, v0, v2

    .line 139
    nop

    .line 138
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 145
    .local v0, "textEdits":Ljava/util/List;
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_22

    const/4 v0, 0x1

    goto :goto_16

    :cond_22
    const/4 v0, 0x0

    .end local v0    # "textEdits":Ljava/util/List;
    :goto_16
    if-eqz v0, :cond_2a

    .line 146
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v2, v25

    invoke-static {v6, v2, v9, v10}, Lcom/multitrack/app/player/data/TagWriter;->access$readBackTags(Lcom/multitrack/app/player/data/TagWriter;Lcom/multitrack/app/player/data/SongEntity;Landroid/net/Uri;Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;

    move-result-object v0

    .line 147
    .end local v10    # "ext":Ljava/lang/String;
    .local v0, "vt":Lcom/multitrack/app/player/data/FileTags$Tags;
    nop

    .line 148
    if-nez v0, :cond_23

    const-string v3, "\u6587\u4ef6\u5df2\u5199\u5165\uff08\u672c\u673a\u4e0d\u5141\u8bb8\u56de\u8bfb\u9a8c\u8bc1\uff09"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_17

    .line 150
    :cond_23
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/List;

    .line 151
    .local v10, "bad":Ljava/util/List;
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getTitle()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_24

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/FileTags$Tags;->getTitle()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getTitle()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_24

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    :cond_24
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getArtist()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_25

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/FileTags$Tags;->getArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getArtist()Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_25

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    :cond_25
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbum()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_26

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/FileTags$Tags;->getAlbum()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbum()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    :cond_26
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbumArtist()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_27

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/FileTags$Tags;->getAlbumArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbumArtist()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    :cond_27
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getGenre()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_28

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/FileTags$Tags;->getGenre()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getGenre()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    .end local v0    # "vt":Lcom/multitrack/app/player/data/FileTags$Tags;
    :cond_28
    move-object v0, v10

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v3, 0x1

    xor-int/2addr v0, v3

    if-nez v0, :cond_29

    goto :goto_17

    :cond_29
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 157
    .end local v1    # "notes":Ljava/util/ArrayList;
    .end local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    move-object v11, v10

    check-cast v11, Ljava/lang/Iterable;

    const-string v1, "\u3001"

    move-object v12, v1

    check-cast v12, Ljava/lang/CharSequence;

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5199\u5165\u672a\u751f\u6548\uff0c\u6587\u4ef6\u5185\u5bb9\u6ca1\u6709\u53d8\u5316\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u88ab\u5b58\u50a8\u4f4d\u7f6e\u62d2\u7edd\u6539\u5199\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_1a

    .line 145
    .restart local v1    # "notes":Ljava/util/ArrayList;
    .restart local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v9    # "uri":Landroid/net/Uri;
    .local v10, "ext":Ljava/lang/String;
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    :cond_2a
    move-object/from16 v2, v25

    .line 165
    .end local v10    # "ext":Ljava/lang/String;
    :goto_17
    :try_start_27
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v0, 0x0

    .line 166
    .local v0, "$i$a$-runCatching-TagWriter$write$2$1$14":I
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    move-object v5, v3

    .local v5, "$this$invokeSuspend_u24lambda_u2441_u24lambda_u2436_u24lambda_u2435":Landroid/content/ContentValues;
    const/4 v8, 0x0

    .line 167
    .local v8, "$i$a$-apply-TagWriter$write$2$1$14$values$1":I
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getTitle()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2b

    .line 206
    .local v10, "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 167
    .local v11, "$i$a$-let-TagWriter$write$2$1$14$values$1$1":I
    const-string v12, "title"

    invoke-virtual {v5, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .end local v10    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-let-TagWriter$write$2$1$14$values$1$1":I
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 168
    :cond_2b
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getArtist()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2c

    .line 206
    .restart local v10    # "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 168
    .local v11, "$i$a$-let-TagWriter$write$2$1$14$values$1$2":I
    const-string v12, "artist"

    invoke-virtual {v5, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .end local v10    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-let-TagWriter$write$2$1$14$values$1$2":I
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 169
    :cond_2c
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getAlbum()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2d

    .line 206
    .restart local v10    # "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 169
    .local v11, "$i$a$-let-TagWriter$write$2$1$14$values$1$3":I
    const-string v12, "album"

    invoke-virtual {v5, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .end local v10    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-let-TagWriter$write$2$1$14$values$1$3":I
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 170
    :cond_2d
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1e

    if-lt v10, v11, :cond_2e

    .line 171
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getGenre()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2e

    .line 206
    .restart local v10    # "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 171
    .local v11, "$i$a$-let-TagWriter$write$2$1$14$values$1$4":I
    const-string v12, "genre"

    invoke-virtual {v5, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .end local v10    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-let-TagWriter$write$2$1$14$values$1$4":I
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 173
    :cond_2e
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getYear()Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_2f

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 206
    .local v10, "it":I
    const/4 v11, 0x0

    .line 173
    .local v11, "$i$a$-let-TagWriter$write$2$1$14$values$1$5":I
    const-string v12, "year"

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v5, v12, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .end local v10    # "it":I
    .end local v11    # "$i$a$-let-TagWriter$write$2$1$14$values$1$5":I
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 174
    :cond_2f
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/TagWriter$Edits;->getTrack()Ljava/lang/Integer;

    move-result-object v7

    if-eqz v7, :cond_30

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 206
    .local v7, "it":I
    const/4 v10, 0x0

    .line 174
    .local v10, "$i$a$-let-TagWriter$write$2$1$14$values$1$6":I
    const-string v11, "track"

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v5, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .end local v5    # "$this$invokeSuspend_u24lambda_u2441_u24lambda_u2436_u24lambda_u2435":Landroid/content/ContentValues;
    .end local v7    # "it":I
    .end local v10    # "$i$a$-let-TagWriter$write$2$1$14$values$1$6":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    nop

    .line 175
    :cond_30
    nop

    .line 166
    .end local v8    # "$i$a$-apply-TagWriter$write$2$1$14$values$1":I
    nop

    .line 176
    .local v3, "values":Landroid/content/ContentValues;
    invoke-virtual {v3}, Landroid/content/ContentValues;->size()I

    move-result v5

    if-lez v5, :cond_31

    invoke-static {v6}, Lcom/multitrack/app/player/data/TagWriter;->access$getContext$p(Lcom/multitrack/app/player/data/TagWriter;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v5, v9, v3, v7, v7}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 177
    .end local v3    # "values":Landroid/content/ContentValues;
    .end local v9    # "uri":Landroid/net/Uri;
    :cond_31
    nop

    .end local v0    # "$i$a$-runCatching-TagWriter$write$2$1$14":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 165
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_a

    goto :goto_18

    :catchall_a
    move-exception v0

    :try_start_28
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 177
    :goto_18
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_33

    .local v0, "it":Ljava/lang/Throwable;
    const/4 v3, 0x0

    .line 178
    .local v3, "$i$a$-onFailure-TagWriter$write$2$1$15":I
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_32

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    .end local v0    # "it":Ljava/lang/Throwable;
    :cond_32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u7cfb\u7edf\u5a92\u4f53\u5e93\u5217\u672a\u540c\u6b65\uff08"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\uff09\uff0c\u5df2\u8bf7\u6c42\u91cd\u626b"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_1a

    .line 179
    nop

    .line 177
    .end local v3    # "$i$a$-onFailure-TagWriter$write$2$1$15":I
    :cond_33
    nop

    .line 180
    nop

    .end local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    :try_start_29
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v0, 0x0

    .line 181
    .local v0, "$i$a$-runCatching-TagWriter$write$2$1$16":I
    invoke-static {v6}, Lcom/multitrack/app/player/data/TagWriter;->access$getContext$p(Lcom/multitrack/app/player/data/TagWriter;)Landroid/content/Context;

    move-result-object v3
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_e

    const/4 v5, 0x1

    :try_start_2a
    new-array v6, v5, [Ljava/lang/String;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v2
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_d

    const/4 v7, 0x0

    :try_start_2b
    aput-object v2, v6, v7
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_c

    const/4 v2, 0x0

    :try_start_2c
    invoke-static {v3, v6, v2, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 182
    nop

    .end local v0    # "$i$a$-runCatching-TagWriter$write$2$1$16":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 180
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_b

    goto :goto_1b

    :catchall_b
    move-exception v0

    goto :goto_1a

    :catchall_c
    move-exception v0

    const/4 v2, 0x0

    goto :goto_1a

    :catchall_d
    move-exception v0

    const/4 v2, 0x0

    goto :goto_19

    :catchall_e
    move-exception v0

    const/4 v2, 0x0

    const/4 v5, 0x1

    :goto_19
    const/4 v7, 0x0

    :goto_1a
    :try_start_2d
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    :goto_1b
    iget-object v0, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_34

    .line 206
    .end local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v0, "it":Ljava/lang/String;
    const/4 v3, 0x0

    .line 184
    .local v3, "$i$a$-let-TagWriter$write$2$1$17":I
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v4

    .end local v0    # "it":Ljava/lang/String;
    .end local v3    # "$i$a$-let-TagWriter$write$2$1$17":I
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    nop

    .line 185
    :cond_34
    move-object v8, v1

    check-cast v8, Ljava/lang/Iterable;

    const-string v0, "\uff1b"

    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_35

    move v12, v5

    goto :goto_1c

    :cond_35
    move v12, v7

    .end local v1    # "notes":Ljava/util/ArrayList;
    :goto_1c
    if-eqz v12, :cond_36

    .line 206
    const/4 v0, 0x0

    .line 185
    .local v0, "$i$a$-ifEmpty-TagWriter$write$2$1$18":I
    nop

    .end local v0    # "$i$a$-ifEmpty-TagWriter$write$2$1$18":I
    goto :goto_1d

    :cond_36
    move-object v2, v0

    :goto_1d
    check-cast v2, Ljava/lang/String;

    .line 46
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_1a

    goto/16 :goto_21

    .line 129
    .local v2, "$i$a$-use-TagWriter$write$2$1$13":I
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_f
    move-exception v0

    move-object v4, v0

    .end local v2    # "$i$a$-use-TagWriter$write$2$1$13":I
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :try_start_2e
    throw v4
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_10

    .restart local v2    # "$i$a$-use-TagWriter$write$2$1$13":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_10
    move-exception v0

    move-object v5, v0

    :try_start_2f
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    throw v5
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_11

    .line 128
    .end local v2    # "$i$a$-use-TagWriter$write$2$1$13":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_11
    move-exception v0

    move-object v2, v0

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :try_start_30
    throw v2
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_12

    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_12
    move-exception v0

    move-object v3, v0

    :try_start_31
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v3

    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    :cond_37
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 130
    const-string v1, "\u6ca1\u6709\u5199\u6743\u9650"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v0

    .line 120
    .local v0, "e":Ljava/lang/Exception;
    .local v1, "audio":Lorg/jaudiotagger/audio/AudioFile;
    .local v3, "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v9    # "uri":Landroid/net/Uri;
    .local v10, "ext":Ljava/lang/String;
    .local v11, "tmp":Ljava/io/File;
    .local v12, "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    :cond_38
    throw v0
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_1a

    .line 56
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "audio":Lorg/jaudiotagger/audio/AudioFile;
    .end local v3    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local v4    # "coverNote":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "ext":Ljava/lang/String;
    .end local v11    # "tmp":Ljava/io/File;
    .end local v12    # "coverEmbedded":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v22    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .local v8, "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    :catchall_13
    move-exception v0

    move/from16 v24, v8

    move-object v1, v0

    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    goto :goto_1f

    .line 57
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .local v13, "$i$a$-use-TagWriter$write$2$1$1":I
    :catchall_14
    move-exception v0

    move/from16 v24, v8

    move-object v1, v0

    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    goto :goto_1e

    .end local v21    # "$result":Ljava/lang/Object;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .local v3, "$result":Ljava/lang/Object;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_15
    move-exception v0

    move-object/from16 v21, v3

    move/from16 v24, v8

    move-object v1, v0

    .end local v3    # "$result":Ljava/lang/Object;
    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v13    # "$i$a$-use-TagWriter$write$2$1$1":I
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    :goto_1e
    :try_start_32
    throw v1
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_16

    .restart local v13    # "$i$a$-use-TagWriter$write$2$1$1":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_16
    move-exception v0

    move-object v2, v0

    :try_start_33
    invoke-static {v14, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    throw v2
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_17

    .line 56
    .end local v13    # "$i$a$-use-TagWriter$write$2$1$1":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_17
    move-exception v0

    move-object v1, v0

    goto :goto_1f

    .end local v21    # "$result":Ljava/lang/Object;
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_18
    move-exception v0

    move-object/from16 v21, v3

    move/from16 v24, v8

    move-object v1, v0

    .end local v3    # "$result":Ljava/lang/Object;
    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    :goto_1f
    :try_start_34
    throw v1
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_19

    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    :catchall_19
    move-exception v0

    move-object v2, v0

    :try_start_35
    invoke-static {v12, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v2

    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v3    # "$result":Ljava/lang/Object;
    .local v4, "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .restart local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "ext":Ljava/lang/String;
    .restart local v11    # "tmp":Ljava/io/File;
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    :cond_39
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v2, v5

    move/from16 v24, v8

    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "$this$invokeSuspend_u24lambda_u2441":Lkotlinx/coroutines/CoroutineScope;
    .end local v8    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "ext":Ljava/lang/String;
    .end local v11    # "tmp":Ljava/io/File;
    .restart local v21    # "$result":Ljava/lang/Object;
    .restart local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 58
    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u8bfb\u53d6\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_1a

    .line 46
    .end local v24    # "$i$a$-runCatching-TagWriter$write$2$1":I
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    :catchall_1a
    move-exception v0

    goto :goto_20

    .end local v21    # "$result":Ljava/lang/Object;
    .restart local v3    # "$result":Ljava/lang/Object;
    :catchall_1b
    move-exception v0

    move-object/from16 v21, v3

    .end local v3    # "$result":Ljava/lang/Object;
    .restart local v21    # "$result":Ljava/lang/Object;
    goto :goto_20

    .end local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v21    # "$result":Ljava/lang/Object;
    .local v2, "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    :catchall_1c
    move-exception v0

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    .end local v2    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .restart local v20    # "this":Lcom/multitrack/app/player/data/TagWriter$write$2;
    .restart local v21    # "$result":Ljava/lang/Object;
    :goto_20
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_21
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
