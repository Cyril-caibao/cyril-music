.class Lcom/multitrack/app/player/data/SongDao_Impl$14;
.super Ljava/lang/Object;
.source "SongDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/SongDao_Impl;->pathMeta(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/multitrack/app/player/data/SongPathMeta;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/SongDao_Impl;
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

    .line 1242
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$14;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$14;->val$_statement:Landroidx/room/RoomSQLiteQuery;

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

    .line 1242
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/SongDao_Impl$14;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongPathMeta;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1246
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/multitrack/app/player/data/SongDao_Impl$14;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v2, v1, Lcom/multitrack/app/player/data/SongDao_Impl$14;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 1248
    .local v2, "_cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    .line 1249
    .local v0, "_cursorIndexOfId":I
    const/4 v3, 0x1

    .line 1250
    .local v3, "_cursorIndexOfPath":I
    const/4 v5, 0x2

    .line 1251
    .local v5, "_cursorIndexOfSizeBytes":I
    const/4 v6, 0x3

    .line 1252
    .local v6, "_cursorIndexOfMtime":I
    :try_start_0
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 1253
    .local v7, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/SongPathMeta;>;"
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1256
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 1258
    .local v10, "_tmpId":J
    const/4 v8, 0x1

    invoke-interface {v2, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 1259
    const/4 v8, 0x0

    .local v8, "_tmpPath":Ljava/lang/String;
    goto :goto_1

    .line 1261
    .end local v8    # "_tmpPath":Ljava/lang/String;
    :cond_0
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 1264
    .restart local v8    # "_tmpPath":Ljava/lang/String;
    :goto_1
    const/4 v9, 0x2

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    .line 1266
    .local v13, "_tmpSizeBytes":J
    const/4 v9, 0x3

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 1267
    .local v15, "_tmpMtime":J
    new-instance v17, Lcom/multitrack/app/player/data/SongPathMeta;

    move-object/from16 v9, v17

    move-object v12, v8

    invoke-direct/range {v9 .. v16}, Lcom/multitrack/app/player/data/SongPathMeta;-><init>(JLjava/lang/String;JJ)V

    move-object/from16 v9, v17

    .line 1268
    .local v9, "_item":Lcom/multitrack/app/player/data/SongPathMeta;
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1269
    nop

    .end local v8    # "_tmpPath":Ljava/lang/String;
    .end local v9    # "_item":Lcom/multitrack/app/player/data/SongPathMeta;
    .end local v10    # "_tmpId":J
    .end local v13    # "_tmpSizeBytes":J
    .end local v15    # "_tmpMtime":J
    goto :goto_0

    .line 1270
    :cond_1
    nop

    .line 1272
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1273
    iget-object v4, v1, Lcom/multitrack/app/player/data/SongDao_Impl$14;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v4}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 1270
    return-object v7

    .line 1272
    .end local v0    # "_cursorIndexOfId":I
    .end local v3    # "_cursorIndexOfPath":I
    .end local v5    # "_cursorIndexOfSizeBytes":I
    .end local v6    # "_cursorIndexOfMtime":I
    .end local v7    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/multitrack/app/player/data/SongPathMeta;>;"
    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1273
    iget-object v3, v1, Lcom/multitrack/app/player/data/SongDao_Impl$14;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v3}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 1274
    throw v0
.end method
