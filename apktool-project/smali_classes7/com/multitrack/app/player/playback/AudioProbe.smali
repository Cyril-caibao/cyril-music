.class public final Lcom/multitrack/app/player/playback/AudioProbe;
.super Ljava/lang/Object;
.source "AudioProbe.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/playback/AudioProbe$AiState;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAudioProbe.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AudioProbe.kt\ncom/multitrack/app/player/playback/AudioProbe\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,127:1\n1#2:128\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0016\n\u0002\u0010\u0011\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0010\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001@B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010$\u001a\u00020%J\u00ae\u0001\u0010&\u001a\u00020%2\u0006\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020(2\u0006\u0010*\u001a\u00020(2\u0006\u0010+\u001a\u00020(2\u0006\u0010,\u001a\u00020\u00042\u0006\u0010-\u001a\u00020\u00042\u0006\u0010.\u001a\u00020\u001c2\u0006\u0010/\u001a\u00020(2\u0006\u00100\u001a\u0002012\u0006\u00102\u001a\u0002012\u0006\u00103\u001a\u00020\u00042\u0006\u00104\u001a\u00020\u00042\u0006\u00105\u001a\u00020\u00042\u0006\u00106\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u0002012\u0006\u00109\u001a\u00020\u00042\u0006\u0010:\u001a\u0002012\u0006\u0010;\u001a\u00020\u00042\u0006\u0010<\u001a\u00020(2\u0006\u0010=\u001a\u000201J\u000e\u0010>\u001a\u0002012\u0006\u0010?\u001a\u00020\u001cR\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u001bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001dR\u000e\u0010\u001e\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010!\u001a\u00020 2\u0006\u0010\u001f\u001a\u00020 @BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010#\u00a8\u0006A"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/AudioProbe;",
        "",
        "()V",
        "AI_STATE",
        "",
        "AUTO_ACTIVE",
        "AUTO_ON",
        "BLOCK_FRAMES",
        "CLIP_L",
        "CLIP_R",
        "EQ_BASE",
        "FIELDS",
        "IN_BITS",
        "IN_CH",
        "IN_FLOAT",
        "IN_RATE",
        "LIMITER",
        "MAKEUP_DB",
        "MASK",
        "OUT_BITS",
        "OUT_FLOAT",
        "PEAK_L",
        "PEAK_R",
        "RMS_L",
        "RMS_R",
        "SAMPLE_RATE",
        "bufs",
        "",
        "",
        "[[F",
        "seq",
        "<set-?>",
        "",
        "stampMs",
        "getStampMs",
        "()J",
        "clear",
        "",
        "publish",
        "peakL",
        "",
        "peakR",
        "rmsL",
        "rmsR",
        "clipL",
        "clipR",
        "eq",
        "makeupDb",
        "autoOn",
        "",
        "autoActive",
        "sampleRate",
        "blockFrames",
        "inRate",
        "inCh",
        "inBits",
        "inFloat",
        "outBits",
        "outFloat",
        "aiState",
        "mask",
        "limiterOn",
        "read",
        "out",
        "AiState",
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

.field public static final AI_STATE:I = 0x1b

.field public static final AUTO_ACTIVE:I = 0x7

.field public static final AUTO_ON:I = 0x6

.field public static final BLOCK_FRAMES:I = 0xa

.field public static final CLIP_L:I = 0x4

.field public static final CLIP_R:I = 0x5

.field public static final EQ_BASE:I = 0xb

.field public static final FIELDS:I = 0x1e

.field public static final INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe;

.field public static final IN_BITS:I = 0x17

.field public static final IN_CH:I = 0x16

.field public static final IN_FLOAT:I = 0x18

.field public static final IN_RATE:I = 0x15

.field public static final LIMITER:I = 0x1d

.field public static final MAKEUP_DB:I = 0x8

.field public static final MASK:I = 0x1c

.field public static final OUT_BITS:I = 0x19

.field public static final OUT_FLOAT:I = 0x1a

.field public static final PEAK_L:I = 0x0

