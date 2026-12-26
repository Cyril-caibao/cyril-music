.class Lcom/multitrack/app/player/data/SongDao_Impl$2;
.super Landroidx/room/EntityDeletionOrUpdateAdapter;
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
        "Landroidx/room/EntityDeletionOrUpdateAdapter<",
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

    .line 119
    iput-object p1, p0, Lcom/multitrack/app/player/data/SongDao_Impl$2;->this$0:Lcom/multitrack/app/player/data/SongDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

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

    .line 129
    const/4 v0, 0x1

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 130
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getUri()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 131
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 133
    :cond_0
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 135
    :goto_0
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    if-nez v0, :cond_1

    .line 136
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 138
    :cond_1
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 140
    :goto_1
    const/4 v0, 0x4

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getFolderId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 141
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    if-nez v0, :cond_2

    .line 142
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 144
    :cond_2
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 146
    :goto_2
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtist()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    if-nez v0, :cond_3

    .line 147
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_3

    .line 149
    :cond_3
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtist()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 151
    :goto_3
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbum()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x7

    if-nez v0, :cond_4

    .line 152
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_4

    .line 154
    :cond_4
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbum()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 156
    :goto_4
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbumArtist()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    if-nez v0, :cond_5

    .line 157
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_5

    .line 159
    :cond_5
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getAlbumArtist()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 161
    :goto_5
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getComposer()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x9

    if-nez v0, :cond_6

    .line 162
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_6

    .line 164
    :cond_6
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getComposer()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 166
    :goto_6
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getGenre()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    if-nez v0, :cond_7

    .line 167
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_7

    .line 169
    :cond_7
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getGenre()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 171
    :goto_7
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getYear()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0xb

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 172
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getTrack()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0xc

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 173
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getDisc()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0xd

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 174
    const/16 v0, 0xe

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getDurationMs()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 175
    const/16 v0, 0xf

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getSizeBytes()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 176
    const/16 v0, 0x10

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getMtime()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 177
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtworkPath()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x11

    if-nez v0, :cond_8

    .line 178
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_8

    .line 180
    :cond_8
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getArtworkPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 182
    :goto_8
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getHasEmbeddedLyrics()Z

    move-result v0

    .line 183
    .local v0, "_tmp":I
    const/16 v1, 0x12

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 184
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getPlayCount()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0x13

    invoke-interface {p1, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 185
    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getSkipCount()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0x14

    invoke-interface {p1, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 186
    const/16 v1, 0x15

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getLastPlayedAt()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 187
    const/16 v1, 0x16

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getDateAdded()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 188
    const/16 v1, 0x17

    invoke-virtual {p2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 189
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

    .line 119
    check-cast p2, Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/SongDao_Impl$2;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lcom/multitrack/app/player/data/SongEntity;)V

    return-void
.end method

.method protected createQuery()Ljava/lang/String;
    .locals 1

    .line 123
    const-string v0, "UPDATE OR ABORT `songs` SET `id` = ?,`uri` = ?,`path` = ?,`folderId` = ?,`title` = ?,`artist` = ?,`album` = ?,`albumArtist` = ?,`composer` = ?,`genre` = ?,`year` = ?,`track` = ?,`disc` = ?,`durationMs` = ?,`sizeBytes` = ?,`mtime` = ?,`artworkPath` = ?,`hasEmbeddedLyrics` = ?,`playCount` = ?,`skipCount` = ?,`lastPlayedAt` = ?,`dateAdded` = ? WHERE `id` = ?"

    return-object v0
.end method
