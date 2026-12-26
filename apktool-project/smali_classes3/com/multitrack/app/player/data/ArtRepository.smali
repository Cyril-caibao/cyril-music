.class public final Lcom/multitrack/app/player/data/ArtRepository;
.super Ljava/lang/Object;
.source "ArtRepository.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/data/ArtRepository$CachedArt;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nArtRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,198:1\n1#2:199\n13309#3,2:200\n1282#3,2:205\n81#4:202\n107#4,2:203\n*S KotlinDebug\n*F\n+ 1 ArtRepository.kt\ncom/multitrack/app/player/data/ArtRepository\n*L\n48#1:200,2\n188#1:205,2\n55#1:202\n55#1:203,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000n\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001:\u00012B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0018\u0010\u001b\u001a\u0004\u0018\u00010\n2\u0006\u0010\u001c\u001a\u00020\u001dH\u0086@\u00a2\u0006\u0002\u0010\u001eJ\u0012\u0010\u001f\u001a\u0004\u0018\u00010 2\u0006\u0010!\u001a\u00020\"H\u0002J\u0018\u0010#\u001a\u00020$2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010%\u001a\u00020\nH\u0002J\u0016\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020\u0010H\u0086@\u00a2\u0006\u0002\u0010)J\u000e\u0010*\u001a\u00020\'H\u0086@\u00a2\u0006\u0002\u0010+J\u0012\u0010,\u001a\u0004\u0018\u00010 2\u0006\u0010\u000b\u001a\u00020\nH\u0002J\u001e\u0010-\u001a\u00020$2\u0006\u0010(\u001a\u00020\u00102\u0006\u0010.\u001a\u00020/H\u0086@\u00a2\u0006\u0002\u00100J\u0012\u00101\u001a\u0004\u0018\u00010 2\u0006\u0010\u001c\u001a\u00020\u001dH\u0002R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00110\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R+\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0012\u001a\u00020\u00138F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0019\u0010\u001a\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018\u00a8\u00063"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/ArtRepository;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "COVER_EXTS",
        "",
        "",
        "COVER_NAMES",
        "customDir",
        "Ljava/io/File;",
        "dir",
        "lock",
        "Lkotlinx/coroutines/sync/Mutex;",
        "memo",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "Lcom/multitrack/app/player/data/ArtRepository$CachedArt;",
        "<set-?>",
        "",
        "revision",
        "getRevision",
        "()I",
        "setRevision",
        "(I)V",
        "revision$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "artFor",
        "song",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "decode",
        "Landroid/graphics/Bitmap;",
        "raw",
        "",
        "extract",
        "",
        "target",
        "invalidate",
        "",
        "songId",
        "(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "invalidateAll",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "pickCoverIn",
        "setCustomCover",
        "uri",
        "Landroid/net/Uri;",
        "(JLandroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "sidecarBitmap",
        "CachedArt",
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
.field private final COVER_EXTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final COVER_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final customDir:Ljava/io/File;

.field private final dir:Ljava/io/File;

.field private final lock:Lkotlinx/coroutines/sync/Mutex;

.field private final memo:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Lcom/multitrack/app/player/data/ArtRepository$CachedArt;",
            ">;"
        }
    .end annotation
.end field

