.class Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/PlaylistDao_Impl;->items(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/multitrack/app/player/data/PlaylistItemEntity;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/PlaylistDao_Impl;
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

    .line 425
    iput-object p1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 425
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistItemEntity;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 429
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 431
    .local v0, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v1, "id"

    invoke-static {v0, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 432
    .local v1, "_cursorIndexOfId":I
    const-string v2, "playlistId"

    invoke-static {v0, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 433
    .local v2, "_cursorIndexOfPlaylistId":I
    const-string v3, "songId"

    invoke-static {v0, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 434
    .local v3, "_cursorIndexOfSongId":I
    const-string v4, "order"

    invoke-static {v0, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 435
    .local v4, "_cursorIndexOfOrder":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 436
    .local v5, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistItemEntity;>;"
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 439
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 441
    .local v8, "_tmpId":J
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 443
    .local v10, "_tmpPlaylistId":J
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 445
    .local v12, "_tmpSongId":J
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 446
    .local v14, "_tmpOrder":I
    new-instance v6, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    move-object v7, v6

    invoke-direct/range {v7 .. v14}, Lcom/multitrack/app/player/data/PlaylistItemEntity;-><init>(JJJI)V

    .line 447
    .local v6, "_item":Lcom/multitrack/app/player/data/PlaylistItemEntity;
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 448
    nop

    .end local v6    # "_item":Lcom/multitrack/app/player/data/PlaylistItemEntity;
    .end local v8    # "_tmpId":J
    .end local v10    # "_tmpPlaylistId":J
    .end local v12    # "_tmpSongId":J
    .end local v14    # "_tmpOrder":I
    goto :goto_0

    .line 449
    :cond_0
    nop

    .line 451
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 452
    iget-object v6, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v6}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 449
    return-object v5

    .line 451
    .end local v1    # "_cursorIndexOfId":I
    .end local v2    # "_cursorIndexOfPlaylistId":I
    .end local v3    # "_cursorIndexOfSongId":I
    .end local v4    # "_cursorIndexOfOrder":I
    .end local v5    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistItemEntity;>;"
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 452
    iget-object v2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$16;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v2}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 453
    throw v1
.end method
