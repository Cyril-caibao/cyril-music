.class Lcom/multitrack/app/player/data/SongDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
.source "SongDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/data/SongDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityInsertionAdapter<",
        "Lcom/multitrack/app/player/data/SongEntity;",
        ">;"
    }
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

    .line 48
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$1;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method protected bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lcom/multitrack/app/player/data/SongEntity;)V
    .locals 4
    .param p1, "statement"    # Landroidx/sqlite/db/SupportSQLiteStatement;
    .param p2, "entity"    # Lcom/multitrack/app/player/data/SongEntity;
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

    .line 58
    const/4 v0, 0x1

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 59
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getUri()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 60
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 64
    :goto_0
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    if-nez v0, :cond_1

    .line 65
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 67
    :cond_1
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 69
    :goto_1
    const/4 v0, 0x4

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getFolderId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 70
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    if-nez v0, :cond_2

    .line 71
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 73
    :cond_2
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 75
    :goto_2
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtist()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    if-nez v0, :cond_3

    .line 76
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_3

    .line 78
    :cond_3
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtist()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 80
    :goto_3
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbum()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x7

    if-nez v0, :cond_4

    .line 81
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_4

    .line 83
    :cond_4
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbum()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 85
    :goto_4
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbumArtist()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    if-nez v0, :cond_5

    .line 86
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_5

    .line 88
    :cond_5
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbumArtist()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 90
    :goto_5
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getComposer()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x9

    if-nez v0, :cond_6

    .line 91
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_6

    .line 93
    :cond_6
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getComposer()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 95
    :goto_6
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getGenre()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    if-nez v0, :cond_7

    .line 96
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_7

    .line 98
    :cond_7
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getGenre()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 100
    :goto_7
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getYear()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0xb

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 101
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getTrack()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0xc

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 102
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getDisc()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0xd

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 103
    const/16 v0, 0xe

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getDurationMs()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 104
    const/16 v0, 0xf

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getSizeBytes()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 105
    const/16 v0, 0x10

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getMtime()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 106
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtworkPath()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x11

    if-nez v0, :cond_8

    .line 107
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_8

    .line 109
    :cond_8
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtworkPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 111
    :goto_8
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getHasEmbeddedLyrics()Z

    move-result v0

    .line 112
    .local v0, "_tmp":I
    const/16 v1, 0x12

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 113
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getPlayCount()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0x13

    invoke-interface {p1, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 114
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getSkipCount()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0x14

    invoke-interface {p1, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 115
    const/16 v1, 0x15

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getLastPlayedAt()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 116
    const/16 v1, 0x16

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getDateAdded()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 117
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

    .line 48
    check-cast p2, Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/SongDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lcom/multitrack/app/player/data/SongEntity;)V

    return-void
.end method

.method protected createQuery()Ljava/lang/String;
    .locals 1

    .line 52
    const-string v0, "INSERT OR REPLACE INTO `songs` (`id`,`uri`,`path`,`folderId`,`title`,`artist`,`album`,`albumArtist`,`composer`,`genre`,`year`,`track`,`disc`,`durationMs`,`sizeBytes`,`mtime`,`artworkPath`,`hasEmbeddedLyrics`,`playCount`,`skipCount`,`lastPlayedAt`,`dateAdded`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object v0
.end method
