.class public final Lcom/multitrack/app/player/data/PlaylistDao_Impl;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Lcom/multitrack/app/player/data/PlaylistDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfPlaylistEntity:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertionAdapterOfPlaylistItemEntity:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lcom/multitrack/app/player/data/PlaylistItemEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfClearItems:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfDelete:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfRename:Landroidx/room/SharedSQLiteStatement;


# direct methods
.method static bridge synthetic -$$Nest$fget__db(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__insertionAdapterOfPlaylistEntity(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__insertionAdapterOfPlaylistEntity:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__insertionAdapterOfPlaylistItemEntity(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__insertionAdapterOfPlaylistItemEntity:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfClearItems(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__preparedStmtOfClearItems:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfDelete(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__preparedStmtOfDelete:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfRename(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__preparedStmtOfRename:Landroidx/room/SharedSQLiteStatement;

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

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 49
    new-instance v0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$1;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__insertionAdapterOfPlaylistEntity:Landroidx/room/EntityInsertionAdapter;

    .line 68
    new-instance v0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$2;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__insertionAdapterOfPlaylistItemEntity:Landroidx/room/EntityInsertionAdapter;

    .line 84
    new-instance v0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$3;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__preparedStmtOfDelete:Landroidx/room/SharedSQLiteStatement;

    .line 92
    new-instance v0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$4;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__preparedStmtOfRename:Landroidx/room/SharedSQLiteStatement;

    .line 100
    new-instance v0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$5;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$5;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__preparedStmtOfClearItems:Landroidx/room/SharedSQLiteStatement;

    .line 108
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

    .line 503
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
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
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 273
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lcom/multitrack/app/player/data/PlaylistEntity;>;"
    const-string v0, "SELECT * FROM playlists WHERE id = ?"

    .line 274
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlists WHERE id = ?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 275
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 276
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 277
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 278
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public clearItems(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 206
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/PlaylistDao_Impl$10;

    invoke-direct {v1, p0, p1, p2}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$10;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;J)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public countSong(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p1, "id"    # J
    .param p3, "songId"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "songId",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 349
    .local p5, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT COUNT(*) FROM playlist_items WHERE playlistId = ? AND songId = ?"

    .line 350
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT COUNT(*) FROM playlist_items WHERE playlistId = ? AND songId = ?"

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 351
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 352
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 353
    const/4 v2, 0x2

    .line 354
    invoke-virtual {v1, v2, p3, p4}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 355
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 356
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/PlaylistDao_Impl$14;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$14;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p5}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public delete(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 149
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/PlaylistDao_Impl$8;

    invoke-direct {v1, p0, p1, p2}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$8;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;J)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public insert(Lcom/multitrack/app/player/data/PlaylistEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "p"    # Lcom/multitrack/app/player/data/PlaylistEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "p",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 112
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Long;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/PlaylistDao_Impl$6;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$6;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Lcom/multitrack/app/player/data/PlaylistEntity;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "items",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistItemEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 131
    .local p1, "items":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistItemEntity;>;"
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/PlaylistDao_Impl$7;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$7;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Ljava/util/List;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public itemCount(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 314
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT COUNT(*) FROM playlist_items WHERE playlistId = ?"

    .line 315
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT COUNT(*) FROM playlist_items WHERE playlistId = ?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 316
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 317
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 318
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 319
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public items(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistItemEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 420
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistItemEntity;>;>;"
    const-string v0, "SELECT * FROM playlist_items WHERE playlistId = ? ORDER BY `order`"

    .line 421
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlist_items WHERE playlistId = ? ORDER BY `order`"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 422
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 423
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 424
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 425
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public maxOrder(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 385
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT MAX(`order`) FROM playlist_items WHERE playlistId = ?"

    .line 386
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT MAX(`order`) FROM playlist_items WHERE playlistId = ?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 387
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 388
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 389
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 390
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/PlaylistDao_Impl$15;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$15;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public observeAll()Lkotlinx/coroutines/flow/Flow;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;>;"
        }
    .end annotation

    .line 231
    const-string v0, "SELECT * FROM playlists ORDER BY createdAt ASC"

    .line 232
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlists ORDER BY createdAt ASC"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 233
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "playlists"

    aput-object v5, v4, v2

    new-instance v5, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v2, v4, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public observeItems(J)Lkotlinx/coroutines/flow/Flow;
    .locals 7
    .param p1, "id"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "id"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistItemEntity;",
            ">;>;"
        }
    .end annotation

    .line 460
    const-string v0, "SELECT * FROM playlist_items WHERE playlistId = ? ORDER BY `order`"

    .line 461
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlist_items WHERE playlistId = ? ORDER BY `order`"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 462
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v3, 0x1

    .line 463
    .local v3, "_argIndex":I
    invoke-virtual {v1, v3, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 464
    iget-object v4, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "playlist_items"

    const/4 v6, 0x0

    aput-object v5, v2, v6

    new-instance v5, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v6, v2, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public rename(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # J
    .param p3, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "name",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 175
    .local p4, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/PlaylistDao_Impl$9;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$9;-><init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Ljava/lang/String;J)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p4}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
