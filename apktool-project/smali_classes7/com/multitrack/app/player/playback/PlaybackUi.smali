.class public final Lcom/multitrack/app/player/playback/PlaybackUi;
.super Ljava/lang/Object;
.source "PlaybackManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0002\u0008\'\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0093\u0001\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0006\u0012\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0014\u00a2\u0006\u0002\u0010\u0015J\t\u0010(\u001a\u00020\u0003H\u00c6\u0003J\t\u0010)\u001a\u00020\tH\u00c6\u0003J\t\u0010*\u001a\u00020\u0006H\u00c6\u0003J\t\u0010+\u001a\u00020\u0006H\u00c6\u0003J\t\u0010,\u001a\u00020\u0006H\u00c6\u0003J\u000b\u0010-\u001a\u0004\u0018\u00010\u0014H\u00c6\u0003J\t\u0010.\u001a\u00020\u0003H\u00c6\u0003J\t\u0010/\u001a\u00020\u0006H\u00c6\u0003J\t\u00100\u001a\u00020\u0006H\u00c6\u0003J\t\u00101\u001a\u00020\tH\u00c6\u0003J\t\u00102\u001a\u00020\tH\u00c6\u0003J\t\u00103\u001a\u00020\u0006H\u00c6\u0003J\t\u00104\u001a\u00020\rH\u00c6\u0003J\t\u00105\u001a\u00020\u0003H\u00c6\u0003J\u0097\u0001\u00106\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000f\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00062\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u00c6\u0001J\u0013\u00107\u001a\u00020\u00032\u0008\u00108\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00109\u001a\u00020\tH\u00d6\u0001J\t\u0010:\u001a\u00020\u0014H\u00d6\u0001R\u0011\u0010\u0011\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u0010\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0017R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0017R\u0013\u0010\u0013\u001a\u0004\u0018\u00010\u0014\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001aR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u001fR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0017R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u001fR\u0011\u0010\u000f\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u001aR\u0011\u0010\u000e\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u001fR\u0011\u0010\u0012\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u0017R\u0011\u0010\u000b\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u0017R\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\'\u00a8\u0006;"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/PlaybackUi;",
        "",
        "ready",
        "",
        "isPlaying",
        "positionMs",
        "",
        "durationMs",
        "index",
        "",
        "count",
        "songId",
        "speed",
        "",
        "shuffle",
        "repeatMode",
        "abStartMs",
        "abEndMs",
        "sleepAtMs",
        "error",
        "",
        "(ZZJJIIJFZIJJJLjava/lang/String;)V",
        "getAbEndMs",
        "()J",
        "getAbStartMs",
        "getCount",
        "()I",
        "getDurationMs",
        "getError",
        "()Ljava/lang/String;",
        "getIndex",
        "()Z",
        "getPositionMs",
        "getReady",
        "getRepeatMode",
        "getShuffle",
        "getSleepAtMs",
        "getSongId",
        "getSpeed",
        "()F",
        "component1",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component2",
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
.field private final abEndMs:J

.field private final abStartMs:J

.field private final count:I

.field private final durationMs:J

.field private final error:Ljava/lang/String;

.field private final index:I

.field private final isPlaying:Z

.field private final positionMs:J

.field private final ready:Z

.field private final repeatMode:I

.field private final shuffle:Z

.field private final sleepAtMs:J

.field private final songId:J

