.class Lcom/multitrack/app/player/data/FolderDao_Impl$4;
.super Ljava/lang/Object;
.source "FolderDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/FolderDao_Impl;->clear(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/FolderDao_Impl;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/FolderDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 96
    iput-object p1, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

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

    .line 96
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->call()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lkotlin/Unit;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__preparedStmtOfClear(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 102
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    :try_start_0
    iget-object v1, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v1}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 104
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 105
    iget-object v1, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v1}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 106
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 108
    :try_start_2
    iget-object v2, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 111
    iget-object v2, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__preparedStmtOfClear(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 106
    return-object v1

    .line 108
    :catchall_0
    move-exception v1

    :try_start_3
    iget-object v2, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 109
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 111
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    :catchall_1
    move-exception v1

    iget-object v2, p0, Lcom/multitrack/app/player/data/FolderDao_Impl$4;->this$0:Lcom/multitrack/app/player/data/FolderDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/FolderDao_Impl;->-$$Nest$fget__preparedStmtOfClear(Lcom/multitrack/app/player/data/FolderDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 112
    throw v1
.end method
