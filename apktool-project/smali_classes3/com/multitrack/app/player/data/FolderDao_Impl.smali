.class public final Lcom/multitrack/app/player/data/FolderDao_Impl;
.super Ljava/lang/Object;
.source "FolderDao_Impl.java"

# interfaces
.implements Lcom/multitrack/app/player/data/FolderDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfFolderEntity:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfClear:Landroidx/room/SharedSQLiteStatement;


# direct methods
.method static bridge synthetic -$$Nest$fget__db(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__insertionAdapterOfFolderEntity(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__insertionAdapterOfFolderEntity:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfClear(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__preparedStmtOfClear:Landroidx/room/SharedSQLiteStatement;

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

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 41
    new-instance v0, Lcom/multitrack/app/player/data/FolderDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/FolderDao_Impl$1;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__insertionAdapterOfFolderEntity:Landroidx/room/EntityInsertionAdapter;

    .line 65
    new-instance v0, Lcom/multitrack/app/player/data/FolderDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/FolderDao_Impl$2;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__preparedStmtOfClear:Landroidx/room/SharedSQLiteStatement;

    .line 73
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

    .line 297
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
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 170
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/FolderEntity;>;>;"
    const-string v0, "SELECT * FROM folders ORDER BY path"

    .line 171
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM folders ORDER BY path"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 172
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 173
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/FolderDao_Impl$6;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/FolderDao_Impl$6;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public clear(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 96
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/FolderDao_Impl$4;

    invoke-direct {v1, p0}, Lcom/multitrack/app/player/data/FolderDao_Impl$4;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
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

    .line 265
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT COUNT(*) FROM folders"

    .line 266
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT COUNT(*) FROM folders"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 267
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 268
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/FolderDao_Impl$8;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/FolderDao_Impl$8;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public observeAll()Lkotlinx/coroutines/flow/Flow;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;>;"
        }
    .end annotation

    .line 216
    const-string v0, "SELECT * FROM folders ORDER BY path"

    .line 217
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM folders ORDER BY path"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 218
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "folders"

    aput-object v5, v4, v2

    new-instance v5, Lcom/multitrack/app/player/data/FolderDao_Impl$7;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/FolderDao_Impl$7;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v2, v4, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public observeChildren(J)Lkotlinx/coroutines/flow/Flow;
    .locals 7
    .param p1, "parentId"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "parentId"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;>;"
        }
    .end annotation

    .line 119
    const-string v0, "SELECT * FROM folders WHERE parentId = ? ORDER BY name COLLATE NOCASE"

    .line 120
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM folders WHERE parentId = ? ORDER BY name COLLATE NOCASE"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 121
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v3, 0x1

    .line 122
    .local v3, "_argIndex":I
    invoke-virtual {v1, v3, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 123
    iget-object v4, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "folders"

    const/4 v6, 0x0

    aput-object v5, v2, v6

    new-instance v5, Lcom/multitrack/app/player/data/FolderDao_Impl$5;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/FolderDao_Impl$5;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v6, v2, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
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
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 78
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/FolderEntity;>;"
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/FolderDao_Impl$3;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/FolderDao_Impl$3;-><init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Ljava/util/List;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
