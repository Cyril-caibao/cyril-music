.class public final Lcom/multitrack/app/audio/dfn3/Dfn3;
.super Ljava/lang/Object;
.source "Dfn3.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;,
        Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;,
        Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDfn3.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Dfn3.kt\ncom/multitrack/app/audio/dfn3/Dfn3\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,758:1\n1#2:759\n1549#3:760\n1620#3,3:761\n*S KotlinDebug\n*F\n+ 1 Dfn3.kt\ncom/multitrack/app/audio/dfn3/Dfn3\n*L\n576#1:760\n576#1:761,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009a\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0010\u0014\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0018\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0006\u008a\u0001\u008b\u0001\u008c\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J|\u0010<\u001a\u000e\u0012\u0004\u0012\u00020>\u0012\u0004\u0012\u00020?0=2\u0006\u0010@\u001a\u00020\u001b2\u0006\u0010A\u001a\u00020\u001b2\u0006\u0010B\u001a\u00020\u00042\u0006\u0010C\u001a\u00020\u00042\u0006\u0010D\u001a\u00020E2\u0006\u0010F\u001a\u00020E2\u0006\u0010G\u001a\u00020\u001b2\u0006\u0010H\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u00042\u0006\u0010J\u001a\u00020\u00042\u0006\u0010K\u001a\u00020\u00042\u0006\u0010L\u001a\u00020\u00042\u0006\u0010M\u001a\u00020\u0004H\u0002J\u0006\u0010N\u001a\u00020OJ$\u0010P\u001a\u000e\u0012\u0004\u0012\u00020>\u0012\u0004\u0012\u00020?0=2\u0006\u0010C\u001a\u00020\u00042\u0006\u0010Q\u001a\u00020RH\u0002J\u0010\u0010S\u001a\u00020\u000b2\u0006\u0010T\u001a\u00020\u000bH\u0002J(\u0010U\u001a\u00020\u00162\u0006\u0010V\u001a\u00020\u00042\u0006\u0010W\u001a\u00020\u00042\u0006\u0010X\u001a\u00020\u00042\u0006\u0010Y\u001a\u00020\u0004H\u0002J \u0010Z\u001a\u00020\u001b2\u0006\u0010[\u001a\u00020\\2\u0006\u0010]\u001a\u0002032\u0006\u0010^\u001a\u00020\u0004H\u0002J\u0010\u0010_\u001a\u00020\u00042\u0006\u0010`\u001a\u00020\u0004H\u0002J\u0010\u0010a\u001a\u00020\u000b2\u0006\u0010b\u001a\u00020\u000bH\u0002J(\u0010c\u001a\u00020\u001b2\u0006\u0010d\u001a\u00020\u001b2\u0006\u0010e\u001a\u00020\u00042\u0006\u0010f\u001a\u00020\u00042\u0006\u0010g\u001a\u00020\u0004H\u0002J\u001a\u0010h\u001a\u0002082\u0012\u0010i\u001a\u000e\u0012\u0004\u0012\u000203\u0012\u0004\u0012\u00020k0jJ6\u0010l\u001a\u00020m2\u0006\u0010n\u001a\u00020\u001b2\u0006\u0010o\u001a\u00020\u001b2\u0006\u0010e\u001a\u00020\u00042\u0016\u0008\u0002\u0010p\u001a\u0010\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020O\u0018\u00010jJ|\u0010q\u001a\u000e\u0012\u0004\u0012\u00020>\u0012\u0004\u0012\u00020?0=2\u0006\u0010r\u001a\u00020\u001b2\u0006\u0010s\u001a\u00020\u001b2\u0006\u0010t\u001a\u00020\u00042\u0006\u0010u\u001a\u00020\u00042\u0006\u0010v\u001a\u00020\u00042\u0006\u0010w\u001a\u00020\u00042\u0006\u0010x\u001a\u0002082\u0006\u0010D\u001a\u00020E2\u0006\u0010F\u001a\u00020E2\u0006\u0010y\u001a\u00020\u001b2\u0006\u0010z\u001a\u00020\u001b2\u0006\u0010L\u001a\u00020\u00042\u0006\u0010M\u001a\u00020\u0004H\u0002J9\u0010{\u001a\u00020O2\u0006\u0010|\u001a\u00020\u001b2\u0006\u0010e\u001a\u00020\u00042\u0006\u0010}\u001a\u00020\u001b2\u0006\u0010~\u001a\u00020\u00042\u0006\u0010\u007f\u001a\u00020\u00042\u0007\u0010\u0080\u0001\u001a\u00020\u0004H\u0002JT\u0010\u0081\u0001\u001a\u00020O2\u0007\u0010\u0082\u0001\u001a\u00020\u001b2\u0007\u0010\u0083\u0001\u001a\u00020\u001b2\u0006\u0010B\u001a\u00020\u00042\u0006\u0010C\u001a\u00020\u00042\u0007\u0010\u0084\u0001\u001a\u00020\u001b2\u0006\u0010J\u001a\u00020\u00042\u0006\u0010K\u001a\u00020\u00042\u0006\u0010L\u001a\u00020\u00042\u0006\u0010M\u001a\u00020\u0004H\u0002J\u001a\u0010\u0085\u0001\u001a\u00030\u0086\u00012\u0006\u0010[\u001a\u00020\\2\u0006\u0010]\u001a\u000203H\u0002J3\u0010\u0087\u0001\u001a\u00020R2\u0007\u0010\u0088\u0001\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u00042\u0006\u0010B\u001a\u00020\u00042\u0006\u0010C\u001a\u00020\u00042\u0007\u0010\u0089\u0001\u001a\u00020EH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0018\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u0004@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u001e\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u0017\u001a\u00020\u001b@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u001e\u0010\u001f\u001a\u00020\u000b2\u0006\u0010\u0017\u001a\u00020\u000b@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010!R\u001e\u0010\"\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u0004@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u001aR\u001e\u0010$\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u0004@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u001aR\u0010\u0010&\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010)\u001a\u00020*8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008-\u0010.\u001a\u0004\u0008+\u0010,R\u0010\u0010/\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u000202X\u0082.\u00a2\u0006\u0002\n\u0000R\"\u00104\u001a\u0004\u0018\u0001032\u0008\u0010\u0017\u001a\u0004\u0018\u000103@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00085\u00106R\u0011\u00107\u001a\u0002088F\u00a2\u0006\u0006\u001a\u0004\u00089\u0010:R\u000e\u0010;\u001a\u00020\u001bX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u008d\u0001"
    }
    d2 = {
        "Lcom/multitrack/app/audio/dfn3/Dfn3;",
        "",
        "()V",
        "BINS",
        "",
        "CHUNK",
        "DF_LOOK",
        "DF_ORDER",
        "FFT_SIZE",
        "HOP",
        "LSNR_CLEAN",
        "",
        "LSNR_SILENCE",
        "MIN_NB_ERB_FREQS",
        "NB_DF",
        "NB_ERB",
        "NORM_ALPHA",
        "PAD_HEAD",
        "PAD_TAIL",
        "SAMPLE_RATE",
        "SEG_FRAMES",
        "binBand",
        "",
        "<set-?>",
        "debugCleanFrames",
        "getDebugCleanFrames",
        "()I",
        "",
        "debugLsnr",
        "getDebugLsnr",
        "()[F",
        "debugMaskMean",
        "getDebugMaskMean",
        "()F",
        "debugMaskWidth",
        "getDebugMaskWidth",
        "debugSilentFrames",
        "getDebugSilentFrames",
        "dfDec",
        "Lai/onnxruntime/OrtSession;",
        "enc",
        "env",
        "Lai/onnxruntime/OrtEnvironment;",
        "getEnv",
        "()Lai/onnxruntime/OrtEnvironment;",
        "env$delegate",
        "Lkotlin/Lazy;",
        "erbDec",
        "erbWidths",
        "fft",
        "Lcom/multitrack/app/audio/dfn3/BluesteinFft;",
        "",
        "lastError",
        "getLastError",
        "()Ljava/lang/String;",
        "ready",
        "",
        "getReady",
        "()Z",
        "window",
        "applyChunk",
        "Lkotlin/Pair;",
        "",
        "",
        "l",
        "r",
        "cs",
        "t",
        "stL",
        "Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;",
        "stR",
        "outL",
        "outR",
        "srcOffset",
        "emitStart",
        "emitEnd",
        "dstOffset",
        "dstEnd",
        "close",
        "",
        "enhance",
        "spec",
        "Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;",
        "erb2freq",
        "e",
        "erbFilterBank",
        "sr",
        "fftSize",
        "nbBands",
        "minNbFreqs",
        "floats",
        "res",
        "Lai/onnxruntime/OrtSession$Result;",
        "name",
        "expect",
        "frameCount",
        "samples",
        "freq2erb",
        "f",
        "loadRange",
        "src",
        "sampleRate",
        "from",
        "to",
        "prepare",
        "load",
        "Lkotlin/Function1;",
        "",
        "processInPlace",
        "Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;",
        "left",
        "right",
        "onProgress",
        "runSegment",
        "srcL",
        "srcR",
        "cs0",
        "ce0",
        "es0",
        "ee0",
        "overlapHead",
        "dstL",
        "dstR",
        "storeRange",
        "dst",
        "buf",
        "bufFrom",
        "bufTo",
        "writeFrom",
        "synthesize",
        "re",
        "im",
        "out",
        "tensor",
        "Lai/onnxruntime/OnnxTensor;",
        "transformChannel",
        "x",
        "st",
        "ChannelState",
        "Spectrum",
        "Stats",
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

.field private static final BINS:I = 0x1e1

.field private static final CHUNK:I = 0xfa

.field private static final DF_LOOK:I = 0x2

.field private static final DF_ORDER:I = 0x5

.field private static final FFT_SIZE:I = 0x3c0

.field private static final HOP:I = 0x1e0

.field public static final INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3;

.field private static final LSNR_CLEAN:F = 35.0f

.field private static final LSNR_SILENCE:F = -15.0f

.field private static final MIN_NB_ERB_FREQS:I = 0x2

.field private static final NB_DF:I = 0x60

.field private static final NB_ERB:I = 0x20

.field private static final NORM_ALPHA:F = 0.99f

.field private static final PAD_HEAD:I = 0x1a

.field private static final PAD_TAIL:I = 0x6

.field public static final SAMPLE_RATE:I = 0xbb80

.field private static final SEG_FRAMES:I = 0x7d0

.field private static binBand:[I

.field private static debugCleanFrames:I

.field private static debugLsnr:[F

.field private static debugMaskMean:F

.field private static debugMaskWidth:I

.field private static debugSilentFrames:I

.field private static dfDec:Lai/onnxruntime/OrtSession;

.field private static enc:Lai/onnxruntime/OrtSession;

.field private static final env$delegate:Lkotlin/Lazy;

.field private static erbDec:Lai/onnxruntime/OrtSession;

.field private static erbWidths:[I

.field private static fft:Lcom/multitrack/app/audio/dfn3/BluesteinFft;

.field private static lastError:Ljava/lang/String;

.field private static window:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/audio/dfn3/Dfn3;

    invoke-direct {v0}, Lcom/multitrack/app/audio/dfn3/Dfn3;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3;

    .line 90
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3$env$2;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3$env$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->env$delegate:Lkotlin/Lazy;

    .line 99
    const/4 v0, 0x0

    new-array v1, v0, [I

    sput-object v1, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbWidths:[I

    .line 102
    new-array v1, v0, [I

    sput-object v1, Lcom/multitrack/app/audio/dfn3/Dfn3;->binBand:[I

    .line 108
    new-array v0, v0, [F

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugLsnr:[F

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final applyChunk([F[FIILcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;[F[FIIIII)Lkotlin/Pair;
    .locals 22
    .param p1, "l"    # [F
    .param p2, "r"    # [F
    .param p3, "cs"    # I
    .param p4, "t"    # I
    .param p5, "stL"    # Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .param p6, "stR"    # Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .param p7, "outL"    # [F
    .param p8, "outR"    # [F
    .param p9, "srcOffset"    # I
    .param p10, "emitStart"    # I
    .param p11, "emitEnd"    # I
    .param p12, "dstOffset"    # I
    .param p13, "dstEnd"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[FII",
            "Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;",
            "Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;",
            "[F[FIIIII)",
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 336
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p9

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/audio/dfn3/Dfn3;->transformChannel([FIIILcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;)Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;

    move-result-object v0

    .line 337
    .local v0, "specL":Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p9

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p6

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/audio/dfn3/Dfn3;->transformChannel([FIIILcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;)Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;

    move-result-object v1

    .line 338
    .local v1, "specR":Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;
    const-wide/16 v2, 0x0

    .line 339
    .local v2, "sum":D
    const-wide/16 v4, 0x0

    .line 340
    .local v4, "cnt":J
    const/4 v6, 0x0

    .local v6, "ch":I
    :goto_0
    const/4 v7, 0x2

    if-ge v6, v7, :cond_2

    .line 341
    if-nez v6, :cond_0

    move-object v7, v0

    goto :goto_1

    :cond_0
    move-object v7, v1

    .line 342
    .local v7, "spec":Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;
    :goto_1
    move-object/from16 v15, p0

    move/from16 v14, p4

    invoke-direct {v15, v14, v7}, Lcom/multitrack/app/audio/dfn3/Dfn3;->enhance(ILcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;)Lkotlin/Pair;

    move-result-object v8

    invoke-virtual {v8}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v18

    .local v18, "g":D
    invoke-virtual {v8}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v20

    .line 343
    .local v20, "c":J
    add-double v2, v2, v18

    .line 344
    add-long v4, v4, v20

    .line 346
    if-nez v6, :cond_1

    move-object/from16 v13, p7

    goto :goto_2

    :cond_1
    move-object/from16 v13, p8

    .line 347
    .local v13, "out":[F
    :goto_2
    invoke-virtual {v7}, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->getRe()[F

    move-result-object v9

    invoke-virtual {v7}, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->getIm()[F

    move-result-object v10

    move-object/from16 v8, p0

    move/from16 v11, p3

    move/from16 v12, p4

    move/from16 v14, p10

    move/from16 v15, p11

    move/from16 v16, p12

    move/from16 v17, p13

    invoke-direct/range {v8 .. v17}, Lcom/multitrack/app/audio/dfn3/Dfn3;->synthesize([F[FII[FIIII)V

    .line 340
    .end local v7    # "spec":Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;
    .end local v13    # "out":[F
    .end local v18    # "g":D
    .end local v20    # "c":J
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 349
    .end local v6    # "ch":I
    :cond_2
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    return-object v6
.end method

.method private final enhance(ILcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;)Lkotlin/Pair;
    .locals 70
    .param p1, "t"    # I
    .param p2, "spec"    # Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 437
    move-object/from16 v1, p0

    move/from16 v2, p1

    const-string v0, "c0"

    const-string v3, "e3"

    const-string v4, "e2"

    const-string v5, "e1"

    const-string v6, "e0"

    const-string v7, "emb"

    sget-object v8, Lcom/multitrack/app/audio/dfn3/Dfn3;->enc:Lai/onnxruntime/OrtSession;

    const-wide/16 v9, 0x0

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    const-wide/16 v10, 0x0

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    if-nez v8, :cond_0

    invoke-static {v9, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0

    .line 438
    .local v8, "e":Lai/onnxruntime/OrtSession;
    :cond_0
    sget-object v13, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbDec:Lai/onnxruntime/OrtSession;

    if-nez v13, :cond_1

    invoke-static {v9, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0

    .line 439
    .local v13, "ed":Lai/onnxruntime/OrtSession;
    :cond_1
    sget-object v14, Lcom/multitrack/app/audio/dfn3/Dfn3;->dfDec:Lai/onnxruntime/OrtSession;

    if-nez v14, :cond_2

    invoke-static {v9, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0

    :cond_2
    move-object v9, v14

    .line 441
    .local v9, "dd":Lai/onnxruntime/OrtSession;
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->getRe()[F

    move-result-object v12

    .line 442
    .local v12, "re":[F
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->getIm()[F

    move-result-object v14

    .line 443
    .local v14, "im":[F
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->getErb()[F

    move-result-object v15

    .line 444
    .local v15, "erb":[F
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->getCplx()[F

    move-result-object v16

    .line 447
    .local v16, "cplx":[F
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getEnv()Lai/onnxruntime/OrtEnvironment;

    move-result-object v10

    invoke-static {v15}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v11

    move-object/from16 v19, v14

    move-object/from16 v20, v15

    .end local v14    # "im":[F
    .end local v15    # "erb":[F
    .local v19, "im":[F
    .local v20, "erb":[F
    int-to-long v14, v2

    move-object/from16 v21, v12

    .end local v12    # "re":[F
    .local v21, "re":[F
    const/4 v12, 0x4

    move-object/from16 v22, v9

    .end local v9    # "dd":Lai/onnxruntime/OrtSession;
    .local v22, "dd":Lai/onnxruntime/OrtSession;
    new-array v9, v12, [J

    const/16 v23, 0x0

    const-wide/16 v24, 0x1

    aput-wide v24, v9, v23

    const/4 v12, 0x1

    aput-wide v24, v9, v12

    const/4 v12, 0x2

    aput-wide v14, v9, v12

    const-wide/16 v14, 0x20

    const/16 v28, 0x3

    aput-wide v14, v9, v28

    .line 446
    invoke-static {v10, v11, v9}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v9

    .line 450
    .local v9, "erbTensor":Lai/onnxruntime/OnnxTensor;
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getEnv()Lai/onnxruntime/OrtEnvironment;

    move-result-object v10

    invoke-static/range {v16 .. v16}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v11

    int-to-long v14, v2

    move-object/from16 v30, v13

    const/4 v12, 0x4

    .end local v13    # "ed":Lai/onnxruntime/OrtSession;
    .local v30, "ed":Lai/onnxruntime/OrtSession;
    new-array v13, v12, [J

    aput-wide v24, v13, v23

    const-wide/16 v31, 0x2

    const/4 v12, 0x1

    aput-wide v31, v13, v12

    const/4 v12, 0x2

    aput-wide v14, v13, v12

    const-wide/16 v14, 0x60

    aput-wide v14, v13, v28

    .line 449
    invoke-static {v10, v11, v13}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v10

    .line 452
    .local v10, "specTensor":Lai/onnxruntime/OnnxTensor;
    const/4 v11, 0x0

    .line 453
    .local v11, "encRes":Lai/onnxruntime/OrtSession$Result;
    const/4 v12, 0x0

    .line 454
    .local v12, "maskRes":Lai/onnxruntime/OrtSession$Result;
    const/4 v13, 0x0

    .line 455
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    nop

    .line 456
    const/4 v14, 0x2

    :try_start_0
    new-array v15, v14, [Lkotlin/Pair;

    const-string v14, "feat_erb"

    invoke-static {v14, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v15, v23

    const-string v14, "feat_spec"

    invoke-static {v14, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v27, 0x1

    aput-object v14, v15, v27

    invoke-static {v15}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v14

    invoke-virtual {v8, v14}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_10

    move-object v11, v14

    .line 457
    :try_start_1
    invoke-direct {v1, v11, v6}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v14

    .line 458
    .local v14, "e0":Lai/onnxruntime/OnnxTensor;
    invoke-direct {v1, v11, v5}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v15

    .line 459
    .local v15, "e1":Lai/onnxruntime/OnnxTensor;
    invoke-direct {v1, v11, v4}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v31

    move-object/from16 v32, v31

    .line 460
    .local v32, "e2":Lai/onnxruntime/OnnxTensor;
    invoke-direct {v1, v11, v3}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v31

    move-object/from16 v33, v31

    .line 461
    .local v33, "e3":Lai/onnxruntime/OnnxTensor;
    invoke-direct {v1, v11, v7}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v31

    move-object/from16 v34, v31

    .line 462
    .local v34, "emb":Lai/onnxruntime/OnnxTensor;
    invoke-direct {v1, v11, v0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v31
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_f

    move-object/from16 v35, v31

    .line 463
    .local v35, "c0":Lai/onnxruntime/OnnxTensor;
    move-object/from16 v31, v8

    .end local v8    # "e":Lai/onnxruntime/OrtSession;
    .local v31, "e":Lai/onnxruntime/OrtSession;
    :try_start_2
    const-string v8, "lsnr"

    invoke-direct {v1, v11, v8, v2}, Lcom/multitrack/app/audio/dfn3/Dfn3;->floats(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;I)[F

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_e

    .line 465
    .local v8, "lsnr":[F
    move-object/from16 v36, v12

    .end local v12    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v36, "maskRes":Lai/onnxruntime/OrtSession$Result;
    const/4 v12, 0x5

    move-object/from16 v37, v13

    .end local v13    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .local v37, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    :try_start_3
    new-array v13, v12, [Lkotlin/Pair;

    move-object/from16 v12, v34

    .end local v34    # "emb":Lai/onnxruntime/OnnxTensor;
    .local v12, "emb":Lai/onnxruntime/OnnxTensor;
    invoke-static {v7, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v34

    aput-object v34, v13, v23
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_d

    move-object/from16 v34, v10

    move-object/from16 v10, v33

    .end local v33    # "e3":Lai/onnxruntime/OnnxTensor;
    .local v10, "e3":Lai/onnxruntime/OnnxTensor;
    .local v34, "specTensor":Lai/onnxruntime/OnnxTensor;
    :try_start_4
    invoke-static {v3, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v27, 0x1

    aput-object v3, v13, v27

    move-object/from16 v3, v32

    .end local v32    # "e2":Lai/onnxruntime/OnnxTensor;
    .local v3, "e2":Lai/onnxruntime/OnnxTensor;
    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v29, 0x2

    aput-object v4, v13, v29

    invoke-static {v5, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v13, v28

    invoke-static {v6, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v13, v5

    invoke-static {v13}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    move-object/from16 v5, v30

    .end local v30    # "ed":Lai/onnxruntime/OrtSession;
    .local v5, "ed":Lai/onnxruntime/OrtSession;
    :try_start_5
    invoke-virtual {v5, v4}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    .line 466
    .end local v36    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v4, "maskRes":Lai/onnxruntime/OrtSession$Result;
    :try_start_6
    const-string v6, "m"

    invoke-direct {v1, v4, v6}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v6

    .line 467
    .local v6, "maskTensor":Lai/onnxruntime/OnnxTensor;
    invoke-virtual {v6}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v13

    .line 468
    .local v13, "maskBuf":Ljava/nio/FloatBuffer;
    invoke-virtual {v13}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v26
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    move-object/from16 v30, v5

    const/4 v5, 0x1

    .end local v5    # "ed":Lai/onnxruntime/OrtSession;
    .restart local v30    # "ed":Lai/onnxruntime/OrtSession;
    :try_start_7
    invoke-static {v2, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v28

    div-int v26, v26, v28

    move/from16 v5, v26

    .line 469
    .local v5, "maskCount":I
    move-object/from16 v26, v14

    .end local v14    # "e0":Lai/onnxruntime/OnnxTensor;
    .local v26, "e0":Lai/onnxruntime/OnnxTensor;
    invoke-virtual {v13}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v14

    new-array v14, v14, [F

    .line 470
    .local v14, "mask":[F
    invoke-virtual {v13, v14}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    .line 472
    move-object/from16 v28, v6

    move-object/from16 v32, v13

    const/4 v6, 0x2

    .end local v6    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .end local v13    # "maskBuf":Ljava/nio/FloatBuffer;
    .local v28, "maskTensor":Lai/onnxruntime/OnnxTensor;
    .local v32, "maskBuf":Ljava/nio/FloatBuffer;
    new-array v13, v6, [Lkotlin/Pair;

    invoke-static {v7, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v13, v23

    move-object/from16 v6, v35

    .end local v35    # "c0":Lai/onnxruntime/OnnxTensor;
    .local v6, "c0":Lai/onnxruntime/OnnxTensor;
    invoke-static {v0, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v7, 0x1

    aput-object v0, v13, v7

    invoke-static {v13}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    move-object/from16 v7, v22

    .end local v22    # "dd":Lai/onnxruntime/OrtSession;
    .local v7, "dd":Lai/onnxruntime/OrtSession;
    :try_start_8
    invoke-virtual {v7, v0}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    move-object v13, v0

    .line 473
    .end local v37    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    :try_start_9
    const-string v0, "coefs"

    invoke-direct {v1, v13, v0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v0

    .line 474
    .local v0, "coefsTensor":Lai/onnxruntime/OnnxTensor;
    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v22

    move-object/from16 v33, v22

    .line 475
    .local v33, "coefsBuf":Ljava/nio/FloatBuffer;
    invoke-virtual/range {v33 .. v33}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v1

    new-array v1, v1, [F
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    .line 476
    .local v1, "coefs":[F
    move-object/from16 v22, v7

    move-object/from16 v7, v33

    .end local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .local v7, "coefsBuf":Ljava/nio/FloatBuffer;
    .restart local v22    # "dd":Lai/onnxruntime/OrtSession;
    :try_start_a
    invoke-virtual {v7, v1}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    .line 479
    move-object/from16 v33, v7

    .end local v7    # "coefsBuf":Ljava/nio/FloatBuffer;
    .restart local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    array-length v7, v1

    mul-int/lit8 v35, v2, 0x60

    const/16 v29, 0x2

    mul-int/lit8 v35, v35, 0x2

    move-object/from16 v39, v6

    const/16 v36, 0x5

    .end local v6    # "c0":Lai/onnxruntime/OnnxTensor;
    .local v39, "c0":Lai/onnxruntime/OnnxTensor;
    mul-int/lit8 v6, v35, 0x5

    move-object/from16 v35, v12

    .end local v12    # "emb":Lai/onnxruntime/OnnxTensor;
    .local v35, "emb":Lai/onnxruntime/OnnxTensor;
    if-lt v7, v6, :cond_3

    const/16 v6, 0x3c0

    goto :goto_0

    :cond_3
    array-length v6, v1

    div-int/2addr v6, v2

    .line 480
    .local v6, "coefStride":I
    :goto_0
    const/16 v7, 0x1e1

    if-lt v5, v7, :cond_4

    const/16 v36, 0x1

    goto :goto_1

    :cond_4
    move/from16 v36, v23

    .line 482
    .local v36, "applyMask":Z
    :goto_1
    const-wide/16 v40, 0x0

    .line 483
    .local v40, "gainSum":D
    const-wide/16 v42, 0x0

    .line 484
    .local v42, "gainCnt":J
    new-array v12, v7, [F

    .line 485
    .local v12, "yRe":[F
    move-object/from16 v44, v3

    .end local v3    # "e2":Lai/onnxruntime/OnnxTensor;
    .local v44, "e2":Lai/onnxruntime/OnnxTensor;
    new-array v3, v7, [F

    .line 486
    .local v3, "yIm":[F
    const/16 v45, 0x0

    .line 487
    .local v45, "cleanFrames":I
    const/16 v46, 0x0

    .line 488
    .local v46, "silentFrames":I
    const-wide/16 v47, 0x0

    .line 489
    .local v47, "maskSum":D
    const-wide/16 v49, 0x0

    .line 494
    .local v49, "maskN":J
    mul-int/lit8 v7, v2, 0x60

    move-object/from16 v52, v15

    .end local v15    # "e1":Lai/onnxruntime/OnnxTensor;
    .local v52, "e1":Lai/onnxruntime/OnnxTensor;
    new-array v15, v7, [F
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    move-object/from16 v53, v0

    move/from16 v0, v23

    .end local v0    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .local v53, "coefsTensor":Lai/onnxruntime/OnnxTensor;
    :goto_2
    if-ge v0, v7, :cond_5

    move/from16 v54, v7

    :try_start_b
    div-int/lit8 v7, v0, 0x60

    move-object/from16 v55, v10

    const/16 v10, 0x1e1

    .end local v10    # "e3":Lai/onnxruntime/OnnxTensor;
    .local v55, "e3":Lai/onnxruntime/OnnxTensor;
    mul-int/2addr v7, v10

    rem-int/lit8 v10, v0, 0x60

    add-int/2addr v7, v10

    aget v7, v21, v7

    aput v7, v15, v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    add-int/lit8 v0, v0, 0x1

    move/from16 v7, v54

    move-object/from16 v10, v55

    goto :goto_2

    .line 560
    .end local v1    # "coefs":[F
    .end local v3    # "yIm":[F
    .end local v5    # "maskCount":I
    .end local v6    # "coefStride":I
    .end local v8    # "lsnr":[F
    .end local v12    # "yRe":[F
    .end local v14    # "mask":[F
    .end local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .end local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .end local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .end local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .end local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "applyMask":Z
    .end local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .end local v40    # "gainSum":D
    .end local v42    # "gainCnt":J
    .end local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .end local v45    # "cleanFrames":I
    .end local v46    # "silentFrames":I
    .end local v47    # "maskSum":D
    .end local v49    # "maskN":J
    .end local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .end local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .end local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    :catchall_0
    move-exception v0

    move-object v12, v4

    move-object/from16 v56, v9

    move-object/from16 v37, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    goto/16 :goto_f

    .line 494
    .restart local v1    # "coefs":[F
    .restart local v3    # "yIm":[F
    .restart local v5    # "maskCount":I
    .restart local v6    # "coefStride":I
    .restart local v8    # "lsnr":[F
    .restart local v10    # "e3":Lai/onnxruntime/OnnxTensor;
    .restart local v12    # "yRe":[F
    .restart local v14    # "mask":[F
    .restart local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .restart local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .restart local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .restart local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .restart local v36    # "applyMask":Z
    .restart local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .restart local v40    # "gainSum":D
    .restart local v42    # "gainCnt":J
    .restart local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .restart local v45    # "cleanFrames":I
    .restart local v46    # "silentFrames":I
    .restart local v47    # "maskSum":D
    .restart local v49    # "maskN":J
    .restart local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .restart local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    :cond_5
    move-object/from16 v55, v10

    .end local v10    # "e3":Lai/onnxruntime/OnnxTensor;
    .restart local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    move-object v0, v15

    .line 495
    .local v0, "rawRe":[F
    mul-int/lit8 v7, v2, 0x60

    :try_start_c
    new-array v10, v7, [F
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    move/from16 v15, v23

    :goto_3
    if-ge v15, v7, :cond_6

    move/from16 v54, v7

    :try_start_d
    div-int/lit8 v7, v15, 0x60
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    move-object/from16 v56, v9

    const/16 v9, 0x1e1

    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .local v56, "erbTensor":Lai/onnxruntime/OnnxTensor;
    mul-int/2addr v7, v9

    :try_start_e
    rem-int/lit8 v9, v15, 0x60

    add-int/2addr v7, v9

    aget v7, v19, v7

    aput v7, v10, v15
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    add-int/lit8 v15, v15, 0x1

    move/from16 v7, v54

    move-object/from16 v9, v56

    goto :goto_3

    .line 560
    .end local v0    # "rawRe":[F
    .end local v1    # "coefs":[F
    .end local v3    # "yIm":[F
    .end local v5    # "maskCount":I
    .end local v6    # "coefStride":I
    .end local v8    # "lsnr":[F
    .end local v12    # "yRe":[F
    .end local v14    # "mask":[F
    .end local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .end local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .end local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .end local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .end local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "applyMask":Z
    .end local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .end local v40    # "gainSum":D
    .end local v42    # "gainCnt":J
    .end local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .end local v45    # "cleanFrames":I
    .end local v46    # "silentFrames":I
    .end local v47    # "maskSum":D
    .end local v49    # "maskN":J
    .end local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .end local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .end local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    :catchall_1
    move-exception v0

    move-object v12, v4

    move-object/from16 v37, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    goto/16 :goto_f

    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    :catchall_2
    move-exception v0

    move-object/from16 v56, v9

    move-object v12, v4

    move-object/from16 v37, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    goto/16 :goto_f

    .line 495
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v0    # "rawRe":[F
    .restart local v1    # "coefs":[F
    .restart local v3    # "yIm":[F
    .restart local v5    # "maskCount":I
    .restart local v6    # "coefStride":I
    .restart local v8    # "lsnr":[F
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v12    # "yRe":[F
    .restart local v14    # "mask":[F
    .restart local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .restart local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .restart local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .restart local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .restart local v36    # "applyMask":Z
    .restart local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .restart local v40    # "gainSum":D
    .restart local v42    # "gainCnt":J
    .restart local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .restart local v45    # "cleanFrames":I
    .restart local v46    # "silentFrames":I
    .restart local v47    # "maskSum":D
    .restart local v49    # "maskN":J
    .restart local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .restart local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    :cond_6
    move-object/from16 v56, v9

    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    move-object v7, v10

    .line 497
    .local v7, "rawIm":[F
    const/4 v9, 0x0

    move-object v15, v11

    move-wide/from16 v10, v49

    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v49    # "maskN":J
    .local v9, "f":I
    .local v10, "maskN":J
    .local v15, "encRes":Lai/onnxruntime/OrtSession$Result;
    :goto_4
    move-object/from16 v49, v15

    .end local v15    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .local v49, "encRes":Lai/onnxruntime/OrtSession$Result;
    if-ge v9, v2, :cond_13

    .line 498
    :try_start_f
    aget v50, v8, v9
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 499
    .local v50, "ln":F
    mul-int/lit16 v15, v9, 0x1e1

    .line 500
    .local v15, "base":I
    const/high16 v57, -0x3e900000    # -15.0f

    cmpg-float v57, v50, v57

    if-gez v57, :cond_7

    const/16 v57, 0x1

    goto :goto_5

    :cond_7
    move/from16 v57, v23

    .line 501
    .local v57, "silent":Z
    :goto_5
    const/high16 v58, 0x420c0000    # 35.0f

    cmpl-float v58, v50, v58

    if-lez v58, :cond_8

    const/16 v58, 0x1

    goto :goto_6

    :cond_8
    move/from16 v58, v23

    .line 502
    .local v58, "clean":Z
    :goto_6
    if-eqz v58, :cond_9

    add-int/lit8 v45, v45, 0x1

    move-object/from16 v59, v4

    move/from16 v63, v6

    move-wide/from16 v61, v10

    move-object/from16 v60, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    const/16 v27, 0x1

    const/16 v29, 0x2

    move-object/from16 v19, v12

    move-object/from16 v21, v14

    goto/16 :goto_d

    .line 503
    :cond_9
    move-object/from16 v59, v4

    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v59, "maskRes":Lai/onnxruntime/OrtSession$Result;
    const/4 v4, 0x0

    if-eqz v57, :cond_a

    .line 504
    add-int/lit8 v46, v46, 0x1

    .line 505
    move-object/from16 v60, v13

    .end local v13    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .local v60, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    add-int/lit16 v13, v15, 0x1e1

    move-wide/from16 v61, v10

    move-object/from16 v10, v21

    .end local v21    # "re":[F
    .local v10, "re":[F
    .local v61, "maskN":J
    :try_start_10
    invoke-static {v10, v15, v13, v4}, Ljava/util/Arrays;->fill([FIIF)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    .line 506
    add-int/lit16 v11, v15, 0x1e1

    move-object/from16 v13, v19

    .end local v19    # "im":[F
    .local v13, "im":[F
    :try_start_11
    invoke-static {v13, v15, v11, v4}, Ljava/util/Arrays;->fill([FIIF)V

    .line 507
    move-object/from16 v19, v12

    const/16 v4, 0x1e1

    .end local v12    # "yRe":[F
    .local v19, "yRe":[F
    int-to-long v11, v4

    add-long v42, v42, v11

    .line 508
    move/from16 v63, v6

    move-object/from16 v21, v14

    const/16 v27, 0x1

    const/16 v29, 0x2

    goto/16 :goto_d

    .line 560
    .end local v0    # "rawRe":[F
    .end local v1    # "coefs":[F
    .end local v3    # "yIm":[F
    .end local v5    # "maskCount":I
    .end local v6    # "coefStride":I
    .end local v7    # "rawIm":[F
    .end local v8    # "lsnr":[F
    .end local v9    # "f":I
    .end local v13    # "im":[F
    .end local v14    # "mask":[F
    .end local v15    # "base":I
    .end local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .end local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .end local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .end local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .end local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "applyMask":Z
    .end local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .end local v40    # "gainSum":D
    .end local v42    # "gainCnt":J
    .end local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .end local v45    # "cleanFrames":I
    .end local v46    # "silentFrames":I
    .end local v47    # "maskSum":D
    .end local v50    # "ln":F
    .end local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .end local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .end local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    .end local v57    # "silent":Z
    .end local v58    # "clean":Z
    .end local v61    # "maskN":J
    .local v19, "im":[F
    :catchall_3
    move-exception v0

    move-object/from16 v13, v19

    move-object/from16 v11, v49

    move-object/from16 v12, v59

    move-object/from16 v37, v60

    .end local v19    # "im":[F
    .restart local v13    # "im":[F
    goto/16 :goto_f

    .line 512
    .end local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v0    # "rawRe":[F
    .restart local v1    # "coefs":[F
    .restart local v3    # "yIm":[F
    .restart local v5    # "maskCount":I
    .restart local v6    # "coefStride":I
    .restart local v7    # "rawIm":[F
    .restart local v8    # "lsnr":[F
    .restart local v9    # "f":I
    .local v10, "maskN":J
    .restart local v12    # "yRe":[F
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v14    # "mask":[F
    .restart local v15    # "base":I
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    .restart local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .restart local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .restart local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .restart local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .restart local v36    # "applyMask":Z
    .restart local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .restart local v40    # "gainSum":D
    .restart local v42    # "gainCnt":J
    .restart local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .restart local v45    # "cleanFrames":I
    .restart local v46    # "silentFrames":I
    .restart local v47    # "maskSum":D
    .restart local v50    # "ln":F
    .restart local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .restart local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    .restart local v57    # "silent":Z
    .restart local v58    # "clean":Z
    :cond_a
    move-wide/from16 v61, v10

    move-object/from16 v60, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v19, v12

    .end local v12    # "yRe":[F
    .end local v21    # "re":[F
    .local v10, "re":[F
    .local v13, "im":[F
    .local v19, "yRe":[F
    .restart local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v61    # "maskN":J
    const/4 v11, 0x0

    .local v11, "b":I
    :goto_7
    const/16 v12, 0x1e1

    if-ge v11, v12, :cond_c

    .line 513
    if-eqz v36, :cond_b

    .line 514
    mul-int v21, v9, v5

    add-int v21, v21, v11

    aget v21, v14, v21

    goto :goto_8

    .line 516
    :cond_b
    mul-int v21, v9, v5

    sget-object v51, Lcom/multitrack/app/audio/dfn3/Dfn3;->binBand:[I

    aget v12, v51, v11

    add-int/lit8 v4, v5, -0x1

    invoke-static {v12, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v4

    add-int v21, v21, v4

    aget v21, v14, v21

    .line 513
    :goto_8
    move/from16 v4, v21

    .line 518
    .local v4, "g":F
    move-object/from16 v21, v14

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    .end local v14    # "mask":[F
    .local v21, "mask":[F
    invoke-static {v4, v14, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v51

    move/from16 v54, v51

    .line 519
    .local v54, "gg":F
    move/from16 v12, v54

    move/from16 v54, v15

    .end local v15    # "base":I
    .local v12, "gg":F
    .local v54, "base":I
    float-to-double v14, v12

    add-double v40, v40, v14

    .line 520
    add-long v42, v42, v24

    .line 521
    float-to-double v14, v12

    add-double v47, v47, v14

    .line 522
    add-long v61, v61, v24

    .line 523
    add-int v15, v54, v11

    aget v14, v10, v15

    mul-float/2addr v14, v12

    aput v14, v10, v15

    .line 524
    add-int v15, v54, v11

    aget v14, v13, v15

    mul-float/2addr v14, v12

    aput v14, v13, v15

    .line 512
    .end local v4    # "g":F
    .end local v12    # "gg":F
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v14, v21

    move/from16 v15, v54

    const/4 v4, 0x0

    goto :goto_7

    .end local v21    # "mask":[F
    .end local v54    # "base":I
    .restart local v14    # "mask":[F
    .restart local v15    # "base":I
    :cond_c
    move-object/from16 v21, v14

    move/from16 v54, v15

    .line 528
    .end local v11    # "b":I
    .end local v14    # "mask":[F
    .end local v15    # "base":I
    .restart local v21    # "mask":[F
    .restart local v54    # "base":I
    const/16 v4, 0x3c0

    if-lt v6, v4, :cond_11

    .line 529
    mul-int v11, v9, v6

    .line 530
    .local v11, "cb":I
    const/4 v12, 0x0

    .local v12, "b":I
    :goto_9
    const/16 v14, 0x60

    if-ge v12, v14, :cond_10

    .line 531
    const/4 v14, 0x0

    .line 532
    .local v14, "sr":F
    const/4 v15, 0x0

    .line 533
    .local v15, "si":F
    const/16 v37, 0x0

    move/from16 v4, v37

    .local v4, "i":I
    :goto_a
    move/from16 v63, v6

    const/4 v6, 0x5

    .end local v6    # "coefStride":I
    .local v63, "coefStride":I
    if-ge v4, v6, :cond_f

    .line 534
    add-int v38, v9, v4

    const/16 v29, 0x2

    add-int/lit8 v6, v38, -0x2

    .line 535
    .local v6, "src":I
    if-ltz v6, :cond_e

    if-lt v6, v2, :cond_d

    const/16 v27, 0x1

    goto :goto_b

    .line 536
    :cond_d
    mul-int/lit8 v38, v6, 0x60

    add-int v38, v38, v12

    .line 537
    .local v38, "sBase":I
    aget v64, v0, v38

    .line 538
    .local v64, "xr":F
    aget v65, v7, v38

    .line 539
    .local v65, "xi":F
    mul-int/lit8 v66, v12, 0xa

    add-int v66, v11, v66

    mul-int/lit8 v67, v4, 0x2

    add-int v66, v66, v67

    aget v66, v1, v66

    .line 540
    .local v66, "cr":F
    mul-int/lit8 v67, v12, 0xa

    add-int v67, v11, v67

    mul-int/lit8 v68, v4, 0x2

    add-int v67, v67, v68

    const/16 v27, 0x1

    add-int/lit8 v67, v67, 0x1

    aget v67, v1, v67

    .line 541
    .local v67, "ci":F
    mul-float v68, v64, v66

    mul-float v69, v65, v67

    sub-float v68, v68, v69

    add-float v14, v14, v68

    .line 542
    mul-float v68, v64, v67

    mul-float v69, v65, v66

    add-float v68, v68, v69

    add-float v15, v15, v68

    goto :goto_b

    .line 535
    .end local v38    # "sBase":I
    .end local v64    # "xr":F
    .end local v65    # "xi":F
    .end local v66    # "cr":F
    .end local v67    # "ci":F
    :cond_e
    const/16 v27, 0x1

    .line 533
    .end local v6    # "src":I
    :goto_b
    add-int/lit8 v4, v4, 0x1

    move/from16 v6, v63

    goto :goto_a

    :cond_f
    const/16 v27, 0x1

    const/16 v29, 0x2

    .line 544
    .end local v4    # "i":I
    aput v14, v19, v12

    .line 545
    aput v15, v3, v12

    .line 530
    .end local v14    # "sr":F
    .end local v15    # "si":F
    add-int/lit8 v12, v12, 0x1

    move/from16 v6, v63

    const/16 v4, 0x3c0

    goto :goto_9

    .end local v63    # "coefStride":I
    .local v6, "coefStride":I
    :cond_10
    move/from16 v63, v6

    const/16 v27, 0x1

    const/16 v29, 0x2

    .line 547
    .end local v6    # "coefStride":I
    .end local v12    # "b":I
    .restart local v63    # "coefStride":I
    const/4 v4, 0x0

    .local v4, "b":I
    :goto_c
    if-ge v4, v14, :cond_12

    .line 548
    add-int v15, v54, v4

    aget v6, v19, v4

    aput v6, v10, v15

    .line 549
    add-int v15, v54, v4

    aget v6, v3, v4

    aput v6, v13, v15

    .line 547
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 528
    .end local v4    # "b":I
    .end local v11    # "cb":I
    .end local v63    # "coefStride":I
    .restart local v6    # "coefStride":I
    :cond_11
    move/from16 v63, v6

    const/16 v27, 0x1

    const/16 v29, 0x2

    .line 497
    .end local v6    # "coefStride":I
    .end local v50    # "ln":F
    .end local v54    # "base":I
    .end local v57    # "silent":Z
    .end local v58    # "clean":Z
    .restart local v63    # "coefStride":I
    :cond_12
    :goto_d
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v12, v19

    move-object/from16 v14, v21

    move-object/from16 v15, v49

    move-object/from16 v4, v59

    move/from16 v6, v63

    move-object/from16 v21, v10

    move-object/from16 v19, v13

    move-object/from16 v13, v60

    move-wide/from16 v10, v61

    goto/16 :goto_4

    .line 560
    .end local v0    # "rawRe":[F
    .end local v1    # "coefs":[F
    .end local v3    # "yIm":[F
    .end local v5    # "maskCount":I
    .end local v7    # "rawIm":[F
    .end local v8    # "lsnr":[F
    .end local v9    # "f":I
    .end local v10    # "re":[F
    .end local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .end local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .end local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .end local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .end local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "applyMask":Z
    .end local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .end local v40    # "gainSum":D
    .end local v42    # "gainCnt":J
    .end local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .end local v45    # "cleanFrames":I
    .end local v46    # "silentFrames":I
    .end local v47    # "maskSum":D
    .end local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .end local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .end local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .end local v61    # "maskN":J
    .end local v63    # "coefStride":I
    .local v4, "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .local v19, "im":[F
    .local v21, "re":[F
    :catchall_4
    move-exception v0

    move-object/from16 v59, v4

    move-object/from16 v60, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v11, v49

    move-object/from16 v12, v59

    move-object/from16 v37, v60

    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .local v13, "im":[F
    .restart local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    goto/16 :goto_f

    .line 497
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v0    # "rawRe":[F
    .restart local v1    # "coefs":[F
    .restart local v3    # "yIm":[F
    .restart local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v5    # "maskCount":I
    .restart local v6    # "coefStride":I
    .restart local v7    # "rawIm":[F
    .restart local v8    # "lsnr":[F
    .restart local v9    # "f":I
    .local v10, "maskN":J
    .local v12, "yRe":[F
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .local v14, "mask":[F
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    .restart local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .restart local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .restart local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .restart local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .restart local v36    # "applyMask":Z
    .restart local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .restart local v40    # "gainSum":D
    .restart local v42    # "gainCnt":J
    .restart local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .restart local v45    # "cleanFrames":I
    .restart local v46    # "silentFrames":I
    .restart local v47    # "maskSum":D
    .restart local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .restart local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    :cond_13
    move-object/from16 v59, v4

    move/from16 v63, v6

    move-wide/from16 v61, v10

    move-object/from16 v60, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v19, v12

    move-object/from16 v21, v14

    .line 553
    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v6    # "coefStride":I
    .end local v9    # "f":I
    .end local v12    # "yRe":[F
    .end local v14    # "mask":[F
    .local v10, "re":[F
    .local v13, "im":[F
    .local v19, "yRe":[F
    .local v21, "mask":[F
    .restart local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v61    # "maskN":J
    .restart local v63    # "coefStride":I
    sput-object v8, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugLsnr:[F

    .line 554
    const-wide/16 v11, 0x0

    cmp-long v4, v61, v11

    if-lez v4, :cond_14

    move-wide/from16 v11, v61

    .end local v61    # "maskN":J
    .local v11, "maskN":J
    long-to-double v14, v11

    div-double v14, v47, v14

    double-to-float v15, v14

    goto :goto_e

    .end local v11    # "maskN":J
    .restart local v61    # "maskN":J
    :cond_14
    move-wide/from16 v11, v61

    .end local v61    # "maskN":J
    .restart local v11    # "maskN":J
    const/high16 v15, 0x3f800000    # 1.0f

    :goto_e
    sput v15, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugMaskMean:F

    .line 555
    sput v5, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugMaskWidth:I

    .line 556
    sput v45, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugCleanFrames:I

    .line 557
    sput v46, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugSilentFrames:I

    .line 558
    invoke-static/range {v40 .. v41}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-static/range {v42 .. v43}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 560
    .end local v0    # "rawRe":[F
    .end local v1    # "coefs":[F
    .end local v3    # "yIm":[F
    .end local v5    # "maskCount":I
    .end local v7    # "rawIm":[F
    .end local v8    # "lsnr":[F
    .end local v11    # "maskN":J
    .end local v19    # "yRe":[F
    .end local v21    # "mask":[F
    .end local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .end local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .end local v32    # "maskBuf":Ljava/nio/FloatBuffer;
    .end local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .end local v35    # "emb":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "applyMask":Z
    .end local v39    # "c0":Lai/onnxruntime/OnnxTensor;
    .end local v40    # "gainSum":D
    .end local v42    # "gainCnt":J
    .end local v44    # "e2":Lai/onnxruntime/OnnxTensor;
    .end local v45    # "cleanFrames":I
    .end local v46    # "silentFrames":I
    .end local v47    # "maskSum":D
    .end local v52    # "e1":Lai/onnxruntime/OnnxTensor;
    .end local v53    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .end local v55    # "e3":Lai/onnxruntime/OnnxTensor;
    .end local v63    # "coefStride":I
    if-eqz v60, :cond_15

    invoke-virtual/range {v60 .. v60}, Lai/onnxruntime/OrtSession$Result;->close()V

    .line 561
    :cond_15
    if-eqz v59, :cond_16

    invoke-virtual/range {v59 .. v59}, Lai/onnxruntime/OrtSession$Result;->close()V

    .line 562
    :cond_16
    if-eqz v49, :cond_17

    invoke-virtual/range {v49 .. v49}, Lai/onnxruntime/OrtSession$Result;->close()V

    .line 563
    :cond_17
    invoke-virtual/range {v56 .. v56}, Lai/onnxruntime/OnnxTensor;->close()V

    .line 564
    invoke-virtual/range {v34 .. v34}, Lai/onnxruntime/OnnxTensor;->close()V

    move-wide/from16 v14, v42

    .local v14, "gainCnt":J
    move/from16 v6, v63

    .restart local v6    # "coefStride":I
    move-object/from16 v9, v21

    .local v9, "mask":[F
    move/from16 v17, v45

    .local v17, "cleanFrames":I
    move/from16 v18, v36

    .restart local v1    # "coefs":[F
    .restart local v5    # "maskCount":I
    .local v18, "applyMask":Z
    move-object/from16 v21, v55

    .local v21, "e3":Lai/onnxruntime/OnnxTensor;
    move-object/from16 v23, v53

    .local v23, "coefsTensor":Lai/onnxruntime/OnnxTensor;
    move-object/from16 v24, v52

    .local v24, "e1":Lai/onnxruntime/OnnxTensor;
    move-object/from16 v25, v44

    .local v25, "e2":Lai/onnxruntime/OnnxTensor;
    move-object/from16 v27, v35

    .local v27, "emb":Lai/onnxruntime/OnnxTensor;
    move-object/from16 v29, v32

    .local v29, "maskBuf":Ljava/nio/FloatBuffer;
    move-object/from16 v32, v39

    .restart local v8    # "lsnr":[F
    .restart local v19    # "yRe":[F
    .restart local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .local v32, "c0":Lai/onnxruntime/OnnxTensor;
    move-wide/from16 v35, v47

    .restart local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .restart local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .local v35, "maskSum":D
    move-wide/from16 v37, v40

    .local v37, "gainSum":D
    move/from16 v39, v46

    .line 558
    .restart local v0    # "rawRe":[F
    .restart local v3    # "yIm":[F
    .restart local v7    # "rawIm":[F
    .restart local v11    # "maskN":J
    .local v39, "silentFrames":I
    return-object v4

    .line 560
    .end local v0    # "rawRe":[F
    .end local v1    # "coefs":[F
    .end local v3    # "yIm":[F
    .end local v5    # "maskCount":I
    .end local v6    # "coefStride":I
    .end local v7    # "rawIm":[F
    .end local v8    # "lsnr":[F
    .end local v9    # "mask":[F
    .end local v11    # "maskN":J
    .end local v14    # "gainCnt":J
    .end local v17    # "cleanFrames":I
    .end local v18    # "applyMask":Z
    .end local v19    # "yRe":[F
    .end local v21    # "e3":Lai/onnxruntime/OnnxTensor;
    .end local v23    # "coefsTensor":Lai/onnxruntime/OnnxTensor;
    .end local v24    # "e1":Lai/onnxruntime/OnnxTensor;
    .end local v25    # "e2":Lai/onnxruntime/OnnxTensor;
    .end local v26    # "e0":Lai/onnxruntime/OnnxTensor;
    .end local v27    # "emb":Lai/onnxruntime/OnnxTensor;
    .end local v28    # "maskTensor":Lai/onnxruntime/OnnxTensor;
    .end local v29    # "maskBuf":Ljava/nio/FloatBuffer;
    .end local v32    # "c0":Lai/onnxruntime/OnnxTensor;
    .end local v33    # "coefsBuf":Ljava/nio/FloatBuffer;
    .end local v35    # "maskSum":D
    .end local v37    # "gainSum":D
    .end local v39    # "silentFrames":I
    :catchall_5
    move-exception v0

    move-object/from16 v11, v49

    move-object/from16 v12, v59

    move-object/from16 v37, v60

    goto/16 :goto_f

    .end local v10    # "re":[F
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v9, "erbTensor":Lai/onnxruntime/OnnxTensor;
    .local v11, "encRes":Lai/onnxruntime/OrtSession$Result;
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .local v19, "im":[F
    .local v21, "re":[F
    :catchall_6
    move-exception v0

    move-object/from16 v59, v4

    move-object/from16 v56, v9

    move-object/from16 v49, v11

    move-object/from16 v60, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v59

    move-object/from16 v37, v60

    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .local v13, "im":[F
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    goto/16 :goto_f

    .end local v10    # "re":[F
    .end local v22    # "dd":Lai/onnxruntime/OrtSession;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v7, "dd":Lai/onnxruntime/OrtSession;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_7
    move-exception v0

    move-object/from16 v59, v4

    move-object/from16 v22, v7

    move-object/from16 v56, v9

    move-object/from16 v49, v11

    move-object/from16 v60, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v59

    move-object/from16 v37, v60

    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v7    # "dd":Lai/onnxruntime/OrtSession;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .local v13, "im":[F
    .restart local v22    # "dd":Lai/onnxruntime/OrtSession;
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    goto/16 :goto_f

    .end local v10    # "re":[F
    .end local v13    # "im":[F
    .end local v22    # "dd":Lai/onnxruntime/OrtSession;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v60    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v7    # "dd":Lai/onnxruntime/OrtSession;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    .local v37, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    :catchall_8
    move-exception v0

    move-object/from16 v59, v4

    move-object/from16 v22, v7

    move-object/from16 v56, v9

    move-object/from16 v49, v11

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v59

    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v7    # "dd":Lai/onnxruntime/OrtSession;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .restart local v13    # "im":[F
    .restart local v22    # "dd":Lai/onnxruntime/OrtSession;
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    goto/16 :goto_f

    .end local v10    # "re":[F
    .end local v13    # "im":[F
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_9
    move-exception v0

    move-object/from16 v59, v4

    move-object/from16 v56, v9

    move-object/from16 v49, v11

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v59

    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .restart local v13    # "im":[F
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    goto/16 :goto_f

    .end local v10    # "re":[F
    .end local v13    # "im":[F
    .end local v30    # "ed":Lai/onnxruntime/OrtSession;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v5, "ed":Lai/onnxruntime/OrtSession;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_a
    move-exception v0

    move-object/from16 v59, v4

    move-object/from16 v30, v5

    move-object/from16 v56, v9

    move-object/from16 v49, v11

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v59

    .end local v4    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v5    # "ed":Lai/onnxruntime/OrtSession;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .restart local v13    # "im":[F
    .restart local v30    # "ed":Lai/onnxruntime/OrtSession;
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    goto/16 :goto_f

    .end local v10    # "re":[F
    .end local v13    # "im":[F
    .end local v30    # "ed":Lai/onnxruntime/OrtSession;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v59    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v5    # "ed":Lai/onnxruntime/OrtSession;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    .local v36, "maskRes":Lai/onnxruntime/OrtSession$Result;
    :catchall_b
    move-exception v0

    move-object/from16 v30, v5

    move-object/from16 v56, v9

    move-object/from16 v49, v11

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v36

    .end local v5    # "ed":Lai/onnxruntime/OrtSession;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .restart local v13    # "im":[F
    .restart local v30    # "ed":Lai/onnxruntime/OrtSession;
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    goto :goto_f

    .end local v10    # "re":[F
    .end local v13    # "im":[F
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_c
    move-exception v0

    move-object/from16 v56, v9

    move-object/from16 v49, v11

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v36

    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .restart local v10    # "re":[F
    .restart local v13    # "im":[F
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    goto :goto_f

    .end local v13    # "im":[F
    .end local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .local v10, "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_d
    move-exception v0

    move-object/from16 v56, v9

    move-object/from16 v34, v10

    move-object/from16 v49, v11

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v12, v36

    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .local v10, "re":[F
    .restart local v13    # "im":[F
    .restart local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    goto :goto_f

    .end local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v37    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .local v10, "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .local v12, "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_e
    move-exception v0

    move-object/from16 v56, v9

    move-object/from16 v34, v10

    move-object/from16 v49, v11

    move-object/from16 v36, v12

    move-object/from16 v37, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v12    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .local v10, "re":[F
    .local v13, "im":[F
    .restart local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v36    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v37    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    goto :goto_f

    .end local v31    # "e":Lai/onnxruntime/OrtSession;
    .end local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v37    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .local v8, "e":Lai/onnxruntime/OrtSession;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .local v10, "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v12    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_f
    move-exception v0

    move-object/from16 v31, v8

    move-object/from16 v56, v9

    move-object/from16 v34, v10

    move-object/from16 v49, v11

    move-object/from16 v36, v12

    move-object/from16 v37, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    .end local v8    # "e":Lai/onnxruntime/OrtSession;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v12    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .local v10, "re":[F
    .local v13, "im":[F
    .restart local v31    # "e":Lai/onnxruntime/OrtSession;
    .restart local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v36    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v37    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    goto :goto_f

    .end local v31    # "e":Lai/onnxruntime/OrtSession;
    .end local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .end local v36    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .end local v37    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .end local v49    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .end local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v8    # "e":Lai/onnxruntime/OrtSession;
    .restart local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .local v10, "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v11    # "encRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v12    # "maskRes":Lai/onnxruntime/OrtSession$Result;
    .local v13, "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v19    # "im":[F
    .restart local v21    # "re":[F
    :catchall_10
    move-exception v0

    move-object/from16 v31, v8

    move-object/from16 v56, v9

    move-object/from16 v34, v10

    move-object/from16 v36, v12

    move-object/from16 v37, v13

    move-object/from16 v13, v19

    move-object/from16 v10, v21

    .end local v8    # "e":Lai/onnxruntime/OrtSession;
    .end local v9    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    .end local v19    # "im":[F
    .end local v21    # "re":[F
    .local v10, "re":[F
    .local v13, "im":[F
    .restart local v31    # "e":Lai/onnxruntime/OrtSession;
    .restart local v34    # "specTensor":Lai/onnxruntime/OnnxTensor;
    .restart local v37    # "coefsRes":Lai/onnxruntime/OrtSession$Result;
    .restart local v56    # "erbTensor":Lai/onnxruntime/OnnxTensor;
    :goto_f
    if-eqz v37, :cond_18

    invoke-virtual/range {v37 .. v37}, Lai/onnxruntime/OrtSession$Result;->close()V

    .line 561
    :cond_18
    if-eqz v12, :cond_19

    invoke-virtual {v12}, Lai/onnxruntime/OrtSession$Result;->close()V

    .line 562
    :cond_19
    if-eqz v11, :cond_1a

    invoke-virtual {v11}, Lai/onnxruntime/OrtSession$Result;->close()V

    .line 563
    :cond_1a
    invoke-virtual/range {v56 .. v56}, Lai/onnxruntime/OnnxTensor;->close()V

    .line 564
    invoke-virtual/range {v34 .. v34}, Lai/onnxruntime/OnnxTensor;->close()V

    throw v0
.end method

.method private final erb2freq(F)F
    .locals 2
    .param p1, "e"    # F

    .line 756
    const v0, 0x41143d71    # 9.265f

    div-float v0, p1, v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    const v1, 0x4364d874

    mul-float/2addr v0, v1

    return v0
.end method

.method private final erbFilterBank(IIII)[I
    .locals 17
    .param p1, "sr"    # I
    .param p2, "fftSize"    # I
    .param p3, "nbBands"    # I
    .param p4, "minNbFreqs"    # I

    .line 727
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    div-int/lit8 v5, v1, 0x2

    .line 728
    .local v5, "nyq":I
    int-to-float v6, v1

    int-to-float v7, v2

    div-float/2addr v6, v7

    .line 729
    .local v6, "freqWidth":F
    const/4 v7, 0x0

    invoke-direct {v0, v7}, Lcom/multitrack/app/audio/dfn3/Dfn3;->freq2erb(F)F

    move-result v7

    .line 730
    .local v7, "erbLow":F
    int-to-float v8, v5

    invoke-direct {v0, v8}, Lcom/multitrack/app/audio/dfn3/Dfn3;->freq2erb(F)F

    move-result v8

    .line 731
    .local v8, "erbHigh":F
    sub-float v9, v8, v7

    int-to-float v10, v3

    div-float/2addr v9, v10

    .line 732
    .local v9, "step":F
    new-array v10, v3, [I

    .line 733
    .local v10, "erb":[I
    const/4 v11, 0x0

    .line 734
    .local v11, "prevFreq":I
    const/4 v12, 0x0

    .line 735
    .local v12, "freqOver":I
    const/4 v13, 0x1

    .local v13, "i":I
    if-gt v13, v3, :cond_1

    .line 736
    :goto_0
    int-to-float v14, v13

    mul-float/2addr v14, v9

    add-float/2addr v14, v7

    invoke-direct {v0, v14}, Lcom/multitrack/app/audio/dfn3/Dfn3;->erb2freq(F)F

    move-result v14

    .line 737
    .local v14, "f":F
    div-float v15, v14, v6

    invoke-static {v15}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v15

    .line 738
    .local v15, "fb":I
    sub-int v16, v15, v11

    sub-int v0, v16, v12

    .line 739
    .local v0, "n":I
    if-ge v0, v4, :cond_0

    .line 740
    sub-int v12, v4, v0

    .line 741
    move/from16 v0, p4

    goto :goto_1

    .line 743
    :cond_0
    const/4 v12, 0x0

    .line 745
    :goto_1
    add-int/lit8 v16, v13, -0x1

    aput v0, v10, v16

    .line 746
    move v11, v15

    .line 735
    .end local v0    # "n":I
    .end local v14    # "f":F
    .end local v15    # "fb":I
    if-eq v13, v3, :cond_1

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    goto :goto_0

    .line 748
    .end local v13    # "i":I
    :cond_1
    add-int/lit8 v0, v3, -0x1

    aget v13, v10, v0

    add-int/lit8 v13, v13, 0x1

    aput v13, v10, v0

    .line 749
    invoke-static {v10}, Lkotlin/collections/ArraysKt;->sum([I)I

    move-result v0

    div-int/lit8 v13, v2, 0x2

    add-int/lit8 v13, v13, 0x1

    sub-int/2addr v0, v13

    .line 750
    .local v0, "tooLarge":I
    if-lez v0, :cond_2

    add-int/lit8 v13, v3, -0x1

    aget v14, v10, v13

    sub-int/2addr v14, v0

    aput v14, v10, v13

    .line 751
    :cond_2
    return-object v10
.end method

.method private final floats(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;I)[F
    .locals 4
    .param p1, "res"    # Lai/onnxruntime/OrtSession$Result;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "expect"    # I

    .line 580
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/audio/dfn3/Dfn3;->tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;

    move-result-object v0

    .line 581
    .local v0, "t":Lai/onnxruntime/OnnxTensor;
    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    .line 582
    .local v1, "buf":Ljava/nio/FloatBuffer;
    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v2

    new-array v2, v2, [F

    .line 583
    .local v2, "out":[F
    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    .line 584
    array-length v3, v2

    if-lt v3, p3, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    array-length v3, v2

    sub-int v3, p3, v3

    new-array v3, v3, [F

    invoke-static {v2, v3}, Lkotlin/collections/ArraysKt;->plus([F[F)[F

    move-result-object v3

    :goto_0
    return-object v3
.end method

.method private final frameCount(I)I
    .locals 1
    .param p1, "samples"    # I

    .line 640
    div-int/lit16 v0, p1, 0x1e0

    add-int/lit8 v0, v0, 0x2

    return v0
.end method

.method private final freq2erb(F)F
    .locals 2
    .param p1, "f"    # F

    .line 754
    const v0, 0x4364d874

    div-float v0, p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x41143d71    # 9.265f

    mul-float/2addr v0, v1

    return v0
.end method

.method private final getEnv()Lai/onnxruntime/OrtEnvironment;
    .locals 2

    .line 90
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->env$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lai/onnxruntime/OrtEnvironment;

    return-object v0
.end method

.method private final loadRange([FIII)[F
    .locals 15
    .param p1, "src"    # [F
    .param p2, "sampleRate"    # I
    .param p3, "from"    # I
    .param p4, "to"    # I

    .line 649
    move-object/from16 v0, p1

    move/from16 v1, p2

    sub-int v2, p4, p3

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 650
    .local v2, "n":I
    new-array v4, v2, [F

    .line 651
    .local v4, "out":[F
    array-length v5, v0

    const/4 v6, 0x0

    if-nez v5, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    if-eqz v5, :cond_1

    return-object v4

    .line 652
    :cond_1
    const v5, 0xbb80

    if-ne v1, v5, :cond_5

    .line 653
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    if-ge v5, v2, :cond_4

    .line 654
    add-int v7, p3, v5

    .line 655
    .local v7, "p":I
    if-ltz v7, :cond_2

    array-length v8, v0

    if-ge v7, v8, :cond_2

    move v8, v3

    goto :goto_2

    :cond_2
    move v8, v6

    :goto_2
    if-eqz v8, :cond_3

    aget v8, v0, v7

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    :goto_3
    aput v8, v4, v5

    .line 653
    .end local v7    # "p":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 657
    .end local v5    # "i":I
    :cond_4
    return-object v4

    .line 659
    :cond_5
    int-to-double v6, v1

    int-to-double v8, v5

    div-double/2addr v6, v8

    .line 660
    .local v6, "step":D
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_4
    if-ge v5, v2, :cond_6

    .line 661
    add-int v8, p3, v5

    int-to-double v8, v8

    mul-double/2addr v8, v6

    .line 662
    .local v8, "pos":D
    double-to-int v10, v8

    .line 663
    .local v10, "i0":I
    array-length v11, v0

    if-ge v10, v11, :cond_6

    .line 664
    add-int/lit8 v11, v10, 0x1

    array-length v12, v0

    sub-int/2addr v12, v3

    invoke-static {v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v11

    .line 665
    .local v11, "i1":I
    int-to-double v12, v10

    sub-double v12, v8, v12

    double-to-float v12, v12

    .line 666
    .local v12, "frac":F
    aget v13, v0, v10

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v14, v12

    mul-float/2addr v13, v14

    aget v14, v0, v11

    mul-float/2addr v14, v12

    add-float/2addr v13, v14

    aput v13, v4, v5

    .line 660
    .end local v8    # "pos":D
    .end local v10    # "i0":I
    .end local v11    # "i1":I
    .end local v12    # "frac":F
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 668
    .end local v5    # "i":I
    :cond_6
    return-object v4
.end method

.method public static synthetic processInPlace$default(Lcom/multitrack/app/audio/dfn3/Dfn3;[F[FILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;
    .locals 0

    .line 193
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 197
    const/4 p4, 0x0

    .line 193
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/dfn3/Dfn3;->processInPlace([F[FILkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;

    move-result-object p0

    return-object p0
.end method

.method private final runSegment([F[FIIIIZLcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;[F[FII)Lkotlin/Pair;
    .locals 25
    .param p1, "srcL"    # [F
    .param p2, "srcR"    # [F
    .param p3, "cs0"    # I
    .param p4, "ce0"    # I
    .param p5, "es0"    # I
    .param p6, "ee0"    # I
    .param p7, "overlapHead"    # Z
    .param p8, "stL"    # Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .param p9, "stR"    # Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .param p10, "dstL"    # [F
    .param p11, "dstR"    # [F
    .param p12, "dstOffset"    # I
    .param p13, "dstEnd"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[FIIIIZ",
            "Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;",
            "Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;",
            "[F[FII)",
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 291
    move/from16 v0, p3

    move/from16 v1, p6

    const-wide/16 v2, 0x0

    .line 292
    .local v2, "sum":D
    const-wide/16 v4, 0x0

    .line 293
    .local v4, "cnt":J
    move/from16 v6, p5

    .line 294
    .local v6, "es":I
    :goto_0
    if-ge v6, v1, :cond_3

    .line 295
    add-int/lit16 v7, v6, 0xfa

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 296
    .local v7, "ee":I
    add-int/lit8 v8, v6, -0x1a

    invoke-static {v8, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v22

    .line 297
    .local v22, "cs":I
    add-int/lit8 v8, v7, 0x6

    move/from16 v15, p4

    invoke-static {v8, v15}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v23

    .line 298
    .local v23, "ce":I
    sub-int v24, v23, v22

    .line 299
    .local v24, "t":I
    if-lez v24, :cond_2

    .line 301
    if-eqz p7, :cond_0

    move/from16 v14, p5

    if-ne v6, v14, :cond_1

    add-int/lit8 v8, v6, -0x1

    move/from16 v18, v8

    goto :goto_1

    :cond_0
    move/from16 v14, p5

    :cond_1
    move/from16 v18, v6

    .line 302
    .local v18, "emitStart":I
    :goto_1
    nop

    .line 303
    nop

    .line 304
    mul-int/lit16 v13, v0, 0x1e0

    .line 305
    nop

    .line 306
    nop

    .line 307
    nop

    .line 308
    nop

    .line 302
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v11, v22

    move/from16 v12, v24

    move/from16 v17, v13

    move-object/from16 v13, p8

    move-object/from16 v14, p9

    move-object/from16 v15, p10

    move-object/from16 v16, p11

    move/from16 v19, v7

    move/from16 v20, p12

    move/from16 v21, p13

    invoke-direct/range {v8 .. v21}, Lcom/multitrack/app/audio/dfn3/Dfn3;->applyChunk([F[FIILcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;[F[FIIIII)Lkotlin/Pair;

    move-result-object v8

    .line 310
    .local v8, "g":Lkotlin/Pair;
    invoke-virtual {v8}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    add-double/2addr v2, v9

    .line 311
    invoke-virtual {v8}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    add-long/2addr v4, v9

    .line 313
    .end local v8    # "g":Lkotlin/Pair;
    .end local v18    # "emitStart":I
    :cond_2
    move v6, v7

    .end local v7    # "ee":I
    .end local v22    # "cs":I
    .end local v23    # "ce":I
    .end local v24    # "t":I
    goto :goto_0

    .line 315
    :cond_3
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    return-object v7
.end method

.method private final storeRange([FI[FIII)V
    .locals 18
    .param p1, "dst"    # [F
    .param p2, "sampleRate"    # I
    .param p3, "buf"    # [F
    .param p4, "bufFrom"    # I
    .param p5, "bufTo"    # I
    .param p6, "writeFrom"    # I

    .line 685
    move-object/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    sub-int v6, v5, v3

    int-to-float v6, v6

    .line 686
    .local v6, "blendSpan":F
    const v7, 0xbb80

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-ne v1, v7, :cond_6

    .line 687
    move/from16 v7, p4

    .local v7, "p":I
    :goto_0
    if-ge v7, v4, :cond_5

    .line 688
    sub-int v12, v7, v3

    .line 689
    .local v12, "idx":I
    if-ltz v12, :cond_0

    array-length v13, v2

    if-ge v12, v13, :cond_0

    const/4 v13, 0x1

    goto :goto_1

    :cond_0
    const/4 v13, 0x0

    :goto_1
    if-eqz v13, :cond_4

    if-ltz v7, :cond_1

    array-length v13, v0

    if-ge v7, v13, :cond_1

    const/4 v13, 0x1

    goto :goto_2

    :cond_1
    const/4 v13, 0x0

    :goto_2
    if-nez v13, :cond_2

    goto :goto_4

    .line 690
    :cond_2
    aget v13, v2, v12

    .line 691
    .local v13, "v":F
    if-ge v7, v5, :cond_3

    cmpl-float v14, v6, v9

    if-lez v14, :cond_3

    .line 692
    sub-int v14, v7, v3

    int-to-float v14, v14

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v14, v15

    div-float/2addr v14, v6

    .line 693
    .local v14, "w":F
    aget v15, v0, v7

    sub-float v16, v8, v14

    mul-float v15, v15, v16

    mul-float v16, v13, v14

    add-float v15, v15, v16

    .end local v14    # "w":F
    goto :goto_3

    .line 695
    :cond_3
    move v15, v13

    :goto_3
    aput v15, v0, v7

    .line 687
    .end local v12    # "idx":I
    .end local v13    # "v":F
    :cond_4
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 698
    .end local v7    # "p":I
    :cond_5
    return-void

    .line 701
    :cond_6
    const-wide v12, 0x40e7700000000000L    # 48000.0

    int-to-double v14, v1

    div-double/2addr v12, v14

    .line 702
    .local v12, "step":D
    int-to-double v14, v3

    div-double/2addr v14, v12

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-int v7, v14

    .line 703
    .local v7, "j":I
    :goto_5
    nop

    .line 704
    int-to-double v14, v7

    mul-double/2addr v14, v12

    .line 705
    .local v14, "p":D
    int-to-double v10, v4

    cmpl-double v10, v14, v10

    if-gez v10, :cond_c

    .line 706
    double-to-int v10, v14

    sub-int/2addr v10, v3

    .line 707
    .local v10, "idx":I
    if-ltz v10, :cond_7

    array-length v11, v2

    if-ge v10, v11, :cond_7

    const/4 v11, 0x1

    goto :goto_6

    :cond_7
    const/4 v11, 0x0

    :goto_6
    if-eqz v11, :cond_b

    if-ltz v7, :cond_8

    array-length v11, v0

    if-ge v7, v11, :cond_8

    const/4 v11, 0x1

    goto :goto_7

    :cond_8
    const/4 v11, 0x0

    :goto_7
    if-eqz v11, :cond_b

    .line 708
    aget v11, v2, v10

    .line 709
    .local v11, "v":F
    int-to-double v8, v5

    cmpg-double v8, v14, v8

    if-gez v8, :cond_a

    const/4 v8, 0x0

    cmpl-float v9, v6, v8

    if-lez v9, :cond_9

    .line 710
    int-to-double v8, v3

    sub-double v8, v14, v8

    sub-int v1, v5, v3

    int-to-double v1, v1

    div-double/2addr v8, v1

    double-to-float v1, v8

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {v1, v8, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 711
    .local v1, "w":F
    aget v9, v0, v7

    sub-float v17, v2, v1

    mul-float v9, v9, v17

    mul-float v17, v11, v1

    add-float v9, v9, v17

    .end local v1    # "w":F
    goto :goto_9

    .line 709
    :cond_9
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_8

    :cond_a
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    .line 713
    :goto_8
    move v9, v11

    :goto_9
    aput v9, v0, v7

    goto :goto_a

    .line 707
    .end local v11    # "v":F
    :cond_b
    move v2, v8

    move v8, v9

    .line 716
    :goto_a
    nop

    .end local v10    # "idx":I
    .end local v14    # "p":D
    add-int/lit8 v7, v7, 0x1

    move/from16 v1, p2

    move v9, v8

    move v8, v2

    move-object/from16 v2, p3

    goto :goto_5

    .line 718
    :cond_c
    return-void
.end method

.method private final synthesize([F[FII[FIIII)V
    .locals 21
    .param p1, "re"    # [F
    .param p2, "im"    # [F
    .param p3, "cs"    # I
    .param p4, "t"    # I
    .param p5, "out"    # [F
    .param p6, "emitStart"    # I
    .param p7, "emitEnd"    # I
    .param p8, "dstOffset"    # I
    .param p9, "dstEnd"    # I

    .line 599
    move-object/from16 v0, p5

    move/from16 v1, p6

    move/from16 v2, p7

    add-int/lit8 v3, v1, -0x1

    add-int/lit8 v4, p3, -0x1

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    const/16 v4, 0x1e0

    mul-int/2addr v3, v4

    .line 600
    .local v3, "firstSample":I
    add-int/lit8 v5, v2, 0x1

    mul-int/2addr v5, v4

    move/from16 v6, p9

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v5

    .line 601
    .local v5, "lastSample":I
    if-gt v5, v3, :cond_0

    return-void

    .line 602
    :cond_0
    sub-int v7, v5, v3

    new-array v7, v7, [F

    .line 603
    .local v7, "acc":[F
    const/16 v8, 0x3c0

    new-array v9, v8, [F

    .line 604
    .local v9, "fr":[F
    new-array v10, v8, [F

    .line 605
    .local v10, "fi":[F
    const/4 v11, 0x0

    .local v11, "f":I
    :goto_0
    move/from16 v14, p4

    if-ge v11, v14, :cond_8

    .line 606
    const/4 v15, 0x0

    invoke-static {v9, v15}, Ljava/util/Arrays;->fill([FF)V

    .line 607
    invoke-static {v10, v15}, Ljava/util/Arrays;->fill([FF)V

    .line 608
    mul-int/lit16 v8, v11, 0x1e1

    .line 609
    .local v8, "base":I
    const/16 v16, 0x0

    move/from16 v13, v16

    .local v13, "b":I
    :goto_1
    const/16 v12, 0x1e1

    if-ge v13, v12, :cond_1

    .line 610
    add-int v12, v8, v13

    aget v12, p1, v12

    aput v12, v9, v13

    .line 611
    add-int v12, v8, v13

    aget v12, p2, v12

    aput v12, v10, v13

    .line 609
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 614
    .end local v13    # "b":I
    :cond_1
    const/4 v12, 0x1

    .local v12, "b":I
    :goto_2
    if-ge v12, v4, :cond_2

    .line 615
    rsub-int v13, v12, 0x3c0

    aget v18, v9, v12

    aput v18, v9, v13

    .line 616
    rsub-int v13, v12, 0x3c0

    aget v4, v10, v12

    neg-float v4, v4

    aput v4, v10, v13

    .line 614
    add-int/lit8 v12, v12, 0x1

    const/16 v4, 0x1e0

    goto :goto_2

    .line 618
    .end local v12    # "b":I
    :cond_2
    const/4 v4, 0x0

    aput v15, v10, v4

    .line 619
    const/16 v4, 0x1e0

    aput v15, v10, v4

    .line 621
    sget-object v4, Lcom/multitrack/app/audio/dfn3/Dfn3;->fft:Lcom/multitrack/app/audio/dfn3/BluesteinFft;

    if-nez v4, :cond_3

    const-string v4, "fft"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_3
    invoke-virtual {v4, v9, v10}, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->inverseUnnormalized([F[F)V

    .line 622
    add-int v4, p3, v11

    const/4 v13, 0x1

    sub-int/2addr v4, v13

    const/16 v15, 0x1e0

    mul-int/2addr v4, v15

    .line 623
    .local v4, "start":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_3
    const/16 v12, 0x3c0

    if-ge v13, v12, :cond_7

    .line 624
    add-int v12, v4, v13

    .line 625
    .local v12, "p":I
    if-lt v12, v3, :cond_6

    if-lt v12, v5, :cond_4

    goto :goto_4

    .line 626
    :cond_4
    sub-int v17, v12, v3

    aget v18, v7, v17

    aget v19, v9, v13

    sget-object v20, Lcom/multitrack/app/audio/dfn3/Dfn3;->window:[F

    if-nez v20, :cond_5

    const-string v20, "window"

    invoke-static/range {v20 .. v20}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/16 v20, 0x0

    :cond_5
    aget v20, v20, v13

    mul-float v19, v19, v20

    add-float v18, v18, v19

    aput v18, v7, v17

    .line 623
    .end local v12    # "p":I
    :cond_6
    :goto_4
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 605
    .end local v4    # "start":I
    .end local v8    # "base":I
    .end local v13    # "i":I
    :cond_7
    add-int/lit8 v11, v11, 0x1

    move v4, v15

    const/16 v8, 0x3c0

    goto/16 :goto_0

    :cond_8
    const/4 v4, 0x0

    const/4 v13, 0x1

    .line 629
    .end local v11    # "f":I
    mul-int/lit16 v8, v1, 0x1e0

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 630
    .local v8, "from":I
    mul-int/lit16 v11, v2, 0x1e0

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 631
    .local v11, "to":I
    move v12, v8

    .restart local v12    # "p":I
    :goto_5
    if-ge v12, v11, :cond_b

    .line 633
    sub-int v15, v12, p8

    .line 634
    .local v15, "idx":I
    if-ltz v15, :cond_9

    array-length v4, v0

    if-ge v15, v4, :cond_9

    move v4, v13

    goto :goto_6

    :cond_9
    const/4 v4, 0x0

    :goto_6
    if-eqz v4, :cond_a

    sub-int v4, v12, v3

    aget v4, v7, v4

    aput v4, v0, v15

    .line 631
    .end local v15    # "idx":I
    :cond_a
    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x0

    goto :goto_5

    .line 636
    .end local v12    # "p":I
    :cond_b
    return-void
.end method

.method private final tensor(Lai/onnxruntime/OrtSession$Result;Ljava/lang/String;)Lai/onnxruntime/OnnxTensor;
    .locals 10
    .param p1, "res"    # Lai/onnxruntime/OrtSession$Result;
    .param p2, "name"    # Ljava/lang/String;

    .line 570
    invoke-virtual {p1}, Lai/onnxruntime/OrtSession$Result;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 571
    .local v1, "entry":Ljava/util/Map$Entry;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 572
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lai/onnxruntime/OnnxTensor;

    if-eqz v2, :cond_1

    check-cast v0, Lai/onnxruntime/OnnxTensor;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    return-object v0

    .line 573
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6a21\u578b\u8f93\u51fa "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u7c7b\u578b\u4e0d\u5bf9"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 576
    .end local v1    # "entry":Ljava/util/Map$Entry;
    :cond_3
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 760
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 761
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 762
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/util/Map$Entry;

    .local v7, "it":Ljava/util/Map$Entry;
    const/4 v8, 0x0

    .line 576
    .local v8, "$i$a$-map-Dfn3$tensor$1":I
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 762
    .end local v7    # "it":Ljava/util/Map$Entry;
    .end local v8    # "$i$a$-map-Dfn3$tensor$1":I
    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 763
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 760
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6a21\u578b\u8f93\u51fa\u7f3a\u5c11 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u5b9e\u9645\u6709 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 576
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final transformChannel([FIIILcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;)Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;
    .locals 25
    .param p1, "x"    # [F
    .param p2, "srcOffset"    # I
    .param p3, "cs"    # I
    .param p4, "t"    # I
    .param p5, "st"    # Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;

    .line 368
    move-object/from16 v0, p1

    move/from16 v1, p4

    mul-int/lit16 v2, v1, 0x1e1

    new-array v2, v2, [F

    .line 369
    .local v2, "re":[F
    mul-int/lit16 v3, v1, 0x1e1

    new-array v3, v3, [F

    .line 370
    .local v3, "im":[F
    mul-int/lit8 v4, v1, 0x20

    new-array v4, v4, [F

    .line 371
    .local v4, "erb":[F
    mul-int/lit8 v5, v1, 0x2

    const/16 v6, 0x60

    mul-int/2addr v5, v6

    new-array v5, v5, [F

    .line 372
    .local v5, "cplx":[F
    const/16 v7, 0x3c0

    new-array v8, v7, [F

    .line 373
    .local v8, "fr":[F
    new-array v9, v7, [F

    .line 374
    .local v9, "fi":[F
    const v10, 0x3a888889

    .line 376
    .local v10, "wnorm":F
    const/4 v11, 0x0

    .local v11, "f":I
    :goto_0
    if-ge v11, v1, :cond_d

    .line 377
    add-int v12, p3, v11

    const/4 v13, 0x1

    sub-int/2addr v12, v13

    mul-int/lit16 v12, v12, 0x1e0

    sub-int v12, v12, p2

    .line 378
    .local v12, "start":I
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    const/16 v16, 0x0

    if-ge v14, v7, :cond_3

    .line 379
    add-int v7, v12, v14

    .line 380
    .local v7, "p":I
    if-ltz v7, :cond_0

    array-length v15, v0

    if-ge v7, v15, :cond_0

    move/from16 v16, v13

    :cond_0
    const/4 v15, 0x0

    if-eqz v16, :cond_2

    aget v16, v0, v7

    sget-object v18, Lcom/multitrack/app/audio/dfn3/Dfn3;->window:[F

    if-nez v18, :cond_1

    const-string v18, "window"

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/16 v17, 0x0

    goto :goto_2

    :cond_1
    move-object/from16 v17, v18

    :goto_2
    aget v17, v17, v14

    mul-float v16, v16, v17

    goto :goto_3

    :cond_2
    move/from16 v16, v15

    :goto_3
    aput v16, v8, v14

    .line 381
    aput v15, v9, v14

    .line 378
    .end local v7    # "p":I
    add-int/lit8 v14, v14, 0x1

    const/16 v7, 0x3c0

    goto :goto_1

    .line 383
    .end local v14    # "i":I
    :cond_3
    sget-object v7, Lcom/multitrack/app/audio/dfn3/Dfn3;->fft:Lcom/multitrack/app/audio/dfn3/BluesteinFft;

    if-nez v7, :cond_4

    const-string v7, "fft"

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v15, 0x0

    goto :goto_4

    :cond_4
    move-object v15, v7

    :goto_4
    invoke-virtual {v15, v8, v9}, Lcom/multitrack/app/audio/dfn3/BluesteinFft;->forward([F[F)V

    .line 384
    mul-int/lit16 v7, v11, 0x1e1

    .line 385
    .local v7, "base":I
    const/4 v14, 0x0

    .local v14, "b":I
    :goto_5
    const/16 v15, 0x1e1

    if-ge v14, v15, :cond_5

    .line 386
    add-int v15, v7, v14

    aget v17, v8, v14

    mul-float v17, v17, v10

    aput v17, v2, v15

    .line 387
    add-int v15, v7, v14

    aget v17, v9, v14

    mul-float v17, v17, v10

    aput v17, v3, v15

    .line 385
    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    .line 391
    .end local v14    # "b":I
    :cond_5
    add-int v14, p3, v11

    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->getNextFrame()I

    move-result v15

    if-lt v14, v15, :cond_6

    move/from16 v16, v13

    :cond_6
    move/from16 v14, v16

    .line 394
    .local v14, "advance":Z
    const/4 v15, 0x0

    .line 395
    .local v15, "offset":I
    const/16 v16, 0x0

    move/from16 v13, v16

    .local v13, "band":I
    :goto_6
    const v17, 0x3f7d70a4    # 0.99f

    const v18, 0x3c23d700    # 0.00999999f

    const/16 v6, 0x20

    if-ge v13, v6, :cond_9

    .line 396
    sget-object v6, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbWidths:[I

    aget v6, v6, v13

    .line 397
    .local v6, "w":I
    const/16 v19, 0x0

    .line 398
    .local v19, "s":F
    const/16 v20, 0x0

    move/from16 v0, v20

    .local v0, "j":I
    :goto_7
    if-ge v0, v6, :cond_7

    .line 399
    add-int v20, v15, v0

    .line 400
    .local v20, "b":I
    add-int v21, v7, v20

    aget v21, v2, v21

    .line 401
    .local v21, "rr":F
    add-int v22, v7, v20

    aget v22, v3, v22

    .line 402
    .local v22, "ii":F
    mul-float v23, v21, v21

    mul-float v24, v22, v22

    add-float v23, v23, v24

    add-float v19, v19, v23

    .line 398
    .end local v20    # "b":I
    .end local v21    # "rr":F
    .end local v22    # "ii":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 404
    .end local v0    # "j":I
    :cond_7
    int-to-float v0, v6

    div-float v0, v19, v0

    const v20, 0x2edbe6ff    # 1.0E-10f

    add-float v0, v0, v20

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    .end local v8    # "fr":[F
    .end local v9    # "fi":[F
    .local v20, "fr":[F
    .local v21, "fi":[F
    float-to-double v8, v0

    invoke-static {v8, v9}, Ljava/lang/Math;->log10(D)D

    move-result-wide v8

    double-to-float v0, v8

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v0, v8

    .line 405
    .local v0, "v":F
    if-eqz v14, :cond_8

    .line 406
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->getMeanNorm()[F

    move-result-object v8

    mul-float v18, v18, v0

    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->getMeanNorm()[F

    move-result-object v9

    aget v9, v9, v13

    mul-float v9, v9, v17

    add-float v18, v18, v9

    aput v18, v8, v13

    .line 408
    :cond_8
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->getMeanNorm()[F

    move-result-object v8

    aget v8, v8, v13

    sub-float v8, v0, v8

    const/high16 v9, 0x42200000    # 40.0f

    div-float/2addr v8, v9

    .line 409
    .end local v0    # "v":F
    .local v8, "v":F
    mul-int/lit8 v0, v11, 0x20

    add-int/2addr v0, v13

    aput v8, v4, v0

    .line 410
    add-int/2addr v15, v6

    .line 395
    .end local v6    # "w":I
    .end local v8    # "v":F
    .end local v19    # "s":F
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p1

    move-object/from16 v8, v20

    move-object/from16 v9, v21

    const/16 v6, 0x60

    goto :goto_6

    .end local v20    # "fr":[F
    .end local v21    # "fi":[F
    .local v8, "fr":[F
    .restart local v9    # "fi":[F
    :cond_9
    move-object/from16 v20, v8

    move-object/from16 v21, v9

    .line 414
    .end local v8    # "fr":[F
    .end local v9    # "fi":[F
    .end local v13    # "band":I
    .restart local v20    # "fr":[F
    .restart local v21    # "fi":[F
    const/4 v0, 0x0

    .local v0, "b":I
    :goto_8
    const/16 v6, 0x60

    if-ge v0, v6, :cond_b

    .line 415
    add-int v8, v7, v0

    aget v8, v2, v8

    .line 416
    .local v8, "rr":F
    add-int v9, v7, v0

    aget v9, v3, v9

    .line 417
    .local v9, "ii":F
    move v13, v7

    .end local v7    # "base":I
    .local v13, "base":I
    float-to-double v6, v8

    move/from16 v19, v12

    move/from16 v22, v13

    .end local v12    # "start":I
    .end local v13    # "base":I
    .local v19, "start":I
    .local v22, "base":I
    float-to-double v12, v9

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 418
    .local v6, "mag":F
    if-eqz v14, :cond_a

    .line 419
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->getUnitNorm()[F

    move-result-object v7

    mul-float v12, v6, v18

    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->getUnitNorm()[F

    move-result-object v13

    aget v13, v13, v0

    mul-float v13, v13, v17

    add-float/2addr v12, v13

    aput v12, v7, v0

    .line 421
    :cond_a
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->getUnitNorm()[F

    move-result-object v7

    aget v7, v7, v0

    const v12, 0x2b8cbccc    # 1.0E-12f

    invoke-static {v7, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v7

    float-to-double v12, v7

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v7, v12

    const/high16 v12, 0x3f800000    # 1.0f

    div-float/2addr v12, v7

    .line 422
    .local v12, "inv":F
    mul-int/lit8 v7, v11, 0x60

    add-int/2addr v7, v0

    mul-float v13, v8, v12

    aput v13, v5, v7

    .line 423
    mul-int/lit8 v7, v1, 0x60

    mul-int/lit8 v13, v11, 0x60

    add-int/2addr v7, v13

    add-int/2addr v7, v0

    mul-float v13, v9, v12

    aput v13, v5, v7

    .line 414
    .end local v6    # "mag":F
    .end local v8    # "rr":F
    .end local v9    # "ii":F
    .end local v12    # "inv":F
    add-int/lit8 v0, v0, 0x1

    move/from16 v12, v19

    move/from16 v7, v22

    goto :goto_8

    .end local v19    # "start":I
    .end local v22    # "base":I
    .restart local v7    # "base":I
    .local v12, "start":I
    :cond_b
    move/from16 v22, v7

    move/from16 v19, v12

    .line 426
    .end local v0    # "b":I
    .end local v7    # "base":I
    .end local v12    # "start":I
    .restart local v19    # "start":I
    .restart local v22    # "base":I
    if-eqz v14, :cond_c

    add-int v0, p3, v11

    const/4 v6, 0x1

    add-int/2addr v0, v6

    move-object/from16 v6, p5

    invoke-virtual {v6, v0}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->setNextFrame(I)V

    goto :goto_9

    :cond_c
    move-object/from16 v6, p5

    .line 376
    .end local v14    # "advance":Z
    .end local v15    # "offset":I
    .end local v19    # "start":I
    .end local v22    # "base":I
    :goto_9
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p1

    move-object/from16 v8, v20

    move-object/from16 v9, v21

    const/16 v6, 0x60

    const/16 v7, 0x3c0

    goto/16 :goto_0

    .line 428
    .end local v11    # "f":I
    .end local v20    # "fr":[F
    .end local v21    # "fi":[F
    .local v8, "fr":[F
    .local v9, "fi":[F
    :cond_d
    new-instance v0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;-><init>([F[F[F[F)V

    return-object v0
.end method


# virtual methods
.method public final declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 180
    :try_start_0
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->enc:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V

    .end local p0    # "this":Lcom/multitrack/app/audio/dfn3/Dfn3;
    :cond_0
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbDec:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V

    :cond_1
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->dfDec:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V

    .line 181
    :cond_2
    const/4 v0, 0x0

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->enc:Lai/onnxruntime/OrtSession;

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbDec:Lai/onnxruntime/OrtSession;

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->dfDec:Lai/onnxruntime/OrtSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    monitor-exit p0

    return-void

    .line 179
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final getDebugCleanFrames()I
    .locals 1

    .line 114
    sget v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugCleanFrames:I

    return v0
.end method

.method public final getDebugLsnr()[F
    .locals 1

    .line 108
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugLsnr:[F

    return-object v0
.end method

.method public final getDebugMaskMean()F
    .locals 1

    .line 110
    sget v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugMaskMean:F

    return v0
.end method

.method public final getDebugMaskWidth()I
    .locals 1

    .line 112
    sget v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugMaskWidth:I

    return v0
.end method

.method public final getDebugSilentFrames()I
    .locals 1

    .line 116
    sget v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->debugSilentFrames:I

    return v0
.end method

.method public final getLastError()Ljava/lang/String;
    .locals 1

    .line 104
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final getReady()Z
    .locals 1

    .line 119
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->enc:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final declared-synchronized prepare(Lkotlin/jvm/functions/Function1;)Z
    .locals 17
    .param p1, "load"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "[B>;)Z"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    monitor-enter p0

    :try_start_0
    const-string v0, "load"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getReady()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    monitor-exit p0

    return v3

    .line 144
    :cond_0
    const/4 v4, 0x0

    :try_start_1
    sput-object v4, Lcom/multitrack/app/audio/dfn3/Dfn3;->lastError:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 145
    nop

    .line 146
    const/4 v5, 0x0

    :try_start_2
    new-instance v0, Lcom/multitrack/app/audio/dfn3/BluesteinFft;

    const/16 v6, 0x3c0

    invoke-direct {v0, v6}, Lcom/multitrack/app/audio/dfn3/BluesteinFft;-><init>(I)V

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->fft:Lcom/multitrack/app/audio/dfn3/BluesteinFft;

    .line 147
    new-array v0, v6, [F

    move v7, v5

    :goto_0
    if-ge v7, v6, :cond_1

    .line 148
    int-to-double v8, v7

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    add-double/2addr v8, v10

    const-wide v10, 0x3ff921fb54442d18L    # 1.5707963267948966

    mul-double/2addr v8, v10

    const-wide/high16 v12, 0x407e000000000000L    # 480.0

    div-double/2addr v8, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    .line 149
    .local v8, "s":D
    mul-double/2addr v10, v8

    mul-double/2addr v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v8, v10

    .end local v8    # "s":D
    aput v8, v0, v7

    add-int/lit8 v7, v7, 0x1

    .line 147
    goto :goto_0

    :cond_1
    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->window:[F

    .line 151
    const/16 v0, 0x20

    const/4 v7, 0x2

    const v8, 0xbb80

    invoke-direct {v1, v8, v6, v0, v7}, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbFilterBank(IIII)[I

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbWidths:[I

    .line 152
    const/16 v0, 0x1e1

    new-array v6, v0, [I

    move-object v7, v6

    .local v7, "map":[I
    const/4 v8, 0x0

    .line 153
    .local v8, "$i$a$-also-Dfn3$prepare$2":I
    const/4 v9, 0x0

    .line 154
    .local v9, "b":I
    const/4 v10, 0x0

    .local v10, "band":I
    sget-object v11, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbWidths:[I

    array-length v11, v11

    :goto_1
    if-ge v10, v11, :cond_4

    .line 155
    sget-object v12, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbWidths:[I

    aget v12, v12, v10

    move v13, v5

    :goto_2
    if-ge v13, v12, :cond_3

    move v14, v13

    .line 759
    .local v14, "it":I
    const/4 v15, 0x0

    .line 155
    .local v15, "$i$a$-repeat-Dfn3$prepare$2$1":I
    if-ge v9, v0, :cond_2

    add-int/lit8 v16, v9, 0x1

    .end local v9    # "b":I
    .local v16, "b":I
    aput v10, v7, v9

    move/from16 v9, v16

    .end local v14    # "it":I
    .end local v15    # "$i$a$-repeat-Dfn3$prepare$2$1":I
    .end local v16    # "b":I
    .restart local v9    # "b":I
    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 154
    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 157
    .end local v10    # "band":I
    :cond_4
    :goto_3
    if-ge v9, v0, :cond_5

    add-int/lit8 v10, v9, 0x1

    .end local v9    # "b":I
    .local v10, "b":I
    const/16 v11, 0x1f

    aput v11, v7, v9

    move v9, v10

    goto :goto_3

    .line 158
    .end local v10    # "b":I
    .restart local v9    # "b":I
    :cond_5
    nop

    .line 152
    .end local v7    # "map":[I
    .end local v8    # "$i$a$-also-Dfn3$prepare$2":I
    .end local v9    # "b":I
    sput-object v6, Lcom/multitrack/app/audio/dfn3/Dfn3;->binBand:[I

    .line 160
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v6, 0x4

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 161
    .local v0, "threads":I
    new-instance v6, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v6}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V

    move-object v7, v6

    .local v7, "$this$prepare_u24lambda_u242":Lai/onnxruntime/OrtSession$SessionOptions;
    const/4 v8, 0x0

    .line 162
    .local v8, "$i$a$-apply-Dfn3$prepare$opts$1":I
    invoke-virtual {v7, v0}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    .line 163
    sget-object v9, Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;->ALL_OPT:Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;

    invoke-virtual {v7, v9}, Lai/onnxruntime/OrtSession$SessionOptions;->setOptimizationLevel(Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;)V

    .line 164
    nop

    .line 161
    .end local v7    # "$this$prepare_u24lambda_u242":Lai/onnxruntime/OrtSession$SessionOptions;
    .end local v8    # "$i$a$-apply-Dfn3$prepare$opts$1":I
    nop

    .line 165
    .local v6, "opts":Lai/onnxruntime/OrtSession$SessionOptions;
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getEnv()Lai/onnxruntime/OrtEnvironment;

    move-result-object v7

    const-string v8, "enc.onnx"

    invoke-interface {v2, v8}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-virtual {v7, v8, v6}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v7

    sput-object v7, Lcom/multitrack/app/audio/dfn3/Dfn3;->enc:Lai/onnxruntime/OrtSession;

    .line 166
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getEnv()Lai/onnxruntime/OrtEnvironment;

    move-result-object v7

    const-string v8, "erb_dec.onnx"

    invoke-interface {v2, v8}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-virtual {v7, v8, v6}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v7

    sput-object v7, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbDec:Lai/onnxruntime/OrtSession;

    .line 167
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getEnv()Lai/onnxruntime/OrtEnvironment;

    move-result-object v7

    const-string v8, "df_dec.onnx"

    invoke-interface {v2, v8}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-virtual {v7, v8, v6}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v7

    sput-object v7, Lcom/multitrack/app/audio/dfn3/Dfn3;->dfDec:Lai/onnxruntime/OrtSession;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 168
    nop

    .end local v0    # "threads":I
    .end local v6    # "opts":Lai/onnxruntime/OrtSession$SessionOptions;
    goto :goto_4

    .line 169
    :catchall_0
    move-exception v0

    .line 170
    .local v0, "t":Ljava/lang/Throwable;
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ": "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/multitrack/app/audio/dfn3/Dfn3;->lastError:Ljava/lang/String;

    .line 171
    sput-object v4, Lcom/multitrack/app/audio/dfn3/Dfn3;->enc:Lai/onnxruntime/OrtSession;

    .line 172
    sput-object v4, Lcom/multitrack/app/audio/dfn3/Dfn3;->erbDec:Lai/onnxruntime/OrtSession;

    .line 173
    sput-object v4, Lcom/multitrack/app/audio/dfn3/Dfn3;->dfDec:Lai/onnxruntime/OrtSession;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 174
    move v3, v5

    .line 145
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_4
    monitor-exit p0

    return v3

    .line 142
    .end local p0    # "this":Lcom/multitrack/app/audio/dfn3/Dfn3;
    .end local p1    # "load":Lkotlin/jvm/functions/Function1;
    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public final processInPlace([F[FILkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;
    .locals 40
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sampleRate"    # I
    .param p4, "onProgress"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[FI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;"
        }
    .end annotation

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move/from16 v12, p3

    move-object/from16 v11, p4

    const-string v0, "left"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getReady()Z

    move-result v0

    const/4 v10, 0x0

    const/4 v7, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;

    invoke-direct {v0, v7, v10}, Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;-><init>(IF)V

    return-object v0

    .line 200
    :cond_0
    const v0, 0xbb80

    const/4 v6, 0x1

    if-ne v12, v0, :cond_1

    array-length v0, v15

    goto :goto_0

    .line 201
    :cond_1
    array-length v1, v15

    int-to-long v1, v1

    int-to-long v3, v0

    mul-long/2addr v1, v3

    int-to-long v3, v12

    div-long/2addr v1, v3

    long-to-int v0, v1

    invoke-static {v0, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 200
    :goto_0
    move v5, v0

    .line 202
    .local v5, "n48":I
    invoke-direct {v14, v5}, Lcom/multitrack/app/audio/dfn3/Dfn3;->frameCount(I)I

    move-result v4

    .line 205
    .local v4, "totalFrames":I
    new-instance v8, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;

    invoke-direct {v8}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;-><init>()V

    .line 206
    .local v8, "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    new-instance v9, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;

    invoke-direct {v9}, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;-><init>()V

    .line 210
    .local v9, "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    new-array v0, v7, [F

    .line 211
    .local v0, "headL":[F
    new-array v1, v7, [F

    .line 212
    .local v1, "headR":[F
    const/4 v2, 0x0

    .line 213
    .local v2, "headFrom":I
    const/4 v3, 0x0

    .line 214
    .local v3, "frames":I
    const-wide/16 v16, 0x0

    .line 215
    .local v16, "gainSum":D
    const-wide/16 v18, 0x0

    .line 216
    .local v18, "gainCnt":J
    const/16 v20, 0x0

    move-wide/from16 v21, v18

    move/from16 v7, v20

    .line 217
    .end local v18    # "gainCnt":J
    .local v7, "segFrom":I
    .local v21, "gainCnt":J
    :goto_1
    if-ge v7, v4, :cond_e

    .line 218
    add-int/lit16 v6, v7, 0x7d0

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 220
    .local v6, "segTo":I
    add-int/lit8 v23, v7, -0x1a

    const/16 v19, 0x1

    add-int/lit8 v10, v23, -0x1

    mul-int/lit16 v10, v10, 0x1e0

    move/from16 v23, v3

    const/4 v3, 0x0

    .end local v3    # "frames":I
    .local v23, "frames":I
    invoke-static {v10, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v10

    .line 221
    .local v10, "sFrom":I
    add-int/lit8 v3, v6, 0x6

    add-int/lit8 v3, v3, 0x2

    mul-int/lit16 v3, v3, 0x1e0

    invoke-static {v3, v5}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    .line 222
    .local v3, "sTo":I
    move/from16 v25, v4

    .end local v4    # "totalFrames":I
    .local v25, "totalFrames":I
    sub-int v4, v3, v10

    const/16 v11, 0x3c0

    if-lt v4, v11, :cond_c

    .line 223
    invoke-direct {v14, v15, v12, v10, v3}, Lcom/multitrack/app/audio/dfn3/Dfn3;->loadRange([FIII)[F

    move-result-object v11

    .line 224
    .local v11, "srcL":[F
    invoke-direct {v14, v13, v12, v10, v3}, Lcom/multitrack/app/audio/dfn3/Dfn3;->loadRange([FIII)[F

    move-result-object v26

    .line 226
    .local v26, "srcR":[F
    array-length v4, v0

    if-nez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    const/16 v19, 0x1

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_8

    .line 227
    mul-int/lit16 v4, v7, 0x1e0

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 228
    .local v4, "to":I
    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v27

    move-object/from16 v28, v8

    move/from16 v8, v27

    .local v8, "p":I
    .local v28, "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    :goto_3
    if-ge v8, v4, :cond_7

    .line 229
    move/from16 v27, v4

    .end local v4    # "to":I
    .local v27, "to":I
    sub-int v4, v8, v2

    .line 230
    .local v4, "si":I
    move/from16 v29, v2

    .end local v2    # "headFrom":I
    .local v29, "headFrom":I
    sub-int v2, v8, v10

    .line 231
    .local v2, "di":I
    if-ltz v4, :cond_3

    move-object/from16 v30, v9

    .end local v9    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .local v30, "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    array-length v9, v0

    if-ge v4, v9, :cond_4

    const/4 v9, 0x1

    goto :goto_4

    .end local v30    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v9    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    :cond_3
    move-object/from16 v30, v9

    .end local v9    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v30    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    :cond_4
    const/4 v9, 0x0

    :goto_4
    if-eqz v9, :cond_6

    if-ltz v2, :cond_5

    array-length v9, v11

    if-ge v2, v9, :cond_5

    const/4 v9, 0x1

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    :goto_5
    if-eqz v9, :cond_6

    .line 232
    aget v9, v0, v4

    aput v9, v11, v2

    .line 233
    aget v9, v1, v4

    aput v9, v26, v2

    .line 228
    .end local v2    # "di":I
    .end local v4    # "si":I
    :cond_6
    add-int/lit8 v8, v8, 0x1

    move/from16 v4, v27

    move/from16 v2, v29

    move-object/from16 v9, v30

    goto :goto_3

    .end local v27    # "to":I
    .end local v29    # "headFrom":I
    .end local v30    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .local v2, "headFrom":I
    .local v4, "to":I
    .restart local v9    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    :cond_7
    move/from16 v29, v2

    move/from16 v27, v4

    move-object/from16 v30, v9

    .end local v2    # "headFrom":I
    .end local v4    # "to":I
    .end local v9    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v27    # "to":I
    .restart local v29    # "headFrom":I
    .restart local v30    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    goto :goto_6

    .line 226
    .end local v27    # "to":I
    .end local v28    # "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .end local v29    # "headFrom":I
    .end local v30    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v2    # "headFrom":I
    .local v8, "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v9    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    :cond_8
    move/from16 v29, v2

    move-object/from16 v28, v8

    move-object/from16 v30, v9

    .line 238
    .end local v2    # "headFrom":I
    .end local v8    # "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .end local v9    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v28    # "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v29    # "headFrom":I
    .restart local v30    # "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    :goto_6
    add-int/lit8 v2, v7, -0x1

    mul-int/lit16 v2, v2, 0x1e0

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    .line 239
    .local v8, "oFrom":I
    mul-int/lit16 v2, v6, 0x1e0

    invoke-static {v2, v5}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v9

    .line 240
    .local v9, "oTo":I
    if-le v9, v8, :cond_b

    .line 242
    add-int/lit8 v2, v6, -0x1a

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    mul-int/lit16 v2, v2, 0x1e0

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 243
    .local v2, "nextFrom":I
    mul-int/lit16 v4, v6, 0x1e0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 244
    .local v4, "capTo":I
    if-le v4, v2, :cond_9

    .line 245
    move/from16 v27, v2

    .line 246
    .end local v29    # "headFrom":I
    .local v27, "headFrom":I
    invoke-direct {v14, v15, v12, v2, v4}, Lcom/multitrack/app/audio/dfn3/Dfn3;->loadRange([FIII)[F

    move-result-object v0

    .line 247
    invoke-direct {v14, v13, v12, v2, v4}, Lcom/multitrack/app/audio/dfn3/Dfn3;->loadRange([FIII)[F

    move-result-object v1

    move-object/from16 v29, v1

    move/from16 v31, v27

    move-object/from16 v27, v0

    goto :goto_7

    .line 244
    .end local v27    # "headFrom":I
    .restart local v29    # "headFrom":I
    :cond_9
    move-object/from16 v27, v0

    move/from16 v31, v29

    move-object/from16 v29, v1

    .line 249
    .end local v0    # "headL":[F
    .end local v1    # "headR":[F
    .local v27, "headL":[F
    .local v29, "headR":[F
    .local v31, "headFrom":I
    :goto_7
    sub-int v0, v9, v8

    new-array v1, v0, [F

    .line 250
    .local v1, "dstL":[F
    sub-int v0, v9, v8

    new-array v0, v0, [F

    .line 251
    .local v0, "dstR":[F
    nop

    .line 252
    move/from16 v32, v4

    .end local v4    # "capTo":I
    .local v32, "capTo":I
    div-int/lit16 v4, v10, 0x1e0

    move-object/from16 v33, v0

    .end local v0    # "dstR":[F
    .local v33, "dstR":[F
    add-int/lit16 v0, v3, 0x1e0

    const/16 v19, 0x1

    add-int/lit8 v0, v0, -0x1

    div-int/lit16 v0, v0, 0x1e0

    .line 253
    if-lez v7, :cond_a

    move/from16 v34, v19

    goto :goto_8

    :cond_a
    const/16 v34, 0x0

    .line 251
    :goto_8
    move/from16 v35, v0

    move-object/from16 v0, p0

    move-object/from16 v36, v1

    .end local v1    # "dstL":[F
    .local v36, "dstL":[F
    move-object v1, v11

    move/from16 v37, v2

    .end local v2    # "nextFrom":I
    .local v37, "nextFrom":I
    move-object/from16 v2, v26

    move/from16 v14, v23

    move/from16 v23, v3

    .end local v3    # "sTo":I
    .local v14, "frames":I
    .local v23, "sTo":I
    move v3, v4

    move/from16 v15, v25

    move/from16 v18, v32

    const/16 v25, 0x0

    .end local v25    # "totalFrames":I
    .end local v32    # "capTo":I
    .local v15, "totalFrames":I
    .local v18, "capTo":I
    move/from16 v4, v35

    move/from16 v32, v5

    .end local v5    # "n48":I
    .local v32, "n48":I
    move v5, v7

    move/from16 v20, v19

    move/from16 v19, v6

    .end local v6    # "segTo":I
    .local v19, "segTo":I
    move/from16 v35, v15

    move v15, v7

    .end local v7    # "segFrom":I
    .local v15, "segFrom":I
    .local v35, "totalFrames":I
    move/from16 v7, v34

    move/from16 v24, v10

    .end local v10    # "sFrom":I
    .local v24, "sFrom":I
    move-object/from16 v10, v36

    move-object/from16 v34, v11

    .end local v11    # "srcL":[F
    .local v34, "srcL":[F
    move-object/from16 v11, v33

    move v12, v8

    move v13, v9

    move-object/from16 v38, v28

    move/from16 v28, v8

    move-object/from16 v8, v38

    move-object/from16 v39, v30

    move/from16 v30, v9

    move-object/from16 v9, v39

    .local v8, "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .local v9, "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .local v28, "oFrom":I
    .local v30, "oTo":I
    invoke-direct/range {v0 .. v13}, Lcom/multitrack/app/audio/dfn3/Dfn3;->runSegment([F[FIIIIZLcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;[F[FII)Lkotlin/Pair;

    move-result-object v7

    .line 255
    .local v7, "g":Lkotlin/Pair;
    invoke-virtual {v7}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    add-double v16, v16, v0

    .line 256
    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    move-wide/from16 v2, v21

    .end local v21    # "gainCnt":J
    .local v2, "gainCnt":J
    add-long v21, v2, v0

    .line 261
    .end local v2    # "gainCnt":J
    .restart local v21    # "gainCnt":J
    mul-int/lit16 v6, v15, 0x1e0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v3, v36

    move/from16 v4, v28

    move/from16 v5, v30

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/audio/dfn3/Dfn3;->storeRange([FI[FIII)V

    .line 262
    mul-int/lit16 v6, v15, 0x1e0

    move-object/from16 v1, p2

    move-object/from16 v3, v33

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/audio/dfn3/Dfn3;->storeRange([FI[FIII)V

    move-object/from16 v0, v27

    move-object/from16 v1, v29

    move/from16 v2, v31

    goto :goto_a

    .line 240
    .end local v14    # "frames":I
    .end local v15    # "segFrom":I
    .end local v18    # "capTo":I
    .end local v19    # "segTo":I
    .end local v24    # "sFrom":I
    .end local v27    # "headL":[F
    .end local v31    # "headFrom":I
    .end local v32    # "n48":I
    .end local v33    # "dstR":[F
    .end local v34    # "srcL":[F
    .end local v35    # "totalFrames":I
    .end local v36    # "dstL":[F
    .end local v37    # "nextFrom":I
    .local v0, "headL":[F
    .local v1, "headR":[F
    .restart local v3    # "sTo":I
    .restart local v5    # "n48":I
    .restart local v6    # "segTo":I
    .local v7, "segFrom":I
    .local v8, "oFrom":I
    .local v9, "oTo":I
    .restart local v10    # "sFrom":I
    .restart local v11    # "srcL":[F
    .local v23, "frames":I
    .restart local v25    # "totalFrames":I
    .local v28, "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .local v29, "headFrom":I
    .local v30, "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    :cond_b
    move/from16 v32, v5

    move/from16 v19, v6

    move v15, v7

    move/from16 v24, v10

    move-object/from16 v34, v11

    move/from16 v14, v23

    move/from16 v35, v25

    const/16 v20, 0x1

    const/16 v25, 0x0

    move/from16 v23, v3

    move-wide/from16 v2, v21

    move-object/from16 v38, v28

    move/from16 v28, v8

    move-object/from16 v8, v38

    move-object/from16 v39, v30

    move/from16 v30, v9

    move-object/from16 v9, v39

    .end local v3    # "sTo":I
    .end local v5    # "n48":I
    .end local v6    # "segTo":I
    .end local v7    # "segFrom":I
    .end local v10    # "sFrom":I
    .end local v11    # "srcL":[F
    .end local v21    # "gainCnt":J
    .end local v25    # "totalFrames":I
    .restart local v2    # "gainCnt":J
    .local v8, "stL":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .local v9, "stR":Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
    .restart local v14    # "frames":I
    .restart local v15    # "segFrom":I
    .restart local v19    # "segTo":I
    .local v23, "sTo":I
    .restart local v24    # "sFrom":I
    .local v28, "oFrom":I
    .local v30, "oTo":I
    .restart local v32    # "n48":I
    .restart local v34    # "srcL":[F
    .restart local v35    # "totalFrames":I
    goto :goto_9

    .line 222
    .end local v14    # "frames":I
    .end local v15    # "segFrom":I
    .end local v19    # "segTo":I
    .end local v24    # "sFrom":I
    .end local v26    # "srcR":[F
    .end local v28    # "oFrom":I
    .end local v29    # "headFrom":I
    .end local v30    # "oTo":I
    .end local v32    # "n48":I
    .end local v34    # "srcL":[F
    .end local v35    # "totalFrames":I
    .local v2, "headFrom":I
    .restart local v3    # "sTo":I
    .restart local v5    # "n48":I
    .restart local v6    # "segTo":I
    .restart local v7    # "segFrom":I
    .restart local v10    # "sFrom":I
    .restart local v21    # "gainCnt":J
    .local v23, "frames":I
    .restart local v25    # "totalFrames":I
    :cond_c
    move/from16 v29, v2

    move/from16 v32, v5

    move/from16 v19, v6

    move v15, v7

    move/from16 v24, v10

    move/from16 v14, v23

    move/from16 v35, v25

    const/16 v20, 0x1

    const/16 v25, 0x0

    move/from16 v23, v3

    move-wide/from16 v2, v21

    .line 265
    .end local v3    # "sTo":I
    .end local v5    # "n48":I
    .end local v6    # "segTo":I
    .end local v7    # "segFrom":I
    .end local v10    # "sFrom":I
    .end local v21    # "gainCnt":J
    .end local v25    # "totalFrames":I
    .local v2, "gainCnt":J
    .restart local v14    # "frames":I
    .restart local v15    # "segFrom":I
    .restart local v19    # "segTo":I
    .local v23, "sTo":I
    .restart local v24    # "sFrom":I
    .restart local v29    # "headFrom":I
    .restart local v32    # "n48":I
    .restart local v35    # "totalFrames":I
    :goto_9
    move-wide/from16 v21, v2

    move/from16 v2, v29

    .end local v29    # "headFrom":I
    .local v2, "headFrom":I
    .restart local v21    # "gainCnt":J
    :goto_a
    move/from16 v3, v19

    .end local v19    # "segTo":I
    .local v3, "segTo":I
    sub-int v6, v3, v15

    add-int v4, v14, v6

    .line 266
    .end local v14    # "frames":I
    .local v4, "frames":I
    move-object/from16 v5, p4

    if-eqz v5, :cond_d

    int-to-float v6, v3

    move/from16 v7, v35

    .end local v35    # "totalFrames":I
    .local v7, "totalFrames":I
    int-to-float v10, v7

    div-float/2addr v6, v10

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-static {v6, v11, v10}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-interface {v5, v6}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .end local v7    # "totalFrames":I
    .restart local v35    # "totalFrames":I
    :cond_d
    move/from16 v7, v35

    const/4 v11, 0x0

    .line 267
    .end local v35    # "totalFrames":I
    .restart local v7    # "totalFrames":I
    :goto_b
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move/from16 v12, p3

    move v10, v11

    move/from16 v6, v20

    move-object v11, v5

    move/from16 v5, v32

    move/from16 v38, v7

    move v7, v3

    move v3, v4

    move/from16 v4, v38

    .end local v15    # "segFrom":I
    .end local v23    # "sTo":I
    .end local v24    # "sFrom":I
    .local v3, "segFrom":I
    goto/16 :goto_1

    .line 270
    .end local v32    # "n48":I
    .local v3, "frames":I
    .local v4, "totalFrames":I
    .restart local v5    # "n48":I
    .local v7, "segFrom":I
    :cond_e
    move/from16 v29, v2

    move v14, v3

    move/from16 v32, v5

    move v15, v7

    move-object v5, v11

    move-wide/from16 v2, v21

    const/high16 v10, 0x3f800000    # 1.0f

    move v7, v4

    .end local v3    # "frames":I
    .end local v4    # "totalFrames":I
    .end local v5    # "n48":I
    .end local v21    # "gainCnt":J
    .local v2, "gainCnt":J
    .local v7, "totalFrames":I
    .restart local v14    # "frames":I
    .restart local v15    # "segFrom":I
    .restart local v29    # "headFrom":I
    .restart local v32    # "n48":I
    const-wide/16 v11, 0x0

    cmp-long v4, v2, v11

    if-lez v4, :cond_f

    long-to-double v10, v2

    div-double v10, v16, v10

    double-to-float v6, v10

    goto :goto_c

    :cond_f
    move v6, v10

    :goto_c
    move v4, v6

    .line 271
    .local v4, "avgGain":F
    const v6, 0x358637bd    # 1.0E-6f

    cmpg-float v6, v4, v6

    if-gtz v6, :cond_10

    const/high16 v6, -0x3d900000    # -60.0f

    goto :goto_d

    :cond_10
    float-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->log10(D)D

    move-result-wide v10

    double-to-float v6, v10

    const/high16 v10, 0x41a00000    # 20.0f

    mul-float/2addr v6, v10

    .line 272
    .local v6, "dropDb":F
    :goto_d
    new-instance v10, Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;

    invoke-direct {v10, v14, v6}, Lcom/multitrack/app/audio/dfn3/Dfn3$Stats;-><init>(IF)V

    return-object v10
.end method
