.class public final Lcom/multitrack/app/player/data/AudioSpec;
.super Ljava/lang/Object;
.source "AudioSpec.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008*\u0008\u0087\u0008\u0018\u00002\u00020\u0001Bu\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0006\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\n\u0012\u0006\u0010\u000c\u001a\u00020\n\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u000e\u0012\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0008\u0002\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0012\u00a2\u0006\u0002\u0010\u0013J\t\u0010*\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010+\u001a\u0004\u0018\u00010\u000eH\u00c6\u0003\u00a2\u0006\u0002\u0010\"J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000f\u0010-\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0012H\u00c6\u0003J\u000b\u0010.\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010/\u001a\u00020\u0006H\u00c6\u0003J\t\u00100\u001a\u00020\u0006H\u00c6\u0003J\t\u00101\u001a\u00020\u0006H\u00c6\u0003J\t\u00102\u001a\u00020\nH\u00c6\u0003J\t\u00103\u001a\u00020\nH\u00c6\u0003J\t\u00104\u001a\u00020\nH\u00c6\u0003J\u0010\u00105\u001a\u0004\u0018\u00010\u000eH\u00c6\u0003\u00a2\u0006\u0002\u0010\"J\u0094\u0001\u00106\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00062\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\n2\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u000e2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00032\u000e\u0008\u0002\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0012H\u00c6\u0001\u00a2\u0006\u0002\u00107J\u0013\u00108\u001a\u00020\u000e2\u0008\u00109\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010:\u001a\u00020\u0006H\u00d6\u0001J\t\u0010;\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u0018\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\u0008\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0017R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001aR\u0011\u0010\u001d\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u001aR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001aR\u0011\u0010\u000b\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0015R\u0015\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\n\n\u0002\u0010#\u001a\u0004\u0008!\u0010\"R\u0013\u0010\u0010\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u001aR\u0017\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0012\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010\u0017R\u0011\u0010\u000c\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\u0015R\u0015\u0010\u000f\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\n\n\u0002\u0010#\u001a\u0004\u0008)\u0010\"\u00a8\u0006<"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/AudioSpec;",
        "",
        "container",
        "",
        "codec",
        "sampleRate",
        "",
        "bitsPerSample",
        "channels",
        "bitRate",
        "",
        "durationMs",
        "sizeBytes",
        "lossless",
        "",
        "variableBitRate",
        "md5",
        "notes",
        "",
        "(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)V",
        "getBitRate",
        "()J",
        "getBitsPerSample",
        "()I",
        "channelText",
        "getChannelText",
        "()Ljava/lang/String;",
        "getChannels",
        "getCodec",
        "compression",
        "getCompression",
        "getContainer",
        "getDurationMs",
        "getLossless",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getMd5",
        "getNotes",
        "()Ljava/util/List;",
        "getSampleRate",
        "getSizeBytes",
        "getVariableBitRate",
        "component1",
        "component10",
        "component11",
        "component12",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)Lcom/multitrack/app/player/data/AudioSpec;",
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
.field private final bitRate:J

.field private final bitsPerSample:I

.field private final channels:I

.field private final codec:Ljava/lang/String;

.field private final container:Ljava/lang/String;

.field private final durationMs:J

.field private final lossless:Ljava/lang/Boolean;

.field private final md5:Ljava/lang/String;

.field private final notes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sampleRate:I

.field private final sizeBytes:J

