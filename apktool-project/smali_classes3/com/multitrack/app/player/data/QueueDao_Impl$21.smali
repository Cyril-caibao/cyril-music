.class Lcom/multitrack/app/player/data/QueueDao_Impl$21;
.super Ljava/lang/Object;
.source "QueueDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueDao_Impl;->saveCursor(JIJJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

.field final synthetic val$at:J

.field final synthetic val$id:J

.field final synthetic val$index:I

.field final synthetic val$pos:J


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueDao_Impl;IJJJ)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/QueueDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$index",
            "val$pos",
            "val$at",
            "val$id"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 433
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    iput p2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$index:I

    iput-wide p3, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$pos:J

    iput-wide p5, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$at:J

    iput-wide p7, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$id:J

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

    .line 433
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->call()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lkotlin/Unit;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 437
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__preparedStmtOfSaveCursor(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 438
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 439
    .local v1, "_argIndex":I
    iget v2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$index:I

    int-to-long v2, v2

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 440
    const/4 v1, 0x2

    .line 441
    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$pos:J

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 442
    const/4 v1, 0x3

    .line 443
    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$at:J

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 444
    const/4 v1, 0x4

    .line 445
    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->val$id:J

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 447
    :try_start_0
    iget-object v2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 449
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 450
    iget-object v2, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 451
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 453
    :try_start_2
    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 456
    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__preparedStmtOfSaveCursor(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 451
    return-object v2

    .line 453
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 454
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 456
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$21;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/QueueDao_Impl;->-$$Nest$fget__preparedStmtOfSaveCursor(Lcom/multitrack/app/player/data/QueueDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 457
    throw v2
.end method
