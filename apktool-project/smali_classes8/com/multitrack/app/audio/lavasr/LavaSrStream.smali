.class public final Lcom/multitrack/app/audio/lavasr/LavaSrStream;
.super Ljava/lang/Object;
.source "LavaSrStream.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;,
        Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLavaSrStream.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LavaSrStream.kt\ncom/multitrack/app/audio/lavasr/LavaSrStream\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,425:1\n13309#2,2:426\n13309#2,2:428\n13309#2,2:430\n1#3:432\n*S KotlinDebug\n*F\n+ 1 LavaSrStream.kt\ncom/multitrack/app/audio/lavasr/LavaSrStream\n*L\n122#1:426,2\n123#1:428,2\n124#1:430,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000t\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u000c\n\u0002\u0010\u0006\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0007\n\u0002\u0008\r\u0008\u0007\u0018\u0000 S2\u00020\u0001:\u0002RSB%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u001c\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000b0;2\u0006\u0010<\u001a\u00020\u0008H\u0002J\u0008\u0010=\u001a\u00020>H\u0002J.\u0010?\u001a\u00020>2\u0006\u0010@\u001a\u00020\u000b2\u0006\u0010A\u001a\u00020\u000b2\u0006\u0010B\u001a\u00020\u00082\u0006\u0010C\u001a\u00020\u000b2\u0006\u0010D\u001a\u00020\u000bJ\u0018\u0010E\u001a\u00020>2\u0006\u0010F\u001a\u00020G2\u0006\u0010H\u001a\u00020GH\u0002J\u0006\u0010I\u001a\u00020>J\u0008\u0010J\u001a\u00020>H\u0002J\u0010\u0010K\u001a\u00020G2\u0006\u0010L\u001a\u00020\u000eH\u0002J\u0010\u0010M\u001a\u00020G2\u0006\u0010L\u001a\u00020\u000eH\u0002J\u0010\u0010N\u001a\u00020G2\u0006\u0010L\u001a\u00020\u000eH\u0002J \u0010O\u001a\u00020>2\u0006\u0010P\u001a\u00020\u000b2\u0006\u0010Q\u001a\u00020\u000b2\u0006\u0010<\u001a\u00020\u0008H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u000e\u0010\u0017\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\u001a\u001a\u0004\u0018\u00010\u00192\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0016\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u0016\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u000e\u0010\u001f\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\"R$\u0010$\u001a\u0004\u0018\u00010#2\u0008\u0010\u0018\u001a\u0004\u0018\u00010#@BX\u0086\u000e\u00a2\u0006\n\n\u0002\u0010\'\u001a\u0004\u0008%\u0010&R\u000e\u0010(\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u000200X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u000200X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006T"
    }
    d2 = {
        "Lcom/multitrack/app/audio/lavasr/LavaSrStream;",
        "",
        "env",
        "Lai/onnxruntime/OrtEnvironment;",
        "backbone",
        "Lai/onnxruntime/OrtSession;",
        "head",
        "sampleRate",
        "",
        "(Lai/onnxruntime/OrtEnvironment;Lai/onnxruntime/OrtSession;Lai/onnxruntime/OrtSession;I)V",
        "carry",
        "",
        "carryEnv",
        "consumed",
        "",
        "envSum",
        "fft",
        "Lcom/multitrack/app/audio/Fft;",
        "frameIndex",
        "hpL",
        "",
        "Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;",
        "[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;",
        "im",
        "<set-?>",
        "",
        "lastError",
        "getLastError",
        "()Ljava/lang/String;",
        "lpL",
        "lpR",
        "mag",
        "melBlock",
        "melFb",
        "[[F",
        "",
        "narrowband",
        "getNarrowband",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "ola",
        "outQL",
        "outQMask",
        "outQR",
        "outQRead",
        "outQWrite",
        "probeFrames",
        "probeHigh",
        "",
        "probeLow",
        "pushed",
        "re",
        "ringL",
        "ringM",
        "ringMask",
        "ringR",
        "window",
        "windowSq",
        "infer",
        "Lkotlin/Pair;",
        "t",
        "probe",
        "",
        "process",
        "left",
        "right",
        "n",
        "dstL",
        "dstR",
        "pushOut",
        "l",
        "",
        "r",
        "reset",
        "runBlock",
        "sampleAt",
        "i",
        "sampleAtL",
        "sampleAtR",
        "synthesize",
        "real",
        "imag",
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

.field public static final BLOCK_FRAMES:I = 0x10

.field public static final BLOCK_LEN:I = 0x2000

.field public static final Companion:Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;

.field public static final FMAX:F = 8000.0f

.field public static final HOP:I = 0x200

.field public static final MEL_SR:I = 0xac44

.field public static final N_FFT:I = 0x800

.field public static final N_MELS:I = 0x50

.field public static final OUT_Q:I = 0x8000

.field public static final PAD:I = 0x300

.field public static final RING:I = 0x10000


# instance fields
.field private final backbone:Lai/onnxruntime/OrtSession;

.field private final carry:[F

.field private final carryEnv:[F

.field private consumed:J

.field private final env:Lai/onnxruntime/OrtEnvironment;

.field private final envSum:[F

.field private final fft:Lcom/multitrack/app/audio/Fft;

.field private frameIndex:I

.field private final head:Lai/onnxruntime/OrtSession;

.field private final hpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

.field private final im:[F

.field private lastError:Ljava/lang/String;

.field private final lpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

.field private final lpR:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

.field private final mag:[F

.field private final melBlock:[F

.field private final melFb:[[F

.field private narrowband:Ljava/lang/Boolean;

.field private final ola:[F

.field private final outQL:[F

.field private final outQMask:I

.field private final outQR:[F

.field private outQRead:J

.field private outQWrite:J

.field private probeFrames:I

.field private probeHigh:D

.field private probeLow:D

.field private pushed:J

.field private final re:[F

.field private final ringL:[F

.field private final ringM:[F

.field private final ringMask:I

.field private final ringR:[F

.field private final sampleRate:I

.field private final window:[F

.field private final windowSq:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->Companion:Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->$stable:I

    return-void
.end method

.method public constructor <init>(Lai/onnxruntime/OrtEnvironment;Lai/onnxruntime/OrtSession;Lai/onnxruntime/OrtSession;I)V
    .locals 57

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "env"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "backbone"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "head"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->env:Lai/onnxruntime/OrtEnvironment;

    iput-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->backbone:Lai/onnxruntime/OrtSession;

    iput-object v3, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->head:Lai/onnxruntime/OrtSession;

    move/from16 v4, p4

    iput v4, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleRate:I

    new-instance v5, Lcom/multitrack/app/audio/Fft;

    const/16 v6, 0x800

    invoke-direct {v5, v6}, Lcom/multitrack/app/audio/Fft;-><init>(I)V

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->fft:Lcom/multitrack/app/audio/Fft;

    new-array v5, v6, [F

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_0

    const-wide v9, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v11, v8

    mul-double/2addr v11, v9

    int-to-double v9, v6

    div-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v9, v11

    sub-double/2addr v11, v9

    double-to-float v9, v11

    aput v9, v5, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->window:[F

    new-array v5, v6, [F

    move v8, v7

    :goto_1
    if-ge v8, v6, :cond_1

    iget-object v9, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->window:[F

    aget v9, v9, v8

    iget-object v10, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->window:[F

    aget v10, v10, v8

    mul-float/2addr v9, v10

    aput v9, v5, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->windowSq:[F

    sget-object v9, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->Companion:Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;

    const/4 v13, 0x0

    const/high16 v14, 0x45fa0000    # 8000.0f

    const v10, 0xac44

    const/16 v11, 0x800

    const/16 v12, 0x50

    invoke-virtual/range {v9 .. v14}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;->buildMelFilterbank(IIIFF)[[F

    move-result-object v5

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->melFb:[[F

    const v5, 0xffff

    iput v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringMask:I

    const/high16 v5, 0x10000

    new-array v8, v5, [F

    iput-object v8, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringL:[F

    new-array v8, v5, [F

    iput-object v8, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringR:[F

    new-array v5, v5, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringM:[F

    const v5, 0x8000

    new-array v8, v5, [F

    iput-object v8, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQL:[F

    new-array v5, v5, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQR:[F

    const/16 v5, 0x7fff

    iput v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQMask:I

    new-array v5, v6, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    new-array v5, v6, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    const/16 v5, 0x401

    new-array v5, v5, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->mag:[F

    const/16 v5, 0x500

    new-array v5, v5, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->melBlock:[F

    const/16 v5, 0x2800

    new-array v8, v5, [F

    iput-object v8, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ola:[F

    new-array v5, v5, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->envSum:[F

    new-array v5, v6, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carry:[F

    new-array v5, v6, [F

    iput-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carryEnv:[F

    const/4 v5, 0x2

    new-array v6, v5, [Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    move v8, v7

    :goto_2
    if-ge v8, v5, :cond_2

    new-instance v9, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    invoke-direct {v9}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;-><init>()V

    aput-object v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    iput-object v6, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    new-array v6, v5, [Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    move v8, v7

    :goto_3
    if-ge v8, v5, :cond_3

    new-instance v9, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    invoke-direct {v9}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;-><init>()V

    aput-object v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_3
    iput-object v6, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpR:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    new-array v6, v5, [Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    :goto_4
    if-ge v7, v5, :cond_4

    new-instance v8, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    invoke-direct {v8}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;-><init>()V

    aput-object v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_4
    iput-object v6, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->hpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    nop

    iget v6, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleRate:I

    int-to-double v6, v6

    const-wide v8, 0x40d88b2f704a9409L    # 25132.741228718343

    div-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    const/4 v12, 0x0

    :goto_5
    if-ge v12, v5, :cond_6

    if-nez v12, :cond_5

    const-wide v13, 0x3fe1517a7bc720bbL    # 0.5411961

    goto :goto_6

    :cond_5
    const-wide v13, 0x3ff4e7ae8ff5d6dcL    # 1.30656296

    :goto_6
    const-wide/high16 v15, 0x4000000000000000L    # 2.0

    mul-double v17, v13, v15

    div-double v17, v10, v17

    const/4 v5, 0x1

    int-to-double v1, v5

    add-double v53, v1, v17

    move-wide/from16 v47, v53

    move-wide/from16 v30, v53

    sub-double v19, v1, v6

    div-double v55, v19, v15

    move-wide/from16 v24, v55

    move-wide/from16 v20, v55

    move-wide/from16 v22, v55

    iget-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    aget-object v19, v5, v12

    const/4 v5, -0x2

    int-to-double v3, v5

    mul-double v26, v3, v6

    sub-double v28, v1, v6

    mul-double v32, v3, v6

    sub-double v34, v1, v17

    invoke-virtual/range {v19 .. v35}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->set(DDDDDDDD)V

    add-double v19, v1, v6

    div-double v19, v19, v15

    move-wide/from16 v41, v19

    move-wide/from16 v37, v19

    iget-object v5, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->hpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    aget-object v36, v5, v12

    mul-double v39, v3, v19

    mul-double v43, v3, v6

    sub-double v45, v1, v6

    mul-double v49, v3, v6

    sub-double v51, v1, v17

    invoke-virtual/range {v36 .. v52}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->set(DDDDDDDD)V

    iget-object v1, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpR:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    aget-object v1, v1, v12

    iget-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    aget-object v2, v2, v12

    invoke-virtual {v1, v2}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->copyFrom(Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;)V

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    const/4 v5, 0x2

    goto :goto_5

    :cond_6
    nop

    return-void
.end method

.method private final infer(I)Lkotlin/Pair;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lkotlin/Pair<",
            "[F[F>;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v2, p1

    const-string v0, "getInputNames(...)"

    const-string v3, "null cannot be cast to non-null type ai.onnxruntime.OnnxTensor"

    iget-object v4, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->env:Lai/onnxruntime/OrtEnvironment;

    iget-object v5, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->melBlock:[F

    mul-int/lit8 v6, v2, 0x50

    const/4 v7, 0x0

    invoke-static {v5, v7, v6}, Ljava/nio/FloatBuffer;->wrap([FII)Ljava/nio/FloatBuffer;

    move-result-object v5

    int-to-long v8, v2

    const/4 v6, 0x3

    new-array v10, v6, [J

    const-wide/16 v11, 0x1

    aput-wide v11, v10, v7

    const/4 v13, 0x1

    const-wide/16 v14, 0x50

    aput-wide v14, v10, v13

    const/4 v14, 0x2

    aput-wide v8, v10, v14

    invoke-static {v4, v5, v10}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v4

    check-cast v4, Ljava/lang/AutoCloseable;

    :try_start_0
    move-object v5, v4

    check-cast v5, Lai/onnxruntime/OnnxTensor;

    const/4 v8, 0x0

    new-instance v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v9}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iget-object v10, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->backbone:Lai/onnxruntime/OrtSession;

    iget-object v15, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->backbone:Lai/onnxruntime/OrtSession;

    invoke-virtual {v15}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v15

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Ljava/lang/Iterable;

    invoke-static {v15}, Lkotlin/collections/CollectionsKt;->first(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v15

    invoke-static {v15}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v15

    invoke-virtual {v10, v15}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v10

    check-cast v10, Ljava/lang/AutoCloseable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    move-object v15, v10

    check-cast v15, Lai/onnxruntime/OrtSession$Result;

    const/16 v16, 0x0

    invoke-virtual {v15, v7}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v14

    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lai/onnxruntime/OnnxTensor;

    invoke-virtual {v14}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v13

    new-array v13, v13, [F

    move-object/from16 v19, v13

    const/16 v20, 0x0

    move-object/from16 v7, v19

    invoke-virtual {v14, v7}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    iput-object v13, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    nop

    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v7, 0x0

    :try_start_2
    invoke-static {v10, v7}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    iget-object v10, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->env:Lai/onnxruntime/OrtEnvironment;

    iget-object v13, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v13, [F

    invoke-static {v13}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v13

    int-to-long v14, v2

    new-array v6, v6, [J

    const/16 v16, 0x0

    aput-wide v11, v6, v16

    const/4 v11, 0x1

    aput-wide v14, v6, v11

    const-wide/16 v11, 0x200

    const/4 v14, 0x2

    aput-wide v11, v6, v14

    invoke-static {v10, v13, v6}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v6

    check-cast v6, Ljava/lang/AutoCloseable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :try_start_3
    move-object v10, v6

    check-cast v10, Lai/onnxruntime/OnnxTensor;

    const/4 v11, 0x0

    iget-object v12, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->head:Lai/onnxruntime/OrtSession;

    iget-object v13, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->head:Lai/onnxruntime/OrtSession;

    invoke-virtual {v13}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v13

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Ljava/lang/Iterable;

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->first(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v12, v0}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/lang/AutoCloseable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    move-object v0, v12

    check-cast v0, Lai/onnxruntime/OrtSession$Result;

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual {v0, v14}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v14

    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lai/onnxruntime/OnnxTensor;

    invoke-virtual {v14}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v15

    new-array v15, v15, [F

    move-object/from16 v16, v15

    const/16 v17, 0x0

    move-object/from16 v7, v16

    invoke-virtual {v14, v7}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    move-object v7, v15

    const/4 v15, 0x1

    invoke-virtual {v0, v15}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v15

    invoke-static {v15, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Lai/onnxruntime/OnnxTensor;

    invoke-virtual {v15}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v15

    new-array v15, v15, [F

    move-object/from16 v16, v15

    const/16 v17, 0x0

    move-object/from16 v18, v0

    move-object/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    move-object v0, v15

    invoke-static {v7, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v15
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/4 v0, 0x0

    :try_start_5
    invoke-static {v12, v0}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-static {v6, v0}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    invoke-static {v4, v0}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v15

    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_7
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception v0

    move-object v7, v0

    :try_start_8
    invoke-static {v12, v3}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_9
    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception v0

    move-object v7, v0

    :try_start_a
    invoke-static {v6, v3}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v7
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :catchall_4
    move-exception v0

    move-object v3, v0

    :try_start_b
    throw v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :catchall_5
    move-exception v0

    move-object v6, v0

    :try_start_c
    invoke-static {v10, v3}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v6
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_6
    move-exception v0

    move-object v3, v0

    :try_start_d
    throw v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    :catchall_7
    move-exception v0

    move-object v5, v0

    invoke-static {v4, v3}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v5
.end method

.method private final probe()V
    .locals 14

    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->narrowband:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleRate:I

    int-to-double v0, v0

    const/16 v2, 0x800

    int-to-double v2, v2

    div-double/2addr v0, v2

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0x400

    if-ge v6, v7, :cond_3

    int-to-double v7, v6

    mul-double/2addr v7, v0

    iget-object v9, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->mag:[F

    aget v9, v9, v6

    iget-object v10, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->mag:[F

    aget v10, v10, v6

    mul-float/2addr v9, v10

    float-to-double v9, v9

    const-wide v11, 0x40af400000000000L    # 4000.0

    cmpl-double v11, v7, v11

    if-ltz v11, :cond_1

    const-wide v11, 0x40bf400000000000L    # 8000.0

    cmpg-double v11, v7, v11

    if-gez v11, :cond_1

    add-double/2addr v2, v9

    goto :goto_1

    :cond_1
    const-wide v11, 0x40c1940000000000L    # 9000.0

    cmpl-double v11, v7, v11

    if-ltz v11, :cond_2

    const-wide v11, 0x40cf400000000000L    # 16000.0

    cmpg-double v11, v7, v11

    if-gez v11, :cond_2

    add-double/2addr v4, v9

    :cond_2
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    iget-wide v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeLow:D

    add-double/2addr v6, v2

    iput-wide v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeLow:D

    iget-wide v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeHigh:D

    add-double/2addr v6, v4

    iput-wide v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeHigh:D

    iget v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeFrames:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    iput v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeFrames:I

    iget v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeFrames:I

    const/16 v8, 0x2f

    if-lt v6, v8, :cond_5

    iget-wide v8, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeHigh:D

    const-wide v10, 0x3d719799812dea11L    # 1.0E-12

    add-double/2addr v8, v10

    iget-wide v12, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probeLow:D

    add-double/2addr v12, v10

    div-double/2addr v8, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->log10(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    mul-double/2addr v8, v10

    const-wide/high16 v10, -0x3fca000000000000L    # -22.0

    cmpg-double v6, v8, v10

    if-gez v6, :cond_4

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->narrowband:Ljava/lang/Boolean;

    :cond_5
    return-void
.end method

.method private final pushOut(FF)V
    .locals 5

    iget-wide v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQWrite:J

    iget v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQMask:I

    int-to-long v2, v2

    and-long/2addr v0, v2

    long-to-int v0, v0

    iget-object v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQL:[F

    aput p1, v1, v0

    iget-object v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQR:[F

    aput p2, v1, v0

    iget-wide v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQWrite:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQWrite:J

    return-void
.end method

.method private final runBlock()V
    .locals 17

    move-object/from16 v1, p0

    iget-wide v2, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    # 4.2.0：后台整块旁路 LavaSR（STFT/Mel/ONNX 全跳过），保持 outQ 时序直通原始 PCM
    invoke-static {}, Lcom/cyril/app/CyrPlaybackPerf;->skipAiInference()Z

    move-result v0

    if-eqz v0, :cond_cyr_ai_run

    const/16 v7, 0x2000

    const/4 v0, 0x0

    :goto_cyr_bg_loop
    if-ge v0, v7, :cond_cyr_bg_done

    int-to-long v8, v0

    add-long/2addr v8, v2

    const/16 v5, 0x300

    int-to-long v10, v5

    sub-long/2addr v8, v10

    invoke-direct {v1, v8, v9}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleAtL(J)F

    move-result v10

    invoke-direct {v1, v8, v9}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleAtR(J)F

    move-result v11

    invoke-direct {v1, v10, v11}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushOut(FF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_cyr_bg_loop

    :cond_cyr_bg_done
    iget-wide v8, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    int-to-long v10, v7

    add-long/2addr v8, v10

    iput-wide v8, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    return-void

    :cond_cyr_ai_run
    const/16 v4, 0x10

    iget-object v0, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->narrowband:Ljava/lang/Boolean;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const/16 v6, 0x300

    if-eqz v0, :cond_5

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v4, :cond_4

    int-to-long v8, v7

    const/16 v10, 0x200

    int-to-long v10, v10

    mul-long/2addr v8, v10

    add-long/2addr v8, v2

    int-to-long v10, v6

    sub-long/2addr v8, v10

    const/4 v10, 0x0

    :goto_1
    const/16 v11, 0x800

    if-ge v10, v11, :cond_0

    int-to-long v11, v10

    add-long/2addr v11, v8

    invoke-direct {v1, v11, v12}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleAt(J)F

    move-result v11

    iget-object v12, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    iget-object v13, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->window:[F

    aget v13, v13, v10

    mul-float/2addr v13, v11

    aput v13, v12, v10

    iget-object v12, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    const/4 v13, 0x0

    aput v13, v12, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_0
    iget-object v10, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v11, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    iget-object v12, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    invoke-virtual {v10, v11, v12}, Lcom/multitrack/app/audio/Fft;->forward([F[F)V

    const/4 v10, 0x0

    :goto_2
    const/16 v11, 0x401

    if-ge v10, v11, :cond_1

    iget-object v11, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->mag:[F

    iget-object v12, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    aget v12, v12, v10

    iget-object v13, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    aget v13, v13, v10

    mul-float/2addr v12, v13

    iget-object v13, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    aget v13, v13, v10

    iget-object v14, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    aget v14, v14, v10

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v12, v12

    aput v12, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->probe()V

    const/4 v10, 0x0

    :goto_3
    const/16 v12, 0x50

    if-ge v10, v12, :cond_3

    const/4 v12, 0x0

    iget-object v13, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->melFb:[[F

    aget-object v13, v13, v10

    const/4 v14, 0x0

    :goto_4
    if-ge v14, v11, :cond_2

    aget v15, v13, v14

    iget-object v11, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->mag:[F

    aget v11, v11, v14

    mul-float/2addr v15, v11

    add-float/2addr v12, v15

    add-int/lit8 v14, v14, 0x1

    const/16 v11, 0x401

    goto :goto_4

    :cond_2
    iget-object v11, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->melBlock:[F

    mul-int v14, v10, v4

    add-int/2addr v14, v7

    const v15, 0x3727c5ac    # 1.0E-5f

    invoke-static {v12, v15}, Ljava/lang/Math;->max(FF)F

    move-result v15

    move/from16 v16, v7

    float-to-double v6, v15

    invoke-static {v6, v7}, Ljava/lang/Math;->log(D)D

    move-result-wide v6

    double-to-float v6, v6

    aput v6, v11, v14

    add-int/lit8 v10, v10, 0x1

    move/from16 v7, v16

    const/16 v6, 0x300

    const/16 v11, 0x401

    goto :goto_3

    :cond_3
    move/from16 v16, v7

    add-int/lit8 v7, v16, 0x1

    const/16 v6, 0x300

    goto/16 :goto_0

    :cond_4
    move/from16 v16, v7

    iget-object v6, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->narrowband:Ljava/lang/Boolean;

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    move v0, v6

    goto :goto_5

    :cond_5
    move v6, v0

    :goto_5
    const/16 v7, 0x2000

    # 4.1.7：后台检测到 AI 推理超出实时预算后，按同样的 outQ 时序直通原始 PCM（不跳时间轴）
    invoke-static {}, Lcom/cyril/app/CyrPlaybackPerf;->skipAiInference()Z
    move-result v8
    if-nez v8, :cond_7

    if-eqz v6, :cond_7

    # 4.1.7：记录后台 AI 推理块耗时，供自适应降载/自动恢复判断
    invoke-static {}, Lcom/cyril/app/CyrPlaybackPerf;->aiBlockBegin()V

    nop

    :try_start_0
    invoke-direct {v1, v4}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->infer(I)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [F

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    invoke-direct {v1, v8, v0, v4}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->synthesize([F[FI)V

    iget-wide v9, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    int-to-long v11, v7

    add-long/2addr v9, v11

    iput-wide v9, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/cyril/app/CyrPlaybackPerf;->aiBlockEnd()V
    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_6

    const-string v9, ""

    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ": "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lastError:Ljava/lang/String;

    iput-object v5, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->narrowband:Ljava/lang/Boolean;

    :cond_7
    const/4 v0, 0x0

    :goto_6
    if-ge v0, v7, :cond_8

    int-to-long v8, v0

    add-long/2addr v8, v2

    const/16 v5, 0x300

    int-to-long v10, v5

    sub-long/2addr v8, v10

    invoke-direct {v1, v8, v9}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleAtL(J)F

    move-result v10

    invoke-direct {v1, v8, v9}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleAtR(J)F

    move-result v11

    invoke-direct {v1, v10, v11}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushOut(FF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_8
    iget-wide v8, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    int-to-long v10, v7

    add-long/2addr v8, v10

    iput-wide v8, v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    return-void
.end method

.method private final sampleAt(J)F
    .locals 6

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    :cond_0
    const-wide/16 v2, 0x300

    cmp-long v0, p1, v2

    const/16 v2, 0x300

    if-gez v0, :cond_2

    int-to-long v2, v2

    sub-long/2addr v2, p1

    iget-wide v4, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringM:[F

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringMask:I

    int-to-long v4, v1

    and-long/2addr v4, v2

    long-to-int v1, v4

    aget v1, v0, v1

    :cond_1
    return v1

    :cond_2
    int-to-long v2, v2

    sub-long v2, p1, v2

    iget-wide v4, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_3

    return v1

    :cond_3
    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringM:[F

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringMask:I

    int-to-long v4, v1

    and-long/2addr v4, v2

    long-to-int v1, v4

    aget v0, v0, v1

    return v0
.end method

.method private final sampleAtL(J)F
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    iget-wide v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringL:[F

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringMask:I

    int-to-long v1, v1

    and-long/2addr v1, p1

    long-to-int v1, v1

    aget v0, v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final sampleAtR(J)F
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    iget-wide v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringR:[F

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringMask:I

    int-to-long v1, v1

    and-long/2addr v1, p1

    long-to-int v1, v1

    aget v0, v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final synthesize([F[FI)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p3

    iget-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ola:[F

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([FF)V

    iget-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->envSum:[F

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([FF)V

    iget-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carry:[F

    iget-object v4, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ola:[F

    const/4 v5, 0x0

    const/16 v6, 0x800

    invoke-static {v2, v5, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carryEnv:[F

    iget-object v4, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->envSum:[F

    invoke-static {v2, v5, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v2, v1, :cond_5

    const/4 v7, 0x0

    :goto_1
    const/16 v8, 0x401

    if-ge v7, v8, :cond_2

    mul-int v8, v7, v1

    add-int/2addr v8, v2

    aget v8, p1, v8

    mul-int v9, v7, v1

    add-int/2addr v9, v2

    aget v9, p2, v9

    iget-object v10, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    aput v8, v10, v7

    iget-object v10, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    aput v9, v10, v7

    if-gt v4, v7, :cond_0

    const/16 v10, 0x400

    if-ge v7, v10, :cond_0

    move v10, v4

    goto :goto_2

    :cond_0
    move v10, v5

    :goto_2
    if-eqz v10, :cond_1

    iget-object v10, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    rsub-int v11, v7, 0x800

    aput v8, v10, v11

    iget-object v10, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    rsub-int v11, v7, 0x800

    neg-float v12, v9

    aput v12, v10, v11

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    iget-object v4, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->fft:Lcom/multitrack/app/audio/Fft;

    iget-object v7, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    iget-object v8, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->im:[F

    invoke-virtual {v4, v7, v8}, Lcom/multitrack/app/audio/Fft;->inverse([F[F)V

    mul-int/lit16 v4, v2, 0x200

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v6, :cond_4

    add-int v8, v4, v7

    iget-object v9, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ola:[F

    array-length v9, v9

    if-ge v8, v9, :cond_3

    iget-object v9, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ola:[F

    aget v10, v9, v8

    iget-object v11, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->re:[F

    aget v11, v11, v7

    iget-object v12, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->window:[F

    aget v12, v12, v7

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    aput v10, v9, v8

    iget-object v9, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->envSum:[F

    aget v10, v9, v8

    iget-object v11, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->windowSq:[F

    aget v11, v11, v7

    add-float/2addr v10, v11

    aput v10, v9, v8

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    iget-wide v7, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    const/4 v2, 0x0

    :goto_4
    const/16 v9, 0x2000

    if-ge v2, v9, :cond_8

    int-to-long v9, v2

    add-long/2addr v9, v7

    const/16 v11, 0x300

    int-to-long v11, v11

    sub-long/2addr v9, v11

    iget-object v11, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->envSum:[F

    aget v11, v11, v2

    const v12, 0x3a83126f    # 0.001f

    cmpl-float v11, v11, v12

    if-lez v11, :cond_6

    iget-object v11, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ola:[F

    aget v11, v11, v2

    iget-object v12, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->envSum:[F

    aget v12, v12, v2

    div-float/2addr v11, v12

    goto :goto_5

    :cond_6
    move v11, v3

    :goto_5
    iget-object v12, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    aget-object v12, v12, v5

    iget-object v13, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    aget-object v13, v13, v4

    invoke-virtual {v13, v11}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->process(F)F

    move-result v13

    invoke-virtual {v12, v13}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->process(F)F

    move-result v12

    iget-object v13, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->hpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    aget-object v13, v13, v5

    sub-float v14, v11, v12

    invoke-virtual {v13, v14}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->process(F)F

    move-result v13

    const-wide/16 v14, 0x0

    cmp-long v14, v9, v14

    if-gez v14, :cond_7

    invoke-direct {v0, v3, v3}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushOut(FF)V

    goto :goto_6

    :cond_7
    invoke-direct {v0, v9, v10}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleAtL(J)F

    move-result v14

    add-float/2addr v14, v13

    invoke-direct {v0, v9, v10}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->sampleAtR(J)F

    move-result v15

    add-float/2addr v15, v13

    invoke-direct {v0, v14, v15}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushOut(FF)V

    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_8
    iget-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ola:[F

    iget-object v3, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carry:[F

    invoke-static {v2, v9, v3, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->envSum:[F

    iget-object v3, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carryEnv:[F

    invoke-static {v2, v9, v3, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method


# virtual methods
.method public final getLastError()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final getNarrowband()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->narrowband:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final process([F[FI[F[F)V
    .locals 9

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dstL"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dstR"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    const-wide/16 v1, 0x1

    if-ge v0, p3, :cond_0

    iget-wide v3, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    iget v5, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringMask:I

    int-to-long v5, v5

    and-long/2addr v3, v5

    long-to-int v3, v3

    aget v4, p1, v0

    aget v5, p2, v0

    iget-object v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringL:[F

    aput v4, v6, v3

    iget-object v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringR:[F

    aput v5, v6, v3

    iget-object v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringM:[F

    add-float v7, v4, v5

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    aput v7, v6, v3

    iget-wide v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    add-long/2addr v6, v1

    iput-wide v6, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget-wide v3, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    iget-wide v5, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x2300

    cmp-long v0, v3, v5

    if-ltz v0, :cond_1

    invoke-direct {p0}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->runBlock()V

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_2
    if-ge v0, p3, :cond_3

    iget-wide v3, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQRead:J

    iget-wide v5, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQWrite:J

    cmp-long v3, v3, v5

    if-gez v3, :cond_2

    iget-wide v3, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQRead:J

    iget v5, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQMask:I

    int-to-long v5, v5

    and-long/2addr v3, v5

    long-to-int v3, v3

    iget-object v4, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQL:[F

    aget v4, v4, v3

    aput v4, p4, v0

    iget-object v4, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQR:[F

    aget v4, v4, v3

    aput v4, p5, v0

    iget-wide v4, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQRead:J

    add-long/2addr v4, v1

    iput-wide v4, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQRead:J

    goto :goto_3

    :cond_2
    const/4 v3, 0x0

    aput v3, p4, v0

    aput v3, p5, v0

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    iget-wide v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQWrite:J

    iget-wide v3, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQRead:J

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x8000

    cmp-long v1, v1, v3

    if-lez v1, :cond_4

    iget-wide v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQWrite:J

    const v3, 0x8000

    int-to-long v3, v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQRead:J

    :cond_4
    return-void
.end method

.method public final reset()V
    .locals 8

    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringL:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringR:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->ringM:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->pushed:J

    iput-wide v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->consumed:J

    iput-wide v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQWrite:J

    iput-wide v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->outQRead:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->frameIndex:I

    iget-object v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carry:[F

    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->carryEnv:[F

    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    const/4 v2, 0x0

    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    move-object v6, v5

    const/4 v7, 0x0

    invoke-virtual {v6}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->reset()V

    nop

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    nop

    iget-object v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lpR:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    const/4 v2, 0x0

    array-length v3, v1

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    move-object v6, v5

    const/4 v7, 0x0

    invoke-virtual {v6}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->reset()V

    nop

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    nop

    iget-object v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->hpL:[Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;

    const/4 v2, 0x0

    array-length v3, v1

    :goto_2
    if-ge v0, v3, :cond_2

    aget-object v4, v1, v0

    move-object v5, v4

    const/4 v6, 0x0

    invoke-virtual {v5}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->reset()V

    nop

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    nop

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->narrowband:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream;->lastError:Ljava/lang/String;

    return-void
.end method
