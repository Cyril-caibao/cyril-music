.class Lcom/multitrack/app/player/data/QueueDao_Impl$35;
.super Ljava/lang/Object;
.source "QueueDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueDao_Impl;->itemsFrom(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "Lcom/multitrack/app/player/data/QueueItemEntity;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/QueueDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$_statement"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1406
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$35;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$35;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1406
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/QueueDao_Impl$35;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueItemEntity;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1410
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$35;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$35;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 1412
    .local v0, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v1, "id"

    invoke-static {v0, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 1413
    .local v1, "_cursorIndexOfId":I
    const-string v2, "queueId"

    invoke-static {v0, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 1414
    .local v2, "_cursorIndexOfQueueId":I
    const-string v3, "songId"

    invoke-static {v0, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 1415
    .local v3, "_cursorIndexOfSongId":I
    const-string v4, "order"

    invoke-static {v0, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 1416
    .local v4, "_cursorIndexOfOrder":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 1417
    .local v5, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/QueueItemEntity;>;"
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1420
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 1422
    .local v8, "_tmpId":J
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 1424
    .local v10, "_tmpQueueId":J
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 1426
    .local v12, "_tmpSongId":J
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 1427
    .local v14, "_tmpOrder":I
    new-instance v6, Lcom/multitrack/app/player/data/QueueItemEntity;

    move-object v7, v6

    invoke-direct/range {v7 .. v14}, Lcom/multitrack/app/player/data/QueueItemEntity;-><init>(JJJI)V

    .line 1428
    .local v6, "_item":Lcom/multitrack/app/player/data/QueueItemEntity;
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1429
    nop

    .end local v6    # "_item":Lcom/multitrack/app/player/data/QueueItemEntity;
    .end local v8    # "_tmpId":J
    .end local v10    # "_tmpQueueId":J
    .end local v12    # "_tmpSongId":J
    .end local v14    # "_tmpOrder":I
    goto :goto_0

    .line 1430
    :cond_0
    nop

    .line 1432
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1433
    iget-object v6, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$35;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v6}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 1430
    return-object v5

    .line 1432
    .end local v1    # "_cursorIndexOfId":I
    .end local v2    # "_cursorIndexOfQueueId":I
    .end local v3    # "_cursorIndexOfSongId":I
    .end local v4    # "_cursorIndexOfOrder":I
    .end local v5    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/QueueItemEntity;>;"
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1433
    iget-object v2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$35;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v2}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 1434
    throw v1
.end method
