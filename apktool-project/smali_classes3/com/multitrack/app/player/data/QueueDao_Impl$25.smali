.class Lcom/multitrack/app/player/data/QueueDao_Impl$25;
.super Ljava/lang/Object;
.source "QueueDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueDao_Impl;->activeQueue(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/multitrack/app/player/data/QueueEntity;",
        ">;"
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

    .line 670
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$25;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$25;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/multitrack/app/player/data/QueueEntity;
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 674
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$25;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v2, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$25;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 676
    .local v2, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "id"

    invoke-static {v2, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 677
    .local v0, "_cursorIndexOfId":I
    const-string v3, "name"

    invoke-static {v2, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 678
    .local v3, "_cursorIndexOfName":I
    const-string v5, "sourceType"

    invoke-static {v2, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 679
    .local v5, "_cursorIndexOfSourceType":I
    const-string v6, "sourceId"

    invoke-static {v2, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    .line 680
    .local v6, "_cursorIndexOfSourceId":I
    const-string v7, "cursorIndex"

    invoke-static {v2, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    .line 681
    .local v7, "_cursorIndexOfCursorIndex":I
    const-string v8, "cursorPositionMs"

    invoke-static {v2, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    .line 682
    .local v8, "_cursorIndexOfCursorPositionMs":I
    const-string v9, "shuffleMode"

    invoke-static {v2, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    .line 683
    .local v9, "_cursorIndexOfShuffleMode":I
    const-string v10, "repeatMode"

    invoke-static {v2, v10}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    .line 684
    .local v10, "_cursorIndexOfRepeatMode":I
    const-string v11, "isActive"

    invoke-static {v2, v11}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    .line 685
    .local v11, "_cursorIndexOfIsActive":I
    const-string v12, "updatedAt"

    invoke-static {v2, v12}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    .line 687
    .local v12, "_cursorIndexOfUpdatedAt":I
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v13

    if-eqz v13, :cond_3

    .line 689
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 691
    .local v15, "_tmpId":J
    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_0

    .line 692
    const/4 v13, 0x0

    .local v13, "_tmpName":Ljava/lang/String;
    goto :goto_0

    .line 694
    .end local v13    # "_tmpName":Ljava/lang/String;
    :cond_0
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 697
    .restart local v13    # "_tmpName":Ljava/lang/String;
    :goto_0
    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_1

    .line 698
    const/4 v14, 0x0

    move-object/from16 v29, v14

    .local v14, "_tmpSourceType":Ljava/lang/String;
    goto :goto_1

    .line 700
    .end local v14    # "_tmpSourceType":Ljava/lang/String;
    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v29, v14

    .line 703
    .local v29, "_tmpSourceType":Ljava/lang/String;
    :goto_1
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    .line 705
    .local v19, "_tmpSourceId":J
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    .line 707
    .local v21, "_tmpCursorIndex":I
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v22

    .line 709
    .local v22, "_tmpCursorPositionMs":J
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    .line 711
    .local v24, "_tmpShuffleMode":I
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    .line 714
    .local v25, "_tmpRepeatMode":I
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    move/from16 v30, v14

    .line 715
    .local v30, "_tmp":I
    if-eqz v30, :cond_2

    const/4 v4, 0x1

    :cond_2
    move/from16 v26, v4

    .line 717
    .local v26, "_tmpIsActive":Z
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v27

    .line 718
    .local v27, "_tmpUpdatedAt":J
    new-instance v4, Lcom/multitrack/app/player/data/QueueEntity;

    move-object v14, v4

    move-object/from16 v17, v13

    move-object/from16 v18, v29

    invoke-direct/range {v14 .. v28}, Lcom/multitrack/app/player/data/QueueEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 719
    .end local v13    # "_tmpName":Ljava/lang/String;
    .end local v15    # "_tmpId":J
    .end local v19    # "_tmpSourceId":J
    .end local v21    # "_tmpCursorIndex":I
    .end local v22    # "_tmpCursorPositionMs":J
    .end local v24    # "_tmpShuffleMode":I
    .end local v25    # "_tmpRepeatMode":I
    .end local v26    # "_tmpIsActive":Z
    .end local v27    # "_tmpUpdatedAt":J
    .end local v29    # "_tmpSourceType":Ljava/lang/String;
    .end local v30    # "_tmp":I
    .local v4, "_result":Lcom/multitrack/app/player/data/QueueEntity;
    goto :goto_2

    .line 720
    .end local v4    # "_result":Lcom/multitrack/app/player/data/QueueEntity;
    :cond_3
    const/4 v4, 0x0

    .line 722
    .restart local v4    # "_result":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_2
    nop

    .line 724
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 725
    iget-object v13, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$25;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v13}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 722
    return-object v4

    .line 724
    .end local v0    # "_cursorIndexOfId":I
    .end local v3    # "_cursorIndexOfName":I
    .end local v4    # "_result":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v5    # "_cursorIndexOfSourceType":I
    .end local v6    # "_cursorIndexOfSourceId":I
    .end local v7    # "_cursorIndexOfCursorIndex":I
    .end local v8    # "_cursorIndexOfCursorPositionMs":I
    .end local v9    # "_cursorIndexOfShuffleMode":I
    .end local v10    # "_cursorIndexOfRepeatMode":I
    .end local v11    # "_cursorIndexOfIsActive":I
    .end local v12    # "_cursorIndexOfUpdatedAt":I
    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 725
    iget-object v3, v1, Lcom/multitrack/app/player/data/QueueDao_Impl$25;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 726
    throw v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 670
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/QueueDao_Impl$25;->call()Lcom/multitrack/app/player/data/QueueEntity;

    move-result-object v0

    return-object v0
.end method
