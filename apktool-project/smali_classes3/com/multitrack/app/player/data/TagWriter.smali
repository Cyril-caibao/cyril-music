.class public final Lcom/multitrack/app/player/data/TagWriter;
.super Ljava/lang/Object;
.source "TagWriter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/data/TagWriter$Edits;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTagWriter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TagWriter.kt\ncom/multitrack/app/player/data/TagWriter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,205:1\n1#2:206\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\u0013B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\"\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0002J.\u0010\r\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u000c0\u000e2\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u000f\u001a\u00020\u0010H\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008\u0011\u0010\u0012R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u0082\u0002\u000b\n\u0002\u0008!\n\u0005\u0008\u00a1\u001e0\u0001\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/TagWriter;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "readBackTags",
        "Lcom/multitrack/app/player/data/FileTags$Tags;",
        "song",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "uri",
        "Landroid/net/Uri;",
        "ext",
        "",
        "write",
        "Lkotlin/Result;",
        "edits",
        "Lcom/multitrack/app/player/data/TagWriter$Edits;",
        "write-0E7RQCE",
        "(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/TagWriter$Edits;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "Edits",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/data/TagWriter;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/player/data/TagWriter;->context:Landroid/content/Context;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/multitrack/app/player/data/TagWriter;)Landroid/content/Context;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/TagWriter;

    .line 22
    iget-object v0, p0, Lcom/multitrack/app/player/data/TagWriter;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static final synthetic access$readBackTags(Lcom/multitrack/app/player/data/TagWriter;Lcom/multitrack/app/player/data/SongEntity;Landroid/net/Uri;Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/TagWriter;
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "ext"    # Ljava/lang/String;

    .line 22
    invoke-direct {p0, p1, p2, p3}, Lcom/multitrack/app/player/data/TagWriter;->readBackTags(Lcom/multitrack/app/player/data/SongEntity;Landroid/net/Uri;Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;

    move-result-object v0

    return-object v0
.end method

.method private final readBackTags(Lcom/multitrack/app/player/data/SongEntity;Landroid/net/Uri;Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;
    .locals 16
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "ext"    # Ljava/lang/String;

    .line 194
    move-object/from16 v1, p0

    sget-object v0, Lcom/multitrack/app/player/data/FileTags;->INSTANCE:Lcom/multitrack/app/player/data/FileTags;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/multitrack/app/player/data/FileTags;->read(Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 206
    .local v0, "it":Lcom/multitrack/app/player/data/FileTags$Tags;
    const/4 v2, 0x0

    .line 194
    .local v2, "$i$a$-let-TagWriter$readBackTags$1":I
    return-object v0

    .line 195
    .end local v0    # "it":Lcom/multitrack/app/player/data/FileTags$Tags;
    .end local v2    # "$i$a$-let-TagWriter$readBackTags$1":I
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Lcom/multitrack/app/player/data/TagWriter;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tag_verify_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v4, p3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v0

    .line 196
    .local v2, "tmp":Ljava/io/File;
    const/4 v3, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/TagWriter;

    move-object v5, v0

    .local v5, "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    const/4 v6, 0x0

    .line 197
    .local v6, "$i$a$-runCatching-TagWriter$readBackTags$2":I
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 198
    :cond_1
    iget-object v0, v5, Lcom/multitrack/app/player/data/TagWriter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-object/from16 v7, p2

    :try_start_1
    invoke-virtual {v0, v7}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    move-object v0, v8

    check-cast v0, Ljava/io/InputStream;

    move-object v9, v0

    .local v9, "input":Ljava/io/InputStream;
    const/4 v10, 0x0

    .local v10, "$i$a$-use-TagWriter$readBackTags$2$1":I
    new-instance v0, Ljava/io/FileOutputStream;

    .line 199
    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v11, v0

    check-cast v11, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    move-object v0, v11

    check-cast v0, Ljava/io/FileOutputStream;

    .line 206
    .local v0, "it":Ljava/io/FileOutputStream;
    const/4 v12, 0x0

    .line 199
    .local v12, "$i$a$-use-TagWriter$readBackTags$2$1$1":I
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v0

    check-cast v13, Ljava/io/OutputStream;

    const/4 v14, 0x0

    const/4 v15, 0x2

    invoke-static {v9, v13, v14, v15, v3}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .end local v0    # "it":Ljava/io/FileOutputStream;
    .end local v12    # "$i$a$-use-TagWriter$readBackTags$2$1$1":I
    :try_start_4
    invoke-static {v11, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 198
    .end local v9    # "input":Ljava/io/InputStream;
    .end local v10    # "$i$a$-use-TagWriter$readBackTags$2$1":I
    :try_start_5
    invoke-static {v8, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 201
    sget-object v0, Lcom/multitrack/app/player/data/FileTags;->INSTANCE:Lcom/multitrack/app/player/data/FileTags;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    const-string v9, "getAbsolutePath(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lcom/multitrack/app/player/data/FileTags;->read(Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;

    move-result-object v0

    .line 196
    .end local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .end local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_1

    .line 199
    .restart local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .restart local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    .restart local v9    # "input":Ljava/io/InputStream;
    .restart local v10    # "$i$a$-use-TagWriter$readBackTags$2$1":I
    :catchall_0
    move-exception v0

    move-object v12, v0

    .end local v2    # "tmp":Ljava/io/File;
    .end local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .end local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    .end local v9    # "input":Ljava/io/InputStream;
    .end local v10    # "$i$a$-use-TagWriter$readBackTags$2$1":I
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "ext":Ljava/lang/String;
    :try_start_6
    throw v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .restart local v2    # "tmp":Ljava/io/File;
    .restart local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .restart local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    .restart local v9    # "input":Ljava/io/InputStream;
    .restart local v10    # "$i$a$-use-TagWriter$readBackTags$2$1":I
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "ext":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v13, v0

    :try_start_7
    invoke-static {v11, v12}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "tmp":Ljava/io/File;
    .end local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .end local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "ext":Ljava/lang/String;
    throw v13
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 198
    .end local v9    # "input":Ljava/io/InputStream;
    .end local v10    # "$i$a$-use-TagWriter$readBackTags$2$1":I
    .restart local v2    # "tmp":Ljava/io/File;
    .restart local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .restart local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "ext":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v9, v0

    .end local v2    # "tmp":Ljava/io/File;
    .end local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .end local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "ext":Ljava/lang/String;
    :try_start_8
    throw v9
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .restart local v2    # "tmp":Ljava/io/File;
    .restart local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .restart local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "ext":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v10, v0

    :try_start_9
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "tmp":Ljava/io/File;
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "ext":Ljava/lang/String;
    throw v10
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 200
    .restart local v2    # "tmp":Ljava/io/File;
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "ext":Ljava/lang/String;
    :cond_2
    return-object v3

    .line 196
    .end local v5    # "$this$readBackTags_u24lambda_u243":Lcom/multitrack/app/player/data/TagWriter;
    .end local v6    # "$i$a$-runCatching-TagWriter$readBackTags$2":I
    :catchall_4
    move-exception v0

    goto :goto_0

    :catchall_5
    move-exception v0

    move-object/from16 v7, p2

    :goto_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 202
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    move-object v3, v0

    :goto_2
    move-object v0, v3

    check-cast v0, Lcom/multitrack/app/player/data/FileTags$Tags;

    .line 206
    .local v0, "it":Lcom/multitrack/app/player/data/FileTags$Tags;
    const/4 v5, 0x0

    .line 202
    .local v5, "$i$a$-also-TagWriter$readBackTags$3":I
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .end local v0    # "it":Lcom/multitrack/app/player/data/FileTags$Tags;
    .end local v5    # "$i$a$-also-TagWriter$readBackTags$3":I
    check-cast v3, Lcom/multitrack/app/player/data/FileTags$Tags;

    .line 196
    return-object v3
.end method


# virtual methods
.method public final write-0E7RQCE(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/TagWriter$Edits;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lcom/multitrack/app/player/data/TagWriter$Edits;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/cyril/app/CyrTagWriter;->write(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/TagWriter$Edits;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_cyr_tag_orig_404

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_cyr_tag_orig_404
    instance-of v0, p3, Lcom/multitrack/app/player/data/TagWriter$write$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/multitrack/app/player/data/TagWriter$write$1;

    iget v1, v0, Lcom/multitrack/app/player/data/TagWriter$write$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/multitrack/app/player/data/TagWriter$write$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/multitrack/app/player/data/TagWriter$write$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/player/data/TagWriter$write$1;

    invoke-direct {v0, p0, p3}, Lcom/multitrack/app/player/data/TagWriter$write$1;-><init>(Lcom/multitrack/app/player/data/TagWriter;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p3, v0

    .local p3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p3, Lcom/multitrack/app/player/data/TagWriter$write$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 45
    iget v2, p3, Lcom/multitrack/app/player/data/TagWriter$write$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/TagWriter;
    .local p1, "song":Lcom/multitrack/app/player/data/SongEntity;
    .local p2, "edits":Lcom/multitrack/app/player/data/TagWriter$Edits;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/multitrack/app/player/data/TagWriter$write$2;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v2, p2, v5}, Lcom/multitrack/app/player/data/TagWriter$write$2;-><init>(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/TagWriter;Lcom/multitrack/app/player/data/TagWriter$Edits;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x1

    iput v5, p3, Lcom/multitrack/app/player/data/TagWriter$write$1;->label:I

    invoke-static {v3, v4, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/multitrack/app/player/data/TagWriter;
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local p2    # "edits":Lcom/multitrack/app/player/data/TagWriter$Edits;
    if-ne p1, v1, :cond_1

    return-object v1

    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 187
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
