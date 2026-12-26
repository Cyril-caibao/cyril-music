.class Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/PlaylistDao_Impl;->observeItems(J)Lkotlinx/coroutines/flow/Flow;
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

    .line 464
    iput-object p1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 464
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;->call()Ljava/util/List;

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

    .line 468
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 470
    .local v0, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v1, "id"

    invoke-static {v0, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 471
    .local v1, "_cursorIndexOfId":I
    const-string v2, "playlistId"

    invoke-static {v0, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 472
    .local v2, "_cursorIndexOfPlaylistId":I
    const-string v3, "songId"

    invoke-static {v0, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 473
    .local v3, "_cursorIndexOfSongId":I
    const-string v4, "order"

    invoke-static {v0, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 474
    .local v4, "_cursorIndexOfOrder":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 475
    .local v5, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistItemEntity;>;"
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 478
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 480
    .local v8, "_tmpId":J
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 482
    .local v10, "_tmpPlaylistId":J
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 484
    .local v12, "_tmpSongId":J
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 485
    .local v14, "_tmpOrder":I
    new-instance v6, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    move-object v7, v6

    invoke-direct/range {v7 .. v14}, Lcom/multitrack/app/player/data/PlaylistItemEntity;-><init>(JJJI)V

    .line 486
    .local v6, "_item":Lcom/multitrack/app/player/data/PlaylistItemEntity;
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 487
    nop

    .end local v6    # "_item":Lcom/multitrack/app/player/data/PlaylistItemEntity;
    .end local v8    # "_tmpId":J
    .end local v10    # "_tmpPlaylistId":J
    .end local v12    # "_tmpSongId":J
    .end local v14    # "_tmpOrder":I
    goto :goto_0

    .line 488
    :cond_0
    nop

    .line 490
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 488
    return-object v5

    .line 490
    .end local v1    # "_cursorIndexOfId":I
    .end local v2    # "_cursorIndexOfPlaylistId":I
    .end local v3    # "_cursorIndexOfSongId":I
    .end local v4    # "_cursorIndexOfOrder":I
    .end local v5    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistItemEntity;>;"
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 491
    throw v1
.end method

.method protected finalize()V
    .locals 1

    .line 496
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$17;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 497
    return-void
.end method