.field private final speed:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 23

    move-object/from16 v0, p0

    const/16 v21, 0x3fff

    const/16 v22, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    invoke-direct/range {v0 .. v22}, Lcom/multitrack/app/player/playback/PlaybackUi;-><init>(ZZJJIIJFZIJJJLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(ZZJJIIJFZIJJJLjava/lang/String;)V
    .locals 16
    .param p1, "ready"    # Z
    .param p2, "isPlaying"    # Z
    .param p3, "positionMs"    # J
    .param p5, "durationMs"    # J
    .param p7, "index"    # I
    .param p8, "count"    # I
    .param p9, "songId"    # J
    .param p11, "speed"    # F
    .param p12, "shuffle"    # Z
    .param p13, "repeatMode"    # I
    .param p14, "abStartMs"    # J
    .param p16, "abEndMs"    # J
    .param p18, "sleepAtMs"    # J
    .param p20, "error"    # Ljava/lang/String;

    .line 24
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 25
    move/from16 v1, p1

    iput-boolean v1, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    .line 26
    move/from16 v2, p2

    iput-boolean v2, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    .line 27
    move-wide/from16 v3, p3

    iput-wide v3, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    .line 28
    move-wide/from16 v5, p5

    iput-wide v5, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    .line 29
    move/from16 v7, p7

    iput v7, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    .line 30
    move/from16 v8, p8

    iput v8, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    .line 31
    move-wide/from16 v9, p9

    iput-wide v9, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    .line 32
    move/from16 v11, p11

    iput v11, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    .line 33
    move/from16 v12, p12

    iput-boolean v12, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    .line 34
    move/from16 v13, p13

    iput v13, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    .line 35
    move-wide/from16 v14, p14

    iput-wide v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    .line 36
    move-wide/from16 v1, p16

    iput-wide v1, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    .line 37
    move-wide/from16 v1, p18

    iput-wide v1, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    .line 39
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    .line 24
    return-void
.end method

.method public synthetic constructor <init>(ZZJJIIJFZIJJJLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 20

    .line 24
    move/from16 v0, p21

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 25
    const/4 v1, 0x0

    goto :goto_0

    .line 24
    :cond_0
    move/from16 v1, p1

    :goto_0
    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_1

    .line 26
    const/4 v3, 0x0

    goto :goto_1

    .line 24
    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    .line 27
    const-wide/16 v7, 0x0

    goto :goto_2

    .line 24
    :cond_2
    move-wide/from16 v7, p3

    :goto_2
    and-int/lit8 v4, v0, 0x8

    if-eqz v4, :cond_3

    .line 28
    const-wide/16 v9, 0x0

    goto :goto_3

    .line 24
    :cond_3
    move-wide/from16 v9, p5

    :goto_3
    and-int/lit8 v4, v0, 0x10

    if-eqz v4, :cond_4

    .line 29
    const/4 v4, 0x0

    goto :goto_4

    .line 24
    :cond_4
    move/from16 v4, p7

    :goto_4
    and-int/lit8 v11, v0, 0x20

    if-eqz v11, :cond_5

    .line 30
    const/4 v11, 0x0

    goto :goto_5

    .line 24
    :cond_5
    move/from16 v11, p8

    :goto_5
    and-int/lit8 v12, v0, 0x40

    if-eqz v12, :cond_6

    .line 31
    const-wide/16 v12, 0x0

    goto :goto_6

    .line 24
    :cond_6
    move-wide/from16 v12, p9

    :goto_6
    and-int/lit16 v14, v0, 0x80

    if-eqz v14, :cond_7

    .line 32
    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_7

    .line 24
    :cond_7
    move/from16 v14, p11

    :goto_7
    and-int/lit16 v15, v0, 0x100

    if-eqz v15, :cond_8

    .line 33
    const/4 v15, 0x0

    goto :goto_8

    .line 24
    :cond_8
    move/from16 v15, p12

    :goto_8
    and-int/lit16 v2, v0, 0x200

    if-eqz v2, :cond_9

    .line 34
    const/4 v2, 0x0

    goto :goto_9

    .line 24
    :cond_9
    move/from16 v2, p13

    :goto_9
    and-int/lit16 v5, v0, 0x400

    const-wide/16 v16, -0x1

    if-eqz v5, :cond_a

    .line 35
    move-wide/from16 v5, v16

    goto :goto_a

    .line 24
    :cond_a
    move-wide/from16 v5, p14

    :goto_a
    move-wide/from16 v18, v5

    and-int/lit16 v5, v0, 0x800

    if-eqz v5, :cond_b

    .line 36
    goto :goto_b

    .line 24
    :cond_b
    move-wide/from16 v16, p16

    :goto_b
    and-int/lit16 v5, v0, 0x1000

    if-eqz v5, :cond_c

    .line 37
    const-wide/16 v5, 0x0

    goto :goto_c

    .line 24
    :cond_c
    move-wide/from16 v5, p18

    :goto_c
    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_d

    .line 39
    const/4 v0, 0x0

    goto :goto_d

    .line 24
    :cond_d
    move-object/from16 v0, p20

    :goto_d
    move-object/from16 p1, p0

    move/from16 p2, v1

    move/from16 p3, v3

    move-wide/from16 p4, v7

    move-wide/from16 p6, v9

    move/from16 p8, v4

    move/from16 p9, v11

    move-wide/from16 p10, v12

    move/from16 p12, v14

    move/from16 p13, v15

    move/from16 p14, v2

    move-wide/from16 p15, v18

    move-wide/from16 p17, v16

    move-wide/from16 p19, v5

    move-object/from16 p21, v0

    invoke-direct/range {p1 .. p21}, Lcom/multitrack/app/player/playback/PlaybackUi;-><init>(ZZJJIIJFZIJJJLjava/lang/String;)V

    .line 40
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p21

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-boolean v2, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-boolean v3, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-wide v4, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    goto :goto_2

    :cond_2
    move-wide/from16 v4, p3

    :goto_2
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    iget-wide v6, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    goto :goto_3

    :cond_3
    move-wide/from16 v6, p5

    :goto_3
    and-int/lit8 v8, v1, 0x10

    if-eqz v8, :cond_4

    iget v8, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    goto :goto_4

    :cond_4
    move/from16 v8, p7

    :goto_4
    and-int/lit8 v9, v1, 0x20

    if-eqz v9, :cond_5

    iget v9, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    goto :goto_5

    :cond_5
    move/from16 v9, p8

    :goto_5
    and-int/lit8 v10, v1, 0x40

    if-eqz v10, :cond_6

    iget-wide v10, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    goto :goto_6

    :cond_6
    move-wide/from16 v10, p9

    :goto_6
    and-int/lit16 v12, v1, 0x80

    if-eqz v12, :cond_7

    iget v12, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    goto :goto_7

    :cond_7
    move/from16 v12, p11

    :goto_7
    and-int/lit16 v13, v1, 0x100

    if-eqz v13, :cond_8

    iget-boolean v13, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    goto :goto_8

    :cond_8
    move/from16 v13, p12

    :goto_8
    and-int/lit16 v14, v1, 0x200

    if-eqz v14, :cond_9

    iget v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    goto :goto_9

    :cond_9
    move/from16 v14, p13

    :goto_9
    and-int/lit16 v15, v1, 0x400

    move/from16 p13, v14

    if-eqz v15, :cond_a

    iget-wide v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    goto :goto_a

    :cond_a
    move-wide/from16 v14, p14

    :goto_a
    move-wide/from16 p14, v14

    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_b

    iget-wide v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    goto :goto_b

    :cond_b
    move-wide/from16 v14, p16

    :goto_b
    move-wide/from16 p16, v14

    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-wide v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    goto :goto_c

    :cond_c
    move-wide/from16 v14, p18

    :goto_c
    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    goto :goto_d

    :cond_d
    move-object/from16 v1, p20

    :goto_d
    move/from16 p1, v2

    move/from16 p2, v3

    move-wide/from16 p3, v4

    move-wide/from16 p5, v6

    move/from16 p7, v8

    move/from16 p8, v9

    move-wide/from16 p9, v10

    move/from16 p11, v12

    move/from16 p12, v13

    move-wide/from16 p18, v14

    move-object/from16 p20, v1

    invoke-virtual/range {p0 .. p20}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy(ZZJJIIJFZIJJJLjava/lang/String;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    return v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    return v0
.end method

.method public final component11()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    return-wide v0
.end method

.method public final component12()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    return-wide v0
.end method

.method public final component13()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    return-wide v0
.end method

.method public final component14()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    return v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    return-wide v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    return v0
.end method

.method public final component7()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    return-wide v0
.end method

.method public final component8()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    return v0
.end method

.method public final component9()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    return v0
.end method

.method public final copy(ZZJJIIJFZIJJJLjava/lang/String;)Lcom/multitrack/app/player/playback/PlaybackUi;
    .locals 22

    move/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move-wide/from16 v9, p9

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move-wide/from16 v14, p14

    move-wide/from16 v16, p16

    move-wide/from16 v18, p18

    move-object/from16 v20, p20

    new-instance v21, Lcom/multitrack/app/player/playback/PlaybackUi;

    move-object/from16 v0, v21

    invoke-direct/range {v0 .. v20}, Lcom/multitrack/app/player/playback/PlaybackUi;-><init>(ZZJJIIJFZIJJJLjava/lang/String;)V

    return-object v21
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/playback/PlaybackUi;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackUi;

    iget-boolean v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    iget-boolean v4, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-boolean v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    iget-boolean v4, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    iget v4, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    iget v4, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    iget-wide v5, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    iget v4, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_9

    return v2

    :cond_9
    iget-boolean v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    iget-boolean v4, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    iget v4, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    if-eq v3, v4, :cond_b

    return v2

    :cond_b
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_c

    return v2

    :cond_c
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_d

    return v2

    :cond_d
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_e

    return v2

    :cond_e
    iget-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    iget-object v1, v1, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    return v2

    :cond_f
    return v0
.end method

.method public final getAbEndMs()J
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    return-wide v0
.end method

.method public final getAbStartMs()J
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    return-wide v0
.end method

.method public final getCount()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    return v0
.end method

.method public final getDurationMs()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    return-wide v0
.end method

.method public final getError()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    return-object v0
.end method

.method public final getIndex()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    return v0
.end method

.method public final getPositionMs()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    return-wide v0
.end method

.method public final getReady()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    return v0
.end method

.method public final getRepeatMode()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    return v0
.end method

.method public final getShuffle()Z
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    return v0
.end method

.method public final getSleepAtMs()J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    return-wide v0
.end method

.method public final getSongId()J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    return-wide v0
.end method

.method public final getSpeed()F
    .locals 1

    .line 32
    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    return v1
.end method

.method public final isPlaying()Z
    .locals 1

    .line 26
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 22

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->ready:Z

    iget-boolean v2, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying:Z

    iget-wide v3, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->positionMs:J

    iget-wide v5, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->durationMs:J

    iget v7, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->index:I

    iget v8, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->count:I

    iget-wide v9, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->songId:J

    iget v11, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->speed:F

    iget-boolean v12, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->shuffle:Z

    iget v13, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->repeatMode:I

    iget-wide v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->abStartMs:J

    move-wide/from16 v16, v14

    iget-wide v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->abEndMs:J

    move-wide/from16 v18, v14

    iget-wide v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->sleepAtMs:J

    move-wide/from16 v20, v14

    iget-object v14, v0, Lcom/multitrack/app/player/playback/PlaybackUi;->error:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PlaybackUi(ready="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isPlaying="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", positionMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", durationMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", songId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", speed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", shuffle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", repeatMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", abStartMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v16

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", abEndMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sleepAtMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v20

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
