.class public final Lcom/multitrack/app/player/data/MediaScanner;
.super Ljava/lang/Object;
.source "MediaScanner.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/data/MediaScanner$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaScanner.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaScanner.kt\ncom/multitrack/app/player/data/MediaScanner\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,247:1\n1#2:248\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 12\u00020\u0001:\u00011B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\u001c\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u000eH\u0002J\u001a\u0010\u0012\u001a\u00020\u000b2\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u0014\u001a\u00020\u000bH\u0002J\u0012\u0010\u0015\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\u0017\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u0016\u001a\u00020\u0017H\u0002\u00a2\u0006\u0002\u0010\u001aJ\u0018\u0010\u001b\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0086@\u00a2\u0006\u0002\u0010\u001cJ\u0010\u0010\u001d\u001a\u00020\u00112\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0012\u0010\u001f\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\u0016\u0010 \u001a\u00020\u00112\u0006\u0010!\u001a\u00020\u0011H\u0082@\u00a2\u0006\u0002\u0010\"J\u0016\u0010#\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u000e2\u0006\u0010$\u001a\u00020%H\u0002J$\u0010&\u001a\u00020\'2\u0014\u0008\u0002\u0010(\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020*0)H\u0086@\u00a2\u0006\u0002\u0010+J\u0012\u0010,\u001a\u0004\u0018\u00010\u00112\u0006\u0010-\u001a\u00020.H\u0002J\u001a\u0010/\u001a\u00020\u000b2\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u000b2\u0006\u00100\u001a\u00020\u000bH\u0002R\u0016\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000cR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00062"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/MediaScanner;",
        "",
        "context",
        "Landroid/content/Context;",
        "songDao",
        "Lcom/multitrack/app/player/data/SongDao;",
        "folderDao",
        "Lcom/multitrack/app/player/data/FolderDao;",
        "(Landroid/content/Context;Lcom/multitrack/app/player/data/SongDao;Lcom/multitrack/app/player/data/FolderDao;)V",
        "COLS",
        "",
        "",
        "[Ljava/lang/String;",
        "buildFolders",
        "",
        "Lcom/multitrack/app/player/data/FolderEntity;",
        "songs",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "clean",
        "v",
        "fallback",
        "findSong",
        "uri",
        "Landroid/net/Uri;",
        "idFromUri",
        "",
        "(Landroid/net/Uri;)Ljava/lang/Long;",
        "importUri",
        "(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "mergeFileTags",
        "s",
        "pathOf",
        "persistOne",
        "song",
        "(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "queryMediaStore",
        "opts",
        "Lcom/multitrack/app/player/data/ScanSettingsStore$Options;",
        "scan",
        "",
        "onStep",
        "Lkotlin/Function1;",
        "",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "songFrom",
        "c",
        "Landroid/database/Cursor;",
        "titleOf",
        "path",
        "Companion",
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

.field public static final Companion:Lcom/multitrack/app/player/data/MediaScanner$Companion;

.field public static final UNKNOWN:Ljava/lang/String; = "\u672a\u77e5"


