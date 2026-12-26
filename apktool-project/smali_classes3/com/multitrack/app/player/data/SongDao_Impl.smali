.class public final Lcom/multitrack/app/player/data/SongDao_Impl;
.super Ljava/lang/Object;
.source "SongDao_Impl.java"

# interfaces
.implements Lcom/multitrack/app/player/data/SongDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfSongEntity:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfUpdateTags:Landroidx/room/SharedSQLiteStatement;

.field private final __updateAdapterOfSongEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__insertionAdapterOfSongEntity(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__insertionAdapterOfSongEntity:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfUpdateTags(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__preparedStmtOfUpdateTags:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__updateAdapterOfSongEntity(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/EntityDeletionOrUpdateAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__updateAdapterOfSongEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

    return-object p0
.end method

.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1
    .param p1, "__db"    # Landroidx/room/RoomDatabase;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "__db"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 48
    new-instance v0, Lcom/multitrack/app/player/data/SongDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/SongDao_Impl$1;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__insertionAdapterOfSongEntity:Landroidx/room/EntityInsertionAdapter;

    .line 119
    new-instance v0, Lcom/multitrack/app/player/data/SongDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/SongDao_Impl$2;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__updateAdapterOfSongEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 191
    new-instance v0, Lcom/multitrack/app/player/data/SongDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/SongDao_Impl$3;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__preparedStmtOfUpdateTags:Landroidx/room/SharedSQLiteStatement;

    .line 199
    return-void
.end method

.method public static getRequiredConverters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 1347
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public allOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 703
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/SongEntity;>;>;"
    const-string v0, "SELECT * FROM songs"

    .line 704
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM songs"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 705
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 706
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$10;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$10;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public byAlbum(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p1, "album"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "album",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 966
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/SongEntity;>;>;"
    const-string v0, "SELECT * FROM songs WHERE album = ? ORDER BY disc, track"

    .line 967
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM songs WHERE album = ? ORDER BY disc, track"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 968
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 969
    .local v2, "_argIndex":I
    if-nez p1, :cond_0

    .line 970
    invoke-virtual {v1, v2}, Landroidx/room/RoomSQLiteQuery;->bindNull(I)V

    goto :goto_0

    .line 972
    :cond_0
    invoke-virtual {v1, v2, p1}, Landroidx/room/RoomSQLiteQuery;->bindString(ILjava/lang/String;)V

    .line 974
    :goto_0
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 975
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$12;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$12;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public byArtist(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p1, "artist"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "artist",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1103
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/SongEntity;>;>;"
    const-string v0, "SELECT * FROM songs WHERE artist = ? ORDER BY title COLLATE NOCASE"

    .line 1104
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM songs WHERE artist = ? ORDER BY title COLLATE NOCASE"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1105
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 1106
    .local v2, "_argIndex":I
    if-nez p1, :cond_0

    .line 1107
    invoke-virtual {v1, v2}, Landroidx/room/RoomSQLiteQuery;->bindNull(I)V

    goto :goto_0

    .line 1109
    :cond_0
    invoke-virtual {v1, v2, p1}, Landroidx/room/RoomSQLiteQuery;->bindString(ILjava/lang/String;)V

    .line 1111
    :goto_0
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 1112
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$13;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$13;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public byId(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p1, "id"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "id",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 833
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lcom/multitrack/app/player/data/SongEntity;>;"
    const-string v0, "SELECT * FROM songs WHERE id = ?"

    .line 834
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM songs WHERE id = ?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 835
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 836
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 837
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 838
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$11;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$11;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public count(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1281
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT COUNT(*) FROM songs"

    .line 1282
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT COUNT(*) FROM songs"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1283
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 1284
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$15;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$15;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public deleteByIds(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "ids",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1313
    .local p1, "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/SongDao_Impl$16;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/SongDao_Impl$16;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Ljava/util/List;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public observeAll()Lkotlinx/coroutines/flow/Flow;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation

    .line 302
    const-string v0, "SELECT * FROM songs ORDER BY title COLLATE NOCASE ASC"

    .line 303
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM songs ORDER BY title COLLATE NOCASE ASC"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 304
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "songs"

    aput-object v5, v4, v2

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$7;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$7;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v2, v4, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public observeByFolder(J)Lkotlinx/coroutines/flow/Flow;
    .locals 7
    .param p1, "folderId"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "folderId"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation

    .line 435
    const-string v0, "SELECT * FROM songs WHERE folderId = ? ORDER BY title COLLATE NOCASE ASC"

    .line 436
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM songs WHERE folderId = ? ORDER BY title COLLATE NOCASE ASC"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 437
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v3, 0x1

    .line 438
    .local v3, "_argIndex":I
    invoke-virtual {v1, v3, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 439
    iget-object v4, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "songs"

    const/4 v6, 0x0

    aput-object v5, v2, v6

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$8;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$8;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v6, v2, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public observeRecent()Lkotlinx/coroutines/flow/Flow;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation

    .line 570
    const-string v0, "SELECT * FROM songs ORDER BY dateAdded DESC LIMIT 500"

    .line 571
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM songs ORDER BY dateAdded DESC LIMIT 500"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 572
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "songs"

    aput-object v5, v4, v2

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$9;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$9;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v2, v4, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public pathMeta(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongPathMeta;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1239
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/SongPathMeta;>;>;"
    const-string v0, "SELECT id, path, sizeBytes, mtime FROM songs"

    .line 1240
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT id, path, sizeBytes, mtime FROM songs"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1241
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 1242
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/SongDao_Impl$14;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/SongDao_Impl$14;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public update(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "song",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 221
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/SongDao_Impl$5;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/SongDao_Impl$5;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Lcom/multitrack/app/player/data/SongEntity;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public updateTags(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 15
    .param p1, "id"    # J
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "artist"    # Ljava/lang/String;
    .param p5, "album"    # Ljava/lang/String;
    .param p6, "albumArtist"    # Ljava/lang/String;
    .param p7, "genre"    # Ljava/lang/String;
    .param p8, "year"    # I
    .param p9, "track"    # I
    .param p10, "disc"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "title",
            "artist",
            "album",
            "albumArtist",
            "genre",
            "year",
            "track",
            "disc",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "III",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 241
    .local p11, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    move-object v12, p0

    iget-object v13, v12, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v14, Lcom/multitrack/app/player/data/SongDao_Impl$6;

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move-wide/from16 v10, p1

    invoke-direct/range {v0 .. v11}, Lcom/multitrack/app/player/data/SongDao_Impl$6;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJ)V

    const/4 v0, 0x1

    move-object/from16 v1, p11

    invoke-static {v13, v0, v14, v1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public upsert(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "list",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 203
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/SongEntity;>;"
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/SongDao_Impl$4;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/SongDao_Impl$4;-><init>(Lcom/multitrack/app/player/data/SongDao_Impl;Ljava/util/List;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
