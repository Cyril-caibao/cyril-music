.class public final Lcom/multitrack/app/player/data/LyricsRepository;
.super Ljava/lang/Object;
.source "LyricsRepository.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/data/LyricsRepository$Companion;,
        Lcom/multitrack/app/player/data/LyricsRepository$Line;,
        Lcom/multitrack/app/player/data/LyricsRepository$Stanza;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLyricsRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LyricsRepository.kt\ncom/multitrack/app/player/data/LyricsRepository\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,166:1\n1#2:167\n1282#3,2:168\n1282#3,2:170\n1002#4,2:172\n*S KotlinDebug\n*F\n+ 1 LyricsRepository.kt\ncom/multitrack/app/player/data/LyricsRepository\n*L\n54#1:168,2\n56#1:170,2\n121#1:172,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0007\u0018\u0000  2\u00020\u0001:\u0003 !\"B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u001c\u0010\r\u001a\u00020\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\u0010\u001a\u00020\u0007J\u0018\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00082\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\"\u0010\u0014\u001a\u0016\u0012\u0004\u0012\u00020\t \u0015*\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00080\u00082\u0006\u0010\u0016\u001a\u00020\u0007J\u001c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\u0012\u001a\u00020\u0013H\u0086@\u00a2\u0006\u0002\u0010\u0017J\u0016\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\u0019\u001a\u00020\u001aH\u0002J\u0018\u0010\u001b\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00082\u0006\u0010\u001c\u001a\u00020\u001dH\u0002J\u0012\u0010\u001e\u001a\u0004\u0018\u00010\u001d2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u0018\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00082\u0006\u0010\u0012\u001a\u00020\u0013H\u0002R \u0010\u0005\u001a\u0014\u0012\u0004\u0012\u00020\u0007\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\t0\u00080\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/LyricsRepository;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "cache",
        "Landroid/util/LruCache;",
        "",
        "",
        "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
        "empty",
        "ts",
        "Lkotlin/text/Regex;",
        "currentIndex",
        "",
        "lines",
        "positionMs",
        "embedded",
        "song",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "invalidate",
        "kotlin.jvm.PlatformType",
        "songId",
        "(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parse",
        "text",
        "",
        "parseOf",
        "f",
        "Ljava/io/File;",
        "realFile",
        "sidecar",
        "Companion",
        "Line",
        "Stanza",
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

.field public static final Companion:Lcom/multitrack/app/player/data/LyricsRepository$Companion;


# instance fields
.field private final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;>;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final empty:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;"
        }
    .end annotation
.end field

.field private final ts:Lkotlin/text/Regex;