# instance fields
.field private final COLS:[Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private final folderDao:Lcom/multitrack/app/player/data/FolderDao;

.field private final songDao:Lcom/multitrack/app/player/data/SongDao;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/data/MediaScanner$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/data/MediaScanner$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/player/data/MediaScanner;->Companion:Lcom/multitrack/app/player/data/MediaScanner$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/data/MediaScanner;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/multitrack/app/player/data/SongDao;Lcom/multitrack/app/player/data/FolderDao;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "songDao"    # Lcom/multitrack/app/player/data/SongDao;
    .param p3, "folderDao"    # Lcom/multitrack/app/player/data/FolderDao;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "songDao"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderDao"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/multitrack/app/player/data/MediaScanner;->context:Landroid/content/Context;

    .line 22
    iput-object p2, p0, Lcom/multitrack/app/player/data/MediaScanner;->songDao:Lcom/multitrack/app/player/data/SongDao;

    .line 23
    iput-object p3, p0, Lcom/multitrack/app/player/data/MediaScanner;->folderDao:Lcom/multitrack/app/player/data/FolderDao;

    .line 184
    nop

    .line 185
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    .line 186
    const-string v1, "_data"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 185
    nop

    .line 187
    const-string v1, "title"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 185
    nop

    .line 188
    const-string v1, "artist"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 185
    nop

    .line 189
    const-string v1, "album"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 185
    nop

    .line 190
    const-string v1, "duration"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 185
    nop

    .line 191
    const-string v1, "_size"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 185
    nop

    .line 192
    const-string v1, "date_modified"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 185
    nop

    .line 193
    const-string v1, "date_added"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 185
    nop

    .line 194
    const-string v1, "track"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 185
    nop

    .line 195
    const-string v1, "year"

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 185
    nop

    .line 184
    iput-object v0, p0, Lcom/multitrack/app/player/data/MediaScanner;->COLS:[Ljava/lang/String;

    .line 20
    return-void
.end method

.method public static final synthetic access$buildFolders(Lcom/multitrack/app/player/data/MediaScanner;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;
    .param p1, "songs"    # Ljava/util/List;

    .line 20
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->buildFolders(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$findSong(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;)Lcom/multitrack/app/player/data/SongEntity;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;
    .param p1, "uri"    # Landroid/net/Uri;

    .line 20
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->findSong(Landroid/net/Uri;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getContext$p(Lcom/multitrack/app/player/data/MediaScanner;)Landroid/content/Context;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;

    .line 20
    iget-object v0, p0, Lcom/multitrack/app/player/data/MediaScanner;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static final synthetic access$getFolderDao$p(Lcom/multitrack/app/player/data/MediaScanner;)Lcom/multitrack/app/player/data/FolderDao;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;

    .line 20
    iget-object v0, p0, Lcom/multitrack/app/player/data/MediaScanner;->folderDao:Lcom/multitrack/app/player/data/FolderDao;

    return-object v0
.end method

.method public static final synthetic access$getSongDao$p(Lcom/multitrack/app/player/data/MediaScanner;)Lcom/multitrack/app/player/data/SongDao;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;

    .line 20
    iget-object v0, p0, Lcom/multitrack/app/player/data/MediaScanner;->songDao:Lcom/multitrack/app/player/data/SongDao;

    return-object v0
.end method

.method public static final synthetic access$mergeFileTags(Lcom/multitrack/app/player/data/MediaScanner;Lcom/multitrack/app/player/data/SongEntity;)Lcom/multitrack/app/player/data/SongEntity;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;
    .param p1, "s"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 20
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->mergeFileTags(Lcom/multitrack/app/player/data/SongEntity;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$pathOf(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;
    .param p1, "uri"    # Landroid/net/Uri;

    .line 20
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->pathOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$persistOne(Lcom/multitrack/app/player/data/MediaScanner;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/player/data/MediaScanner;->persistOne(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$queryMediaStore(Lcom/multitrack/app/player/data/MediaScanner;Lcom/multitrack/app/player/data/ScanSettingsStore$Options;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/MediaScanner;
    .param p1, "opts"    # Lcom/multitrack/app/player/data/ScanSettingsStore$Options;

    .line 20
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->queryMediaStore(Lcom/multitrack/app/player/data/ScanSettingsStore$Options;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final buildFolders(Ljava/util/List;)Ljava/util/List;
    .locals 18
    .param p1, "songs"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;"
        }
    .end annotation

    .line 203
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 206
    .local v0, "map":Ljava/util/LinkedHashMap;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getAbsolutePath(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    new-array v2, v2, [C

    const/4 v3, 0x0

    const/16 v4, 0x2f

    aput-char v4, v2, v3

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v1

    .line 207
    .local v1, "root":Ljava/lang/String;
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/player/data/SongEntity;

    .line 208
    .local v5, "s":Lcom/multitrack/app/player/data/SongEntity;
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-static {v6, v4, v7}, Lkotlin/text/StringsKt;->substringBeforeLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 209
    .local v6, "dir":Ljava/lang/String;
    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static {v6, v1, v3, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 210
    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v11

    if-le v10, v11, :cond_1

    invoke-virtual {v0, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    .line 211
    invoke-static {v6, v4, v7}, Lkotlin/text/StringsKt;->substringBeforeLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 212
    .local v10, "parent":Ljava/lang/String;
    move-object v15, v0

    check-cast v15, Ljava/util/Map;

    new-instance v14, Lcom/multitrack/app/player/data/FolderEntity;

    .line 213
    sget-object v11, Lcom/multitrack/app/player/data/MediaScanner;->Companion:Lcom/multitrack/app/player/data/MediaScanner$Companion;

    invoke-virtual {v11, v6}, Lcom/multitrack/app/player/data/MediaScanner$Companion;->folderIdOf(Ljava/lang/String;)J

    move-result-wide v12

    .line 214
    nop

    .line 215
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v11, v3, :cond_0

    const-wide/16 v16, 0x0

    goto :goto_2

    :cond_0
    sget-object v3, Lcom/multitrack/app/player/data/MediaScanner;->Companion:Lcom/multitrack/app/player/data/MediaScanner$Companion;

    invoke-virtual {v3, v10}, Lcom/multitrack/app/player/data/MediaScanner$Companion;->folderIdOf(Ljava/lang/String;)J

    move-result-wide v16

    .line 216
    :goto_2
    invoke-static {v6, v4, v9, v8, v9}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 212
    move-object v11, v14

    move-object v4, v14

    move-object v14, v6

    move-object v8, v15

    move-wide/from16 v15, v16

    move-object/from16 v17, v3

    invoke-direct/range {v11 .. v17}, Lcom/multitrack/app/player/data/FolderEntity;-><init>(JLjava/lang/String;JLjava/lang/String;)V

    invoke-interface {v8, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    move-object v6, v10

    const/4 v3, 0x0

    const/16 v4, 0x2f

    const/4 v8, 0x2

    .end local v10    # "parent":Ljava/lang/String;
    goto :goto_1

    .line 210
    :cond_1
    const/4 v3, 0x0

    const/16 v4, 0x2f

    goto :goto_0

    .line 209
    :cond_2
    const/4 v3, 0x0

    const/16 v4, 0x2f

    goto :goto_0

    .line 221
    .end local v5    # "s":Lcom/multitrack/app/player/data/SongEntity;
    .end local v6    # "dir":Ljava/lang/String;
    :cond_3
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    const-string v3, "<get-values>(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private final clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "v"    # Ljava/lang/String;
    .param p2, "fallback"    # Ljava/lang/String;

    .line 232
    if-eqz p1, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 233
    .local v0, "s":Ljava/lang/String;
    :goto_0
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    move v1, v2

    :goto_2
    if-nez v1, :cond_4

    const-string v1, "<unknown>"

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    move-object v1, v0

    goto :goto_4

    :cond_4
    :goto_3
    move-object v1, p2

    :goto_4
    return-object v1
.end method

.method private final findSong(Landroid/net/Uri;)Lcom/multitrack/app/player/data/SongEntity;
    .locals 13
    .param p1, "uri"    # Landroid/net/Uri;

    .line 130
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->idFromUri(Landroid/net/Uri;)Ljava/lang/Long;

    move-result-object v0

    .line 131
    .local v0, "id":Ljava/lang/Long;
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->pathOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 132
    .local v1, "path":Ljava/lang/String;
    nop

    .line 133
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    const-string v2, "_id = ?"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    goto :goto_0

    .line 134
    :cond_0
    if-eqz v1, :cond_4

    new-array v3, v3, [Ljava/lang/String;

    aput-object v1, v3, v2

    const-string v2, "_data = ?"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 132
    :goto_0
    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .local v3, "sel":Ljava/lang/String;
    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 137
    .local v2, "args":[Ljava/lang/String;
    :try_start_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v5, p0

    check-cast v5, Lcom/multitrack/app/player/data/MediaScanner;

    move-object v11, v5

    .local v11, "$this$findSong_u24lambda_u246":Lcom/multitrack/app/player/data/MediaScanner;
    const/4 v12, 0x0

    .line 139
    .local v12, "$i$a$-runCatching-MediaScanner$findSong$1":I
    nop

    .line 138
    iget-object v5, v11, Lcom/multitrack/app/player/data/MediaScanner;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v6, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-object v7, v11, Lcom/multitrack/app/player/data/MediaScanner;->COLS:[Ljava/lang/String;

    const/4 v10, 0x0

    move-object v8, v3

    move-object v9, v2

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 139
    if-eqz v5, :cond_2

    .line 138
    check-cast v5, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 139
    :try_start_1
    move-object v6, v5

    check-cast v6, Landroid/database/Cursor;

    .line 248
    .local v6, "c":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 139
    .local v7, "$i$a$-use-MediaScanner$findSong$1$1":I
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-direct {v11, v6}, Lcom/multitrack/app/player/data/MediaScanner;->songFrom(Landroid/database/Cursor;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_1
    move-object v8, v4

    .end local v6    # "c":Landroid/database/Cursor;
    .end local v7    # "$i$a$-use-MediaScanner$findSong$1$1":I
    :goto_1
    :try_start_2
    invoke-static {v5, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v6

    .end local v0    # "id":Ljava/lang/Long;
    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "args":[Ljava/lang/String;
    .end local v3    # "sel":Ljava/lang/String;
    .end local v11    # "$this$findSong_u24lambda_u246":Lcom/multitrack/app/player/data/MediaScanner;
    .end local v12    # "$i$a$-runCatching-MediaScanner$findSong$1":I
    .end local p1    # "uri":Landroid/net/Uri;
    :try_start_3
    throw v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "id":Ljava/lang/Long;
    .restart local v1    # "path":Ljava/lang/String;
    .restart local v2    # "args":[Ljava/lang/String;
    .restart local v3    # "sel":Ljava/lang/String;
    .restart local v11    # "$this$findSong_u24lambda_u246":Lcom/multitrack/app/player/data/MediaScanner;
    .restart local v12    # "$i$a$-runCatching-MediaScanner$findSong$1":I
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v7

    :try_start_4
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "id":Ljava/lang/Long;
    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "args":[Ljava/lang/String;
    .end local v3    # "sel":Ljava/lang/String;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v7

    .restart local v0    # "id":Ljava/lang/Long;
    .restart local v1    # "path":Ljava/lang/String;
    .restart local v2    # "args":[Ljava/lang/String;
    .restart local v3    # "sel":Ljava/lang/String;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_2
    move-object v8, v4

    .line 137
    .end local v11    # "$this$findSong_u24lambda_u246":Lcom/multitrack/app/player/data/MediaScanner;
    .end local v12    # "$i$a$-runCatching-MediaScanner$findSong$1":I
    :goto_2
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v5

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 140
    :goto_3
    invoke-static {v5}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_4

    :cond_3
    move-object v4, v5

    :goto_4
    check-cast v4, Lcom/multitrack/app/player/data/SongEntity;

    .line 137
    return-object v4

    .line 135
    .end local v2    # "args":[Ljava/lang/String;
    .end local v3    # "sel":Ljava/lang/String;
    :cond_4
    return-object v4
.end method

.method private final idFromUri(Landroid/net/Uri;)Ljava/lang/Long;
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;

    .line 145
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v2, 0x3a

    const/4 v3, 0x2

    invoke-static {v0, v2, v1, v3, v1}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    :cond_0
    return-object v1
.end method

.method private final mergeFileTags(Lcom/multitrack/app/player/data/SongEntity;)Lcom/multitrack/app/player/data/SongEntity;
    .locals 34
    .param p1, "s"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 62
    move-object/from16 v0, p0

    sget-object v1, Lcom/multitrack/app/player/data/FileTags;->INSTANCE:Lcom/multitrack/app/player/data/FileTags;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/multitrack/app/player/data/FileTags;->read(Ljava/lang/String;)Lcom/multitrack/app/player/data/FileTags$Tags;

    move-result-object v1

    if-nez v1, :cond_0

    return-object p1

    .line 63
    .local v1, "t":Lcom/multitrack/app/player/data/FileTags$Tags;
    :cond_0
    nop

    .line 64
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/multitrack/app/player/data/MediaScanner;->titleOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 65
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getArtist()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u672a\u77e5"

    invoke-direct {v0, v2, v3}, Lcom/multitrack/app/player/data/MediaScanner;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 66
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getAlbum()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v3}, Lcom/multitrack/app/player/data/MediaScanner;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 67
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getAlbumArtist()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    if-nez v2, :cond_1

    move-object v12, v3

    goto :goto_0

    :cond_1
    move-object v12, v2

    .line 68
    :goto_0
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getComposer()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    move-object v13, v3

    goto :goto_1

    :cond_2
    move-object v13, v2

    .line 69
    :goto_1
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getGenre()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    move-object v14, v3

    goto :goto_2

    :cond_3
    move-object v14, v2

    .line 70
    :goto_2
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getYear()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_3

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getYear()I

    move-result v2

    :goto_3
    move v15, v2

    .line 71
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getTrack()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_4

    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getTrack()I

    move-result v2

    :goto_4
    move/from16 v16, v2

    .line 72
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/FileTags$Tags;->getDisc()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_5

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/data/SongEntity;->getDisc()I

    move-result v2

    :goto_5
    move/from16 v17, v2

    .line 63
    const v32, 0x3fe00f

    const/16 v33, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v33}, Lcom/multitrack/app/player/data/SongEntity;->copy$default(Lcom/multitrack/app/player/data/SongEntity;JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJILjava/lang/Object;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v2

    return-object v2
.end method

.method private final pathOf(Landroid/net/Uri;)Ljava/lang/String;
    .locals 13
    .param p1, "uri"    # Landroid/net/Uri;

    .line 148
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 149
    :cond_0
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/data/MediaScanner;->idFromUri(Landroid/net/Uri;)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 150
    .local v2, "id":J
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/player/data/MediaScanner;

    .local v0, "$this$pathOf_u24lambda_u248":Lcom/multitrack/app/player/data/MediaScanner;
    const/4 v4, 0x0

    .line 157
    .local v4, "$i$a$-runCatching-MediaScanner$pathOf$1":I
    nop

    .line 151
    iget-object v5, v0, Lcom/multitrack/app/player/data/MediaScanner;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 152
    sget-object v7, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 153
    const/4 v5, 0x1

    new-array v8, v5, [Ljava/lang/String;

    const-string v9, "_data"

    const/4 v12, 0x0

    aput-object v9, v8, v12

    .line 154
    const-string v9, "_id = ?"

    .line 155
    new-array v10, v5, [Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v10, v12

    .line 156
    nop

    .line 151
    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 157
    if-eqz v5, :cond_2

    .line 151
    check-cast v5, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 157
    :try_start_1
    move-object v6, v5

    check-cast v6, Landroid/database/Cursor;

    .line 248
    .local v6, "c":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 157
    .local v7, "$i$a$-use-MediaScanner$pathOf$1$1":I
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v6, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    move-object v8, v1

    .end local v6    # "c":Landroid/database/Cursor;
    .end local v7    # "$i$a$-use-MediaScanner$pathOf$1$1":I
    :goto_0
    :try_start_2
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v6

    .end local v0    # "$this$pathOf_u24lambda_u248":Lcom/multitrack/app/player/data/MediaScanner;
    .end local v2    # "id":J
    .end local v4    # "$i$a$-runCatching-MediaScanner$pathOf$1":I
    .end local p1    # "uri":Landroid/net/Uri;
    :try_start_3
    throw v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "$this$pathOf_u24lambda_u248":Lcom/multitrack/app/player/data/MediaScanner;
    .restart local v2    # "id":J
    .restart local v4    # "$i$a$-runCatching-MediaScanner$pathOf$1":I
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v7

    :try_start_4
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "id":J
    .end local p1    # "uri":Landroid/net/Uri;
    throw v7

    .restart local v2    # "id":J
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_2
    move-object v8, v1

    .line 150
    .end local v0    # "$this$pathOf_u24lambda_u248":Lcom/multitrack/app/player/data/MediaScanner;
    .end local v4    # "$i$a$-runCatching-MediaScanner$pathOf$1":I
    :goto_1
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 158
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    move-object v1, v0

    :goto_3
    check-cast v1, Ljava/lang/String;

    .line 150
    return-object v1

    .line 149
    .end local v2    # "id":J
    :cond_4
    return-object v1
.end method

.method private final persistOne(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;

    iget v1, v0, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;

    invoke-direct {v0, p0, p2}, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;-><init>(Lcom/multitrack/app/player/data/MediaScanner;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    .local p2, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 118
    iget v2, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->label:I

    const/4 v3, 0x0

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    const/4 p1, 0x0

    .local p1, "$i$a$-runCatching-MediaScanner$persistOne$5":I
    iget-object v1, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/multitrack/app/player/data/SongEntity;

    .local v1, "song":Lcom/multitrack/app/player/data/SongEntity;
    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_6

    .line 125
    .end local p1    # "$i$a$-runCatching-MediaScanner$persistOne$5":I
    :catchall_0
    move-exception p1

    goto/16 :goto_7

    .line 118
    .end local v1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :pswitch_1
    const/4 p1, 0x0

    .local p1, "$i$a$-runCatching-MediaScanner$persistOne$4":I
    iget-object v2, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$1:Ljava/lang/Object;

    check-cast v2, Lcom/multitrack/app/player/data/SongEntity;

    .local v2, "song":Lcom/multitrack/app/player/data/SongEntity;
    iget-object v4, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/multitrack/app/player/data/MediaScanner;

    .local v4, "this":Lcom/multitrack/app/player/data/MediaScanner;
    :try_start_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto/16 :goto_3

    .line 124
    .end local p1    # "$i$a$-runCatching-MediaScanner$persistOne$4":I
    :catchall_1
    move-exception p1

    goto/16 :goto_4

    .line 118
    .end local v2    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local v4    # "this":Lcom/multitrack/app/player/data/MediaScanner;
    :pswitch_2
    const/4 p1, 0x0

    .local p1, "$i$a$-runCatching-MediaScanner$persistOne$2":I
    iget-object v2, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$1:Ljava/lang/Object;

    check-cast v2, Lcom/multitrack/app/player/data/SongEntity;

    .restart local v2    # "song":Lcom/multitrack/app/player/data/SongEntity;
    iget-object v4, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/multitrack/app/player/data/MediaScanner;

    .restart local v4    # "this":Lcom/multitrack/app/player/data/MediaScanner;
    :try_start_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v6, v0

    goto :goto_1

    .end local v2    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local v4    # "this":Lcom/multitrack/app/player/data/MediaScanner;
    .end local p1    # "$i$a$-runCatching-MediaScanner$persistOne$2":I
    :pswitch_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, p0

    .restart local v4    # "this":Lcom/multitrack/app/player/data/MediaScanner;
    move-object v2, p1

    .line 121
    .restart local v2    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :try_start_3
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, v4

    check-cast p1, Lcom/multitrack/app/player/data/MediaScanner;

    .line 248
    .local p1, "$this$persistOne_u24lambda_u241":Lcom/multitrack/app/player/data/MediaScanner;
    const/4 v5, 0x0

    .line 121
    .local v5, "$i$a$-runCatching-MediaScanner$persistOne$2":I
    iget-object v6, p1, Lcom/multitrack/app/player/data/MediaScanner;->songDao:Lcom/multitrack/app/player/data/SongDao;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v7

    iput-object v4, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$0:Ljava/lang/Object;

    iput-object v2, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$1:Ljava/lang/Object;

    const/4 v9, 0x1

    iput v9, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->label:I

    invoke-interface {v6, v7, v8, p2}, Lcom/multitrack/app/player/data/SongDao;->byId(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    .end local p1    # "$this$persistOne_u24lambda_u241":Lcom/multitrack/app/player/data/MediaScanner;
    if-ne v6, v1, :cond_1

    .line 118
    return-object v1

    .line 121
    :cond_1
    move p1, v5

    .end local v5    # "$i$a$-runCatching-MediaScanner$persistOne$2":I
    .local p1, "$i$a$-runCatching-MediaScanner$persistOne$2":I
    :goto_1
    check-cast v6, Lcom/multitrack/app/player/data/SongEntity;

    .end local p1    # "$i$a$-runCatching-MediaScanner$persistOne$2":I
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object p1, v3

    :cond_2
    check-cast p1, Lcom/multitrack/app/player/data/SongEntity;

    if-eqz p1, :cond_4

    .local p1, "existing":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v5, 0x0

    .line 122
    .local v5, "$i$a$-let-MediaScanner$persistOne$3":I
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    return-object p1

    .line 123
    :cond_3
    nop

    .line 121
    .end local v5    # "$i$a$-let-MediaScanner$persistOne$3":I
    .end local p1    # "existing":Lcom/multitrack/app/player/data/SongEntity;
    nop

    .line 124
    :cond_4
    :try_start_4
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, v4

    check-cast p1, Lcom/multitrack/app/player/data/MediaScanner;

    .line 248
    .local p1, "$this$persistOne_u24lambda_u243":Lcom/multitrack/app/player/data/MediaScanner;
    const/4 v5, 0x0

    .line 124
    .local v5, "$i$a$-runCatching-MediaScanner$persistOne$4":I
    iget-object v6, p1, Lcom/multitrack/app/player/data/MediaScanner;->songDao:Lcom/multitrack/app/player/data/SongDao;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    iput-object v4, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$0:Ljava/lang/Object;

    iput-object v2, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$1:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->label:I

    invoke-interface {v6, v7, p2}, Lcom/multitrack/app/player/data/SongDao;->upsert(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    .end local p1    # "$this$persistOne_u24lambda_u243":Lcom/multitrack/app/player/data/MediaScanner;
    if-ne v6, v1, :cond_5

    .line 118
    return-object v1

    .line 124
    :cond_5
    move p1, v5

    .end local v5    # "$i$a$-runCatching-MediaScanner$persistOne$4":I
    .local p1, "$i$a$-runCatching-MediaScanner$persistOne$4":I
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local p1    # "$i$a$-runCatching-MediaScanner$persistOne$4":I
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_5

    :goto_4
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    :goto_5
    nop

    .end local v4    # "this":Lcom/multitrack/app/player/data/MediaScanner;
    :try_start_5
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, v4

    check-cast p1, Lcom/multitrack/app/player/data/MediaScanner;

    .line 248
    .local p1, "$this$persistOne_u24lambda_u244":Lcom/multitrack/app/player/data/MediaScanner;
    const/4 v4, 0x0

    .line 125
    .local v4, "$i$a$-runCatching-MediaScanner$persistOne$5":I
    iget-object v5, p1, Lcom/multitrack/app/player/data/MediaScanner;->folderDao:Lcom/multitrack/app/player/data/FolderDao;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-direct {p1, v6}, Lcom/multitrack/app/player/data/MediaScanner;->buildFolders(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    iput-object v2, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$0:Ljava/lang/Object;

    iput-object v3, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->L$1:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, p2, Lcom/multitrack/app/player/data/MediaScanner$persistOne$1;->label:I

    invoke-interface {v5, v6, p2}, Lcom/multitrack/app/player/data/FolderDao;->upsert(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .end local p1    # "$this$persistOne_u24lambda_u244":Lcom/multitrack/app/player/data/MediaScanner;
    if-ne v3, v1, :cond_6

    .line 118
    return-object v1

    .line 125
    :cond_6
    move-object v1, v2

    move p1, v4

    .end local v2    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .end local v4    # "$i$a$-runCatching-MediaScanner$persistOne$5":I
    .restart local v1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .local p1, "$i$a$-runCatching-MediaScanner$persistOne$5":I
    :goto_6
    :try_start_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local p1    # "$i$a$-runCatching-MediaScanner$persistOne$5":I
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_8

    .end local v1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local v2    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :catchall_3
    move-exception p1

    move-object v1, v2

    .end local v2    # "song":Lcom/multitrack/app/player/data/SongEntity;
    .restart local v1    # "song":Lcom/multitrack/app/player/data/SongEntity;
    :goto_7
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    :goto_8
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final queryMediaStore(Lcom/multitrack/app/player/data/ScanSettingsStore$Options;)Ljava/util/List;
    .locals 12
    .param p1, "opts"    # Lcom/multitrack/app/player/data/ScanSettingsStore$Options;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ScanSettingsStore$Options;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 78
    .local v0, "out":Ljava/util/ArrayList;
    new-instance v1, Ljava/util/HashSet;

    const/16 v2, 0x800

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 85
    .local v1, "seenPath":Ljava/util/HashSet;
    nop

    .line 79
    iget-object v2, p0, Lcom/multitrack/app/player/data/MediaScanner;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 80
    sget-object v4, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 81
    iget-object v5, p0, Lcom/multitrack/app/player/data/MediaScanner;->COLS:[Ljava/lang/String;

    .line 82
    nop

    .line 83
    nop

    .line 84
    nop

    .line 79
    const-string v6, "is_music != 0"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 85
    if-eqz v2, :cond_3

    .line 79
    check-cast v2, Ljava/io/Closeable;

    .line 85
    :try_start_0
    move-object v3, v2

    check-cast v3, Landroid/database/Cursor;

    .local v3, "c":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 86
    .local v4, "$i$a$-use-MediaScanner$queryMediaStore$1":I
    :cond_0
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 87
    invoke-direct {p0, v3}, Lcom/multitrack/app/player/data/MediaScanner;->songFrom(Landroid/database/Cursor;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 88
    .local v5, "s":Lcom/multitrack/app/player/data/SongEntity;
    :cond_1
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getDurationMs()J

    move-result-wide v6

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/ScanSettingsStore$Options;->getMinDurationSec()I

    move-result v8

    int-to-long v8, v8

    const-wide/16 v10, 0x3e8

    mul-long/2addr v8, v10

    cmp-long v6, v6, v8

    if-ltz v6, :cond_0

    .line 89
    sget-object v6, Lcom/multitrack/app/player/data/ScanFilter;->INSTANCE:Lcom/multitrack/app/player/data/ScanFilter;

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/ScanSettingsStore$Options;->getScanRoots()Ljava/util/Set;

    move-result-object v8

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/ScanSettingsStore$Options;->getExcludeDirs()Ljava/util/Set;

    move-result-object v9

    invoke-virtual {v6, v7, v8, v9}, Lcom/multitrack/app/player/data/ScanFilter;->includePath(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 90
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 91
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 93
    .end local v5    # "s":Lcom/multitrack/app/player/data/SongEntity;
    :cond_2
    nop

    .end local v3    # "c":Landroid/database/Cursor;
    .end local v4    # "$i$a$-use-MediaScanner$queryMediaStore$1":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    const/4 v3, 0x0

    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_1

    :catchall_0
    move-exception v3

    .end local v0    # "out":Ljava/util/ArrayList;
    .end local v1    # "seenPath":Ljava/util/HashSet;
    .end local p1    # "opts":Lcom/multitrack/app/player/data/ScanSettingsStore$Options;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v0    # "out":Ljava/util/ArrayList;
    .restart local v1    # "seenPath":Ljava/util/HashSet;
    .restart local p1    # "opts":Lcom/multitrack/app/player/data/ScanSettingsStore$Options;
    :catchall_1
    move-exception v4

    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4

    .line 94
    :cond_3
    :goto_1
    move-object v2, v0

    check-cast v2, Ljava/util/List;

    iget-object v3, p0, Lcom/multitrack/app/player/data/MediaScanner;->context:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/cyril/app/CyrDisk;->enrich(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    return-object v2
.end method

.method public static synthetic scan$default(Lcom/multitrack/app/player/data/MediaScanner;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 26
    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    sget-object p1, Lcom/multitrack/app/player/data/MediaScanner$scan$2;->INSTANCE:Lcom/multitrack/app/player/data/MediaScanner$scan$2;

    check-cast p1, Lkotlin/jvm/functions/Function1;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/MediaScanner;->scan(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final songFrom(Landroid/database/Cursor;)Lcom/multitrack/app/player/data/SongEntity;
    .locals 39
    .param p1, "c"    # Landroid/database/Cursor;

    .line 163
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "_data"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    return-object v2

    .local v2, "path":Ljava/lang/String;
    :cond_0
    move-object v7, v2

    .line 164
    const-string v3, "_id"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v35

    .local v35, "id":J
    move-wide/from16 v4, v35

    .line 165
    const/16 v3, 0x2f

    const-string v6, ""

    invoke-static {v2, v3, v6}, Lkotlin/text/StringsKt;->substringBeforeLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 168
    .local v15, "dir":Ljava/lang/String;
    sget-object v3, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    .line 169
    invoke-static/range {v35 .. v36}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v13

    move-object v6, v13

    .line 171
    sget-object v3, Lcom/multitrack/app/player/data/MediaScanner;->Companion:Lcom/multitrack/app/player/data/MediaScanner$Companion;

    invoke-virtual {v3, v15}, Lcom/multitrack/app/player/data/MediaScanner$Companion;->folderIdOf(Ljava/lang/String;)J

    move-result-wide v8

    .line 172
    const-string v3, "title"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v2}, Lcom/multitrack/app/player/data/MediaScanner;->titleOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 173
    const-string v3, "artist"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v12, "\u672a\u77e5"

    invoke-direct {v0, v3, v12}, Lcom/multitrack/app/player/data/MediaScanner;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 174
    const-string v3, "album"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v12}, Lcom/multitrack/app/player/data/MediaScanner;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 175
    const-string v3, "duration"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    .line 176
    const-string v3, "_size"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21

    .line 177
    const-string v3, "date_modified"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    .line 178
    const-string v3, "track"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    .line 179
    const-string v3, "year"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    .line 180
    const-string v3, "date_added"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v25

    const-wide/16 v27, 0x3e8

    mul-long v31, v25, v27

    .line 166
    new-instance v37, Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v3, v37

    .line 167
    nop

    .line 169
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 170
    nop

    .line 171
    nop

    .line 172
    nop

    .line 173
    nop

    .line 174
    nop

    .line 166
    nop

    .line 179
    nop

    .line 178
    nop

    .line 166
    nop

    .line 175
    nop

    .line 176
    nop

    .line 177
    nop

    .line 166
    nop

    .line 180
    nop

    .line 166
    const v33, 0x1f1380

    const/16 v34, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v18, 0x0

    move-object/from16 v38, v15

    .end local v15    # "dir":Ljava/lang/String;
    .local v38, "dir":Ljava/lang/String;
    move-object/from16 v15, v18

    const/16 v18, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v29, 0x0

    invoke-direct/range {v3 .. v34}, Lcom/multitrack/app/player/data/SongEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v37
.end method

.method private final titleOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "v"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;

    .line 226
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 227
    .local v1, "s":Ljava/lang/String;
    :goto_0
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v3

    :goto_2
    if-nez v2, :cond_3

    const-string v2, "<unknown>"

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_3

    return-object v1

    .line 228
    :cond_3
    const/16 v2, 0x2f

    const/4 v3, 0x2

    invoke-static {p2, v2, v0, v3, v0}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x2e

    invoke-static {v2, v4, v0, v3, v0}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 248
    const/4 v0, 0x0

    .line 228
    .local v0, "$i$a$-ifBlank-MediaScanner$titleOf$1":I
    nop

    .end local v0    # "$i$a$-ifBlank-MediaScanner$titleOf$1":I
    const-string v0, "\u672a\u547d\u540d"

    :cond_4
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final importUri(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 104
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/multitrack/app/player/data/MediaScanner$importUri$2;-><init>(Lcom/multitrack/app/player/data/MediaScanner;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 116
    return-object v0
.end method

.method public final scan(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "onStep"    # Lkotlin/jvm/functions/Function1;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 26
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/multitrack/app/player/data/MediaScanner$scan$3;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/multitrack/app/player/data/MediaScanner$scan$3;-><init>(Lcom/multitrack/app/player/data/MediaScanner;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 58
    return-object v0
.end method
