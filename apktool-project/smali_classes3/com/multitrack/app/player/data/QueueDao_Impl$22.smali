.class Lcom/multitrack/app/player/data/QueueDao_Impl$22;
.super Ljava/lang/Object;
.source "QueueDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueDao_Impl;->observeQueues()Lkotlinx/coroutines/flow/Flow;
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
        "Lcom/multitrack/app/player/data/QueueEntity;",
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

    .line 466
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$22;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$22;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 466
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/QueueDao_Impl$22;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 470
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$22;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v2, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$22;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 472
    .local v2, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "id"

    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 473
    .local v0, "_cursorIndexOfId":I
    const-string v3, "name"

    invoke-static {v2, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 474
    .local v3, "_cursorIndexOfName":I
    const-string v5, "sourceType"

    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 475
    .local v5, "_cursorIndexOfSourceType":I
    const-string v6, "sourceId"

    invoke-static {v2, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    .line 476
    .local v6, "_cursorIndexOfSourceId":I
    const-string v7, "cursorIndex"

    invoke-static {v2, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    .line 477
    .local v7, "_cursorIndexOfCursorIndex":I
    const-string v8, "cursorPositionMs"

    invoke-static {v2, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    .line 478
    .local v8, "_cursorIndexOfCursorPositionMs":I
    const-string v9, "shuffleMode"

    invoke-static {v2, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    .line 479
    .local v9, "_cursorIndexOfShuffleMode":I
    const-string v10, "repeatMode"

    invoke-static {v2, v10}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    .line 480
    .local v10, "_cursorIndexOfRepeatMode":I
    const-string v11, "isActive"

    invoke-static {v2, v11}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    .line 481
    .local v11, "_cursorIndexOfIsActive":I
    const-string v12, "updatedAt"

    invoke-static {v2, v12}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    .line 482
    .local v12, "_cursorIndexOfUpdatedAt":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    .line 483
    .local v13, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/QueueEntity;>;"
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_3

    .line 486
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    .line 488
    .local v16, "_tmpId":J
    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_0

    .line 489
    const/4 v14, 0x0

    .local v14, "_tmpName":Ljava/lang/String;
    goto :goto_1

    .line 491
    .end local v14    # "_tmpName":Ljava/lang/String;
    :cond_0
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 494
    .restart local v14    # "_tmpName":Ljava/lang/String;
    :goto_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    if-eqz v15, :cond_1

    .line 495
    const/4 v15, 0x0

    move-object/from16 v30, v15

    .local v15, "_tmpSourceType":Ljava/lang/String;
    goto :goto_2

    .line 497
    .end local v15    # "_tmpSourceType":Ljava/lang/String;
    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v30, v15

    .line 500
    .local v30, "_tmpSourceType":Ljava/lang/String;
    :goto_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v20

    .line 502
    .local v20, "_tmpSourceId":J
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    .line 504
    .local v22, "_tmpCursorIndex":I
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    .line 506
    .local v23, "_tmpCursorPositionMs":J
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    .line 508
    .local v25, "_tmpShuffleMode":I
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    .line 511
    .local v26, "_tmpRepeatMode":I
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    move/from16 v31, v15

    .line 512
    .local v31, "_tmp":I
    if-eqz v31, :cond_2

    const/4 v15, 0x1

    move/from16 v27, v15

    goto :goto_3

    :cond_2
    move/from16 v27, v4

    .line 514
    .local v27, "_tmpIsActive":Z
    :goto_3
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v28

    .line 515
    .local v28, "_tmpUpdatedAt":J
    new-instance v32, Lcom/multitrack/app/player/data/QueueEntity;

    move-object/from16 v15, v32

    move-object/from16 v18, v14

    move-object/from16 v19, v30

    invoke-direct/range {v15 .. v29}, Lcom/multitrack/app/player/data/QueueEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)V

    move-object/from16 v15, v32

    .line 516
    .local v15, "_item":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-interface {v13, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    nop

    .end local v14    # "_tmpName":Ljava/lang/String;
    .end local v15    # "_item":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v16    # "_tmpId":J
    .end local v20    # "_tmpSourceId":J
    .end local v22    # "_tmpCursorIndex":I
    .end local v23    # "_tmpCursorPositionMs":J
    .end local v25    # "_tmpShuffleMode":I
    .end local v26    # "_tmpRepeatMode":I
    .end local v27    # "_tmpIsActive":Z
    .end local v28    # "_tmpUpdatedAt":J
    .end local v30    # "_tmpSourceType":Ljava/lang/String;
    .end local v31    # "_tmp":I
    goto :goto_0

    .line 518
    :cond_3
    nop

    .line 520
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 518
    return-object v13

    .line 520
    .end local v0    # "_cursorIndexOfId":I
    .end local v3    # "_cursorIndexOfName":I
    .end local v5    # "_cursorIndexOfSourceType":I
    .end local v6    # "_cursorIndexOfSourceId":I
    .end local v7    # "_cursorIndexOfCursorIndex":I
    .end local v8    # "_cursorIndexOfCursorPositionMs":I
    .end local v9    # "_cursorIndexOfShuffleMode":I
    .end local v10    # "_cursorIndexOfRepeatMode":I
    .end local v11    # "_cursorIndexOfIsActive":I
    .end local v12    # "_cursorIndexOfUpdatedAt":I
    .end local v13    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/QueueEntity;>;"
    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 521
    throw v0
.end method

.method protected finalize()V
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$22;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 527
    return-void
.end method
