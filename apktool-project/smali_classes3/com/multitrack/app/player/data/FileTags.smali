.class public final Lcom/multitrack/app/player/data/FileTags;
.super Ljava/lang/Object;
.source "FileTags.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/data/FileTags$Tags;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFileTags.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FileTags.kt\ncom/multitrack/app/player/data/FileTags\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,48:1\n1#2:49\n643#3,5:50\n*S KotlinDebug\n*F\n+ 1 FileTags.kt\ncom/multitrack/app/player/data/FileTags\n*L\n34#1:50,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u0007B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u0006\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/FileTags;",
        "",
        "()V",
        "read",
        "Lcom/multitrack/app/player/data/FileTags$Tags;",
        "path",
        "",
        "Tags",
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

.field public static final INSTANCE:Lcom/multitrack/app/player/data/FileTags;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/data/FileTags;

    invoke-direct {v0}, Lcom/multitrack/app/player/data/FileTags;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/data/FileTags;->INSTANCE:Lcom/multitrack/app/player/data/FileTags;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final read$lambda$3$i(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/Integer;
    .locals 7
    .param p0, "$this_runCatching"    # Lcom/multitrack/app/player/data/FileTags;
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "k"    # Lorg/jaudiotagger/tag/FieldKey;

    .line 34
    invoke-static {p0, p1, p2}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .local v0, "$this$takeWhile$iv":Ljava/lang/String;
    const/4 v1, 0x0

    .line 50
    .local v1, "$i$f$takeWhile":I
    const/4 v2, 0x0

    .local v2, "index$iv":I
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_1

    .line 51
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .local v4, "it":C
    const/4 v5, 0x0

    .line 34
    .local v5, "$i$a$-takeWhile-FileTags$read$1$i$1":I
    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    .line 51
    .end local v4    # "it":C
    .end local v5    # "$i$a$-takeWhile-FileTags$read$1$i$1":I
    if-nez v6, :cond_0

    .line 52
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "substring(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v3

    goto :goto_1

    .line 50
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    .end local v2    # "index$iv":I
    :cond_1
    nop

    .line 34
    .end local v0    # "$this$takeWhile$iv":Ljava/lang/String;
    .end local v1    # "$i$f$takeWhile":I
    :goto_1
    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    return-object v0
.end method

.method private static final read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;
    .locals 9
    .param p0, "$this_runCatching"    # Lcom/multitrack/app/player/data/FileTags;
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "k"    # Lorg/jaudiotagger/tag/FieldKey;

    .line 31
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    .local v1, "$this$read_u24lambda_u243_u24s_u24lambda_u241":Lcom/multitrack/app/player/data/FileTags;
    const/4 v2, 0x0

    .line 32
    .local v2, "$i$a$-runCatching-FileTags$read$1$s$1":I
    invoke-interface {p1, p2}, Lorg/jaudiotagger/tag/Tag;->getFirst(Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    move-object v4, v3

    .line 49
    .local v4, "it":Ljava/lang/String;
    const/4 v5, 0x0

    .line 32
    .local v5, "$i$a$-takeIf-FileTags$read$1$s$1$1":I
    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-lez v6, :cond_0

    move v6, v8

    goto :goto_0

    :cond_0
    move v6, v7

    :goto_0
    if-eqz v6, :cond_1

    const-string v6, "<unknown>"

    invoke-static {v4, v6, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_1

    move v7, v8

    .end local v4    # "it":Ljava/lang/String;
    .end local v5    # "$i$a$-takeIf-FileTags$read$1$s$1$1":I
    :cond_1
    if-eqz v7, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v0

    .line 31
    .end local v1    # "$this$read_u24lambda_u243_u24s_u24lambda_u241":Lcom/multitrack/app/player/data/FileTags;
    .end local v2    # "$i$a$-runCatching-FileTags$read$1$s$1":I
    :goto_1
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 33
    :goto_2
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    move-object v0, v1

    :goto_3
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final read(Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;
    .locals 16
    .param p1, "path"    # Ljava/lang/String;

    move-object/from16 v1, p1

    const-string v0, "path"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    const/4 v2, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/multitrack/app/player/data/FileTags;

    .local v0, "$this$read_u24lambda_u243":Lcom/multitrack/app/player/data/FileTags;
    const/4 v3, 0x0

    .line 30
    .local v3, "$i$a$-runCatching-FileTags$read$1":I
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/jaudiotagger/audio/AudioFileIO;->read(Ljava/io/File;)Lorg/jaudiotagger/audio/AudioFile;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/AudioFile;->getTag()Lorg/jaudiotagger/tag/Tag;

    move-result-object v4

    if-nez v4, :cond_0

    move-object v15, v2

    goto :goto_0

    :cond_0
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 35
    .local v4, "tag":Lorg/jaudiotagger/tag/Tag;
    new-instance v15, Lcom/multitrack/app/player/data/FileTags$Tags;

    .line 36
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->TITLE:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v6

    .line 37
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->ARTIST:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v7

    .line 38
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->ALBUM:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v8

    .line 39
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->ALBUM_ARTIST:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v9

    .line 40
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->COMPOSER:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v10

    .line 41
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->GENRE:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$s(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v11

    .line 42
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->YEAR:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$i(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/Integer;

    move-result-object v12

    .line 43
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$i(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/Integer;

    move-result-object v13

    .line 44
    sget-object v5, Lorg/jaudiotagger/tag/FieldKey;->DISC_NO:Lorg/jaudiotagger/tag/FieldKey;

    invoke-static {v0, v4, v5}, Lcom/multitrack/app/player/data/FileTags;->read$lambda$3$i(Lcom/multitrack/app/player/data/FileTags;Lorg/jaudiotagger/tag/Tag;Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/Integer;

    move-result-object v14

    .line 35
    move-object v5, v15

    invoke-direct/range {v5 .. v14}, Lcom/multitrack/app/player/data/FileTags$Tags;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    .line 29
    .end local v0    # "$this$read_u24lambda_u243":Lcom/multitrack/app/player/data/FileTags;
    .end local v3    # "$i$a$-runCatching-FileTags$read$1":I
    .end local v4    # "tag":Lorg/jaudiotagger/tag/Tag;
    :goto_0
    invoke-static {v15}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 46
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    move-object v2, v0

    :goto_2
    check-cast v2, Lcom/multitrack/app/player/data/FileTags$Tags;

    return-object v2
.end method
