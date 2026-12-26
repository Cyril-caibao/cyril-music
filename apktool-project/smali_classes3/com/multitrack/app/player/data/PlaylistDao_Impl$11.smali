.class Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/PlaylistDao_Impl;->observeAll()Lkotlinx/coroutines/flow/Flow;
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
        "Lcom/multitrack/app/player/data/PlaylistEntity;",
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

    .line 233
    iput-object p1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 233
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 237
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 239
    .local v0, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v1, "id"

    invoke-static {v0, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 240
    .local v1, "_cursorIndexOfId":I
    const-string v2, "name"

    invoke-static {v0, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 241
    .local v2, "_cursorIndexOfName":I
    const-string v3, "createdAt"

    invoke-static {v0, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 242
    .local v3, "_cursorIndexOfCreatedAt":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 243
    .local v4, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistEntity;>;"
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 246
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 248
    .local v7, "_tmpId":J
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 249
    const/4 v5, 0x0

    .local v5, "_tmpName":Ljava/lang/String;
    goto :goto_1

    .line 251
    .end local v5    # "_tmpName":Ljava/lang/String;
    :cond_0
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 254
    .restart local v5    # "_tmpName":Ljava/lang/String;
    :goto_1
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 255
    .local v10, "_tmpCreatedAt":J
    new-instance v12, Lcom/multitrack/app/player/data/PlaylistEntity;

    move-object v6, v12

    move-object v9, v5

    invoke-direct/range {v6 .. v11}, Lcom/multitrack/app/player/data/PlaylistEntity;-><init>(JLjava/lang/String;J)V

    move-object v6, v12

    .line 256
    .local v6, "_item":Lcom/multitrack/app/player/data/PlaylistEntity;
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 257
    nop

    .end local v5    # "_tmpName":Ljava/lang/String;
    .end local v6    # "_item":Lcom/multitrack/app/player/data/PlaylistEntity;
    .end local v7    # "_tmpId":J
    .end local v10    # "_tmpCreatedAt":J
    goto :goto_0

    .line 258
    :cond_1
    nop

    .line 260
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 258
    return-object v4

    .line 260
    .end local v1    # "_cursorIndexOfId":I
    .end local v2    # "_cursorIndexOfName":I
    .end local v3    # "_cursorIndexOfCreatedAt":I
    .end local v4    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/PlaylistEntity;>;"
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 261
    throw v1
.end method

.method protected finalize()V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$11;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 267
    return-void
.end method