# direct methods
.method public static synthetic $r8$lambda$9qWoA6MIM0fXjkYeyFH9Pfku9hg(Ljava/io/File;)Z
    .locals 0

    invoke-static {p0}, Lcom/multitrack/app/player/data/LyricsRepository;->sidecar$lambda$1(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/data/LyricsRepository$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/data/LyricsRepository$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/player/data/LyricsRepository;->Companion:Lcom/multitrack/app/player/data/LyricsRepository$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/data/LyricsRepository;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/player/data/LyricsRepository;->context:Landroid/content/Context;

    .line 28
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/LyricsRepository;->cache:Landroid/util/LruCache;

    .line 29
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/multitrack/app/player/data/LyricsRepository;->empty:Ljava/util/List;

    .line 89
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\\[(\\d{1,3}):(\\d{1,2})(?:[.:](\\d{1,3}))?]"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/LyricsRepository;->ts:Lkotlin/text/Regex;

    .line 16
    return-void
.end method

.method public static final synthetic access$embedded(Lcom/multitrack/app/player/data/LyricsRepository;Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/LyricsRepository;
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 16
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/LyricsRepository;->embedded(Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getCache$p(Lcom/multitrack/app/player/data/LyricsRepository;)Landroid/util/LruCache;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/LyricsRepository;

    .line 16
    iget-object v0, p0, Lcom/multitrack/app/player/data/LyricsRepository;->cache:Landroid/util/LruCache;

    return-object v0
.end method

.method public static final synthetic access$getEmpty$p(Lcom/multitrack/app/player/data/LyricsRepository;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/LyricsRepository;

    .line 16
    iget-object v0, p0, Lcom/multitrack/app/player/data/LyricsRepository;->empty:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$sidecar(Lcom/multitrack/app/player/data/LyricsRepository;Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/LyricsRepository;
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 16
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/LyricsRepository;->sidecar(Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final embedded(Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;
    .locals 6
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/cyril/app/CyrTag;->lyricsFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_cyr_lyr_orig_404

    invoke-direct {p0, v0}, Lcom/multitrack/app/player/data/LyricsRepository;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_cyr_lyr_orig_404
    .line 69
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/LyricsRepository;->realFile(Lcom/multitrack/app/player/data/SongEntity;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 70
    .local v0, "f":Ljava/io/File;
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 71
    :cond_1
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/multitrack/app/player/data/LyricsRepository;

    .local v2, "$this$embedded_u24lambda_u246":Lcom/multitrack/app/player/data/LyricsRepository;
    const/4 v3, 0x0

    .line 72
    .local v3, "$i$a$-runCatching-LyricsRepository$embedded$raw$1":I
    invoke-static {v0}, Lorg/jaudiotagger/audio/AudioFileIO;->read(Ljava/io/File;)Lorg/jaudiotagger/audio/AudioFile;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/AudioFile;->getTag()Lorg/jaudiotagger/tag/Tag;

    move-result-object v4

    if-eqz v4, :cond_2

    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->LYRICS:Lorg/jaudiotagger/tag/FieldKey;

    invoke-interface {v4, v5}, Lorg/jaudiotagger/tag/Tag;->getFirst(Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_2
    move-object v4, v1

    .line 71
    .end local v2    # "$this$embedded_u24lambda_u246":Lcom/multitrack/app/player/data/LyricsRepository;
    .end local v3    # "$i$a$-runCatching-LyricsRepository$embedded$raw$1":I
    :goto_0
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 73
    :goto_1
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v2, v1

    :cond_3
    check-cast v2, Ljava/lang/String;

    .line 71
    nop

    .line 74
    .local v2, "raw":Ljava/lang/String;
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_5

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v3, 0x1

    :goto_3
    if-eqz v3, :cond_6

    return-object v1

    .line 75
    :cond_6
    invoke-direct {p0, v2}, Lcom/multitrack/app/player/data/LyricsRepository;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method private final parse(Ljava/lang/String;)Ljava/util/List;
    .locals 24
    .param p1, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;"
        }
    .end annotation

    .line 92
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 93
    .local v1, "out":Ljava/util/ArrayList;
    const/4 v2, 0x0

    .line 94
    .local v2, "sawTime":Z
    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "\r"

    const-string v5, ""

    const/4 v6, 0x0

    move-object/from16 v3, p1

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    new-array v5, v3, [C

    const/4 v10, 0x0

    const/16 v11, 0xa

    aput-char v11, v5, v10

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 95
    .local v5, "rawLine":Ljava/lang/String;
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 96
    .local v6, "line":Ljava/lang/String;
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_0

    move v7, v3

    goto :goto_1

    :cond_0
    move v7, v10

    :goto_1
    if-nez v7, :cond_9

    .line 97
    iget-object v7, v0, Lcom/multitrack/app/player/data/LyricsRepository;->ts:Lkotlin/text/Regex;

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x2

    const/4 v12, 0x0

    invoke-static {v7, v8, v10, v9, v12}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-static {v7}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v7

    .line 98
    .local v7, "stamps":Ljava/util/List;
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    iget-object v13, v0, Lcom/multitrack/app/player/data/LyricsRepository;->ts:Lkotlin/text/Regex;

    const-string v14, ""

    invoke-virtual {v13, v8, v14}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 99
    .local v8, "body":Ljava/lang/String;
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_3

    .line 101
    const-string v13, "["

    invoke-static {v6, v13, v10, v9, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    const-string v13, "]"

    invoke-static {v6, v13, v10, v9, v12}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    goto :goto_2

    :cond_1
    move-object/from16 v23, v4

    goto/16 :goto_8

    .line 102
    :cond_2
    :goto_2
    new-instance v9, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    const-wide/16 v12, -0x1

    invoke-direct {v9, v12, v13, v6}, Lcom/multitrack/app/player/data/LyricsRepository$Line;-><init>(JLjava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v23, v4

    goto/16 :goto_8

    .line 104
    :cond_3
    const/4 v2, 0x1

    .line 105
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkotlin/text/MatchResult;

    .line 106
    .local v13, "m":Lkotlin/text/MatchResult;
    invoke-interface {v13}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v14

    const-wide/16 v15, 0x0

    if-eqz v14, :cond_4

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    goto :goto_4

    :cond_4
    move-wide/from16 v17, v15

    .line 107
    .local v17, "mm":J
    :goto_4
    invoke-interface {v13}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v14

    if-eqz v14, :cond_5

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v19

    goto :goto_5

    :cond_5
    move-wide/from16 v19, v15

    .line 108
    .local v19, "ss":J
    :goto_5
    invoke-interface {v13}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v14

    const/4 v9, 0x3

    invoke-interface {v14, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .local v14, "g":Ljava/lang/String;
    const/16 v21, 0x0

    .line 109
    .local v21, "$i$a$-let-LyricsRepository$parse$frac$1":I
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v22

    packed-switch v22, :pswitch_data_0

    .line 113
    move-object/from16 v23, v4

    invoke-static {v14, v9}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v15

    goto :goto_6

    .line 112
    :pswitch_0
    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v15

    move-object/from16 v23, v4

    int-to-long v3, v11

    mul-long/2addr v15, v3

    goto :goto_6

    .line 111
    :pswitch_1
    move-object/from16 v23, v4

    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    const/16 v9, 0x64

    int-to-long v10, v9

    mul-long v15, v3, v10

    goto :goto_6

    .line 110
    :pswitch_2
    move-object/from16 v23, v4

    .line 109
    :goto_6
    nop

    .line 108
    .end local v14    # "g":Ljava/lang/String;
    .end local v21    # "$i$a$-let-LyricsRepository$parse$frac$1":I
    move-wide v3, v15

    .line 116
    .local v3, "frac":J
    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_6

    const/4 v9, 0x1

    goto :goto_7

    :cond_6
    const/4 v9, 0x0

    :goto_7
    if-eqz v9, :cond_7

    new-instance v9, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    const v10, 0xea60

    int-to-long v10, v10

    mul-long v10, v10, v17

    const/16 v14, 0x3e8

    int-to-long v14, v14

    mul-long v14, v14, v19

    add-long/2addr v10, v14

    add-long/2addr v10, v3

    invoke-direct {v9, v10, v11, v8}, Lcom/multitrack/app/player/data/LyricsRepository$Line;-><init>(JLjava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    move-object/from16 v4, v23

    const/4 v3, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/16 v11, 0xa

    goto/16 :goto_3

    .line 105
    .end local v3    # "frac":J
    .end local v13    # "m":Lkotlin/text/MatchResult;
    .end local v17    # "mm":J
    .end local v19    # "ss":J
    :cond_8
    move-object/from16 v23, v4

    const/4 v3, 0x1

    const/4 v10, 0x0

    const/16 v11, 0xa

    goto/16 :goto_0

    .line 96
    .end local v7    # "stamps":Ljava/util/List;
    .end local v8    # "body":Ljava/lang/String;
    :cond_9
    move-object/from16 v23, v4

    .line 94
    .end local v5    # "rawLine":Ljava/lang/String;
    .end local v6    # "line":Ljava/lang/String;
    :goto_8
    move-object/from16 v4, v23

    const/4 v3, 0x1

    const/4 v10, 0x0

    const/16 v11, 0xa

    goto/16 :goto_0

    .line 121
    :cond_a
    if-eqz v2, :cond_c

    move-object v3, v1

    check-cast v3, Ljava/util/List;

    .local v3, "$this$sortBy$iv":Ljava/util/List;
    const/4 v4, 0x0

    .line 172
    .local v4, "$i$f$sortBy":I
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_b

    new-instance v5, Lcom/multitrack/app/player/data/LyricsRepository$parse$$inlined$sortBy$1;

    invoke-direct {v5}, Lcom/multitrack/app/player/data/LyricsRepository$parse$$inlined$sortBy$1;-><init>()V

    check-cast v5, Ljava/util/Comparator;

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 173
    :cond_b
    nop

    .end local v3    # "$this$sortBy$iv":Ljava/util/List;
    .end local v4    # "$i$f$sortBy":I
    goto :goto_9

    .line 121
    :cond_c
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    iget-object v3, v0, Lcom/multitrack/app/player/data/LyricsRepository;->empty:Ljava/util/List;

    return-object v3

    .line 122
    :cond_d
    :goto_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    iget-object v3, v0, Lcom/multitrack/app/player/data/LyricsRepository;->empty:Ljava/util/List;

    goto :goto_a

    :cond_e
    move-object v3, v1

    check-cast v3, Ljava/util/List;

    :goto_a
    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final parseOf(Ljava/io/File;)Ljava/util/List;
    .locals 7
    .param p1, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;"
        }
    .end annotation

    .line 64
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/multitrack/app/player/data/LyricsRepository;

    .line 167
    .local v2, "$this$parseOf_u24lambda_u244":Lcom/multitrack/app/player/data/LyricsRepository;
    const/4 v3, 0x0

    .line 64
    .local v3, "$i$a$-runCatching-LyricsRepository$parseOf$text$1":I
    invoke-static {p1, v1, v0, v1}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .end local v2    # "$this$parseOf_u24lambda_u244":Lcom/multitrack/app/player/data/LyricsRepository;
    .end local v3    # "$i$a$-runCatching-LyricsRepository$parseOf$text$1":I
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_0
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v2, v1

    :cond_0
    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_1

    return-object v1

    .line 65
    .local v2, "text":Ljava/lang/String;
    :cond_1
    invoke-direct {p0, v2}, Lcom/multitrack/app/player/data/LyricsRepository;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    move-object v4, v3

    .line 167
    .local v4, "it":Ljava/util/List;
    const/4 v5, 0x0

    .line 65
    .local v5, "$i$a$-takeIf-LyricsRepository$parseOf$1":I
    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    xor-int/2addr v0, v6

    .end local v4    # "it":Ljava/util/List;
    .end local v5    # "$i$a$-takeIf-LyricsRepository$parseOf$1":I
    if-eqz v0, :cond_2

    move-object v1, v3

    :cond_2
    return-object v1
.end method

.method private final realFile(Lcom/multitrack/app/player/data/SongEntity;)Ljava/io/File;
    .locals 11
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 80
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content://"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 81
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/player/data/LyricsRepository;

    .line 167
    .local v0, "$this$realFile_u24lambda_u247":Lcom/multitrack/app/player/data/LyricsRepository;
    const/4 v1, 0x0

    .line 81
    .local v1, "$i$a$-runCatching-LyricsRepository$realFile$uri$1":I
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .end local v0    # "$this$realFile_u24lambda_u247":Lcom/multitrack/app/player/data/LyricsRepository;
    .end local v1    # "$i$a$-runCatching-LyricsRepository$realFile$uri$1":I
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, v4

    :cond_1
    move-object v6, v0

    check-cast v6, Landroid/net/Uri;

    if-nez v6, :cond_2

    return-object v4

    .line 82
    .local v6, "uri":Landroid/net/Uri;
    :cond_2
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/player/data/LyricsRepository;

    .local v0, "$this$realFile_u24lambda_u2410":Lcom/multitrack/app/player/data/LyricsRepository;
    const/4 v1, 0x0

    .line 85
    .local v1, "$i$a$-runCatching-LyricsRepository$realFile$1":I
    nop

    .line 83
    iget-object v3, v0, Lcom/multitrack/app/player/data/LyricsRepository;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 84
    const/4 v3, 0x1

    new-array v7, v3, [Ljava/lang/String;

    const-string v3, "_data"

    aput-object v3, v7, v2

    .line 83
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 85
    if-eqz v3, :cond_4

    .line 83
    check-cast v3, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 85
    :try_start_2
    move-object v5, v3

    check-cast v5, Landroid/database/Cursor;

    .line 167
    .local v5, "c":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 85
    .local v7, "$i$a$-use-LyricsRepository$realFile$1$1":I
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v5, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 167
    .local v2, "it":Ljava/lang/String;
    const/4 v8, 0x0

    .line 85
    .local v8, "$i$a$-let-LyricsRepository$realFile$1$1$1":I
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v2    # "it":Ljava/lang/String;
    .end local v8    # "$i$a$-let-LyricsRepository$realFile$1$1$1":I
    goto :goto_1

    :cond_3
    move-object v9, v4

    .end local v5    # "c":Landroid/database/Cursor;
    .end local v7    # "$i$a$-use-LyricsRepository$realFile$1$1":I
    :goto_1
    :try_start_3
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_1
    move-exception v2

    .end local v0    # "$this$realFile_u24lambda_u2410":Lcom/multitrack/app/player/data/LyricsRepository;
    .end local v1    # "$i$a$-runCatching-LyricsRepository$realFile$1":I
    .end local v6    # "uri":Landroid/net/Uri;
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .restart local v0    # "$this$realFile_u24lambda_u2410":Lcom/multitrack/app/player/data/LyricsRepository;
    .restart local v1    # "$i$a$-runCatching-LyricsRepository$realFile$1":I
    .restart local v6    # "uri":Landroid/net/Uri;
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :catchall_2
    move-exception v5

    :try_start_5
    invoke-static {v3, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v6    # "uri":Landroid/net/Uri;
    .end local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    throw v5

    .restart local v6    # "uri":Landroid/net/Uri;
    .restart local p1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :cond_4
    move-object v9, v4

    .line 82
    .end local v0    # "$this$realFile_u24lambda_u2410":Lcom/multitrack/app/player/data/LyricsRepository;
    .end local v1    # "$i$a$-runCatching-LyricsRepository$realFile$1":I
    :goto_2
    invoke-static {v9}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 86
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move-object v4, v0

    :goto_4
    check-cast v4, Ljava/io/File;

    .line 82
    return-object v4
.end method

.method private final sidecar(Lcom/multitrack/app/player/data/SongEntity;)Ljava/util/List;
    .locals 17
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;"
        }
    .end annotation

    .line 41
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Lcom/multitrack/app/player/data/LyricsRepository;->realFile(Lcom/multitrack/app/player/data/SongEntity;)Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 42
    .local v1, "src":Ljava/io/File;
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_1

    return-object v2

    .line 43
    .local v3, "parent":Ljava/io/File;
    :cond_1
    invoke-static {v1}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 44
    .local v4, "base":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2e

    const/4 v7, 0x2

    invoke-static {v5, v6, v2, v7, v2}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 46
    .local v5, "title":Ljava/lang/String;
    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".lrc"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    aput-object v8, v6, v10

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x1

    aput-object v8, v6, v11

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 47
    .local v6, "names":Ljava/util/List;
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 48
    .local v8, "n":Ljava/lang/String;
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 49
    .local v9, "f":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    const-wide/16 v14, 0x1

    cmp-long v14, v14, v12

    if-gtz v14, :cond_3

    const-wide/32 v14, 0x1e8481

    cmp-long v12, v12, v14

    if-gez v12, :cond_3

    move v12, v11

    goto :goto_0

    :cond_3
    move v12, v10

    :goto_0
    if-eqz v12, :cond_2

    invoke-direct {v0, v9}, Lcom/multitrack/app/player/data/LyricsRepository;->parseOf(Ljava/io/File;)Ljava/util/List;

    move-result-object v12

    if-eqz v12, :cond_2

    move-object v2, v12

    .line 167
    .local v2, "it":Ljava/util/List;
    const/4 v7, 0x0

    .line 49
    .local v7, "$i$a$-let-LyricsRepository$sidecar$1":I
    return-object v2

    .line 51
    .end local v2    # "it":Ljava/util/List;
    .end local v7    # "$i$a$-let-LyricsRepository$sidecar$1":I
    .end local v8    # "n":Ljava/lang/String;
    .end local v9    # "f":Ljava/io/File;
    :cond_4
    new-instance v7, Lcom/multitrack/app/player/data/LyricsRepository$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/multitrack/app/player/data/LyricsRepository$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v3, v7}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v7

    if-nez v7, :cond_5

    .line 53
    return-object v2

    .line 54
    .local v7, "lrcFiles":[Ljava/io/File;
    :cond_5
    move-object v8, v7

    .local v8, "$this$firstOrNull$iv":[Ljava/lang/Object;
    const/4 v9, 0x0

    .line 168
    .local v9, "$i$f$firstOrNull":I
    array-length v12, v8

    move v13, v10

    :goto_1
    if-ge v13, v12, :cond_9

    aget-object v14, v8, v13

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "it":Ljava/io/File;
    const/16 v16, 0x0

    .line 55
    .local v16, "$i$a$-firstOrNull-LyricsRepository$sidecar$hit$1":I
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v15}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v4, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_7

    invoke-static {v15}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v5, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_6

    goto :goto_2

    :cond_6
    const/4 v10, 0x0

    goto :goto_3

    :cond_7
    :goto_2
    move v10, v11

    .line 168
    .end local v15    # "it":Ljava/io/File;
    .end local v16    # "$i$a$-firstOrNull-LyricsRepository$sidecar$hit$1":I
    :goto_3
    if-eqz v10, :cond_8

    goto :goto_4

    .end local v14    # "element$iv":Ljava/lang/Object;
    :cond_8
    add-int/lit8 v13, v13, 0x1

    const/4 v10, 0x0

    goto :goto_1

    .line 169
    :cond_9
    move-object v14, v2

    .line 54
    .end local v8    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    .end local v9    # "$i$f$firstOrNull":I
    :goto_4
    if-nez v14, :cond_e

    .line 56
    move-object v8, v7

    .restart local v8    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    const/4 v9, 0x0

    .line 170
    .restart local v9    # "$i$f$firstOrNull":I
    array-length v10, v8

    const/4 v12, 0x0

    :goto_5
    if-ge v12, v10, :cond_d

    aget-object v13, v8, v12

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    .local v14, "it":Ljava/io/File;
    const/4 v15, 0x0

    .line 58
    .local v15, "$i$a$-firstOrNull-LyricsRepository$sidecar$hit$2":I
    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v14}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v2, v16

    check-cast v2, Ljava/lang/CharSequence;

    move-object/from16 v16, v1

    .end local v1    # "src":Ljava/io/File;
    .local v16, "src":Ljava/io/File;
    move-object v1, v5

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v2, v1, v11}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getName(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v11}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    goto :goto_7

    :cond_b
    :goto_6
    move v1, v11

    .line 170
    .end local v14    # "it":Ljava/io/File;
    .end local v15    # "$i$a$-firstOrNull-LyricsRepository$sidecar$hit$2":I
    :goto_7
    if-eqz v1, :cond_c

    move-object v14, v13

    goto :goto_8

    .end local v13    # "element$iv":Ljava/lang/Object;
    :cond_c
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, v16

    const/4 v2, 0x0

    goto :goto_5

    .line 171
    .end local v16    # "src":Ljava/io/File;
    .restart local v1    # "src":Ljava/io/File;
    :cond_d
    move-object/from16 v16, v1

    .end local v1    # "src":Ljava/io/File;
    .restart local v16    # "src":Ljava/io/File;
    const/4 v14, 0x0

    .line 56
    .end local v8    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    .end local v9    # "$i$f$firstOrNull":I
    :goto_8
    nop

    .line 54
    if-nez v14, :cond_f

    .line 59
    const/4 v1, 0x0

    return-object v1

    .line 54
    .end local v16    # "src":Ljava/io/File;
    .restart local v1    # "src":Ljava/io/File;
    :cond_e
    move-object/from16 v16, v1

    .end local v1    # "src":Ljava/io/File;
    .restart local v16    # "src":Ljava/io/File;
    :cond_f
    move-object v1, v14

    .line 60
    .local v1, "hit":Ljava/io/File;
    invoke-direct {v0, v1}, Lcom/multitrack/app/player/data/LyricsRepository;->parseOf(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private static final sidecar$lambda$1(Ljava/io/File;)Z
    .locals 7
    .param p0, "f"    # Ljava/io/File;

    .line 52
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    cmp-long v0, v4, v2

    const/4 v4, 0x1

    if-gtz v0, :cond_0

    const-wide/32 v5, 0x1e8481

    cmp-long v0, v2, v5

    if-gez v0, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "lrc"

    invoke-static {v0, v2, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    move v1, v4

    :cond_1
    return v1
.end method


# virtual methods
.method public final currentIndex(Ljava/util/List;J)I
    .locals 6
    .param p1, "lines"    # Ljava/util/List;
    .param p2, "positionMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;J)I"
        }
    .end annotation

    const-string v0, "lines"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/LyricsRepository$Line;->getAtMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_1

    .line 128
    :cond_0
    const/4 v0, 0x0

    .line 129
    .local v0, "lo":I
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 130
    .local v1, "hi":I
    const/4 v2, -0x1

    .line 131
    .local v2, "ans":I
    :goto_0
    if-gt v0, v1, :cond_2

    .line 132
    add-int v3, v0, v1

    ushr-int/lit8 v3, v3, 0x1

    .line 133
    .local v3, "mid":I
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/LyricsRepository$Line;->getAtMs()J

    move-result-wide v4

    cmp-long v4, v4, p2

    if-gtz v4, :cond_1

    .line 134
    move v2, v3

    .line 135
    add-int/lit8 v0, v3, 0x1

    goto :goto_0

    .line 136
    :cond_1
    add-int/lit8 v1, v3, -0x1

    .end local v3    # "mid":I
    goto :goto_0

    .line 138
    :cond_2
    return v2

    .line 127
    .end local v0    # "lo":I
    .end local v1    # "hi":I
    .end local v2    # "ans":I
    :cond_3
    :goto_1
    const/4 v0, -0x1

    return v0
.end method

.method public final invalidate(J)Ljava/util/List;
    .locals 2
    .param p1, "songId"    # J

    # 4.0.71：歌词被修改/保存后立刻清掉特效缓存里的旧歌词
    invoke-static {v3, v4}, Lcom/cyril/app/CyrLyricFxBus;->invalidateAppLyricsById(J)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/multitrack/app/player/data/LyricsRepository;->cache:Landroid/util/LruCache;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final lines(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 31
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/multitrack/app/player/data/LyricsRepository$lines$2;-><init>(Lcom/multitrack/app/player/data/LyricsRepository;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    # 4.0.70：把歌词页同源解析结果同步给歌词特效总线（只读返回结果，不影响歌词页）
    if-eqz p1, :cyr_lfx_no_song

    move-object v1, v0

    invoke-static {p1, v1}, Lcom/cyril/app/CyrLyricFxBus;->setAppLyricsFromSong(Ljava/lang/Object;Ljava/lang/Object;)V

    :cyr_lfx_no_song
    .line 36
    return-object v0
.end method
