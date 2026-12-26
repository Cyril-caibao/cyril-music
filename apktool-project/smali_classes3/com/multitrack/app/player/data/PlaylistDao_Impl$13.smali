.class Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/PlaylistDao_Impl;->itemCount(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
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

    .line 319
    iput-object p1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Integer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 323
    iget-object v0, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;->this$0:Lcom/multitrack/app/player/data/PlaylistDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 326
    .local v0, "_cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 328
    invoke-interface {v0, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 329
    const/4 v1, 0x0

    .local v1, "_tmp":Ljava/lang/Integer;
    goto :goto_0

    .line 331
    .end local v1    # "_tmp":Ljava/lang/Integer;
    :cond_0
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    .restart local v1    # "_tmp":Ljava/lang/Integer;
    :goto_0
    nop

    .line 334
    .local v1, "_result":Ljava/lang/Integer;
    goto :goto_1

    .line 335
    .end local v1    # "_result":Ljava/lang/Integer;
    :cond_1
    const/4 v1, 0x0

    .line 337
    .restart local v1    # "_result":Ljava/lang/Integer;
    :goto_1
    nop

    .line 339
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 340
    iget-object v2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v2}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 337
    return-object v1

    .line 339
    .end local v1    # "_result":Ljava/lang/Integer;
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 340
    iget-object v2, p0, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v2}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 341
    throw v1
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 319
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/PlaylistDao_Impl$13;->call()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
