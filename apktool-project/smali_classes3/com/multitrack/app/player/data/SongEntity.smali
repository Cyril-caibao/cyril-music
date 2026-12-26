.class public final Lcom/multitrack/app/player/data/SongEntity;
.super Ljava/lang/Object;
.source "Entities.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008;\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u00d5\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u0012\u0006\u0010\n\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u000f\u0012\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u000f\u0012\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u0017\u0012\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u000f\u0012\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u000f\u0012\u0008\u0008\u0002\u0010\u001a\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u001b\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u001cJ\t\u00107\u001a\u00020\u0003H\u00c6\u0003J\t\u00108\u001a\u00020\u0005H\u00c6\u0003J\t\u00109\u001a\u00020\u000fH\u00c6\u0003J\t\u0010:\u001a\u00020\u000fH\u00c6\u0003J\t\u0010;\u001a\u00020\u000fH\u00c6\u0003J\t\u0010<\u001a\u00020\u0003H\u00c6\u0003J\t\u0010=\u001a\u00020\u0003H\u00c6\u0003J\t\u0010>\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010?\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\t\u0010@\u001a\u00020\u0017H\u00c6\u0003J\t\u0010A\u001a\u00020\u000fH\u00c6\u0003J\t\u0010B\u001a\u00020\u0005H\u00c6\u0003J\t\u0010C\u001a\u00020\u000fH\u00c6\u0003J\t\u0010D\u001a\u00020\u0003H\u00c6\u0003J\t\u0010E\u001a\u00020\u0003H\u00c6\u0003J\t\u0010F\u001a\u00020\u0005H\u00c6\u0003J\t\u0010G\u001a\u00020\u0003H\u00c6\u0003J\t\u0010H\u001a\u00020\u0005H\u00c6\u0003J\t\u0010I\u001a\u00020\u0005H\u00c6\u0003J\t\u0010J\u001a\u00020\u0005H\u00c6\u0003J\t\u0010K\u001a\u00020\u0005H\u00c6\u0003J\t\u0010L\u001a\u00020\u0005H\u00c6\u0003J\u00e7\u0001\u0010M\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\u00052\u0008\u0008\u0002\u0010\n\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00052\u0008\u0008\u0002\u0010\r\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u00032\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00172\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u001a\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u001b\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010N\u001a\u00020\u00172\u0008\u0010O\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010P\u001a\u00020\u000fH\u00d6\u0001J\t\u0010Q\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u0011\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001eR\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u001eR\u0013\u0010\u0015\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u001eR\u0011\u0010\u000c\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u001eR\u0011\u0010\u001b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010$R\u0011\u0010\u0011\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R\u0011\u0010\u0012\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010$R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010$R\u0011\u0010\r\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010\u001eR\u0011\u0010\u0016\u001a\u00020\u0017\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010+R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008,\u0010$R\u0011\u0010\u001a\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008-\u0010$R\u0011\u0010\u0014\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008.\u0010$R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008/\u0010\u001eR\u0011\u0010\u0018\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00080\u0010&R\u0011\u0010\u0013\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00081\u0010$R\u0011\u0010\u0019\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00082\u0010&R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00083\u0010\u001eR\u0011\u0010\u0010\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00084\u0010&R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00085\u0010\u001eR\u0011\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00086\u0010&\u00a8\u0006R"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/SongEntity;",
        "",
        "id",
        "",
        "uri",
        "",
        "path",
        "folderId",
        "title",
        "artist",
        "album",
        "albumArtist",
        "composer",
        "genre",
        "year",
        "",
        "track",
        "disc",
        "durationMs",
        "sizeBytes",
        "mtime",
        "artworkPath",
        "hasEmbeddedLyrics",
        "",
        "playCount",
        "skipCount",
        "lastPlayedAt",
        "dateAdded",
        "(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)V",
        "getAlbum",
        "()Ljava/lang/String;",
        "getAlbumArtist",
        "getArtist",
        "getArtworkPath",
        "getComposer",
        "getDateAdded",
        "()J",
        "getDisc",
        "()I",
        "getDurationMs",
        "getFolderId",
        "getGenre",
        "getHasEmbeddedLyrics",
        "()Z",
        "getId",
        "getLastPlayedAt",
        "getMtime",
        "getPath",
        "getPlayCount",
        "getSizeBytes",
        "getSkipCount",
        "getTitle",
        "getTrack",
        "getUri",
        "getYear",
        "component1",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component15",
        "component16",
        "component17",
        "component18",
        "component19",
        "component2",
        "component20",
        "component21",
        "component22",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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


