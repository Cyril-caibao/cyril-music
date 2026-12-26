.class Lcom/multitrack/app/player/data/FolderDao_Impl$5;
.super Ljava/lang/Object;
.source "FolderDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/FolderDao_Impl;->observeChildren(J)Lkotlinx/coroutines/flow/Flow;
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
        "Lcom/multitrack/app/player/data/FolderEntity;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/FolderDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/FolderDao_Impl;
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

    .line 123
    iput-object p1, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$5;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$5;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 123
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/FolderDao_Impl$5;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 127
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/multitrack/app/player/data/FolderDao_Impl$5;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v2, v1, Lcom/multitrack/app/player/data/FolderDao_Impl$5;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v3, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 129
    .local v2, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "id"

    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 130
    .local v0, "_cursorIndexOfId":I
    const-string v3, "path"

    invoke-static {v2, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 131
    .local v3, "_cursorIndexOfPath":I
    const-string v4, "parentId"

    invoke-static {v2, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 132
    .local v4, "_cursorIndexOfParentId":I
    const-string v5, "name"

    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 133
    .local v5, "_cursorIndexOfName":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 134
    .local v6, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/FolderEntity;>;"
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 137
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 139
    .local v9, "_tmpId":J
    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 140
    const/4 v7, 0x0

    .local v7, "_tmpPath":Ljava/lang/String;
    goto :goto_1

    .line 142
    .end local v7    # "_tmpPath":Ljava/lang/String;
    :cond_0
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 145
    .restart local v7    # "_tmpPath":Ljava/lang/String;
    :goto_1
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 147
    .local v12, "_tmpParentId":J
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 148
    const/4 v8, 0x0

    move-object v15, v8

    .local v8, "_tmpName":Ljava/lang/String;
    goto :goto_2

    .line 150
    .end local v8    # "_tmpName":Ljava/lang/String;
    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    move-object v15, v8

    .line 152
    .local v15, "_tmpName":Ljava/lang/String;
    :goto_2
    new-instance v16, Lcom/multitrack/app/player/data/FolderEntity;

    move-object/from16 v8, v16

    move-object v11, v7

    move-object v14, v15

    invoke-direct/range {v8 .. v14}, Lcom/multitrack/app/player/data/FolderEntity;-><init>(JLjava/lang/String;JLjava/lang/String;)V

    move-object/from16 v8, v16

    .line 153
    .local v8, "_item":Lcom/multitrack/app/player/data/FolderEntity;
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    nop

    .end local v7    # "_tmpPath":Ljava/lang/String;
    .end local v8    # "_item":Lcom/multitrack/app/player/data/FolderEntity;
    .end local v9    # "_tmpId":J
    .end local v12    # "_tmpParentId":J
    .end local v15    # "_tmpName":Ljava/lang/String;
    goto :goto_0

    .line 155
    :cond_2
    nop

    .line 157
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 155
    return-object v6

    .line 157
    .end local v0    # "_cursorIndexOfId":I
    .end local v3    # "_cursorIndexOfPath":I
    .end local v4    # "_cursorIndexOfParentId":I
    .end local v5    # "_cursorIndexOfName":I
    .end local v6    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/FolderEntity;>;"
    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 158
    throw v0
.end method

.method protected finalize()V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$5;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 164
    return-void
.end method
