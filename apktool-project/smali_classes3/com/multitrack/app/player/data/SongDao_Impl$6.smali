.class Lcom/multitrack/app/player/data/SongDao_Impl$6;
.super Ljava/lang/Object;
.source "SongDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/SongDao_Impl;->updateTags(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic val$album:Ljava/lang/String;

.field final synthetic val$albumArtist:Ljava/lang/String;

.field final synthetic val$artist:Ljava/lang/String;

.field final synthetic val$disc:I

.field final synthetic val$genre:Ljava/lang/String;

.field final synthetic val$id:J

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$track:I

.field final synthetic val$year:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongDao_Impl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJ)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/SongDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$title",
            "val$artist",
            "val$album",
            "val$albumArtist",
            "val$genre",
            "val$year",
            "val$track",
            "val$disc",
            "val$id"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 241
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    iput-object p2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$artist:Ljava/lang/String;

    iput-object p4, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$album:Ljava/lang/String;

    iput-object p5, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$albumArtist:Ljava/lang/String;

    iput-object p6, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$genre:Ljava/lang/String;

    iput p7, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$year:I

    iput p8, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$track:I

    iput p9, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$disc:I

    iput-wide p10, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$id:J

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

    .line 241
    invoke-virtual {p0}, Lcom/multitrack/app/player/data/SongDao_Impl$6;->call()Lkotlin/Unit;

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

    .line 245
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v0}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__preparedStmtOfUpdateTags(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 246
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 247
    .local v1, "_argIndex":I
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$title:Ljava/lang/String;

    if-nez v2, :cond_0

    .line 248
    invoke-interface {v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 250
    :cond_0
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$title:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 252
    :goto_0
    const/4 v1, 0x2

    .line 253
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$artist:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 254
    invoke-interface {v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 256
    :cond_1
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$artist:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 258
    :goto_1
    const/4 v1, 0x3

    .line 259
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$album:Ljava/lang/String;

    if-nez v2, :cond_2

    .line 260
    invoke-interface {v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 262
    :cond_2
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$album:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 264
    :goto_2
    const/4 v1, 0x4

    .line 265
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$albumArtist:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 266
    invoke-interface {v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_3

    .line 268
    :cond_3
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$albumArtist:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 270
    :goto_3
    const/4 v1, 0x5

    .line 271
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$genre:Ljava/lang/String;

    if-nez v2, :cond_4

    .line 272
    invoke-interface {v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_4

    .line 274
    :cond_4
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$genre:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 276
    :goto_4
    const/4 v1, 0x6

    .line 277
    iget v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$year:I

    int-to-long v2, v2

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 278
    const/4 v1, 0x7

    .line 279
    iget v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$track:I

    int-to-long v2, v2

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 280
    const/16 v1, 0x8

    .line 281
    iget v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$disc:I

    int-to-long v2, v2

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 282
    const/16 v1, 0x9

    .line 283
    iget-wide v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->val$id:J

    invoke-interface {v0, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 285
    :try_start_0
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 287
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 288
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v2}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V

    .line 289
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    :try_start_2
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 294
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__preparedStmtOfUpdateTags(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 289
    return-object v2

    .line 291
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__db(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 292
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 294
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lcom/multitrack/app/player/data/SongDao_Impl$6;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-static {v3}, Lcom/multitrack/app/player/data/SongDao_Impl;->-$$Nest$fget__preparedStmtOfUpdateTags(Lcom/multitrack/app/player/data/SongDao_Impl;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 295
    throw v2
.end method