# instance fields
.field private final album:Ljava/lang/String;

.field private final albumArtist:Ljava/lang/String;

.field private final artist:Ljava/lang/String;

.field private final artworkPath:Ljava/lang/String;

.field private final composer:Ljava/lang/String;

.field private final dateAdded:J

.field private final disc:I

.field private final durationMs:J

.field private final folderId:J

.field private final genre:Ljava/lang/String;

.field private final hasEmbeddedLyrics:Z

.field private final id:J

.field private final lastPlayedAt:J

.field private final mtime:J

.field private final path:Ljava/lang/String;

.field private final playCount:I

.field private final sizeBytes:J

.field private final skipCount:I

.field private final title:Ljava/lang/String;

.field private final track:I

.field private final uri:Ljava/lang/String;

.field private final year:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)V
    .locals 16
    .param p1, "id"    # J
    .param p3, "uri"    # Ljava/lang/String;
    .param p4, "path"    # Ljava/lang/String;
    .param p5, "folderId"    # J
    .param p7, "title"    # Ljava/lang/String;
    .param p8, "artist"    # Ljava/lang/String;
    .param p9, "album"    # Ljava/lang/String;
    .param p10, "albumArtist"    # Ljava/lang/String;
    .param p11, "composer"    # Ljava/lang/String;
    .param p12, "genre"    # Ljava/lang/String;
    .param p13, "year"    # I
    .param p14, "track"    # I
    .param p15, "disc"    # I
    .param p16, "durationMs"    # J
    .param p18, "sizeBytes"    # J
    .param p20, "mtime"    # J
    .param p22, "artworkPath"    # Ljava/lang/String;
    .param p23, "hasEmbeddedLyrics"    # Z
    .param p24, "playCount"    # I
    .param p25, "skipCount"    # I
    .param p26, "lastPlayedAt"    # J
    .param p28, "dateAdded"    # J

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    move-object/from16 v7, p11

    move-object/from16 v8, p12

    const-string v9, "uri"

    invoke-static {v1, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "path"

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "title"

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "artist"

    invoke-static {v4, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "album"

    invoke-static {v5, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "albumArtist"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "composer"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "genre"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 10
    move-wide/from16 v9, p1

    iput-wide v9, v0, Lcom/multitrack/app/player/data/SongEntity;->id:J

    .line 11
    iput-object v1, v0, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    .line 12
    iput-object v2, v0, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    .line 13
    move-wide/from16 v11, p5

    iput-wide v11, v0, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    .line 14
    iput-object v3, v0, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    .line 15
    iput-object v4, v0, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    .line 16
    iput-object v5, v0, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    .line 17
    iput-object v6, v0, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    .line 18
    iput-object v7, v0, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    .line 19
    iput-object v8, v0, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    .line 20
    move/from16 v13, p13

    iput v13, v0, Lcom/multitrack/app/player/data/SongEntity;->year:I

    .line 21
    move/from16 v14, p14

    iput v14, v0, Lcom/multitrack/app/player/data/SongEntity;->track:I

    .line 22
    move/from16 v15, p15

    iput v15, v0, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    .line 23
    move-wide/from16 v1, p16

    iput-wide v1, v0, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    .line 24
    move-wide/from16 v1, p18

    iput-wide v1, v0, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    .line 25
    move-wide/from16 v1, p20

    iput-wide v1, v0, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    .line 26
    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    .line 27
    move/from16 v2, p23

    iput-boolean v2, v0, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    .line 28
    move/from16 v1, p24

    iput v1, v0, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    .line 29
    move/from16 v1, p25

    iput v1, v0, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    .line 30
    move-wide/from16 v1, p26

    iput-wide v1, v0, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    .line 31
    move-wide/from16 v1, p28

    iput-wide v1, v0, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    .line 9
    return-void
.end method

.method public synthetic constructor <init>(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 33

    .line 9
    move/from16 v0, p30

    and-int/lit16 v1, v0, 0x80

    const-string v2, ""

    if-eqz v1, :cond_0

    .line 17
    move-object v13, v2

    goto :goto_0

    .line 9
    :cond_0
    move-object/from16 v13, p10

    :goto_0
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_1

    .line 18
    move-object v14, v2

    goto :goto_1

    .line 9
    :cond_1
    move-object/from16 v14, p11

    :goto_1
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_2

    .line 19
    move-object v15, v2

    goto :goto_2

    .line 9
    :cond_2
    move-object/from16 v15, p12

    :goto_2
    and-int/lit16 v1, v0, 0x400

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 20
    move/from16 v16, v2

    goto :goto_3

    .line 9
    :cond_3
    move/from16 v16, p13

    :goto_3
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_4

    .line 21
    move/from16 v17, v2

    goto :goto_4

    .line 9
    :cond_4
    move/from16 v17, p14

    :goto_4
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_5

    .line 22
    move/from16 v18, v2

    goto :goto_5

    .line 9
    :cond_5
    move/from16 v18, p15

    :goto_5
    and-int/lit16 v1, v0, 0x2000

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_6

    .line 23
    move-wide/from16 v19, v3

    goto :goto_6

    .line 9
    :cond_6
    move-wide/from16 v19, p16

    :goto_6
    and-int/lit16 v1, v0, 0x4000

    if-eqz v1, :cond_7

    .line 24
    move-wide/from16 v21, v3

    goto :goto_7

    .line 9
    :cond_7
    move-wide/from16 v21, p18

    :goto_7
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_8

    .line 25
    move-wide/from16 v23, v3

    goto :goto_8

    .line 9
    :cond_8
    move-wide/from16 v23, p20

    :goto_8
    const/high16 v1, 0x10000

    and-int/2addr v1, v0

    if-eqz v1, :cond_9

    .line 26
    const/4 v1, 0x0

    move-object/from16 v25, v1

    goto :goto_9

    .line 9
    :cond_9
    move-object/from16 v25, p22

    :goto_9
    const/high16 v1, 0x20000

    and-int/2addr v1, v0

    if-eqz v1, :cond_a

    .line 27
    move/from16 v26, v2

    goto :goto_a

    .line 9
    :cond_a
    move/from16 v26, p23

    :goto_a
    const/high16 v1, 0x40000

    and-int/2addr v1, v0

    if-eqz v1, :cond_b

    .line 28
    move/from16 v27, v2

    goto :goto_b

    .line 9
    :cond_b
    move/from16 v27, p24

    :goto_b
    const/high16 v1, 0x80000

    and-int/2addr v1, v0

    if-eqz v1, :cond_c

    .line 29
    move/from16 v28, v2

    goto :goto_c

    .line 9
    :cond_c
    move/from16 v28, p25

    :goto_c
    const/high16 v1, 0x100000

    and-int/2addr v1, v0

    if-eqz v1, :cond_d

    .line 30
    move-wide/from16 v29, v3

    goto :goto_d

    .line 9
    :cond_d
    move-wide/from16 v29, p26

    :goto_d
    const/high16 v1, 0x200000

    and-int/2addr v0, v1

    if-eqz v0, :cond_e

    .line 31
    move-wide/from16 v31, v3

    goto :goto_e

    .line 9
    :cond_e
    move-wide/from16 v31, p28

    :goto_e
    move-object/from16 v3, p0

    move-wide/from16 v4, p1

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-wide/from16 v8, p5

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    invoke-direct/range {v3 .. v32}, Lcom/multitrack/app/player/data/SongEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)V

    .line 32
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/data/SongEntity;JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJILjava/lang/Object;)Lcom/multitrack/app/player/data/SongEntity;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p30

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/multitrack/app/player/data/SongEntity;->id:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget-object v4, v0, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object/from16 v4, p3

    :goto_1
    and-int/lit8 v5, v1, 0x4

    if-eqz v5, :cond_2

    iget-object v5, v0, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object/from16 v5, p4

    :goto_2
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    iget-wide v6, v0, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    goto :goto_3

    :cond_3
    move-wide/from16 v6, p5

    :goto_3
    and-int/lit8 v8, v1, 0x10

    if-eqz v8, :cond_4

    iget-object v8, v0, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object/from16 v8, p7

    :goto_4
    and-int/lit8 v9, v1, 0x20

    if-eqz v9, :cond_5

    iget-object v9, v0, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object/from16 v9, p8

    :goto_5
    and-int/lit8 v10, v1, 0x40

    if-eqz v10, :cond_6

    iget-object v10, v0, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    goto :goto_6

    :cond_6
    move-object/from16 v10, p9

    :goto_6
    and-int/lit16 v11, v1, 0x80

    if-eqz v11, :cond_7

    iget-object v11, v0, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object/from16 v11, p10

    :goto_7
    and-int/lit16 v12, v1, 0x100

    if-eqz v12, :cond_8

    iget-object v12, v0, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    goto :goto_8

    :cond_8
    move-object/from16 v12, p11

    :goto_8
    and-int/lit16 v13, v1, 0x200

    if-eqz v13, :cond_9

    iget-object v13, v0, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    goto :goto_9

    :cond_9
    move-object/from16 v13, p12

    :goto_9
    and-int/lit16 v14, v1, 0x400

    if-eqz v14, :cond_a

    iget v14, v0, Lcom/multitrack/app/player/data/SongEntity;->year:I

    goto :goto_a

    :cond_a
    move/from16 v14, p13

    :goto_a
    and-int/lit16 v15, v1, 0x800

    if-eqz v15, :cond_b

    iget v15, v0, Lcom/multitrack/app/player/data/SongEntity;->track:I

    goto :goto_b

    :cond_b
    move/from16 v15, p14

    :goto_b
    move/from16 p14, v15

    and-int/lit16 v15, v1, 0x1000

    if-eqz v15, :cond_c

    iget v15, v0, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    goto :goto_c

    :cond_c
    move/from16 v15, p15

    :goto_c
    move/from16 p15, v15

    and-int/lit16 v15, v1, 0x2000

    move/from16 p13, v14

    if-eqz v15, :cond_d

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    goto :goto_d

    :cond_d
    move-wide/from16 v14, p16

    :goto_d
    move-wide/from16 p16, v14

    and-int/lit16 v14, v1, 0x4000

    if-eqz v14, :cond_e

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    goto :goto_e

    :cond_e
    move-wide/from16 v14, p18

    :goto_e
    const v16, 0x8000

    and-int v16, v1, v16

    move-wide/from16 p18, v14

    if-eqz v16, :cond_f

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    goto :goto_f

    :cond_f
    move-wide/from16 v14, p20

    :goto_f
    const/high16 v16, 0x10000

    and-int v16, v1, v16

    move-wide/from16 p20, v14

    if-eqz v16, :cond_10

    iget-object v14, v0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    goto :goto_10

    :cond_10
    move-object/from16 v14, p22

    :goto_10
    const/high16 v15, 0x20000

    and-int/2addr v15, v1

    if-eqz v15, :cond_11

    iget-boolean v15, v0, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    goto :goto_11

    :cond_11
    move/from16 v15, p23

    :goto_11
    const/high16 v16, 0x40000

    and-int v16, v1, v16

    move/from16 p23, v15

    if-eqz v16, :cond_12

    iget v15, v0, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    goto :goto_12

    :cond_12
    move/from16 v15, p24

    :goto_12
    const/high16 v16, 0x80000

    and-int v16, v1, v16

    move/from16 p24, v15

    if-eqz v16, :cond_13

    iget v15, v0, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    goto :goto_13

    :cond_13
    move/from16 v15, p25

    :goto_13
    const/high16 v16, 0x100000

    and-int v16, v1, v16

    move-object/from16 p22, v14

    move/from16 p25, v15

    if-eqz v16, :cond_14

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    goto :goto_14

    :cond_14
    move-wide/from16 v14, p26

    :goto_14
    const/high16 v16, 0x200000

    and-int v1, v1, v16

    move-wide/from16 p26, v14

    if-eqz v1, :cond_15

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    goto :goto_15

    :cond_15
    move-wide/from16 v14, p28

    :goto_15
    move-wide/from16 p1, v2

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-wide/from16 p5, v6

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move-wide/from16 p28, v14

    invoke-virtual/range {p0 .. p29}, Lcom/multitrack/app/player/data/SongEntity;->copy(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->id:J

    return-wide v0
.end method

.method public final component10()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    return-object v0
.end method

.method public final component11()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->year:I

    return v0
.end method

.method public final component12()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->track:I

    return v0
.end method

.method public final component13()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    return v0
.end method

.method public final component14()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    return-wide v0
.end method

.method public final component15()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    return-wide v0
.end method

.method public final component16()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    return-wide v0
.end method

.method public final component17()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    return-object v0
.end method

.method public final component18()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    return v0
.end method

.method public final component19()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public final component20()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    return v0
.end method

.method public final component21()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    return-wide v0
.end method

.method public final component22()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    return-wide v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    return-wide v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)Lcom/multitrack/app/player/data/SongEntity;
    .locals 33

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move-wide/from16 v16, p16

    move-wide/from16 v18, p18

    move-wide/from16 v20, p20

    move-object/from16 v22, p22

    move/from16 v23, p23

    move/from16 v24, p24

    move/from16 v25, p25

    move-wide/from16 v26, p26

    move-wide/from16 v28, p28

    const-string v0, "uri"

    move-wide/from16 v30, v1

    move-object/from16 v1, p3

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    move-object/from16 v2, p4

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    move-object/from16 v1, p7

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "artist"

    move-object/from16 v1, p8

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "album"

    move-object/from16 v1, p9

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "albumArtist"

    move-object/from16 v1, p10

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "composer"

    move-object/from16 v1, p11

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "genre"

    move-object/from16 v1, p12

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v32, Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v0, v32

    move-wide/from16 v1, v30

    invoke-direct/range {v0 .. v29}, Lcom/multitrack/app/player/data/SongEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/String;ZIIJJ)V

    return-object v32
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/data/SongEntity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/data/SongEntity;

    iget-wide v3, p0, Lcom/multitrack/app/player/data/SongEntity;->id:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/SongEntity;->id:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    return v2

    :cond_8
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v2

    :cond_9
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    return v2

    :cond_b
    iget v3, p0, Lcom/multitrack/app/player/data/SongEntity;->year:I

    iget v4, v1, Lcom/multitrack/app/player/data/SongEntity;->year:I

    if-eq v3, v4, :cond_c

    return v2

    :cond_c
    iget v3, p0, Lcom/multitrack/app/player/data/SongEntity;->track:I

    iget v4, v1, Lcom/multitrack/app/player/data/SongEntity;->track:I

    if-eq v3, v4, :cond_d

    return v2

    :cond_d
    iget v3, p0, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    iget v4, v1, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    if-eq v3, v4, :cond_e

    return v2

    :cond_e
    iget-wide v3, p0, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_f

    return v2

    :cond_f
    iget-wide v3, p0, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_10

    return v2

    :cond_10
    iget-wide v3, p0, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_11

    return v2

    :cond_11
    iget-object v3, p0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    return v2

    :cond_12
    iget-boolean v3, p0, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    iget-boolean v4, v1, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    if-eq v3, v4, :cond_13

    return v2

    :cond_13
    iget v3, p0, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    iget v4, v1, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    if-eq v3, v4, :cond_14

    return v2

    :cond_14
    iget v3, p0, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    iget v4, v1, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    if-eq v3, v4, :cond_15

    return v2

    :cond_15
    iget-wide v3, p0, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_16

    return v2

    :cond_16
    iget-wide v3, p0, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getAlbum()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    return-object v0
.end method

.method public final getAlbumArtist()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    return-object v0
.end method

.method public final getArtist()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public final getArtworkPath()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getComposer()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    return-object v0
.end method

.method public final getDateAdded()J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    return-wide v0
.end method

.method public final getDisc()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    return v0
.end method

.method public final getDurationMs()J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    return-wide v0
.end method

.method public final getFolderId()J
    .locals 2

    .line 13
    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    return-wide v0
.end method

.method public final getGenre()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    return-object v0
.end method

.method public final getHasEmbeddedLyrics()Z
    .locals 1

    .line 27
    iget-boolean v0, p0, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    return v0
.end method

.method public final getId()J
    .locals 2

    .line 10
    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->id:J

    return-wide v0
.end method

.method public final getLastPlayedAt()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    return-wide v0
.end method

.method public final getMtime()J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    return-wide v0
.end method

.method public final getPath()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final getPlayCount()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    return v0
.end method

.method public final getSizeBytes()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    return-wide v0
.end method

.method public final getSkipCount()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    return v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getTrack()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->track:I

    return v0
.end method

.method public final getUri()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public final getYear()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/multitrack/app/player/data/SongEntity;->year:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/multitrack/app/player/data/SongEntity;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/SongEntity;->year:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/SongEntity;->track:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 32

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/multitrack/app/player/data/SongEntity;->id:J

    iget-object v3, v0, Lcom/multitrack/app/player/data/SongEntity;->uri:Ljava/lang/String;

    iget-object v4, v0, Lcom/multitrack/app/player/data/SongEntity;->path:Ljava/lang/String;

    iget-wide v5, v0, Lcom/multitrack/app/player/data/SongEntity;->folderId:J

    iget-object v7, v0, Lcom/multitrack/app/player/data/SongEntity;->title:Ljava/lang/String;

    iget-object v8, v0, Lcom/multitrack/app/player/data/SongEntity;->artist:Ljava/lang/String;

    iget-object v9, v0, Lcom/multitrack/app/player/data/SongEntity;->album:Ljava/lang/String;

    iget-object v10, v0, Lcom/multitrack/app/player/data/SongEntity;->albumArtist:Ljava/lang/String;

    iget-object v11, v0, Lcom/multitrack/app/player/data/SongEntity;->composer:Ljava/lang/String;

    iget-object v12, v0, Lcom/multitrack/app/player/data/SongEntity;->genre:Ljava/lang/String;

    iget v13, v0, Lcom/multitrack/app/player/data/SongEntity;->year:I

    iget v14, v0, Lcom/multitrack/app/player/data/SongEntity;->track:I

    iget v15, v0, Lcom/multitrack/app/player/data/SongEntity;->disc:I

    move/from16 v16, v14

    move/from16 v17, v15

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->durationMs:J

    move-wide/from16 v18, v14

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->sizeBytes:J

    move-wide/from16 v20, v14

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->mtime:J

    move-wide/from16 v22, v14

    iget-object v14, v0, Lcom/multitrack/app/player/data/SongEntity;->artworkPath:Ljava/lang/String;

    iget-boolean v15, v0, Lcom/multitrack/app/player/data/SongEntity;->hasEmbeddedLyrics:Z

    move/from16 v24, v15

    iget v15, v0, Lcom/multitrack/app/player/data/SongEntity;->playCount:I

    move/from16 v25, v15

    iget v15, v0, Lcom/multitrack/app/player/data/SongEntity;->skipCount:I

    move-object/from16 v26, v14

    move/from16 v27, v15

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->lastPlayedAt:J

    move-wide/from16 v28, v14

    iget-wide v14, v0, Lcom/multitrack/app/player/data/SongEntity;->dateAdded:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v30, v14

    const-string v14, "SongEntity(id="

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", folderId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", artist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", album="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", albumArtist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", composer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genre="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", year="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", track="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", disc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", durationMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sizeBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v20

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mtime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", artworkPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasEmbeddedLyrics="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", skipCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastPlayedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v28

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dateAdded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v30

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
