.class public abstract Lcom/multitrack/app/player/data/PlayerDb;
.super Landroidx/room/RoomDatabase;
.source "PlayerDb.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\'\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H&J\u0008\u0010\u0005\u001a\u00020\u0006H&J\u0008\u0010\u0007\u001a\u00020\u0008H&J\u0008\u0010\t\u001a\u00020\nH&J\u0008\u0010\u000b\u001a\u00020\u000cH&\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/PlayerDb;",
        "Landroidx/room/RoomDatabase;",
        "()V",
        "folderDao",
        "Lcom/multitrack/app/player/data/FolderDao;",
        "playlistDao",
        "Lcom/multitrack/app/player/data/PlaylistDao;",
        "queueDao",
        "Lcom/multitrack/app/player/data/QueueDao;",
        "songDao",
        "Lcom/multitrack/app/player/data/SongDao;",
        "statDao",
        "Lcom/multitrack/app/player/data/StatDao;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 235
    invoke-direct {p0}, Landroidx/room/RoomDatabase;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract folderDao()Lcom/multitrack/app/player/data/FolderDao;
.end method

.method public abstract playlistDao()Lcom/multitrack/app/player/data/PlaylistDao;
.end method

.method public abstract queueDao()Lcom/multitrack/app/player/data/QueueDao;
.end method

.method public abstract songDao()Lcom/multitrack/app/player/data/SongDao;
.end method

.method public abstract statDao()Lcom/multitrack/app/player/data/StatDao;
.end method