.field private final variableBitRate:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/data/AudioSpec;->$stable:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)V
    .locals 16
    .param p1, "container"    # Ljava/lang/String;
    .param p2, "codec"    # Ljava/lang/String;
    .param p3, "sampleRate"    # I
    .param p4, "bitsPerSample"    # I
    .param p5, "channels"    # I
    .param p6, "bitRate"    # J
    .param p8, "durationMs"    # J
    .param p10, "sizeBytes"    # J
    .param p12, "lossless"    # Ljava/lang/Boolean;
    .param p13, "variableBitRate"    # Ljava/lang/Boolean;
    .param p14, "md5"    # Ljava/lang/String;
    .param p15, "notes"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIJJJ",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p15

    const-string v3, "container"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "notes"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object v1, v0, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    .line 25
    move-object/from16 v3, p2

    iput-object v3, v0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    .line 26
    move/from16 v4, p3

    iput v4, v0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    .line 27
    move/from16 v5, p4

    iput v5, v0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    .line 28
    move/from16 v6, p5

    iput v6, v0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    .line 29
    move-wide/from16 v7, p6

    iput-wide v7, v0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    .line 30
    move-wide/from16 v9, p8

    iput-wide v9, v0, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    .line 31
    move-wide/from16 v11, p10

    iput-wide v11, v0, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    .line 32
    move-object/from16 v13, p12

    iput-object v13, v0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    .line 33
    move-object/from16 v14, p13

    iput-object v14, v0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    .line 34
    move-object/from16 v15, p14

    iput-object v15, v0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    .line 35
    iput-object v2, v0, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    .line 23
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 17

    .line 23
    move/from16 v0, p16

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_0

    .line 35
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_0

    .line 23
    :cond_0
    move-object/from16 v16, p15

    :goto_0
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    move-wide/from16 v11, p10

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    invoke-direct/range {v1 .. v16}, Lcom/multitrack/app/player/data/AudioSpec;-><init>(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)V

    .line 52
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/data/AudioSpec;Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)Lcom/multitrack/app/player/data/AudioSpec;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p16

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-wide v7, v0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    goto :goto_5

    :cond_5
    move-wide/from16 v7, p6

    :goto_5
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_6

    iget-wide v9, v0, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    goto :goto_6

    :cond_6
    move-wide/from16 v9, p8

    :goto_6
    and-int/lit16 v11, v1, 0x80

    if-eqz v11, :cond_7

    iget-wide v11, v0, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    goto :goto_7

    :cond_7
    move-wide/from16 v11, p10

    :goto_7
    and-int/lit16 v13, v1, 0x100

    if-eqz v13, :cond_8

    iget-object v13, v0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    goto :goto_8

    :cond_8
    move-object/from16 v13, p12

    :goto_8
    and-int/lit16 v14, v1, 0x200

    if-eqz v14, :cond_9

    iget-object v14, v0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    goto :goto_9

    :cond_9
    move-object/from16 v14, p13

    :goto_9
    and-int/lit16 v15, v1, 0x400

    if-eqz v15, :cond_a

    iget-object v15, v0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    goto :goto_a

    :cond_a
    move-object/from16 v15, p14

    :goto_a
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_b

    iget-object v1, v0, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    goto :goto_b

    :cond_b
    move-object/from16 v1, p15

    :goto_b
    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move-wide/from16 p6, v7

    move-wide/from16 p8, v9

    move-wide/from16 p10, v11

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p14, v15

    move-object/from16 p15, v1

    invoke-virtual/range {p0 .. p15}, Lcom/multitrack/app/player/data/AudioSpec;->copy(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)Lcom/multitrack/app/player/data/AudioSpec;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component11()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    return-object v0
.end method

.method public final component12()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    return v0
.end method

.method public final component6()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    return-wide v0
.end method

.method public final component7()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    return-wide v0
.end method

.method public final component8()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    return-wide v0
.end method

