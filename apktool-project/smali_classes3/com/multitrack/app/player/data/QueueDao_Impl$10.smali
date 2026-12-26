.class Lcom/multitrack/app/player/data/QueueDao_Impl$10;
.super Landroidx/room/SharedSQLiteStatement;
.source "QueueDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/QueueDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 187
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueDao_Impl$10;->this$0:Lcom/multitrack/app/player/data/QueueDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/SharedSQLiteStatement;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public createQuery()Ljava/lang/String;
    .locals 2

    .line 191
    const-string v0, "UPDATE queues SET cursorIndex = ?, cursorPositionMs = ?, updatedAt = ? WHERE id = ?"

    .line 192
    .local v0, "_query":Ljava/lang/String;
    const-string v1, "UPDATE queues SET cursorIndex = ?, cursorPositionMs = ?, updatedAt = ? WHERE id = ?"

    return-object v1
.end method