.field public static final PEAK_R:I = 0x1

.field public static final RMS_L:I = 0x2

.field public static final RMS_R:I = 0x3

.field public static final SAMPLE_RATE:I = 0x9

.field private static final bufs:[[F

.field private static volatile seq:I

.field private static volatile stampMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/playback/AudioProbe;

    invoke-direct {v0}, Lcom/multitrack/app/player/playback/AudioProbe;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/playback/AudioProbe;->INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe;

    .line 62
    const/16 v0, 0x1e

    new-array v1, v0, [F

    new-array v0, v0, [F

    filled-new-array {v1, v0}, [[F

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/playback/AudioProbe;->bufs:[[F

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/AudioProbe;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 2

    .line 124
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/multitrack/app/player/playback/AudioProbe;->stampMs:J

    .line 125
    return-void
.end method

.method public final getStampMs()J
    .locals 2

    .line 69
    sget-wide v0, Lcom/multitrack/app/player/playback/AudioProbe;->stampMs:J

    return-wide v0
.end method

.method public final publish(FFFFII[FFZZIIIIIZIZIFZ)V
    .locals 20
    .param p1, "peakL"    # F
    .param p2, "peakR"    # F
    .param p3, "rmsL"    # F
    .param p4, "rmsR"    # F
    .param p5, "clipL"    # I
    .param p6, "clipR"    # I
    .param p7, "eq"    # [F
    .param p8, "makeupDb"    # F
    .param p9, "autoOn"    # Z
    .param p10, "autoActive"    # Z
    .param p11, "sampleRate"    # I
    .param p12, "blockFrames"    # I
    .param p13, "inRate"    # I
    .param p14, "inCh"    # I
    .param p15, "inBits"    # I
    .param p16, "inFloat"    # Z
    .param p17, "outBits"    # I
    .param p18, "outFloat"    # Z
    .param p19, "aiState"    # I
    .param p20, "mask"    # F
    .param p21, "limiterOn"    # Z

    move-object/from16 v0, p7

    const-string v1, "eq"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    sget v1, Lcom/multitrack/app/player/playback/AudioProbe;->seq:I

    const/4 v2, 0x1

    ushr-int/2addr v1, v2

    and-int/2addr v1, v2

    .line 83
    .local v1, "slot":I
    sget v3, Lcom/multitrack/app/player/playback/AudioProbe;->seq:I

    add-int/2addr v3, v2

    sput v3, Lcom/multitrack/app/player/playback/AudioProbe;->seq:I

    .line 84
    sget-object v3, Lcom/multitrack/app/player/playback/AudioProbe;->bufs:[[F

    aget-object v3, v3, v1

    .line 85
    .local v3, "b":[F
    const/4 v4, 0x0

    aput p1, v3, v4

    .line 86
    aput p2, v3, v2

    .line 87
    const/4 v4, 0x2

    aput p3, v3, v4

    .line 88
    const/4 v4, 0x3

    aput p4, v3, v4

    .line 89
    const/4 v4, 0x4

    move/from16 v5, p5

    int-to-float v6, v5

    aput v6, v3, v4

    .line 90
    const/4 v4, 0x5

    move/from16 v6, p6

    int-to-float v7, v6

    aput v7, v3, v4

    .line 91
    const/4 v7, 0x0

    if-eqz p9, :cond_0

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    move v8, v7

    :goto_0
    const/4 v9, 0x6

    aput v8, v3, v9

    .line 92
    if-eqz p10, :cond_1

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    move v8, v7

    :goto_1
    const/4 v9, 0x7

    aput v8, v3, v9

    .line 93
    const/16 v8, 0x8

    aput p8, v3, v8

    .line 94
    const/16 v8, 0x9

    move/from16 v9, p11

    int-to-float v10, v9

    aput v10, v3, v8

    .line 95
    move/from16 v8, p12

    int-to-float v10, v8

    const/16 v11, 0xa

    aput v10, v3, v11

    .line 96
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2
    if-ge v10, v11, :cond_3

    add-int/lit8 v12, v10, 0xb

    if-ltz v10, :cond_2

    invoke-static/range {p7 .. p7}, Lkotlin/collections/ArraysKt;->getLastIndex([F)I

    move-result v13

    if-gt v10, v13, :cond_2

    aget v13, v0, v10

    goto :goto_3

    .line 128
    :cond_2
    move v13, v10

    .local v13, "it":I
    const/4 v14, 0x0

    .line 96
    .local v14, "$i$a$-getOrElse-AudioProbe$publish$1":I
    move v13, v7

    .end local v13    # "it":I
    .end local v14    # "$i$a$-getOrElse-AudioProbe$publish$1":I
    :goto_3
    aput v13, v3, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 97
    .end local v10    # "i":I
    :cond_3
    const/16 v10, 0x15

    move/from16 v11, p13

    int-to-float v12, v11

    aput v12, v3, v10

    .line 98
    const/16 v10, 0x16

    move/from16 v12, p14

    int-to-float v13, v12

    aput v13, v3, v10

    .line 99
    const/16 v10, 0x17

    move/from16 v13, p15

    int-to-float v14, v13

    aput v14, v3, v10

    .line 100
    if-eqz p16, :cond_4

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    move v10, v7

    :goto_4
    const/16 v14, 0x18

    aput v10, v3, v14

    .line 101
    const/16 v10, 0x19

    move/from16 v14, p17

    int-to-float v15, v14

    aput v15, v3, v10

    .line 102
    if-eqz p18, :cond_5

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_5

    :cond_5
    move v10, v7

    :goto_5
    const/16 v15, 0x1a

    aput v10, v3, v15

    .line 103
    const/16 v10, 0x1b

    move/from16 v15, p19

    int-to-float v4, v15

    aput v4, v3, v10

    .line 104
    const/16 v4, 0x1c

    aput p20, v3, v4

    .line 105
    if-eqz p21, :cond_6

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_6
    move v4, v7

    :goto_6
    const/16 v7, 0x1d

    aput v4, v3, v7

    .line 106
    sget v4, Lcom/multitrack/app/player/playback/AudioProbe;->seq:I

    add-int/2addr v4, v2

    sput v4, Lcom/multitrack/app/player/playback/AudioProbe;->seq:I

    .line 107
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v16

    const-wide/32 v18, 0xf4240

    div-long v16, v16, v18

    sput-wide v16, Lcom/multitrack/app/player/playback/AudioProbe;->stampMs:J

    .line 108
    return-void
.end method

.method public final read([F)Z
    .locals 8
    .param p1, "out"    # [F

    const-string v0, "out"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    sget-wide v0, Lcom/multitrack/app/player/playback/AudioProbe;->stampMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 113
    :cond_0
    move v0, v1

    :goto_0
    const/4 v2, 0x4

    if-ge v0, v2, :cond_3

    move v2, v0

    .local v2, "it":I
    const/4 v3, 0x0

    .line 114
    .local v3, "$i$a$-repeat-AudioProbe$read$1":I
    sget v4, Lcom/multitrack/app/player/playback/AudioProbe;->seq:I

    .line 115
    .local v4, "s1":I
    and-int/lit8 v5, v4, 0x1

    if-nez v5, :cond_2

    .line 116
    sget-object v5, Lcom/multitrack/app/player/playback/AudioProbe;->bufs:[[F

    ushr-int/lit8 v6, v4, 0x1

    const/4 v7, 0x1

    and-int/2addr v6, v7

    aget-object v5, v5, v6

    const/16 v6, 0x1e

    invoke-static {v5, v1, p1, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 117
    sget v5, Lcom/multitrack/app/player/playback/AudioProbe;->seq:I

    if-ne v4, v5, :cond_1

    return v7

    .line 118
    :cond_1
    nop

    .line 113
    .end local v2    # "it":I
    .end local v3    # "$i$a$-repeat-AudioProbe$read$1":I
    .end local v4    # "s1":I
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 119
    :cond_3
    return v1
.end method