.method public final component9()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)Lcom/multitrack/app/player/data/AudioSpec;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIJJJ",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/multitrack/app/player/data/AudioSpec;"
        }
    .end annotation

    const-string v0, "container"

    move-object/from16 v15, p1

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notes"

    move-object/from16 v14, p15

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/player/data/AudioSpec;

    move-object v1, v0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    move-wide/from16 v11, p10

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    invoke-direct/range {v1 .. v16}, Lcom/multitrack/app/player/data/AudioSpec;-><init>(Ljava/lang/String;Ljava/lang/String;IIIJJJLjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/data/AudioSpec;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/data/AudioSpec;

    iget-object v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    iget v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    iget v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    iget v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_7

    return v2

    :cond_7
    iget-wide v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_8

    return v2

    :cond_8
    iget-wide v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_9

    return v2

    :cond_9
    iget-object v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    iget-object v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    iget-object v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    return v2

    :cond_b
    iget-object v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    return v2

    :cond_c
    iget-object v3, p0, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    iget-object v1, v1, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    return v0
.end method

.method public final getBitRate()J
    .locals 2

    .line 29
    iget-wide v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    return-wide v0
.end method

.method public final getBitsPerSample()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    return v0
.end method

.method public final getChannelText()Ljava/lang/String;
    .locals 2

    .line 38
    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    packed-switch v0, :pswitch_data_0

    .line 42
    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u58f0\u9053"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 40
    :pswitch_0
    const-string v0, "2 \u00b7 \u7acb\u4f53\u58f0"

    goto :goto_0

    .line 39
    :pswitch_1
    const-string v0, "1 \u00b7 \u5355\u58f0\u9053"

    goto :goto_0

    .line 41
    :pswitch_2
    const-string v0, "\u2014"

    .line 43
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getChannels()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    return v0
.end method

.method public final getCodec()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    return-object v0
.end method

.method public final getCompression()Ljava/lang/String;
    .locals 8

    .line 48
    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    if-lez v0, :cond_1

    iget-wide v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    int-to-double v2, v0

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    int-to-double v4, v0

    mul-double/2addr v2, v4

    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    int-to-double v4, v0

    mul-double/2addr v2, v4

    .line 50
    .local v2, "raw":D
    iget-wide v4, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    long-to-double v4, v4

    div-double/2addr v4, v2

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%.0f%%"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 48
    .end local v2    # "raw":D
    :cond_1
    :goto_0
    const-string v0, "\u2014"

    return-object v0
.end method

.method public final getContainer()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    return-object v0
.end method

.method public final getDurationMs()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    return-wide v0
.end method

.method public final getLossless()Ljava/lang/Boolean;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getMd5()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    return-object v0
.end method

.method public final getNotes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    return-object v0
.end method

.method public final getSampleRate()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    return v0
.end method

.method public final getSizeBytes()J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    return-wide v0
.end method

.method public final getVariableBitRate()Ljava/lang/Boolean;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    iget-object v0, p0, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v4, p0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v4, p0, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v4, p0, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_3
    add-int/2addr v0, v3

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/data/AudioSpec;->container:Ljava/lang/String;

    iget-object v2, v0, Lcom/multitrack/app/player/data/AudioSpec;->codec:Ljava/lang/String;

    iget v3, v0, Lcom/multitrack/app/player/data/AudioSpec;->sampleRate:I

    iget v4, v0, Lcom/multitrack/app/player/data/AudioSpec;->bitsPerSample:I

    iget v5, v0, Lcom/multitrack/app/player/data/AudioSpec;->channels:I

    iget-wide v6, v0, Lcom/multitrack/app/player/data/AudioSpec;->bitRate:J

    iget-wide v8, v0, Lcom/multitrack/app/player/data/AudioSpec;->durationMs:J

    iget-wide v10, v0, Lcom/multitrack/app/player/data/AudioSpec;->sizeBytes:J

    iget-object v12, v0, Lcom/multitrack/app/player/data/AudioSpec;->lossless:Ljava/lang/Boolean;

    iget-object v13, v0, Lcom/multitrack/app/player/data/AudioSpec;->variableBitRate:Ljava/lang/Boolean;

    iget-object v14, v0, Lcom/multitrack/app/player/data/AudioSpec;->md5:Ljava/lang/String;

    iget-object v15, v0, Lcom/multitrack/app/player/data/AudioSpec;->notes:Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v15

    const-string v15, "AudioSpec(container="

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", codec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sampleRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bitsPerSample="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", channels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", durationMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sizeBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lossless="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", variableBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", md5="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", notes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
