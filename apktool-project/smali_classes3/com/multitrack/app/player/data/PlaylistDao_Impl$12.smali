.class Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/PlaylistDao_Impl;->byId(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/multitrack/app/player/data/PlaylistEntity;",
        ">;"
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

    .line 278
    iput-object p1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/multitrack/app/player/data/PlaylistEntity;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 282
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 284
    .local v0, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v1, "id"

    invoke-static {v0, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 285
    .local v1, "_cursorIndexOfId":I
    const-string v2, "name"

    invoke-static {v0, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 286
    .local v2, "_cursorIndexOfName":I
    const-string v3, "createdAt"

    invoke-static {v0, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 288
    .local v3, "_cursorIndexOfCreatedAt":I
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 290
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 292
    .local v6, "_tmpId":J
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 293
    const/4 v4, 0x0

    .local v4, "_tmpName":Ljava/lang/String;
    goto :goto_0

    .line 295
    .end local v4    # "_tmpName":Ljava/lang/String;
    :cond_0
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 298
    .restart local v4    # "_tmpName":Ljava/lang/String;
    :goto_0
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 299
    .local v9, "_tmpCreatedAt":J
    new-instance v11, Lcom/multitrack/app/player/data/PlaylistEntity;

    move-object v5, v11

    move-object v8, v4

    invoke-direct/range {v5 .. v10}, Lcom/multitrack/app/player/data/PlaylistEntity;-><init>(JLjava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v11

    .line 300
    .end local v6    # "_tmpId":J
    .end local v9    # "_tmpCreatedAt":J
    .local v4, "_result":Lcom/multitrack/app/player/data/PlaylistEntity;
    goto :goto_1

    .line 301
    .end local v4    # "_result":Lcom/multitrack/app/player/data/PlaylistEntity;
    :cond_1
    const/4 v4, 0x0

    .line 303
    .restart local v4    # "_result":Lcom/multitrack/app/player/data/PlaylistEntity;
    :goto_1
    nop

    .line 305
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 306
    iget-object v5, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v5}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 303
    return-object v4

    .line 305
    .end local v1    # "_cursorIndexOfId":I
    .end local v2    # "_cursorIndexOfName":I
    .end local v3    # "_cursorIndexOfCreatedAt":I
    .end local v4    # "_result":Lcom/multitrack/app/player/data/PlaylistEntity;
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 306
    iget-object v2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v2}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 307
    throw v1
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 278
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$12;->call()Lcom/multitrack/app/player/data/PlaylistEntity;

    move-result-object v0

    return-object v0
.end method
