.class public final Lcom/multitrack/app/player/playback/FxAudioProcessor;
.super Landroidx/media3/common/audio/BaseAudioProcessor;
.source "FxAudioProcessor.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;,
        Lcom/multitrack/app/player/playback/FxAudioProcessor$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009c\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0013\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u0006\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0016\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u0007\u0018\u0000 t2\u00020\u0001:\u0002stB\u000f\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010W\u001a\u00020\tH\u0002J\u0010\u0010X\u001a\u00020Y2\u0006\u0010Z\u001a\u00020\tH\u0002J\u0018\u0010[\u001a\u00020Y2\u0006\u0010\\\u001a\u00020\u00142\u0006\u0010]\u001a\u00020\u0014H\u0002J\u0010\u0010^\u001a\u00020Y2\u0006\u0010Z\u001a\u00020\tH\u0002J\u0018\u0010_\u001a\u00020Y2\u0006\u0010\\\u001a\u00020\u00142\u0006\u0010]\u001a\u00020\u0014H\u0002J\u0010\u0010`\u001a\u00020a2\u0006\u0010b\u001a\u00020aH\u0014J\u0008\u0010c\u001a\u00020YH\u0014J\u0008\u0010d\u001a\u00020YH\u0014J\u0010\u0010e\u001a\u00020Y2\u0006\u0010f\u001a\u00020gH\u0002J\u0010\u0010h\u001a\u00020Y2\u0006\u0010f\u001a\u00020gH\u0002J\u0010\u0010i\u001a\u00020Y2\u0006\u0010f\u001a\u00020gH\u0016J\u0018\u0010j\u001a\u00020Y2\u0006\u0010k\u001a\u00020l2\u0006\u0010Z\u001a\u00020\tH\u0002J\u0008\u0010m\u001a\u00020YH\u0002J\u0008\u0010n\u001a\u00020YH\u0002J\u0008\u0010o\u001a\u00020YH\u0002J\u0018\u0010p\u001a\u00020\u00142\u0006\u0010q\u001a\u00020\u00142\u0006\u0010r\u001a\u00020\u0014H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u001e0\u001dX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001fR\u000e\u0010 \u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010$\u001a\u0008\u0012\u0004\u0012\u00020\u001e0\u001dX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001fR\u000e\u0010%\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u00105\u001a\u0008\u0012\u0004\u0012\u00020\u001e0\u001dX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001fR\u0016\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u001e0\u001dX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001fR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010?\u001a\u0004\u0018\u00010@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020GX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010H\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020LX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010Q\u001a\u0004\u0018\u00010RX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010T\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010U\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010V\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006u"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/FxAudioProcessor;",
        "Landroidx/media3/common/audio/BaseAudioProcessor;",
        "floatOut",
        "",
        "(Z)V",
        "aiL",
        "",
        "aiR",
        "aiRate",
        "",
        "aiStream",
        "Lcom/multitrack/app/audio/lavasr/LavaSrStream;",
        "aiTrebleSnap",
        "anBand",
        "",
        "anBandNorm",
        "anBinBand",
        "",
        "anBinBandSr",
        "anBlockPeak",
        "",
        "anBlocks",
        "anFft",
        "Lcom/multitrack/app/audio/Fft;",
        "anFill",
        "anIm",
        "anRe",
        "anWin",
        "autoEqL",
        "",
        "Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;",
        "[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;",
        "autoEqMakeup",
        "autoEqMakeupTarget",
        "autoEqNow",
        "autoEqOn",
        "autoEqR",
        "autoWidthOn",
        "ceiling",
        "chunkFrames",
        "chunkPeakL",
        "chunkPeakR",
        "chunkSumL",
        "",
        "chunkSumR",
        "clipCountL",
        "clipCountR",
        "corrCount",
        "corrDen",
        "corrNum",
        "delayL",
        "delayPos",
        "delayR",
        "eqL",
        "eqR",
        "inL",
        "inR",
        "lastVersion",
        "liftNow",
        "limGain",
        "limL",
        "limR",
        "limiterOn",
        "meter",
        "Lcom/multitrack/app/player/playback/LevelMeter;",
        "meterRate",
        "midDelay",
        "midPos",
        "outGain",
        "qHead",
        "qIdx",
        "",
        "qTail",
        "qVal",
        "releaseCoef",
        "sampleIndex",
        "",
        "shelfL",
        "shelfR",
        "sideGain",
        "tinyL",
        "tinyMask",
        "Lcom/multitrack/app/audio/tiny/TinyBandMask;",
        "tinyR",
        "tinyRate",
        "tinyStrength",
        "widthNow",
        "aiState",
        "buildBinBands",
        "",
        "sr",
        "feedAnalysis",
        "l",
        "r",
        "flushMeter",
        "limitSample",
        "onConfigure",
        "Landroidx/media3/common/audio/AudioProcessor$AudioFormat;",
        "inputAudioFormat",
        "onFlush",
        "onReset",
        "passthrough",
        "inputBuffer",
        "Ljava/nio/ByteBuffer;",
        "processInput",
        "queueInput",
        "rebuild",
        "snap",
        "Lcom/multitrack/app/player/playback/AudioFx$Snapshot;",
        "resetFilters",
        "resetLimiter",
        "settleAutoEq",
        "softClip",
        "x",
        "ceil",
        "Biquad",
        "Companion",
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

.field public static final AN_BLOCKS:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final AN_SIZE:I = 0x800
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/multitrack/app/player/playback/FxAudioProcessor$Companion;

.field public static final LIM_LOOK:I = 0x100
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final METER_CHUNK:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final Q:D = 1.1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SMOOTH_COEF:F = 0.08f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WIDTH_DELAY:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private aiL:[F

.field private aiR:[F

.field private aiRate:I

.field private aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

.field private aiTrebleSnap:Z

.field private final anBand:[D

.field private anBandNorm:[D

.field private anBinBand:[I

.field private anBinBandSr:I

.field private anBlockPeak:F

.field private anBlocks:I

.field private final anFft:Lcom/multitrack/app/audio/Fft;

.field private anFill:I

.field private final anIm:[F

.field private final anRe:[F

.field private final anWin:[F

.field private final autoEqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

.field private autoEqMakeup:F

.field private autoEqMakeupTarget:F

.field private final autoEqNow:[F

.field private autoEqOn:Z

.field private final autoEqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

.field private autoWidthOn:Z

.field private ceiling:F

.field private chunkFrames:I

.field private chunkPeakL:F

.field private chunkPeakR:F

.field private chunkSumL:D

.field private chunkSumR:D

.field private clipCountL:I

.field private clipCountR:I

.field private corrCount:I

.field private corrDen:F

.field private corrNum:F

.field private final delayL:[F

.field private delayPos:I

.field private final delayR:[F

.field private eqActive:Z
.field private shelfActive:Z
.field private final eqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

.field private final eqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

.field private final floatOut:Z

.field private inL:[F

.field private inR:[F

.field private lastVersion:I

.field private liftNow:F

.field private limGain:F

.field private limL:F

.field private limR:F

.field private limiterOn:Z

.field private meter:Lcom/multitrack/app/player/playback/LevelMeter;

.field private meterRate:I

.field private final midDelay:[F

.field private midPos:I

.field private outGain:F

.field private qHead:I

.field private final qIdx:[J

.field private qTail:I

.field private final qVal:[F

.field private releaseCoef:F

.field private sampleIndex:J

.field private final shelfL:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

.field private final shelfR:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

.field private sideGain:F

.field private tinyL:[F

.field private tinyMask:Lcom/multitrack/app/audio/tiny/TinyBandMask;

.field private tinyR:[F

.field private tinyRate:I

.field private tinyStrength:F

.field private widthNow:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->Companion:Lcom/multitrack/app/player/playback/FxAudioProcessor$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor;-><init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 10
    .param p1, "floatOut"    # Z

    .line 43
    invoke-direct {p0}, Landroidx/media3/common/audio/BaseAudioProcessor;-><init>()V

    .line 42
    iput-boolean p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->floatOut:Z

    .line 114
    const/16 v0, 0xa

    new-array v1, v0, [Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    new-instance v4, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-direct {v4}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;-><init>()V

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iput-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    .line 115
    new-array v1, v0, [Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    move v3, v2

    :goto_1
    if-ge v3, v0, :cond_1

    new-instance v4, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-direct {v4}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;-><init>()V

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    iput-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    .line 116
    new-instance v1, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-direct {v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;-><init>()V

    iput-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfL:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    .line 117
    new-instance v1, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-direct {v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;-><init>()V

    iput-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfR:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    .line 118
    const/4 v1, -0x1

    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->lastVersion:I

    .line 119
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->outGain:F

    .line 120
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sideGain:F

    .line 133
    new-array v3, v0, [Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    move v4, v2

    :goto_2
    if-ge v4, v0, :cond_2

    new-instance v5, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-direct {v5}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;-><init>()V

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    .line 134
    new-array v3, v0, [Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    move v4, v2

    :goto_3
    if-ge v4, v0, :cond_3

    new-instance v5, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-direct {v5}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;-><init>()V

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    .line 135
    new-array v3, v0, [F

    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    .line 140
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    .line 141
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeupTarget:F

    .line 142
    new-instance v3, Lcom/multitrack/app/audio/Fft;

    const/16 v4, 0x800

    invoke-direct {v3, v4}, Lcom/multitrack/app/audio/Fft;-><init>(I)V

    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFft:Lcom/multitrack/app/audio/Fft;

    .line 143
    new-array v3, v4, [F

    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anRe:[F

    .line 144
    new-array v3, v4, [F

    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anIm:[F

    .line 145
    new-array v3, v4, [F

    move v5, v2

    :goto_4
    if-ge v5, v4, :cond_4

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v8, v5

    mul-double/2addr v8, v6

    int-to-double v6, v4

    div-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v8

    sub-double/2addr v8, v6

    double-to-float v6, v8

    aput v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_4
    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anWin:[F

    .line 146
    new-array v3, v0, [D

    iput-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBand:[D

    .line 159
    new-array v0, v0, [D

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBandNorm:[D

    .line 173
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->widthNow:F

    .line 178
    const/16 v0, 0x200

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midDelay:[F

    .line 187
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    .line 188
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inR:[F

    .line 189
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiL:[F

    .line 190
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiR:[F

    .line 203
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyL:[F

    .line 204
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyR:[F

    .line 216
    const v0, 0x3f63d70a    # 0.89f

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->ceiling:F

    .line 217
    const v0, 0x3f7fec57    # 0.9997f

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->releaseCoef:F

    .line 218
    const/16 v0, 0x100

    new-array v2, v0, [F

    iput-object v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayL:[F

    .line 219
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayR:[F

    .line 222
    const/16 v0, 0x102

    new-array v2, v0, [J

    iput-object v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qIdx:[J

    .line 223
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qVal:[F

    .line 227
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    .line 35
    return-void
.end method

.method public synthetic constructor <init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 35
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 42
    const/4 p1, 0x0

    .line 35
    :cond_0
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/FxAudioProcessor;-><init>(Z)V

    .line 809
    return-void
.end method

.method private final aiState()I
    .locals 4

    .line 723
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiTrebleSnap:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 724
    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    const/4 v2, 0x1

    if-nez v0, :cond_2

    sget-object v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->getReady()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 725
    goto :goto_0

    .line 727
    :cond_1
    move v1, v2

    .line 724
    :goto_0
    return v1

    .line 729
    .local v0, "ai":Lcom/multitrack/app/audio/lavasr/LavaSrStream;
    :cond_2
    invoke-virtual {v0}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->getNarrowband()Ljava/lang/Boolean;

    move-result-object v3

    .line 730
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v1, 0x2

    goto :goto_1

    .line 731
    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x3

    goto :goto_1

    .line 732
    :cond_4
    if-nez v3, :cond_5

    const/4 v1, 0x4

    .line 729
    :goto_1
    return v1

    .line 732
    :cond_5
    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1
.end method

.method private final buildBinBands(I)V
    .locals 3
    .param p1, "sr"    # I

    .line 381
    iput p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBinBandSr:I

    .line 382
    sget-object v0, Lcom/multitrack/app/player/playback/AutoEqBandMap;->INSTANCE:Lcom/multitrack/app/player/playback/AutoEqBandMap;

    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getBAND_HZ()[F

    move-result-object v1

    const/16 v2, 0x800

    invoke-virtual {v0, p1, v2, v1}, Lcom/multitrack/app/player/playback/AutoEqBandMap;->build(II[F)Lcom/multitrack/app/player/playback/AutoEqBands;

    move-result-object v0

    .line 383
    .local v0, "m":Lcom/multitrack/app/player/playback/AutoEqBands;
    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/AutoEqBands;->getBinToBand()[I

    move-result-object v1

    iput-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBinBand:[I

    .line 384
    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/AutoEqBands;->getNorm()[D

    move-result-object v1

    iput-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBandNorm:[D

    .line 385
    return-void
.end method

.method private final feedAnalysis(FF)V
    .locals 15
    .param p1, "l"    # F
    .param p2, "r"    # F

    .line 392
    move-object v0, p0

    add-float v1, p1, p2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    .line 393
    .local v1, "mid":F
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 394
    .local v2, "am":F
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlockPeak:F

    cmpl-float v3, v2, v3

    if-lez v3, :cond_0

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlockPeak:F

    .line 395
    :cond_0
    iget-object v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anRe:[F

    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFill:I

    aput v1, v3, v4

    .line 396
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFill:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFill:I

    .line 397
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFill:I

    const/16 v4, 0x800

    if-ge v3, v4, :cond_1

    return-void

    .line 398
    :cond_1
    const/4 v3, 0x0

    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFill:I

    .line 399
    iget-object v5, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBinBand:[I

    if-nez v5, :cond_2

    return-void

    .line 400
    .local v5, "bins":[I
    :cond_2
    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anIm:[F

    const/4 v7, 0x0

    invoke-static {v6, v7}, Ljava/util/Arrays;->fill([FF)V

    .line 401
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v4, :cond_3

    iget-object v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anRe:[F

    aget v8, v7, v6

    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anWin:[F

    aget v9, v9, v6

    mul-float/2addr v8, v9

    aput v8, v7, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 402
    .end local v6    # "i":I
    :cond_3
    iget-object v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFft:Lcom/multitrack/app/audio/Fft;

    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anRe:[F

    iget-object v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anIm:[F

    invoke-virtual {v4, v6, v7}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    .line 403
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    const/16 v6, 0x400

    if-ge v4, v6, :cond_5

    .line 404
    aget v6, v5, v4

    .line 406
    .local v6, "b":I
    if-ltz v6, :cond_4

    iget-object v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBand:[D

    aget-wide v8, v7, v6

    iget-object v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anRe:[F

    aget v10, v10, v4

    iget-object v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anRe:[F

    aget v11, v11, v4

    mul-float/2addr v10, v11

    iget-object v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anIm:[F

    aget v11, v11, v4

    iget-object v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anIm:[F

    aget v12, v12, v4

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    float-to-double v10, v10

    iget-object v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBandNorm:[D

    aget-wide v13, v12, v6

    mul-double/2addr v10, v13

    add-double/2addr v8, v10

    aput-wide v8, v7, v6

    .line 403
    .end local v6    # "b":I
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 408
    .end local v4    # "i":I
    :cond_5
    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlocks:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlocks:I

    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlocks:I

    const/16 v6, 0x10

    if-ge v4, v6, :cond_6

    return-void

    .line 409
    :cond_6
    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlocks:I

    .line 410
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->settleAutoEq()V

    .line 411
    return-void
.end method

.method private final flushMeter(I)V
    .locals 36
    .param p1, "sr"    # I

    # 4.1.7：后台降低电平表刷新频率（~350ms），避免每 512 帧分配 Reading 触发 GC 卡顿
    invoke-static {}, Lcom/cyril/app/CyrPlaybackPerf;->allowMeterFlush()Z
    move-result v0
    if-nez v0, :cyr_meter_ok
    return-void
    :cyr_meter_ok
    .line 665
    move-object/from16 v0, p0

    move/from16 v15, p1

    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakL:F

    .line 666
    .local v14, "pl":F
    iget v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakR:F

    .line 667
    .local v13, "pr":F
    iget-wide v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumL:D

    .line 668
    .local v11, "sl":D
    iget-wide v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumR:D

    .line 669
    .local v7, "srr":D
    iget v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkFrames:I

    .line 670
    .local v10, "n":I
    const/4 v1, 0x0

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakL:F

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakR:F

    .line 671
    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumL:D

    iput-wide v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumR:D

    .line 672
    const/4 v2, 0x0

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkFrames:I

    .line 673
    if-gtz v10, :cond_0

    return-void

    .line 675
    :cond_0
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->meterRate:I

    if-eq v3, v15, :cond_1

    .line 676
    new-instance v3, Lcom/multitrack/app/player/playback/LevelMeter;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct {v3, v15, v2, v4, v5}, Lcom/multitrack/app/player/playback/LevelMeter;-><init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->meter:Lcom/multitrack/app/player/playback/LevelMeter;

    .line 677
    iput v15, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->meterRate:I

    .line 679
    :cond_1
    iget-object v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->meter:Lcom/multitrack/app/player/playback/LevelMeter;

    if-nez v3, :cond_2

    return-void

    :cond_2
    move-object/from16 v23, v3

    .line 680
    .local v23, "m":Lcom/multitrack/app/player/playback/LevelMeter;
    move/from16 v24, v14

    move/from16 v25, v13

    move-wide/from16 v26, v11

    move-wide/from16 v28, v7

    move/from16 v30, v10

    invoke-virtual/range {v23 .. v30}, Lcom/multitrack/app/player/playback/LevelMeter;->push(FFDDI)Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    move-result-object v24

    .line 681
    .local v24, "r":Lcom/multitrack/app/player/playback/LevelMeter$Reading;
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    const v4, 0x358637bd    # 1.0E-6f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3

    iget v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->log10(D)D

    move-result-wide v3

    double-to-float v1, v3

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v1, v3

    :cond_3
    move v9, v1

    .line 685
    .local v9, "makeupDb":F
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    const-string v3, "inputAudioFormat"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v1

    .line 686
    .local v6, "fmt":Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    iget v5, v6, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    .line 687
    .local v5, "inEnc":I
    const/16 v3, 0x20

    sparse-switch v5, :sswitch_data_0

    .line 691
    const/16 v16, 0x10

    goto :goto_0

    .line 690
    :sswitch_0
    move/from16 v16, v3

    goto :goto_0

    .line 689
    :sswitch_1
    const/16 v4, 0x18

    move/from16 v16, v4

    goto :goto_0

    .line 688
    :sswitch_2
    move/from16 v16, v3

    .line 687
    :goto_0
    nop

    .line 694
    .local v16, "inBits":I
    sget-object v4, Lcom/multitrack/app/player/playback/AudioProbe;->INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe;

    .line 695
    invoke-virtual/range {v24 .. v24}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->getPeakL()F

    move-result v17

    invoke-virtual/range {v24 .. v24}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->getPeakR()F

    move-result v18

    .line 696
    invoke-virtual/range {v24 .. v24}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->getRmsL()F

    move-result v25

    invoke-virtual/range {v24 .. v24}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->getRmsR()F

    move-result v26

    .line 697
    move-wide/from16 v27, v7

    .end local v7    # "srr":D
    .local v27, "srr":D
    iget v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountL:I

    iget v8, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountR:I

    .line 698
    move/from16 v29, v10

    .end local v10    # "n":I
    .local v29, "n":I
    iget-object v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    .line 699
    move-wide/from16 v30, v11

    .end local v11    # "sl":D
    .local v30, "sl":D
    iget-boolean v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    .line 701
    iget-boolean v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    const/16 v19, 0x1

    if-eqz v12, :cond_5

    const v12, 0x3b03126f    # 0.002f

    cmpl-float v20, v14, v12

    if-gtz v20, :cond_4

    cmpl-float v12, v13, v12

    if-lez v12, :cond_5

    :cond_4
    move/from16 v12, v19

    goto :goto_1

    :cond_5
    move v12, v2

    .line 702
    :goto_1
    nop

    .line 703
    move/from16 v32, v14

    .end local v14    # "pl":F
    .local v32, "pl":F
    iget v14, v6, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    .line 704
    iget v15, v6, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    .line 705
    nop

    .line 706
    const/4 v1, 0x4

    if-ne v5, v1, :cond_6

    move/from16 v33, v19

    goto :goto_2

    :cond_6
    move/from16 v33, v2

    .line 707
    :goto_2
    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->floatOut:Z

    if-eqz v1, :cond_7

    move/from16 v34, v3

    goto :goto_3

    :cond_7
    const/16 v34, 0x10

    .line 708
    :goto_3
    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->floatOut:Z

    move/from16 v19, v1

    .line 709
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiState()I

    move-result v20

    .line 710
    iget v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyStrength:F

    move/from16 v21, v1

    .line 711
    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limiterOn:Z

    move/from16 v22, v1

    .line 694
    move-object v1, v4

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v25

    move/from16 v25, v5

    .end local v5    # "inEnc":I
    .local v25, "inEnc":I
    move/from16 v5, v26

    move-object/from16 v26, v6

    .end local v6    # "fmt":Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .local v26, "fmt":Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    move v6, v7

    move v7, v8

    move-object v8, v10

    move v10, v11

    move v11, v12

    move/from16 v12, p1

    move/from16 v35, v13

    .end local v13    # "pr":F
    .local v35, "pr":F
    move/from16 v13, v29

    move/from16 v17, v33

    move/from16 v18, v34

    invoke-virtual/range {v1 .. v22}, Lcom/multitrack/app/player/playback/AudioProbe;->publish(FFFFII[FFZZIIIIIZIZIFZ)V

    .line 713
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_2
        0x15 -> :sswitch_1
        0x16 -> :sswitch_0
    .end sparse-switch
.end method

.method private final limitSample(FF)V
    .locals 13
    .param p1, "l"    # F
    .param p2, "r"    # F

    .line 742
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sampleIndex:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sampleIndex:J

    .line 743
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    neg-float v1, p1

    goto :goto_0

    :cond_0
    move v1, p1

    .line 744
    .local v1, "al":F
    :goto_0
    cmpg-float v0, p2, v0

    if-gez v0, :cond_1

    neg-float v0, p2

    goto :goto_1

    :cond_1
    move v0, p2

    .line 745
    .local v0, "ar":F
    :goto_1
    cmpl-float v2, v1, v0

    if-lez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    move v2, v0

    .line 748
    .local v2, "peak":F
    :goto_2
    iget v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    iget v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    if-le v3, v4, :cond_3

    iget-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qVal:[F

    iget v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    add-int/lit8 v4, v4, -0x1

    aget v3, v3, v4

    cmpg-float v3, v3, v2

    if-gtz v3, :cond_3

    iget v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    goto :goto_2

    .line 749
    :cond_3
    iget v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    iget-object v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qIdx:[J

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    const/4 v5, 0x0

    if-lt v3, v4, :cond_4

    .line 750
    iget v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    iget v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    sub-int/2addr v3, v4

    .line 751
    .local v3, "len":I
    iget-object v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qIdx:[J

    iget v6, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    iget-object v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qIdx:[J

    invoke-static {v4, v6, v7, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 752
    iget-object v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qVal:[F

    iget v6, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    iget-object v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qVal:[F

    invoke-static {v4, v6, v7, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 753
    iput v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    .line 754
    iput v5, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    .line 756
    .end local v3    # "len":I
    :cond_4
    iget-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qIdx:[J

    iget v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    iget-wide v6, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sampleIndex:J

    aput-wide v6, v3, v4

    .line 757
    iget-object v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qVal:[F

    iget v4, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    aput v2, v3, v4

    .line 758
    iget v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    .line 759
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sampleIndex:J

    const/16 v6, 0x100

    int-to-long v7, v6

    sub-long/2addr v3, v7

    .line 760
    .local v3, "oldest":J
    :goto_3
    iget v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    iget v8, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    if-ge v7, v8, :cond_5

    iget-object v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qIdx:[J

    iget v8, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    aget-wide v8, v7, v8

    cmp-long v7, v8, v3

    if-gtz v7, :cond_5

    iget v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    goto :goto_3

    .line 761
    :cond_5
    iget v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    iget v8, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    if-ge v7, v8, :cond_6

    iget-object v7, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qVal:[F

    iget v8, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    aget v7, v7, v8

    goto :goto_4

    :cond_6
    move v7, v2

    .line 763
    .local v7, "maxPeak":F
    :goto_4
    iget v8, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->ceiling:F

    cmpl-float v8, v7, v8

    const/high16 v9, 0x3f800000    # 1.0f

    if-lez v8, :cond_7

    iget v8, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->ceiling:F

    div-float/2addr v8, v7

    goto :goto_5

    :cond_7
    move v8, v9

    .line 765
    .local v8, "target":F
    :goto_5
    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    cmpg-float v10, v8, v10

    if-gez v10, :cond_8

    move v10, v8

    goto :goto_6

    :cond_8
    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    iget v11, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    sub-float v11, v8, v11

    iget v12, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->releaseCoef:F

    sub-float/2addr v9, v12

    mul-float/2addr v11, v9

    add-float/2addr v10, v11

    :goto_6
    iput v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    .line 768
    iget-object v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayL:[F

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    aget v9, v9, v10

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    mul-float/2addr v9, v10

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->ceiling:F

    invoke-direct {p0, v9, v10}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->softClip(FF)F

    move-result v9

    iput v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limL:F

    .line 769
    iget-object v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayR:[F

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    aget v9, v9, v10

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    mul-float/2addr v9, v10

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->ceiling:F

    invoke-direct {p0, v9, v10}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->softClip(FF)F

    move-result v9

    iput v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limR:F

    .line 770
    iget-object v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayL:[F

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    aput p1, v9, v10

    .line 771
    iget-object v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayR:[F

    iget v10, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    aput p2, v9, v10

    .line 772
    iget v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    add-int/lit8 v9, v9, 0x1

    iput v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    .line 773
    iget v9, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    if-lt v9, v6, :cond_9

    iput v5, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    .line 774
    :cond_9
    return-void
.end method

.method private final passthrough(Ljava/nio/ByteBuffer;)V
    .locals 5
    .param p1, "inputBuffer"    # Ljava/nio/ByteBuffer;

    .line 456
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 457
    .local v0, "remaining":I
    if-gtz v0, :cond_0

    return-void

    .line 458
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 459
    .local v1, "from":I
    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const-string v3, "replaceOutputBuffer(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 460
    .local v2, "out":Ljava/nio/ByteBuffer;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v0, :cond_1

    add-int v4, v1, v3

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 461
    .end local v3    # "i":I
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 462
    add-int v3, v1, v0

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 463
    return-void
.end method

.method private final processInput(Ljava/nio/ByteBuffer;)V
    .locals 31
    .param p1, "inputBuffer"    # Ljava/nio/ByteBuffer;

    .line 466
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 467
    .local v1, "remaining":I
    if-gtz v1, :cond_0

    return-void

    .line 468
    :cond_0
    iget-object v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    const-string v3, "inputAudioFormat"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 469
    .local v2, "inFmt":Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    iget v3, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 470
    .local v3, "inCh":I
    iget v5, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    const/4 v6, 0x4

    const/4 v7, 0x2

    if-ne v5, v6, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    move v5, v7

    .line 471
    .local v5, "bytesPer":I
    :goto_0
    mul-int v8, v5, v3

    div-int v8, v1, v8

    .line 472
    .local v8, "frames":I
    if-gtz v8, :cond_2

    return-void

    .line 474
    :cond_2
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v9

    move-object/from16 v15, p1

    invoke-virtual {v15, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 476
    sget-object v9, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v9}, Lcom/multitrack/app/player/playback/AudioFx;->getSnapshot()Lcom/multitrack/app/player/playback/AudioFx$Snapshot;

    move-result-object v14

    .line 477
    .local v14, "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    invoke-virtual {v14}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getVersion()I

    move-result v9

    iget v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->lastVersion:I

    if-eq v9, v10, :cond_3

    .line 478
    iget v9, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v0, v14, v9}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->rebuild(Lcom/multitrack/app/player/playback/AudioFx$Snapshot;I)V

    .line 479
    invoke-virtual {v14}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getVersion()I

    move-result v9

    iput v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->lastVersion:I

    .line 483
    :cond_3
    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    array-length v9, v9

    if-ge v9, v8, :cond_4

    new-array v9, v8, [F

    iput-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    new-array v9, v8, [F

    iput-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inR:[F

    .line 484
    :cond_4
    iget v9, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    if-ne v9, v6, :cond_5

    move v9, v4

    goto :goto_1

    :cond_5
    const/4 v9, 0x0

    :goto_1
    move/from16 v16, v9

    .line 485
    .local v16, "isFloat":Z
    const/4 v9, 0x0

    .local v9, "f":I
    :goto_2
    if-ge v9, v8, :cond_b

    .line 486
    if-eqz v16, :cond_7

    .line 487
    iget-object v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v11

    aput v11, v10, v9

    .line 488
    iget-object v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inR:[F

    if-lt v3, v7, :cond_6

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v11

    goto :goto_3

    :cond_6
    iget-object v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    aget v11, v11, v9

    :goto_3
    aput v11, v10, v9

    goto :goto_5

    .line 490
    :cond_7
    iget-object v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    int-to-float v11, v11

    const/high16 v12, 0x47000000    # 32768.0f

    div-float/2addr v11, v12

    aput v11, v10, v9

    .line 491
    iget-object v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inR:[F

    if-lt v3, v7, :cond_8

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v12

    goto :goto_4

    :cond_8
    iget-object v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    aget v11, v11, v9

    :goto_4
    aput v11, v10, v9

    .line 494
    :goto_5
    if-le v3, v7, :cond_a

    .line 495
    const/4 v10, 0x2

    .local v10, "c":I
    :goto_6
    if-ge v10, v3, :cond_a

    .line 496
    if-eqz v16, :cond_9

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getFloat()F

    goto :goto_7

    :cond_9
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 495
    :goto_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 485
    .end local v10    # "c":I
    :cond_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 501
    .end local v9    # "f":I
    :cond_b
    invoke-virtual {v14}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getAiTreble()Z

    move-result v9

    iput-boolean v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiTrebleSnap:Z

    .line 504
    iget-object v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    .line 505
    .local v12, "srcL":[F
    iget-object v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inR:[F

    .line 506
    .local v11, "srcR":[F
    invoke-virtual {v14}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getAiTreble()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_11

    .line 507
    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    if-nez v9, :cond_c

    sget-object v9, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    invoke-virtual {v9}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->getReady()Z

    move-result v9

    if-eqz v9, :cond_c

    .line 508
    sget-object v9, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    iget v6, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-virtual {v9, v6}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->newStream(I)Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    move-result-object v6

    iput-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    .line 509
    iget v6, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iput v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiRate:I

    goto :goto_8

    .line 510
    :cond_c
    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    if-nez v6, :cond_d

    .line 512
    sget-object v6, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    invoke-virtual {v6}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->ensureLoaded()V

    goto :goto_8

    .line 513
    :cond_d
    iget v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiRate:I

    iget v9, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    if-eq v6, v9, :cond_e

    .line 515
    sget-object v6, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    iget v9, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-virtual {v6, v9}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->newStream(I)Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    move-result-object v6

    iput-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    .line 516
    iget v6, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iput v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiRate:I

    .line 518
    :cond_e
    :goto_8
    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    .line 519
    .local v6, "ai":Lcom/multitrack/app/audio/lavasr/LavaSrStream;
    if-eqz v6, :cond_10

    .line 520
    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiL:[F

    array-length v9, v9

    if-ge v9, v8, :cond_f

    new-array v9, v8, [F

    iput-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiL:[F

    new-array v9, v8, [F

    iput-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiR:[F

    .line 521
    :cond_f
    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inL:[F

    iget-object v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->inR:[F

    iget-object v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiL:[F

    iget-object v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiR:[F

    move-object/from16 v21, v9

    move-object v9, v6

    move/from16 v22, v1

    move-object v1, v10

    .end local v1    # "remaining":I
    .local v22, "remaining":I
    move-object/from16 v10, v21

    move-object/from16 v21, v11

    .end local v11    # "srcR":[F
    .local v21, "srcR":[F
    move-object v11, v7

    move-object v7, v12

    .end local v12    # "srcL":[F
    .local v7, "srcL":[F
    move v12, v8

    move-object/from16 v19, v14

    .end local v14    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .local v19, "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    move-object v14, v4

    invoke-virtual/range {v9 .. v14}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->process([F[FI[F[F)V

    .line 522
    iget-object v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiL:[F

    .line 523
    .end local v7    # "srcL":[F
    .restart local v12    # "srcL":[F
    iget-object v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiR:[F

    move-object/from16 v21, v11

    move-object v7, v12

    const/4 v4, 0x0

    .end local v6    # "ai":Lcom/multitrack/app/audio/lavasr/LavaSrStream;
    .end local v21    # "srcR":[F
    .restart local v11    # "srcR":[F
    goto :goto_9

    .line 519
    .end local v19    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .end local v22    # "remaining":I
    .restart local v1    # "remaining":I
    .restart local v6    # "ai":Lcom/multitrack/app/audio/lavasr/LavaSrStream;
    .restart local v14    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    :cond_10
    move/from16 v22, v1

    move-object v1, v10

    move-object/from16 v21, v11

    move-object v7, v12

    move-object/from16 v19, v14

    .end local v1    # "remaining":I
    .end local v11    # "srcR":[F
    .end local v12    # "srcL":[F
    .end local v14    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .restart local v7    # "srcL":[F
    .restart local v19    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .restart local v21    # "srcR":[F
    .restart local v22    # "remaining":I
    const/4 v4, 0x0

    goto :goto_9

    .line 525
    .end local v6    # "ai":Lcom/multitrack/app/audio/lavasr/LavaSrStream;
    .end local v7    # "srcL":[F
    .end local v19    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .end local v21    # "srcR":[F
    .end local v22    # "remaining":I
    .restart local v1    # "remaining":I
    .restart local v11    # "srcR":[F
    .restart local v12    # "srcL":[F
    .restart local v14    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    :cond_11
    move/from16 v22, v1

    move-object v1, v10

    move-object/from16 v21, v11

    move-object v7, v12

    move-object/from16 v19, v14

    .end local v1    # "remaining":I
    .end local v11    # "srcR":[F
    .end local v12    # "srcL":[F
    .end local v14    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .restart local v7    # "srcL":[F
    .restart local v19    # "snap":Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .restart local v21    # "srcR":[F
    .restart local v22    # "remaining":I
    iget-object v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    if-eqz v4, :cond_12

    .line 526
    iput-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    .line 527
    const/4 v4, 0x0

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiRate:I

    goto :goto_9

    .line 525
    :cond_12
    const/4 v4, 0x0

    .line 533
    :goto_9
    nop

    .line 534
    invoke-virtual/range {v19 .. v19}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getAiTreble()Z

    move-result v6

    const/high16 v23, 0x3f000000    # 0.5f

    const/4 v14, 0x0

    if-eqz v6, :cond_13

    move/from16 v6, v23

    goto :goto_a

    :cond_13
    move v6, v14

    .line 535
    :goto_a
    invoke-virtual/range {v19 .. v19}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getDenoise()Z

    move-result v9

    const/high16 v13, 0x3f800000    # 1.0f

    if-eqz v9, :cond_14

    move v9, v13

    goto :goto_b

    :cond_14
    move v9, v14

    :goto_b
    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 533
    nop

    .line 537
    .local v6, "wantMask":F
    cmpl-float v9, v6, v14

    if-lez v9, :cond_19

    .line 538
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyMask:Lcom/multitrack/app/audio/tiny/TinyBandMask;

    if-eqz v1, :cond_16

    iget v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyStrength:F

    cmpg-float v1, v1, v6

    if-nez v1, :cond_15

    const/4 v1, 0x1

    goto :goto_c

    :cond_15
    move v1, v4

    :goto_c
    if-eqz v1, :cond_16

    iget v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyRate:I

    iget v9, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    if-eq v1, v9, :cond_17

    .line 539
    :cond_16
    new-instance v1, Lcom/multitrack/app/audio/tiny/TinyBandMask;

    iget v9, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v1, v9, v6}, Lcom/multitrack/app/audio/tiny/TinyBandMask;-><init>(IF)V

    iput-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyMask:Lcom/multitrack/app/audio/tiny/TinyBandMask;

    .line 540
    iput v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyStrength:F

    .line 541
    iget v1, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyRate:I

    .line 543
    :cond_17
    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyMask:Lcom/multitrack/app/audio/tiny/TinyBandMask;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 544
    .local v9, "mask":Lcom/multitrack/app/audio/tiny/TinyBandMask;
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyL:[F

    array-length v1, v1

    if-ge v1, v8, :cond_18

    new-array v1, v8, [F

    iput-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyL:[F

    new-array v1, v8, [F

    iput-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyR:[F

    .line 545
    :cond_18
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyL:[F

    iget-object v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyR:[F

    move-object v10, v7

    move-object/from16 v11, v21

    move-object/from16 v24, v12

    move v12, v8

    move-object v13, v1

    move v1, v14

    move-object/from16 v14, v24

    invoke-virtual/range {v9 .. v14}, Lcom/multitrack/app/audio/tiny/TinyBandMask;->process([F[FI[F[F)V

    .line 546
    iget-object v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyL:[F

    .line 547
    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyR:[F

    move-object/from16 v21, v9

    move v9, v1

    .end local v21    # "srcR":[F
    .local v9, "srcR":[F
    goto :goto_d

    .line 548
    .end local v9    # "srcR":[F
    .restart local v21    # "srcR":[F
    :cond_19
    move v9, v14

    iget-object v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyMask:Lcom/multitrack/app/audio/tiny/TinyBandMask;

    if-eqz v10, :cond_1a

    .line 549
    iput-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyMask:Lcom/multitrack/app/audio/tiny/TinyBandMask;

    .line 550
    iput v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyStrength:F

    .line 551
    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyRate:I

    .line 554
    :cond_1a
    :goto_d
    mul-int/lit8 v1, v8, 0x2

    iget-boolean v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->floatOut:Z

    if-eqz v10, :cond_1b

    const/16 v17, 0x4

    goto :goto_e

    :cond_1b
    const/16 v17, 0x2

    :goto_e
    mul-int v1, v1, v17

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    const-string v10, "replaceOutputBuffer(...)"

    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 555
    .local v1, "out":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 557
    const/4 v10, 0x0

    .local v10, "f":I
    :goto_f
    if-ge v10, v8, :cond_2f

    .line 558
    aget v11, v7, v10

    .line 559
    .local v11, "l":F
    aget v12, v21, v10

    .line 563
    .local v12, "r":F
    iget-boolean v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    if-eqz v13, :cond_1c

    # 4.2.0：后台整体旁路 AutoEQ（自适应分析 + 10 段滤波），前台由 runAutoEq=true 恢复
    sget-boolean v13, Lcom/cyril/app/CyrPlaybackPerf;->runAutoEq:Z

    if-eqz v13, :cond_1c

    invoke-direct {v0, v11, v12}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->feedAnalysis(FF)V

    .line 566
    :cond_1c
    # 4.1.7：EQ 全平直时跳过 10 段双声道双二阶滤波
    const/16 v14, 0xa

    iget-boolean v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqActive:Z

    if-eqz v13, :cond_1d

    const/4 v13, 0x0

    .local v13, "i":I
    :goto_10
    const/16 v14, 0xa

    if-ge v13, v14, :cond_1d

    .line 567
    iget-object v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v14, v14, v13

    invoke-virtual {v14, v11}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->process(F)F

    move-result v11

    .line 568
    iget-object v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v14, v14, v13

    invoke-virtual {v14, v12}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->process(F)F

    move-result v12

    .line 566
    add-int/lit8 v13, v13, 0x1

    goto :goto_10

    .line 571
    .end local v13    # "i":I
    :cond_1d
    iget-boolean v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    if-eqz v13, :cond_1f

    sget-boolean v13, Lcom/cyril/app/CyrPlaybackPerf;->runAutoEq:Z

    if-eqz v13, :cond_1f

    .line 572
    const/4 v13, 0x0

    .restart local v13    # "i":I
    :goto_11
    if-ge v13, v14, :cond_1e

    .line 573
    iget-object v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v14, v14, v13

    invoke-virtual {v14, v11}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->process(F)F

    move-result v11

    .line 574
    iget-object v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v14, v14, v13

    invoke-virtual {v14, v12}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->process(F)F

    move-result v12

    .line 572
    add-int/lit8 v13, v13, 0x1

    const/16 v14, 0xa

    goto :goto_11

    .line 577
    .end local v13    # "i":I
    :cond_1e
    iget v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeupTarget:F

    iget v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    sub-float/2addr v14, v9

    const v9, 0x3a03126f    # 5.0E-4f

    mul-float/2addr v14, v9

    add-float/2addr v13, v14

    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    .line 578
    iget v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    mul-float/2addr v11, v9

    .line 579
    iget v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    mul-float/2addr v12, v9

    .line 582
    :cond_1f
    # 4.1.7：低音架 0dB 时跳过双二阶滤波，直接把原左右声道交给后面的空间/限幅级
    iget-boolean v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfActive:Z
    if-nez v9, :cyr_shelf_run
    move v9, v11
    move v11, v12
    goto :cyr_shelf_done
    :cyr_shelf_run
    iget-object v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfL:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-virtual {v9, v11}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->process(F)F

    move-result v9

    .line 583
    .end local v11    # "l":F
    .local v9, "l":F
    iget-object v11, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfR:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-virtual {v11, v12}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->process(F)F

    move-result v11

    .line 586
    .end local v12    # "r":F
    .local v11, "r":F
    :cyr_shelf_done
    iget-boolean v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoWidthOn:Z

    if-eqz v12, :cond_23

    .line 587
    add-float v12, v9, v11

    mul-float v12, v12, v23

    .line 588
    .local v12, "m":F
    sub-float v18, v9, v11

    mul-float v18, v18, v23

    .line 589
    .local v18, "s0":F
    iget-object v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midDelay:[F

    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    aget v4, v14, v4

    .line 590
    .local v4, "delayedMid":F
    iget-object v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midDelay:[F

    iget v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    aput v12, v14, v13

    .line 591
    iget v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    const/4 v14, 0x1

    add-int/2addr v13, v14

    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    .line 592
    iget v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    const/16 v14, 0x200

    if-lt v13, v14, :cond_20

    const/4 v13, 0x0

    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    .line 593
    :cond_20
    iget v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->widthNow:F

    mul-float v13, v13, v18

    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->liftNow:F

    mul-float/2addr v14, v4

    add-float/2addr v13, v14

    .line 594
    .local v13, "s":F
    add-float v9, v12, v13

    .line 595
    sub-float v11, v12, v13

    .line 597
    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrNum:F

    mul-float v26, v12, v12

    mul-float v27, v18, v18

    sub-float v26, v26, v27

    add-float v14, v14, v26

    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrNum:F

    .line 598
    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrDen:F

    mul-float v26, v12, v12

    mul-float v27, v18, v18

    add-float v26, v26, v27

    add-float v14, v14, v26

    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrDen:F

    .line 599
    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrCount:I

    const/16 v20, 0x1

    add-int/lit8 v14, v14, 0x1

    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrCount:I

    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrCount:I

    move/from16 v26, v3

    .end local v3    # "inCh":I
    .local v26, "inCh":I
    const/16 v3, 0x40

    if-lt v14, v3, :cond_22

    .line 600
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrDen:F

    const v14, 0x3089705f    # 1.0E-9f

    cmpl-float v3, v3, v14

    if-lez v3, :cond_21

    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrNum:F

    iget v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrDen:F

    div-float/2addr v3, v14

    move/from16 v25, v4

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v14, -0x40800000    # -1.0f

    .end local v4    # "delayedMid":F
    .local v25, "delayedMid":F
    invoke-static {v3, v14, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    goto :goto_12

    .end local v25    # "delayedMid":F
    .restart local v4    # "delayedMid":F
    :cond_21
    move/from16 v25, v4

    const/high16 v4, 0x3f800000    # 1.0f

    .end local v4    # "delayedMid":F
    .restart local v25    # "delayedMid":F
    move v3, v4

    .line 601
    .local v3, "corr":F
    :goto_12
    sub-float v14, v4, v3

    move/from16 v27, v3

    const/4 v3, 0x0

    .end local v3    # "corr":F
    .local v27, "corr":F
    invoke-static {v14, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v14

    .line 602
    .local v14, "narrow":F
    const v17, 0x3f4ccccd    # 0.8f

    mul-float v17, v17, v14

    add-float v28, v17, v4

    .line 603
    .local v28, "wantGain":F
    sub-float v17, v14, v23

    move/from16 v29, v5

    .end local v5    # "bytesPer":I
    .local v29, "bytesPer":I
    div-float v5, v17, v23

    invoke-static {v5, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v5, v3

    .line 604
    .local v5, "wantLift":F
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->widthNow:F

    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->widthNow:F

    sub-float v4, v28, v4

    const v30, 0x3da3d70a    # 0.08f

    mul-float v4, v4, v30

    add-float/2addr v3, v4

    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->widthNow:F

    .line 605
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->liftNow:F

    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->liftNow:F

    sub-float v4, v5, v4

    mul-float v4, v4, v30

    add-float/2addr v3, v4

    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->liftNow:F

    .line 606
    const/4 v3, 0x0

    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrNum:F

    .line 607
    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrDen:F

    .line 608
    const/4 v3, 0x0

    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrCount:I

    .end local v5    # "wantLift":F
    .end local v12    # "m":F
    .end local v13    # "s":F
    .end local v14    # "narrow":F
    .end local v18    # "s0":F
    .end local v25    # "delayedMid":F
    .end local v27    # "corr":F
    .end local v28    # "wantGain":F
    goto :goto_13

    .line 599
    .end local v29    # "bytesPer":I
    .restart local v4    # "delayedMid":F
    .local v5, "bytesPer":I
    .restart local v12    # "m":F
    .restart local v13    # "s":F
    .restart local v18    # "s0":F
    :cond_22
    move/from16 v25, v4

    move/from16 v29, v5

    const/4 v3, 0x0

    .end local v4    # "delayedMid":F
    .end local v5    # "bytesPer":I
    .restart local v25    # "delayedMid":F
    .restart local v29    # "bytesPer":I
    goto :goto_13

    .line 610
    .end local v12    # "m":F
    .end local v13    # "s":F
    .end local v18    # "s0":F
    .end local v25    # "delayedMid":F
    .end local v26    # "inCh":I
    .end local v29    # "bytesPer":I
    .local v3, "inCh":I
    .restart local v5    # "bytesPer":I
    :cond_23
    move/from16 v26, v3

    move v3, v4

    move/from16 v29, v5

    .end local v3    # "inCh":I
    .end local v5    # "bytesPer":I
    .restart local v26    # "inCh":I
    .restart local v29    # "bytesPer":I
    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sideGain:F

    const v5, 0x3f800347    # 1.0001f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_24

    .line 611
    add-float v4, v9, v11

    mul-float v4, v4, v23

    .line 612
    .local v4, "m":F
    sub-float v5, v9, v11

    mul-float v5, v5, v23

    iget v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sideGain:F

    mul-float/2addr v5, v12

    .line 613
    .local v5, "s":F
    add-float v9, v4, v5

    .line 614
    sub-float v11, v4, v5

    .line 619
    .end local v4    # "m":F
    .end local v5    # "s":F
    :cond_24
    :goto_13
    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->outGain:F

    mul-float/2addr v4, v9

    .line 620
    .local v4, "ol":F
    iget v5, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->outGain:F

    mul-float/2addr v5, v11

    .line 621
    .local v5, "or":F
    # 4.2.1：主输出不再强制 softClip，避免均衡器拉满也被软限幅压到 1.0 以下导致剖析页永远不显示过载；
    # AutoEQ 的过冲保护改由前级全量补偿 + 0.5dB 余量负责，限幅器开启时仍由 limiter 处理。
    goto :cond_25

    .line 625
    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v4, v12}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->softClip(FF)F

    move-result v4

    .line 626
    invoke-direct {v0, v5, v12}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->softClip(FF)F

    move-result v5

    .line 628
    :cond_25
    iget-boolean v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limiterOn:Z

    if-eqz v12, :cond_26

    .line 629
    invoke-direct {v0, v4, v5}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limitSample(FF)V

    .line 630
    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limL:F

    .line 631
    iget v5, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limR:F

    .line 635
    :cond_26
    const/4 v12, 0x0

    cmpg-float v13, v4, v12

    if-gez v13, :cond_27

    neg-float v13, v4

    goto :goto_14

    :cond_27
    move v13, v4

    .line 636
    .local v13, "aL":F
    :goto_14
    cmpg-float v14, v5, v12

    if-gez v14, :cond_28

    neg-float v14, v5

    goto :goto_15

    :cond_28
    move v14, v5

    .line 637
    .local v14, "aR":F
    :goto_15
    invoke-static {v13}, Lcom/cyril/app/CyrPlaybackPerf;->cleanPeak(F)F
    move-result v13
    invoke-static {v14}, Lcom/cyril/app/CyrPlaybackPerf;->cleanPeak(F)F
    move-result v14
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakL:F

    cmpl-float v3, v13, v3

    if-lez v3, :cond_29

    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakL:F

    .line 638
    :cond_29
    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakR:F

    cmpl-float v3, v14, v3

    if-lez v3, :cond_2a

    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakR:F

    .line 639
    :cond_2a
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v17, v13, v3

    if-lez v17, :cond_2b

    iget v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountL:I

    const/16 v18, 0x1

    add-int/lit8 v12, v12, 0x1

    iput v12, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountL:I

    goto :goto_16

    :cond_2b
    const/16 v18, 0x1

    .line 640
    :goto_16
    cmpl-float v12, v14, v3

    if-lez v12, :cond_2c

    iget v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountR:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountR:I

    .line 641
    :cond_2c
    move v3, v6

    move-object v12, v7

    .end local v6    # "wantMask":F
    .end local v7    # "srcL":[F
    .local v3, "wantMask":F
    .local v12, "srcL":[F
    iget-wide v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumL:D

    move/from16 v18, v8

    move/from16 v25, v9

    .end local v8    # "frames":I
    .end local v9    # "l":F
    .local v18, "frames":I
    .local v25, "l":F
    float-to-double v8, v4

    move/from16 v27, v11

    move-object/from16 v28, v12

    .end local v11    # "r":F
    .end local v12    # "srcL":[F
    .local v27, "r":F
    .local v28, "srcL":[F
    float-to-double v11, v4

    mul-double/2addr v8, v11

    add-double/2addr v6, v8

    iput-wide v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumL:D

    .line 642
    iget-wide v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumR:D

    float-to-double v8, v5

    float-to-double v11, v5

    mul-double/2addr v8, v11

    add-double/2addr v6, v8

    iput-wide v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumR:D

    .line 643
    iget v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkFrames:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    iput v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkFrames:I

    iget v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkFrames:I

    const/16 v8, 0x200

    if-lt v6, v8, :cond_2d

    iget v6, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v0, v6}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->flushMeter(I)V

    .line 645
    :cond_2d
    iget-boolean v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->floatOut:Z

    if-eqz v6, :cond_2e

    .line 646
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 647
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_17

    .line 650
    :cond_2e
    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v4, v6, v8}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v9

    const v11, 0x46fffe00    # 32767.0f

    mul-float/2addr v9, v11

    float-to-int v9, v9

    int-to-short v9, v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 651
    invoke-static {v5, v6, v8}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    mul-float/2addr v6, v11

    float-to-int v6, v6

    int-to-short v6, v6

    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 557
    .end local v4    # "ol":F
    .end local v5    # "or":F
    .end local v13    # "aL":F
    .end local v14    # "aR":F
    .end local v25    # "l":F
    .end local v27    # "r":F
    :goto_17
    add-int/lit8 v10, v10, 0x1

    move v6, v3

    move/from16 v8, v18

    move/from16 v3, v26

    move-object/from16 v7, v28

    move/from16 v5, v29

    const/4 v4, 0x0

    const/4 v9, 0x0

    goto/16 :goto_f

    .end local v18    # "frames":I
    .end local v26    # "inCh":I
    .end local v28    # "srcL":[F
    .end local v29    # "bytesPer":I
    .local v3, "inCh":I
    .local v5, "bytesPer":I
    .restart local v6    # "wantMask":F
    .restart local v7    # "srcL":[F
    .restart local v8    # "frames":I
    :cond_2f
    move/from16 v26, v3

    move/from16 v29, v5

    move v3, v6

    move-object/from16 v28, v7

    move/from16 v18, v8

    .line 654
    .end local v5    # "bytesPer":I
    .end local v6    # "wantMask":F
    .end local v7    # "srcL":[F
    .end local v8    # "frames":I
    .end local v10    # "f":I
    .local v3, "wantMask":F
    .restart local v18    # "frames":I
    .restart local v26    # "inCh":I
    .restart local v28    # "srcL":[F
    .restart local v29    # "bytesPer":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 656
    iget v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkFrames:I

    if-lez v4, :cond_30

    iget v4, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v0, v4}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->flushMeter(I)V

    .line 657
    :cond_30
    return-void
.end method

.method private final rebuild(Lcom/multitrack/app/player/playback/AudioFx$Snapshot;I)V
    .locals 16
    .param p1, "snap"    # Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .param p2, "sr"    # I

    .line 314
    move-object/from16 v0, p0

    move/from16 v11, p2

    const/4 v1, 0x0

    move v9, v1

    .local v9, "i":I
    :goto_0
    const/16 v12, 0xa

    if-ge v9, v12, :cond_0

    .line 315
    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getBAND_HZ()[F

    move-result-object v1

    aget v1, v1, v9

    float-to-double v12, v1

    .line 316
    .local v12, "f":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getEq()[F

    move-result-object v1

    aget v1, v1, v9

    float-to-double v14, v1

    .line 317
    .local v14, "g":D
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v9

    const-wide v5, 0x3ff199999999999aL    # 1.1

    move/from16 v2, p2

    move-wide v3, v12

    move-wide v7, v14

    invoke-virtual/range {v1 .. v8}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setPeaking(IDDD)V

    .line 318
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v9

    invoke-virtual/range {v1 .. v8}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setPeaking(IDDD)V

    .line 314
    .end local v12    # "f":D
    .end local v14    # "g":D
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 320
    .end local v9    # "i":I
    :cond_0
    # 4.1.7：记录 10 段 EQ / 低音架是否真的非平直，平直时逐样本循环直接跳过
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getEq()[F
    move-result-object v1
    invoke-static {v1}, Lcom/cyril/app/CyrPlaybackPerf;->eqActive([F)Z
    move-result v1
    iput-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqActive:Z
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getBassDb()F
    move-result v1
    invoke-static {v1}, Lcom/cyril/app/CyrPlaybackPerf;->shelfActive(F)Z
    move-result v1
    iput-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfActive:Z

    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfL:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getBassDb()F

    move-result v2

    float-to-double v5, v2

    const/16 v9, 0x8

    const/4 v10, 0x0

    const-wide/high16 v3, 0x4056000000000000L    # 88.0

    const-wide/16 v7, 0x0

    move/from16 v2, p2

    invoke-static/range {v1 .. v10}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setLowShelf$default(Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;IDDDILjava/lang/Object;)V

    .line 321
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfR:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getBassDb()F

    move-result v2

    float-to-double v5, v2

    move/from16 v2, p2

    invoke-static/range {v1 .. v10}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setLowShelf$default(Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;IDDDILjava/lang/Object;)V

    .line 322
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getGainDb()F

    move-result v1

    float-to-double v1, v1

    const-wide/high16 v3, 0x4034000000000000L    # 20.0

    div-double/2addr v1, v3

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->outGain:F

    .line 324
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getWidth()F

    move-result v1

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v1, v2

    const/high16 v9, 0x3f800000    # 1.0f

    add-float/2addr v1, v9

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sideGain:F

    .line 326
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getLimiter()Z

    move-result v10

    .line 327
    .local v10, "wantLimit":Z
    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limiterOn:Z

    if-eq v10, v1, :cond_1

    .line 329
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->resetLimiter()V

    .line 330
    iput-boolean v10, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limiterOn:Z

    .line 332
    :cond_1
    if-eqz v10, :cond_2

    .line 333
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getCeilingDb()F

    move-result v1

    float-to-double v1, v1

    div-double/2addr v1, v3

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->ceiling:F

    .line 335
    int-to-double v1, v11

    const-wide v3, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v1, v3

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    div-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->releaseCoef:F

    .line 339
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getAutoEq()Z

    move-result v1

    iget-boolean v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    if-eq v1, v2, :cond_3

    .line 340
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getAutoEq()Z

    move-result v1

    iput-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    .line 341
    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFill:I

    .line 342
    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlocks:I

    .line 343
    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlockPeak:F

    .line 344
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBand:[D

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    .line 345
    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    if-nez v1, :cond_3

    .line 346
    iget-object v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 347
    iput v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    .line 348
    iput v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeupTarget:F

    .line 349
    const/4 v1, 0x0

    move v15, v1

    .local v15, "i":I
    :goto_1
    if-ge v15, v12, :cond_3

    .line 350
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v15

    sget-object v2, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/AudioFx;->getBAND_HZ()[F

    move-result-object v2

    aget v2, v2, v15

    float-to-double v3, v2

    const-wide v5, 0x3ff199999999999aL    # 1.1

    const-wide/16 v7, 0x0

    move/from16 v2, p2

    invoke-virtual/range {v1 .. v8}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setPeaking(IDDD)V

    .line 351
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v15

    sget-object v2, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/AudioFx;->getBAND_HZ()[F

    move-result-object v2

    aget v2, v2, v15

    float-to-double v3, v2

    move/from16 v2, p2

    invoke-virtual/range {v1 .. v8}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setPeaking(IDDD)V

    .line 349
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    .line 355
    .end local v15    # "i":I
    :cond_3
    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqOn:Z

    if-eqz v1, :cond_4

    iget v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBinBandSr:I

    if-eq v1, v11, :cond_4

    invoke-direct {v0, v11}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->buildBinBands(I)V

    .line 358
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getAutoSpatial()Z

    move-result v1

    iget-boolean v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoWidthOn:Z

    if-eq v1, v2, :cond_5

    .line 359
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->getAutoSpatial()Z

    move-result v1

    iput-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoWidthOn:Z

    .line 360
    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrNum:F

    .line 361
    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrDen:F

    .line 362
    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrCount:I

    .line 363
    iget-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoWidthOn:Z

    if-nez v1, :cond_5

    .line 364
    iput v9, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->widthNow:F

    .line 365
    iput v14, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->liftNow:F

    .line 366
    iget-object v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midDelay:[F

    invoke-static {v1, v14}, Ljava/util/Arrays;->fill([FF)V

    .line 367
    iput v13, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    .line 370
    :cond_5
    return-void
.end method

.method private final resetFilters()V
    .locals 5

    .line 271
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->reset()V

    iget-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->eqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->reset()V

    iget-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->reset()V

    iget-object v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->reset()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 272
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfL:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->reset()V

    iget-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->shelfR:Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->reset()V

    .line 273
    const/4 v0, -0x1

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->lastVersion:I

    .line 274
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->resetLimiter()V

    .line 279
    const/4 v0, 0x0

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anFill:I

    .line 280
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlocks:I

    .line 281
    const/4 v1, 0x0

    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlockPeak:F

    .line 282
    iget-object v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBand:[D

    const-wide/16 v3, 0x0

    invoke-static {v2, v3, v4}, Ljava/util/Arrays;->fill([DD)V

    .line 283
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->widthNow:F

    .line 284
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->liftNow:F

    .line 285
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrNum:F

    .line 286
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrDen:F

    .line 287
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->corrCount:I

    .line 288
    iget-object v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midDelay:[F

    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 289
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->midPos:I

    .line 291
    iget-object v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->aiStream:Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->reset()V

    .line 292
    :cond_1
    iget-object v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->tinyMask:Lcom/multitrack/app/audio/tiny/TinyBandMask;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/multitrack/app/audio/tiny/TinyBandMask;->reset()V

    .line 294
    :cond_2
    iget-object v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->meter:Lcom/multitrack/app/player/playback/LevelMeter;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/LevelMeter;->reset()V

    .line 295
    :cond_3
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountL:I

    .line 296
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->clipCountR:I

    .line 297
    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakL:F

    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkPeakR:F

    .line 298
    iput-wide v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumL:D

    iput-wide v3, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkSumR:D

    .line 299
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->chunkFrames:I

    .line 300
    sget-object v0, Lcom/multitrack/app/player/playback/AudioProbe;->INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/AudioProbe;->clear()V

    .line 301
    return-void
.end method

.method private final resetLimiter()V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayL:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 305
    iget-object v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayR:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 306
    const/4 v0, 0x0

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->delayPos:I

    .line 307
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qHead:I

    .line 308
    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->qTail:I

    .line 309
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->sampleIndex:J

    .line 310
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->limGain:F

    .line 311
    return-void
.end method

.method private final settleAutoEq()V
    .locals 17

    .line 420
    move-object/from16 v0, p0

    iget v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlockPeak:F

    .line 421
    .local v1, "peak":F
    const/4 v2, 0x0

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBlockPeak:F

    .line 422
    sget-object v2, Lcom/multitrack/app/player/playback/AutoEqMath;->INSTANCE:Lcom/multitrack/app/player/playback/AutoEqMath;

    iget-object v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBand:[D

    iget-object v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    invoke-virtual {v2, v3, v4, v1}, Lcom/multitrack/app/player/playback/AutoEqMath;->computeTargets([D[FF)[F

    move-result-object v2

    .line 424
    .local v2, "target":[F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/16 v4, 0xa

    if-ge v3, v4, :cond_0

    iget-object v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBand:[D

    aget-wide v5, v4, v3

    const-wide v7, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v5, v7

    aput-wide v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 425
    .end local v3    # "i":I
    :cond_0
    if-nez v2, :cond_1

    return-void

    .line 427
    :cond_1
    const/4 v3, 0x0

    .line 428
    .local v3, "changed":Z
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    if-ge v5, v4, :cond_3

    .line 429
    aget v6, v2, v5

    iget-object v7, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    aget v7, v7, v5

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3dcccccd    # 0.1f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_2

    .line 430
    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    aget v7, v2, v5

    aput v7, v6, v5

    .line 431
    const/4 v3, 0x1

    .line 428
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 434
    .end local v5    # "i":I
    :cond_3
    if-nez v3, :cond_4

    return-void

    .line 436
    :cond_4
    iget v5, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->anBinBandSr:I

    .line 437
    .local v5, "sr":I
    const/4 v6, 0x0

    move v14, v6

    .local v14, "i":I
    :goto_2
    if-ge v14, v4, :cond_5

    .line 438
    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    aget v6, v6, v14

    float-to-double v12, v6

    .line 439
    .local v12, "g":D
    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqL:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v6, v6, v14

    sget-object v7, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v7}, Lcom/multitrack/app/player/playback/AudioFx;->getBAND_HZ()[F

    move-result-object v7

    aget v7, v7, v14

    float-to-double v8, v7

    const-wide v10, 0x3ff199999999999aL    # 1.1

    move v7, v5

    move-wide v15, v12

    .end local v12    # "g":D
    .local v15, "g":D
    invoke-virtual/range {v6 .. v13}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setPeaking(IDDD)V

    .line 440
    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqR:[Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;

    aget-object v6, v6, v14

    sget-object v7, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v7}, Lcom/multitrack/app/player/playback/AudioFx;->getBAND_HZ()[F

    move-result-object v7

    aget v7, v7, v14

    float-to-double v8, v7

    move v7, v5

    invoke-virtual/range {v6 .. v13}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setPeaking(IDDD)V

    .line 437
    .end local v15    # "g":D
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 442
    .end local v14    # "i":I
    :cond_5
    sget-object v4, Lcom/multitrack/app/player/playback/AutoEqMath;->INSTANCE:Lcom/multitrack/app/player/playback/AutoEqMath;

    iget-object v6, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqNow:[F

    invoke-virtual {v4, v6}, Lcom/multitrack/app/player/playback/AutoEqMath;->makeup([F)F

    move-result v4

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeupTarget:F

    # 4.2.1：曲线与 biquad 更新时同步把前级补偿拉到目标值，避免旧补偿（1.0）配新曲线在数百毫秒内真实削波
    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->autoEqMakeup:F

    .line 443
    return-void
.end method

.method private final softClip(FF)F
    .locals 6
    .param p1, "x"    # F
    .param p2, "ceil"    # F

    .line 778
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    neg-float v1, p1

    goto :goto_0

    :cond_0
    move v1, p1

    .line 779
    .local v1, "a":F
    :goto_0
    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v2, p2

    .line 780
    .local v2, "knee":F
    cmpg-float v3, v1, v2

    if-gtz v3, :cond_1

    return p1

    .line 781
    :cond_1
    sub-float v3, p2, v2

    .line 782
    .local v3, "room":F
    const v4, 0x358637bd    # 1.0E-6f

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_3

    cmpg-float v0, p1, v0

    if-gez v0, :cond_2

    neg-float v0, p2

    goto :goto_1

    :cond_2
    move v0, p2

    :goto_1
    return v0

    .line 783
    :cond_3
    sub-float v4, v1, v2

    div-float/2addr v4, v3

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v4, v2

    .line 784
    .local v4, "y":F
    cmpg-float v0, p1, v0

    if-gez v0, :cond_4

    neg-float v0, v4

    goto :goto_2

    :cond_4
    move v0, v4

    :goto_2
    return v0
.end method


# virtual methods
.method protected onConfigure(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .locals 4
    .param p1, "inputAudioFormat"    # Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    const-string v0, "inputAudioFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor;->floatOut:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    .line 259
    .local v0, "outEncoding":I
    :goto_0
    iget v2, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    packed-switch v2, :pswitch_data_0

    .line 262
    :pswitch_0
    sget-object v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    const-string v1, "NOT_SET"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 261
    :pswitch_1
    new-instance v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v3, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v2, v3, v1, v0}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(III)V

    .line 259
    :goto_1
    return-object v2

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onFlush()V
    .locals 0

    .line 266
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->resetFilters()V

    return-void
.end method

.method protected onReset()V
    .locals 0

    .line 268
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->resetFilters()V

    return-void
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "inputBuffer"    # Ljava/nio/ByteBuffer;

    const-string v0, "inputBuffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 446
    nop

    .line 447
    :try_start_0
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->processInput(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 448
    :catchall_0
    move-exception v0

    .line 450
    .local v0, "t":Ljava/lang/Throwable;
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/FxAudioProcessor;->passthrough(Ljava/nio/ByteBuffer;)V

    .line 452
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method
