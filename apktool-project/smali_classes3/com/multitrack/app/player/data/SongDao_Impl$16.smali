.class Lcom/multitrack/app/player/data/SongDao_Impl$16;
.super Ljava/lang/Object;
.source "SongDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/SongDao_Impl;->deleteByIds(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

.field final synthetic val$ids:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongDao_Impl;Ljava/util/List;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/SongDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$ids"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1313
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->val$ids:Ljava/util/List;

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

    .line 1313
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/SongDao_Impl$16;->call()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lkotlin/Unit;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1317
    invoke-static {}, Landroidx/room/util/StringUtil;->newStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1318
    .local v0, "_stringBuilder":Ljava/lang/StringBuilder;
    const-string v1, "DELETE FROM songs WHERE id IN ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1319
    iget-object v1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->val$ids:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 1320
    .local v1, "_inputSize":I
    invoke-static {v0, v1}, Landroidx/room/util/StringUtil;->appendPlaceholders(Ljava/lang/StringBuilder;I)V

    .line 1321
    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1322
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1323
    .local v2, "_sql":Ljava/lang/String;
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroidx/room/RoomDatabase;->compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v3

    .line 1324
    .local v3, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v4, 0x1

    .line 1325
    .local v4, "_argIndex":I
    iget-object v5, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->val$ids:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    .line 1326
    .local v6, "_item":Ljava/lang/Long;
    if-nez v6, :cond_0

    .line 1327
    invoke-interface {v3, v4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 1329
    :cond_0
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-interface {v3, v4, v7, v8}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 1331
    :goto_1
    nop

    .end local v6    # "_item":Ljava/lang/Long;
    add-int/lit8 v4, v4, 0x1

    .line 1332
    goto :goto_0

    .line 1333
    :cond_1
    iget-object v5, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v5}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 1335
    :try_start_0
    invoke-interface {v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 1336
    iget-object v5, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v5}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 1337
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1339
    iget-object v6, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v6}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 1337
    return-object v5

    .line 1339
    :catchall_0
    move-exception v5

    iget-object v6, p0, Lcom/multitrack/app/player/data/SongDao_Impl$16;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v6}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 1340
    throw v5
.end method