.field private final revision$delegate:Landroidx/compose/runtime/MutableState;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/data/ArtRepository;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 19
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lcom/multitrack/app/player/data/ArtRepository;->context:Landroid/content/Context;

    .line 28
    nop

    .line 29
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "folder"

    const/4 v4, 0x0

    aput-object v3, v0, v4

    const-string v3, "cover"

    const/4 v5, 0x1

    aput-object v3, v0, v5

    const-string v3, "album"

    const/4 v6, 0x2

    aput-object v3, v0, v6

    const-string v3, "albumart"

    const/4 v7, 0x3

    aput-object v3, v0, v7

    const-string v3, "albumartsmall"

    const/4 v8, 0x4

    aput-object v3, v0, v8

    const/4 v3, 0x5

    const-string v9, "front"

    aput-object v9, v0, v3

    const/4 v3, 0x6

    const-string v9, "artwork"

    aput-object v9, v0, v3

    .line 28
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->COVER_NAMES:Ljava/util/Set;

    .line 31
    new-array v0, v8, [Ljava/lang/String;

    const-string v3, "jpg"

    aput-object v3, v0, v4

    const-string v3, "jpeg"

    aput-object v3, v0, v5

    const-string v3, "png"

    aput-object v3, v0, v6

    const-string v3, "webp"

    aput-object v3, v0, v7

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->COVER_EXTS:Ljava/util/Set;

    .line 33
    new-instance v0, Ljava/io/File;

    iget-object v3, v1, Lcom/multitrack/app/player/data/ArtRepository;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v7, "art"

    invoke-direct {v0, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 199
    move-object v3, v0

    .local v3, "$this$dir_u24lambda_u240":Ljava/io/File;
    const/4 v7, 0x0

    .line 33
    .local v7, "$i$a$-apply-ArtRepository$dir$1":I
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .end local v3    # "$this$dir_u24lambda_u240":Ljava/io/File;
    .end local v7    # "$i$a$-apply-ArtRepository$dir$1":I
    :cond_0
    iput-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->dir:Ljava/io/File;

    .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->memo:Ljava/util/concurrent/ConcurrentHashMap;

    .line 39
    new-instance v0, Ljava/io/File;

    iget-object v3, v1, Lcom/multitrack/app/player/data/ArtRepository;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v7, "covers"

    invoke-direct {v0, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 199
    move-object v3, v0

    .local v3, "$this$customDir_u24lambda_u241":Ljava/io/File;
    const/4 v7, 0x0

    .line 39
    .local v7, "$i$a$-apply-ArtRepository$customDir$1":I
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .end local v3    # "$this$customDir_u24lambda_u241":Ljava/io/File;
    .end local v7    # "$i$a$-apply-ArtRepository$customDir$1":I
    :cond_1
    iput-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->customDir:Ljava/io/File;

    .line 41
    nop

    .line 44
    new-instance v0, Ljava/io/File;

    iget-object v3, v1, Lcom/multitrack/app/player/data/ArtRepository;->dir:Ljava/io/File;

    const-string v7, ".stamp"

    invoke-direct {v0, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .line 45
    .local v3, "stamp":Ljava/io/File;
    const-string v7, "art-v4"

    .line 46
    .local v7, "want":Ljava/lang/String;
    const/4 v8, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$_init__u24lambda_u242":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v9, 0x0

    .line 46
    .local v9, "$i$a$-runCatching-ArtRepository$old$1":I
    invoke-static {v3, v8, v5, v8}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .end local v0    # "$this$_init__u24lambda_u242":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v9    # "$i$a$-runCatching-ArtRepository$old$1":I
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v0, v8

    :cond_2
    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .line 47
    .local v9, "old":Ljava/lang/String;
    invoke-static {v9, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 48
    iget-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    move-object v10, v0

    .local v10, "$this$forEach$iv":[Ljava/lang/Object;
    const/4 v11, 0x0

    .line 200
    .local v11, "$i$f$forEach":I
    array-length v12, v10

    move v13, v4

    :goto_1
    if-ge v13, v12, :cond_3

    aget-object v14, v10, v13

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "it":Ljava/io/File;
    const/16 v16, 0x0

    .line 48
    .local v16, "$i$a$-forEach-ArtRepository$1":I
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$lambda_u244_u24lambda_u243":Lcom/multitrack/app/player/data/ArtRepository;
    const/16 v17, 0x0

    .line 48
    .local v17, "$i$a$-runCatching-ArtRepository$1$1":I
    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    move-result v18

    .end local v0    # "$this$lambda_u244_u24lambda_u243":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v17    # "$i$a$-runCatching-ArtRepository$1$1":I
    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    sget-object v17, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .end local v15    # "it":Ljava/io/File;
    .end local v16    # "$i$a$-forEach-ArtRepository$1":I
    :goto_2
    nop

    .end local v14    # "element$iv":Ljava/lang/Object;
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 201
    :cond_3
    nop

    .line 49
    .end local v10    # "$this$forEach$iv":[Ljava/lang/Object;
    .end local v11    # "$i$f$forEach":I
    :cond_4
    iget-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->memo:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 50
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$_init__u24lambda_u245":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v10, 0x0

    .line 50
    .local v10, "$i$a$-runCatching-ArtRepository$2":I
    invoke-static {v3, v7, v8, v6, v8}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .end local v0    # "$this$_init__u24lambda_u245":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v10    # "$i$a$-runCatching-ArtRepository$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .end local v3    # "stamp":Ljava/io/File;
    .end local v7    # "want":Ljava/lang/String;
    .end local v9    # "old":Ljava/lang/String;
    :cond_5
    :goto_3
    nop

    .line 55
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v8, v6, v8}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->revision$delegate:Landroidx/compose/runtime/MutableState;

    .line 57
    invoke-static {v4, v5, v8}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    iput-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->lock:Lkotlinx/coroutines/sync/Mutex;

    .line 25
    return-void
.end method

.method public static final synthetic access$decode(Lcom/multitrack/app/player/data/ArtRepository;[B)Landroid/graphics/Bitmap;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;
    .param p1, "raw"    # [B

    .line 25
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/ArtRepository;->decode([B)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$extract(Lcom/multitrack/app/player/data/ArtRepository;Lcom/multitrack/app/player/data/SongEntity;Ljava/io/File;)Z
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .param p2, "target"    # Ljava/io/File;

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/player/data/ArtRepository;->extract(Lcom/multitrack/app/player/data/SongEntity;Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method public static final synthetic access$getContext$p(Lcom/multitrack/app/player/data/ArtRepository;)Landroid/content/Context;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;

    .line 25
    iget-object v0, p0, Lcom/multitrack/app/player/data/ArtRepository;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static final synthetic access$getCustomDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;

    .line 25
    iget-object v0, p0, Lcom/multitrack/app/player/data/ArtRepository;->customDir:Ljava/io/File;

    return-object v0
.end method

.method public static final synthetic access$getDir$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/io/File;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;

    .line 25
    iget-object v0, p0, Lcom/multitrack/app/player/data/ArtRepository;->dir:Ljava/io/File;

    return-object v0
.end method

.method public static final synthetic access$getLock$p(Lcom/multitrack/app/player/data/ArtRepository;)Lkotlinx/coroutines/sync/Mutex;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;

    .line 25
    iget-object v0, p0, Lcom/multitrack/app/player/data/ArtRepository;->lock:Lkotlinx/coroutines/sync/Mutex;

    return-object v0
.end method

.method public static final synthetic access$getMemo$p(Lcom/multitrack/app/player/data/ArtRepository;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;

    .line 25
    iget-object v0, p0, Lcom/multitrack/app/player/data/ArtRepository;->memo:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static final synthetic access$setRevision(Lcom/multitrack/app/player/data/ArtRepository;I)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/data/ArtRepository;
    .param p1, "<set-?>"    # I

    .line 25
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/ArtRepository;->setRevision(I)V

    return-void
.end method

.method private final decode([B)Landroid/graphics/Bitmap;
    .locals 6
    .param p1, "raw"    # [B

    .line 158
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v1, v0

    .line 199
    .local v1, "$this$decode_u24lambda_u2411":Landroid/graphics/BitmapFactory$Options;
    const/4 v2, 0x0

    .line 158
    .local v2, "$i$a$-apply-ArtRepository$decode$bounds$1":I
    const/4 v3, 0x1

    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 159
    .end local v1    # "$this$decode_u24lambda_u2411":Landroid/graphics/BitmapFactory$Options;
    .end local v2    # "$i$a$-apply-ArtRepository$decode$bounds$1":I
    .local v0, "bounds":Landroid/graphics/BitmapFactory$Options;
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 160
    const/4 v1, 0x0

    .local v1, "sample":I
    const/4 v1, 0x1

    .line 161
    :goto_0
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v3, v1

    const/16 v4, 0x400

    if-gt v3, v4, :cond_1

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v3, v1

    if-le v3, v4, :cond_0

    goto :goto_1

    .line 162
    :cond_0
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v4, v3

    .line 199
    .local v4, "$this$decode_u24lambda_u2412":Landroid/graphics/BitmapFactory$Options;
    const/4 v5, 0x0

    .line 162
    .local v5, "$i$a$-apply-ArtRepository$decode$opts$1":I
    iput v1, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 163
    .end local v4    # "$this$decode_u24lambda_u2412":Landroid/graphics/BitmapFactory$Options;
    .end local v5    # "$i$a$-apply-ArtRepository$decode$opts$1":I
    .local v3, "opts":Landroid/graphics/BitmapFactory$Options;
    array-length v4, p1

    invoke-static {p1, v2, v4, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    return-object v2

    .line 161
    .end local v3    # "opts":Landroid/graphics/BitmapFactory$Options;
    :cond_1
    :goto_1
    mul-int/lit8 v1, v1, 0x2

    goto :goto_0
.end method

.method private final extract(Lcom/multitrack/app/player/data/SongEntity;Ljava/io/File;)Z
    .locals 16
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .param p2, "target"    # Ljava/io/File;

    .line 130
    move-object/from16 v1, p0

    invoke-static/range {p1 .. p2}, Lcom/cyril/app/CyrArt;->extract(Lcom/multitrack/app/player/data/SongEntity;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_cyr_art_orig_404

    const/4 v0, 0x1

    return v0

    :cond_cyr_art_orig_404
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v2, "content://"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    .line 131
    .local v2, "isContent":Z
    if-eqz v2, :cond_1

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$extract_u24lambda_u246":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v4, 0x0

    .line 131
    .local v4, "$i$a$-runCatching-ArtRepository$extract$uri$1":I
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .end local v0    # "$this$extract_u24lambda_u246":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v4    # "$i$a$-runCatching-ArtRepository$extract$uri$1":I
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v0, v5

    :cond_0
    check-cast v0, Landroid/net/Uri;

    goto :goto_1

    :cond_1
    move-object v0, v5

    :goto_1
    move-object v4, v0

    .line 132
    .local v4, "uri":Landroid/net/Uri;
    if-nez v2, :cond_2

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    return v3

    .line 133
    :cond_2
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    move-object v6, v0

    .line 134
    .local v6, "mmr":Landroid/media/MediaMetadataRetriever;
    nop

    .line 137
    if-eqz v4, :cond_3

    :try_start_1
    iget-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->context:Landroid/content/Context;

    invoke-virtual {v6, v0, v4}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    goto :goto_2

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 138
    :goto_2
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$extract_u24lambda_u248":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v7, 0x0

    .line 138
    .local v7, "$i$a$-runCatching-ArtRepository$extract$bmp$1":I
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->getEmbeddedPicture()[B

    move-result-object v8

    if-eqz v8, :cond_4

    .line 199
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 138
    .local v9, "$i$a$-let-ArtRepository$extract$bmp$1$1":I
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, v8}, Lcom/multitrack/app/player/data/ArtRepository;->decode([B)Landroid/graphics/Bitmap;

    move-result-object v10

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-let-ArtRepository$extract$bmp$1$1":I
    goto :goto_3

    :cond_4
    move-object v10, v5

    .end local v0    # "$this$extract_u24lambda_u248":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v7    # "$i$a$-runCatching-ArtRepository$extract$bmp$1":I
    :goto_3
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_3
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    move-object v0, v5

    :cond_5
    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_6

    .line 139
    invoke-direct/range {p0 .. p1}, Lcom/multitrack/app/player/data/ArtRepository;->sidecarBitmap(Lcom/multitrack/app/player/data/SongEntity;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    .line 138
    if-nez v0, :cond_6

    .line 140
    nop

    .line 152
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$extract_u24lambda_u2410":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v5, 0x0

    .line 152
    .local v5, "$i$a$-runCatching-ArtRepository$extract$2":I
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V

    .end local v0    # "$this$extract_u24lambda_u2410":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v5    # "$i$a$-runCatching-ArtRepository$extract$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    :goto_5
    return v3

    .line 138
    :cond_6
    move-object v7, v0

    .line 141
    .local v7, "bmp":Landroid/graphics/Bitmap;
    :try_start_5
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v9, 0x1

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v0, v8}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v8, 0x43800000    # 256.0f

    div-float/2addr v8, v0

    .line 142
    .local v8, "scale":F
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v8, v0

    if-gez v0, :cond_7

    .line 143
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v8

    float-to-int v0, v0

    invoke-static {v0, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 144
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v8

    float-to-int v10, v10

    invoke-static {v10, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v10

    .line 142
    invoke-static {v7, v0, v10, v9}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_6

    .line 145
    :cond_7
    move-object v0, v7

    .line 142
    :goto_6
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v0

    .line 146
    .local v10, "out":Landroid/graphics/Bitmap;
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_8
    new-instance v0, Ljava/io/FileOutputStream;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 147
    move-object/from16 v11, p2

    :try_start_6
    invoke-direct {v0, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :try_start_7
    move-object v0, v12

    check-cast v0, Ljava/io/FileOutputStream;

    .line 199
    .local v0, "it":Ljava/io/FileOutputStream;
    const/4 v13, 0x0

    .line 147
    .local v13, "$i$a$-use-ArtRepository$extract$1":I
    sget-object v14, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v15, v0

    check-cast v15, Ljava/io/OutputStream;

    const/16 v3, 0x52

    invoke-virtual {v10, v14, v3, v15}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .end local v0    # "it":Ljava/io/FileOutputStream;
    .end local v13    # "$i$a$-use-ArtRepository$extract$1":I
    :try_start_8
    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 148
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v12
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    const-wide/16 v14, 0x0

    cmp-long v0, v12, v14

    if-lez v0, :cond_9

    move v3, v9

    goto :goto_7

    :cond_9
    const/4 v3, 0x0

    .line 152
    .end local v7    # "bmp":Landroid/graphics/Bitmap;
    .end local v8    # "scale":F
    .end local v10    # "out":Landroid/graphics/Bitmap;
    :goto_7
    :try_start_9
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$extract_u24lambda_u2410":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v5, 0x0

    .line 152
    .restart local v5    # "$i$a$-runCatching-ArtRepository$extract$2":I
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V

    .end local v0    # "$this$extract_u24lambda_u2410":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v5    # "$i$a$-runCatching-ArtRepository$extract$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_8

    :catchall_3
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    :goto_8
    goto :goto_b

    .line 147
    .restart local v7    # "bmp":Landroid/graphics/Bitmap;
    .restart local v8    # "scale":F
    .restart local v10    # "out":Landroid/graphics/Bitmap;
    :catchall_4
    move-exception v0

    move-object v3, v0

    .end local v2    # "isContent":Z
    .end local v4    # "uri":Landroid/net/Uri;
    .end local v6    # "mmr":Landroid/media/MediaMetadataRetriever;
    .end local v7    # "bmp":Landroid/graphics/Bitmap;
    .end local v8    # "scale":F
    .end local v10    # "out":Landroid/graphics/Bitmap;
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local p2    # "target":Ljava/io/File;
    :try_start_a
    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .restart local v2    # "isContent":Z
    .restart local v4    # "uri":Landroid/net/Uri;
    .restart local v6    # "mmr":Landroid/media/MediaMetadataRetriever;
    .restart local v7    # "bmp":Landroid/graphics/Bitmap;
    .restart local v8    # "scale":F
    .restart local v10    # "out":Landroid/graphics/Bitmap;
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local p2    # "target":Ljava/io/File;
    :catchall_5
    move-exception v0

    move-object v5, v0

    :try_start_b
    invoke-static {v12, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "isContent":Z
    .end local v4    # "uri":Landroid/net/Uri;
    .end local v6    # "mmr":Landroid/media/MediaMetadataRetriever;
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local p2    # "target":Ljava/io/File;
    throw v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 149
    .end local v7    # "bmp":Landroid/graphics/Bitmap;
    .end local v8    # "scale":F
    .end local v10    # "out":Landroid/graphics/Bitmap;
    .restart local v2    # "isContent":Z
    .restart local v4    # "uri":Landroid/net/Uri;
    .restart local v6    # "mmr":Landroid/media/MediaMetadataRetriever;
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local p2    # "target":Ljava/io/File;
    :catchall_6
    move-exception v0

    goto :goto_9

    :catchall_7
    move-exception v0

    move-object/from16 v11, p2

    .line 150
    .local v0, "_":Ljava/lang/Throwable;
    :goto_9
    nop

    .line 152
    .end local v0    # "_":Ljava/lang/Throwable;
    :try_start_c
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 199
    .local v0, "$this$extract_u24lambda_u2410":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v3, 0x0

    .line 152
    .local v3, "$i$a$-runCatching-ArtRepository$extract$2":I
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V

    .end local v0    # "$this$extract_u24lambda_u2410":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v3    # "$i$a$-runCatching-ArtRepository$extract$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_a

    :catchall_8
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    :goto_a
    const/4 v3, 0x0

    .line 134
    :goto_b
    return v3
.end method

.method private final pickCoverIn(Ljava/io/File;)Landroid/graphics/Bitmap;
    .locals 16
    .param p1, "dir"    # Ljava/io/File;

    .line 186
    move-object/from16 v1, p0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$pickCoverIn_u24lambda_u2416":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v2, 0x0

    .line 186
    .local v2, "$i$a$-runCatching-ArtRepository$pickCoverIn$files$1":I
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .end local v0    # "$this$pickCoverIn_u24lambda_u2416":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v2    # "$i$a$-runCatching-ArtRepository$pickCoverIn$files$1":I
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v0, v3

    :cond_0
    check-cast v0, [Ljava/io/File;

    if-nez v0, :cond_1

    return-object v3

    :cond_1
    move-object v2, v0

    .line 187
    .local v2, "files":[Ljava/io/File;
    iget-object v0, v1, Lcom/multitrack/app/player/data/ArtRepository;->COVER_NAMES:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 188
    .local v5, "name":Ljava/lang/String;
    move-object v0, v2

    .local v0, "$this$firstOrNull$iv":[Ljava/lang/Object;
    const/4 v6, 0x0

    .line 205
    .local v6, "$i$f$firstOrNull":I
    array-length v7, v0

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v7, :cond_5

    aget-object v10, v0, v9

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    .local v11, "file":Ljava/io/File;
    const/4 v12, 0x0

    .line 189
    .local v12, "$i$a$-firstOrNull-ArtRepository$pickCoverIn$hit$1":I
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v13

    if-eqz v13, :cond_3

    .line 190
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "getName(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v14, 0x2e

    const-string v15, ""

    invoke-static {v13, v14, v15}, Lkotlin/text/StringsKt;->substringBeforeLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "toLowerCase(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v13, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 191
    iget-object v13, v1, Lcom/multitrack/app/player/data/ArtRepository;->COVER_EXTS:Ljava/util/Set;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v11}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v15

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v15, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v13, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    const/4 v8, 0x1

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    .line 189
    :goto_3
    nop

    .line 205
    .end local v11    # "file":Ljava/io/File;
    .end local v12    # "$i$a$-firstOrNull-ArtRepository$pickCoverIn$hit$1":I
    if-eqz v8, :cond_4

    goto :goto_4

    .end local v10    # "element$iv":Ljava/lang/Object;
    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 206
    :cond_5
    move-object v10, v3

    .line 188
    .end local v0    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    .end local v6    # "$i$f$firstOrNull":I
    :goto_4
    if-nez v10, :cond_6

    .line 192
    goto :goto_1

    .line 188
    :cond_6
    move-object v6, v10

    .line 193
    .local v6, "hit":Ljava/io/File;
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v0, "$this$pickCoverIn_u24lambda_u2418":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v7, 0x0

    .line 193
    .local v7, "$i$a$-runCatching-ArtRepository$pickCoverIn$1":I
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    .end local v0    # "$this$pickCoverIn_u24lambda_u2418":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v7    # "$i$a$-runCatching-ArtRepository$pickCoverIn$1":I
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    move-object v0, v3

    :cond_7
    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 199
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v3, 0x0

    .line 193
    .local v3, "$i$a$-let-ArtRepository$pickCoverIn$2":I
    return-object v0

    .line 195
    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v3    # "$i$a$-let-ArtRepository$pickCoverIn$2":I
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "hit":Ljava/io/File;
    :cond_8
    return-object v3
.end method

.method private final setRevision(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 55
    iget-object v0, p0, Lcom/multitrack/app/player/data/ArtRepository;->revision$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 203
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 204
    nop

    .line 55
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final sidecarBitmap(Lcom/multitrack/app/player/data/SongEntity;)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 175
    new-instance v0, Lcom/multitrack/app/player/data/ScanSettingsStore;

    iget-object v1, p0, Lcom/multitrack/app/player/data/ArtRepository;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/data/ScanSettingsStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/ScanSettingsStore;->load()Lcom/multitrack/app/player/data/ScanSettingsStore$Options;

    move-result-object v0

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/ScanSettingsStore$Options;->getFolderCovers()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 176
    :cond_0
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v2, "content://"

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v0, v2, v3, v4, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v1

    .line 177
    :cond_1
    const/4 v0, 0x0

    .local v0, "dir":Ljava/lang/Object;
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/multitrack/app/player/data/ArtRepository;

    .line 199
    .local v2, "$this$sidecarBitmap_u24lambda_u2413":Lcom/multitrack/app/player/data/ArtRepository;
    const/4 v5, 0x0

    .line 177
    .local v5, "$i$a$-runCatching-ArtRepository$sidecarBitmap$dir$1":I
    new-instance v6, Ljava/io/File;

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    .end local v2    # "$this$sidecarBitmap_u24lambda_u2413":Lcom/multitrack/app/player/data/ArtRepository;
    .end local v5    # "$i$a$-runCatching-ArtRepository$sidecarBitmap$dir$1":I
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_0
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v2, v1

    :cond_2
    check-cast v2, Ljava/io/File;

    if-nez v2, :cond_3

    return-object v1

    :cond_3
    move-object v0, v2

    .line 178
    nop

    :goto_1
    if-ge v3, v4, :cond_6

    move v2, v3

    .local v2, "it":I
    const/4 v5, 0x0

    .line 179
    .local v5, "$i$a$-repeat-ArtRepository$sidecarBitmap$1":I
    invoke-direct {p0, v0}, Lcom/multitrack/app/player/data/ArtRepository;->pickCoverIn(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_4

    move-object v1, v6

    .line 199
    .local v1, "it":Landroid/graphics/Bitmap;
    const/4 v3, 0x0

    .line 179
    .local v3, "$i$a$-let-ArtRepository$sidecarBitmap$1$1":I
    return-object v1

    .line 180
    .end local v1    # "it":Landroid/graphics/Bitmap;
    .end local v3    # "$i$a$-let-ArtRepository$sidecarBitmap$1$1":I
    :cond_4
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_5

    return-object v1

    :cond_5
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v0, v6

    .line 181
    nop

    .line 178
    .end local v2    # "it":I
    .end local v5    # "$i$a$-repeat-ArtRepository$sidecarBitmap$1":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 182
    :cond_6
    return-object v1
.end method


# virtual methods
.method public final artFor(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 59
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/multitrack/app/player/data/ArtRepository$artFor$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 76
    return-object v0
.end method

.method public final getRevision()I
    .locals 3

    .line 55
    iget-object v0, p0, Lcom/multitrack/app/player/data/ArtRepository;->revision$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 202
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 55
    return v0
.end method

.method public final invalidate(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "songId"    # J
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 79
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/multitrack/app/player/data/ArtRepository$invalidate$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;JLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 86
    return-object v0
.end method

.method public final invalidateAll(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;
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

    .line 92
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/multitrack/app/player/data/ArtRepository$invalidateAll$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 101
    return-object v0
.end method

.method public final setCustomCover(JLandroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p1, "songId"    # J
    .param p3, "uri"    # Landroid/net/Uri;
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 104
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    move-object v3, p3

    move-wide v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/data/ArtRepository$setCustomCover$2;-><init>(Lcom/multitrack/app/player/data/ArtRepository;Landroid/net/Uri;JLkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v7, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 127
    return-object v0
.end method
