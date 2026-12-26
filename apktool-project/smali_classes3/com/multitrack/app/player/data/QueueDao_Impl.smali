.class public final Lcom/multitrack/app/player/data/QueueDao_Impl;
.super Ljava/lang/Object;
.source "QueueDao_Impl.java"

# interfaces
.implements Lcom/multitrack/app/player/data/QueueDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfQueueEntity:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertionAdapterOfQueueItemEntity:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lcom/multitrack/app/player/data/QueueItemEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfActivate:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfClearItems:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfDeactivateOthers:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfDeleteQueue:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfRemoveSong:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfSaveCursor:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfSetOrder:Landroidx/room/SharedSQLiteStatement;

.field private final __updateAdapterOfQueueEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__insertionAdapterOfQueueEntity(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__insertionAdapterOfQueueEntity:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__insertionAdapterOfQueueItemEntity(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__insertionAdapterOfQueueItemEntity:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfActivate(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfActivate:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfClearItems(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfClearItems:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfDeactivateOthers(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfDeactivateOthers:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfDeleteQueue(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfDeleteQueue:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfRemoveSong(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfRemoveSong:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfSaveCursor(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfSaveCursor:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__preparedStmtOfSetOrder(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfSetOrder:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget__updateAdapterOfQueueEntity(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/EntityDeletionOrUpdateAdapter;
    .locals 0

    iget-object p0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__updateAdapterOfQueueEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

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

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 60
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$1;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__insertionAdapterOfQueueEntity:Landroidx/room/EntityInsertionAdapter;

    .line 91
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$2;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__insertionAdapterOfQueueItemEntity:Landroidx/room/EntityInsertionAdapter;

    .line 107
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$3;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__updateAdapterOfQueueEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 139
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$4;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfDeactivateOthers:Landroidx/room/SharedSQLiteStatement;

    .line 147
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$5;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$5;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfActivate:Landroidx/room/SharedSQLiteStatement;

    .line 155
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$6;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$6;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfDeleteQueue:Landroidx/room/SharedSQLiteStatement;

    .line 163
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$7;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$7;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfClearItems:Landroidx/room/SharedSQLiteStatement;

    .line 171
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$8;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$8;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfRemoveSong:Landroidx/room/SharedSQLiteStatement;

    .line 179
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$9;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$9;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfSetOrder:Landroidx/room/SharedSQLiteStatement;

    .line 187
    new-instance v0, Lcom/multitrack/app/player/data/QueueDao_Impl$10;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$10;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__preparedStmtOfSaveCursor:Landroidx/room/SharedSQLiteStatement;

    .line 195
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

    .line 1441
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public activate(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p1, "id"    # J
    .param p3, "at"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "at",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 299
    .local p5, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v7, Lcom/multitrack/app/player/data/QueueDao_Impl$16;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p3

    move-wide v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/data/QueueDao_Impl$16;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;JJ)V

    const/4 v1, 0x1

    invoke-static {v0, v1, v7, p5}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public activeQueue(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 667
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lcom/multitrack/app/player/data/QueueEntity;>;"
    const-string v0, "SELECT * FROM queues ORDER BY updatedAt DESC LIMIT 1"

    .line 668
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queues ORDER BY updatedAt DESC LIMIT 1"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 669
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 670
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$25;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$25;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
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

    .line 351
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$18;

    invoke-direct {v1, p0, p1, p2}, Lcom/multitrack/app/player/data/QueueDao_Impl$18;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;J)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public count(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    .line 1298
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT COUNT(*) FROM queue_items WHERE queueId = ?"

    .line 1299
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT COUNT(*) FROM queue_items WHERE queueId = ?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1300
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 1301
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 1302
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 1303
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$32;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$32;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public deactivateOthers(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "keepId"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "keepId",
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

    .line 273
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$15;

    invoke-direct {v1, p0, p1, p2}, Lcom/multitrack/app/player/data/QueueDao_Impl$15;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;J)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public deleteQueue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    .line 326
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$17;

    invoke-direct {v1, p0, p1, p2}, Lcom/multitrack/app/player/data/QueueDao_Impl$17;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;J)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public insertItem(Lcom/multitrack/app/player/data/QueueItemEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "item"    # Lcom/multitrack/app/player/data/QueueItemEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "item",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueItemEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 237
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Long;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$13;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$13;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Lcom/multitrack/app/player/data/QueueItemEntity;)V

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
            "Lcom/multitrack/app/player/data/QueueItemEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 218
    .local p1, "items":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/QueueItemEntity;>;"
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$12;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$12;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Ljava/util/List;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public insertQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "q"    # Lcom/multitrack/app/player/data/QueueEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "q",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 199
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Long;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$11;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$11;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Lcom/multitrack/app/player/data/QueueEntity;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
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
            "Lcom/multitrack/app/player/data/QueueItemEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 803
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/QueueItemEntity;>;>;"
    const-string v0, "SELECT * FROM queue_items WHERE queueId = ? ORDER BY `order`"

    .line 804
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queue_items WHERE queueId = ? ORDER BY `order`"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 805
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 806
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 807
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 808
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$27;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$27;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public itemsFrom(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p1, "id"    # J
    .param p3, "order"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "order",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueItemEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1399
    .local p4, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/QueueItemEntity;>;>;"
    const-string v0, "SELECT * FROM queue_items WHERE queueId = ? AND `order` >= ? ORDER BY `order`"

    .line 1400
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queue_items WHERE queueId = ? AND `order` >= ? ORDER BY `order`"

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1401
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 1402
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 1403
    const/4 v2, 0x2

    .line 1404
    int-to-long v3, p3

    invoke-virtual {v1, v2, v3, v4}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 1405
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 1406
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$35;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$35;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p4}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    .line 1364
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT MAX(`order`) FROM queue_items WHERE queueId = ?"

    .line 1365
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT MAX(`order`) FROM queue_items WHERE queueId = ?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1366
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 1367
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 1368
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 1369
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$34;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$34;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public observeActive()Lkotlinx/coroutines/flow/Flow;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;"
        }
    .end annotation

    .line 733
    const-string v0, "SELECT * FROM queues ORDER BY updatedAt DESC LIMIT 1"

    .line 734
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queues ORDER BY updatedAt DESC LIMIT 1"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 735
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "queues"

    aput-object v5, v4, v2

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$26;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$26;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v2, v4, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public observeEntries(J)Lkotlinx/coroutines/flow/Flow;
    .locals 8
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
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation

    .line 1154
    const-string v0, "SELECT s.*, qi.id AS itemId, qi.`order` AS itemOrder FROM queue_items qi INNER JOIN songs s ON s.id = qi.songId WHERE qi.queueId = ? ORDER BY qi.`order`"

    .line 1155
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT s.*, qi.id AS itemId, qi.`order` AS itemOrder FROM queue_items qi INNER JOIN songs s ON s.id = qi.songId WHERE qi.queueId = ? ORDER BY qi.`order`"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1156
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v3, 0x1

    .line 1157
    .local v3, "_argIndex":I
    invoke-virtual {v1, v3, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 1158
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "queue_items"

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-string v6, "songs"

    aput-object v6, v5, v2

    new-instance v2, Lcom/multitrack/app/player/data/QueueDao_Impl$31;

    invoke-direct {v2, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$31;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v7, v5, v2}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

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
            "Lcom/multitrack/app/player/data/QueueItemEntity;",
            ">;>;"
        }
    .end annotation

    .line 843
    const-string v0, "SELECT * FROM queue_items WHERE queueId = ? ORDER BY `order`"

    .line 844
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queue_items WHERE queueId = ? ORDER BY `order`"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 845
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v3, 0x1

    .line 846
    .local v3, "_argIndex":I
    invoke-virtual {v1, v3, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 847
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "queue_items"

    const/4 v6, 0x0

    aput-object v5, v2, v6

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$28;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$28;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v6, v2, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public observeQueues()Lkotlinx/coroutines/flow/Flow;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;>;"
        }
    .end annotation

    .line 464
    const-string v0, "SELECT * FROM queues ORDER BY updatedAt DESC"

    .line 465
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queues ORDER BY updatedAt DESC"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 466
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "queues"

    aput-object v5, v4, v2

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$22;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$22;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v2, v4, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public observeSongs(J)Lkotlinx/coroutines/flow/Flow;
    .locals 8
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
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation

    .line 1018
    const-string v0, "SELECT s.* FROM queue_items qi INNER JOIN songs s ON s.id = qi.songId WHERE qi.queueId = ? ORDER BY qi.`order`"

    .line 1019
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT s.* FROM queue_items qi INNER JOIN songs s ON s.id = qi.songId WHERE qi.queueId = ? ORDER BY qi.`order`"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1020
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v3, 0x1

    .line 1021
    .local v3, "_argIndex":I
    invoke-virtual {v1, v3, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 1022
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "queue_items"

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-string v6, "songs"

    aput-object v6, v5, v2

    new-instance v2, Lcom/multitrack/app/player/data/QueueDao_Impl$30;

    invoke-direct {v2, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$30;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v7, v5, v2}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 599
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lcom/multitrack/app/player/data/QueueEntity;>;"
    const-string v0, "SELECT * FROM queues WHERE id = ?"

    .line 600
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queues WHERE id = ?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 601
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 602
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 603
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 604
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$24;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$24;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public queueCount(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    .line 1332
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/lang/Integer;>;"
    const-string v0, "SELECT COUNT(*) FROM queues"

    .line 1333
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT COUNT(*) FROM queues"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 1334
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 1335
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$33;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$33;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public queuesOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 533
    .local p1, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/QueueEntity;>;>;"
    const-string v0, "SELECT * FROM queues ORDER BY updatedAt DESC"

    .line 534
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM queues ORDER BY updatedAt DESC"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 535
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 536
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$23;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$23;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v4, v2, v3, v5, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public removeSong(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 377
    .local p5, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v7, Lcom/multitrack/app/player/data/QueueDao_Impl$19;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/data/QueueDao_Impl$19;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;JJ)V

    const/4 v1, 0x1

    invoke-static {v0, v1, v7, p5}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public saveCursor(JIJJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12
    .param p1, "id"    # J
    .param p3, "index"    # I
    .param p4, "pos"    # J
    .param p6, "at"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "index",
            "pos",
            "at",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JIJJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 433
    .local p8, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    move-object v9, p0

    iget-object v10, v9, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v11, Lcom/multitrack/app/player/data/QueueDao_Impl$21;

    move-object v0, v11

    move-object v1, p0

    move v2, p3

    move-wide/from16 v3, p4

    move-wide/from16 v5, p6

    move-wide v7, p1

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/player/data/QueueDao_Impl$21;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;IJJJ)V

    const/4 v0, 0x1

    move-object/from16 v1, p8

    invoke-static {v10, v0, v11, v1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setOrder(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "itemId"    # J
    .param p3, "order"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "itemId",
            "order",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 405
    .local p4, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$20;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/multitrack/app/player/data/QueueDao_Impl$20;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;IJ)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p4}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public songs(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 886
    .local p3, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Ljava/util/List<Lcom/multitrack/app/player/data/SongEntity;>;>;"
    const-string v0, "SELECT s.* FROM queue_items qi INNER JOIN songs s ON s.id = qi.songId WHERE qi.queueId = ? ORDER BY qi.`order`"

    .line 887
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT s.* FROM queue_items qi INNER JOIN songs s ON s.id = qi.songId WHERE qi.queueId = ? ORDER BY qi.`order`"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 888
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 889
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 890
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v3

    .line 891
    .local v3, "_cancellationSignal":Landroid/os/CancellationSignal;
    iget-object v4, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueDao_Impl$29;

    invoke-direct {v5, p0, v1}, Lcom/multitrack/app/player/data/QueueDao_Impl$29;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v5, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public updateQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "q"    # Lcom/multitrack/app/player/data/QueueEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "q",
            "$completion"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 255
    .local p2, "$completion":Lkotlin/coroutines/Continuation;, "Lkotlin/coroutines/Continuation<-Lkotlin/Unit;>;"
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueDao_Impl$14;

    invoke-direct {v1, p0, p1}, Lcom/multitrack/app/player/data/QueueDao_Impl$14;-><init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Lcom/multitrack/app/player/data/QueueEntity;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p2}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
