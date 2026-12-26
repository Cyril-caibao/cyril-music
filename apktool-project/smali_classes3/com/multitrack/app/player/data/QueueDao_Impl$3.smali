.class Lcom/multitrack/app/player/data/QueueDao_Impl$3;
.super Landroidx/room/EntityDeletionOrUpdateAdapter;
.source "QueueDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityDeletionOrUpdateAdapter<",
        "Lcom/multitrack/app/player/data/QueueEntity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/QueueDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/QueueDao_Impl;
    .param p2, "database"    # Landroidx/room/RoomDatabase;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "database"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$3;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method protected bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lcom/multitrack/app/player/data/QueueEntity;)V
    .locals 4
    .param p1, "statement"    # Landroidx/sqlite/db/SupportSQLiteStatement;
    .param p2, "entity"    # Lcom/multitrack/app/player/data/QueueEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "statement",
            "entity"
        }
    .end annotation

    .line 117
    const/4 v0, 0x1

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 118
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 119
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 121
    :cond_0
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 123
    :goto_0
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceType()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    if-nez v0, :cond_1

    .line 124
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 126
    :cond_1
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 128
    :goto_1
    const/4 v0, 0x4

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 129
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x5

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 130
    const/4 v0, 0x6

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorPositionMs()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 131
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getShuffleMode()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x7

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 132
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getRepeatMode()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x8

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 133
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->isActive()Z

    move-result v0

    .line 134
    .local v0, "_tmp":I
    const/16 v1, 0x9

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 135
    const/16 v1, 0xa

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getUpdatedAt()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 136
    const/16 v1, 0xb

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 137
    return-void
.end method

.method protected bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010
        }
        names = {
            "statement",
            "entity"
        }
    .end annotation

    .line 107
    check-cast p2, Lcom/multitrack/app/player/data/QueueEntity;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/QueueDao_Impl$3;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lcom/multitrack/app/player/data/QueueEntity;)V

    return-void
.end method

.method protected createQuery()Ljava/lang/String;
    .locals 1

    .line 111
    const-string v0, "UPDATE OR ABORT `queues` SET `id` = ?,`name` = ?,`sourceType` = ?,`sourceId` = ?,`cursorIndex` = ?,`cursorPositionMs` = ?,`shuffleMode` = ?,`repeatMode` = ?,`isActive` = ?,`updatedAt` = ? WHERE `id` = ?"

    return-object v0
.end method
