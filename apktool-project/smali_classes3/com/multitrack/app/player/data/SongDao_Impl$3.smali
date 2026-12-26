.class Lcom/multitrack/app/player/data/SongDao_Impl$3;
.super Landroidx/room/SharedSQLiteStatement;
.source "SongDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/SongDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/data/SongDao_Impl;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/multitrack/app/player/data/SongDao_Impl;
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

    .line 191
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$3;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/SharedSQLiteStatement;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public createQuery()Ljava/lang/String;
    .locals 2

    .line 195
    const-string v0, "UPDATE songs SET title=?, artist=?, album=?, albumArtist=?, genre=?, year=?, track=?, disc=? WHERE id=?"

    .line 196
    .local v0, "_query":Ljava/lang/String;
    const-string v1, "UPDATE songs SET title=?, artist=?, album=?, albumArtist=?, genre=?, year=?, track=?, disc=? WHERE id=?"

    return-object v1
.end method
