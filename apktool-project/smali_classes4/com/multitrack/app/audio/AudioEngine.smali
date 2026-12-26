.class public final Lcom/multitrack/app/audio/AudioEngine;
.super Ljava/lang/Object;
.source "AudioEngine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/AudioEngine$Companion;,
        Lcom/multitrack/app/audio/AudioEngine$MixResult;,
        Lcom/multitrack/app/audio/AudioEngine$PeakSlot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAudioEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AudioEngine.kt\ncom/multitrack/app/audio/AudioEngine\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,586:1\n1#2:587\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\n\n\u0002\u0008\u0015\n\u0002\u0018\u0002\n\u0002\u0008\r\u0008\u0007\u0018\u0000 o2\u00020\u0001:\u0003opqB\u0005\u00a2\u0006\u0002\u0010\u0002J0\u0010H\u001a\u00020/2\u0006\u0010I\u001a\u00020\u00062\u0006\u0010J\u001a\u00020\u00062\u0006\u0010K\u001a\u00020+2\u0006\u0010L\u001a\u00020+2\u0006\u0010M\u001a\u00020\u0006H\u0002J\u0010\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020\u0015H\u0002J\u0006\u0010Q\u001a\u00020/J\u0008\u0010R\u001a\u00020/H\u0002J\n\u0010S\u001a\u0004\u0018\u00010FH\u0002J\u0010\u0010T\u001a\u00020\u00152\u0006\u0010U\u001a\u00020\u0015H\u0002J\u0018\u0010V\u001a\u00020\u00062\u0006\u0010W\u001a\u00020+2\u0006\u0010X\u001a\u00020\u0006H\u0002J\u0006\u0010Y\u001a\u00020\u0006J\u0006\u0010Z\u001a\u00020\u0004J\u0006\u0010[\u001a\u00020/J\u0010\u0010\\\u001a\u00020/2\u0006\u0010]\u001a\u00020\u0006H\u0002J(\u0010^\u001a\u00020/2\u0006\u0010\u0012\u001a\u00020\u00062\u0006\u0010_\u001a\u00020\u00062\u0006\u0010`\u001a\u00020\u00152\u0006\u0010a\u001a\u00020\u0015H\u0002J\u0010\u0010b\u001a\u00020/2\u0006\u0010c\u001a\u00020FH\u0002J\u0008\u0010d\u001a\u0004\u0018\u00010eJ\u0006\u0010f\u001a\u00020/J\u000e\u0010g\u001a\u00020/2\u0006\u0010h\u001a\u00020\u0006J\u000e\u0010i\u001a\u00020/2\u0006\u0010P\u001a\u00020\u0004J \u0010X\u001a\u00020/2\u0006\u0010j\u001a\u00020\u00062\u0006\u0010k\u001a\u00020\u00042\u0008\u0008\u0002\u0010l\u001a\u00020\u0006J\u0006\u0010m\u001a\u00020/J\u0008\u0010n\u001a\u00020/H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001a\u0010\u000c\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\t\"\u0004\u0008\u000e\u0010\u000bR\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\u001a\u0010\u001a\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u0017\"\u0004\u0008\u001c\u0010\u0019R\u001a\u0010\u001d\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u0017\"\u0004\u0008\u001f\u0010\u0019R\u000e\u0010 \u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010!\u001a\u00020\"8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008%\u0010&\u001a\u0004\u0008#\u0010$R\u001a\u0010\'\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008(\u0010\u0017\"\u0004\u0008)\u0010\u0019R\u000e\u0010*\u001a\u00020+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010-\u001a\n\u0012\u0004\u0012\u00020/\u0018\u00010.X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00080\u00101\"\u0004\u00082\u00103R\u0016\u00104\u001a\u0008\u0012\u0004\u0012\u00020605X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00107R\u000e\u00108\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010;\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008<\u0010=\"\u0004\u0008>\u0010?R\u000e\u0010@\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010C\u001a\u0004\u0018\u00010DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010E\u001a\u0004\u0018\u00010FX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006r"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AudioEngine;",
        "",
        "()V",
        "blockEnded",
        "",
        "blockNext",
        "",
        "clipL",
        "getClipL",
        "()Z",
        "setClipL",
        "(Z)V",
        "clipR",
        "getClipR",
        "setClipR",
        "eqProcessor",
        "Lcom/multitrack/app/audio/ProQProcessor;",
        "exportEq",
        "fromFrame",
        "lastClipSeq",
        "levelDb",
        "",
        "getLevelDb",
        "()F",
        "setLevelDb",
        "(F)V",
        "levelDbL",
        "getLevelDbL",
        "setLevelDbL",
        "levelDbR",
        "getLevelDbR",
        "setLevelDbR",
        "loop",
        "mainHandler",
        "Landroid/os/Handler;",
        "getMainHandler",
        "()Landroid/os/Handler;",
        "mainHandler$delegate",
        "Lkotlin/Lazy;",
        "masterGain",
        "getMasterGain",
        "setMasterGain",
        "mixL",
        "",
        "mixR",
        "onStopped",
        "Lkotlin/Function0;",
        "",
        "getOnStopped",
        "()Lkotlin/jvm/functions/Function0;",
        "setOnStopped",
        "(Lkotlin/jvm/functions/Function0;)V",
        "peakRing",
        "",
        "Lcom/multitrack/app/audio/AudioEngine$PeakSlot;",
        "[Lcom/multitrack/app/audio/AudioEngine$PeakSlot;",
        "peakSeq",
        "peakSlot",
        "pendingSeek",
        "playheadFrame",
        "getPlayheadFrame",
        "()I",
        "setPlayheadFrame",
        "(I)V",
        "playing",
        "running",
        "stopAt",
        "thread",
        "Ljava/lang/Thread;",
        "track",
        "Landroid/media/AudioTrack;",
        "useFloatOut",
        "accumulate",
        "startFrame",
        "count",
        "outL",
        "outR",
        "offset",
        "clampS16",
        "",
        "v",
        "clearClip",
        "clearPeakRing",
        "createAudioTrack",
        "dbOf",
        "peak",
        "fillBlock",
        "out",
        "start",
        "getPosition",
        "isPlaying",
        "pause",
        "publishAudibleLevel",
        "pos",
        "recordPeak",
        "toFrame",
        "l",
        "r",
        "renderLoop",
        "at",
        "renderMix",
        "Lcom/multitrack/app/audio/AudioEngine$MixResult;",
        "resume",
        "seek",
        "frame",
        "setLoop",
        "from",
        "loopEnabled",
        "endAt",
        "stop",
        "stopRenderer",
        "Companion",
        "MixResult",
        "PeakSlot",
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

.field private static final BLOCK_FRAMES:I = 0x400

.field public static final Companion:Lcom/multitrack/app/audio/AudioEngine$Companion;

.field private static final METER_RELEASE_DB_PER_SEC:F = 22.0f

.field private static final OFFLINE_CHUNK:I = 0x2000

.field private static final RENDER_JOIN_MS:J = 0x12cL


# instance fields
.field private volatile blockEnded:Z

.field private blockNext:I

.field private volatile clipL:Z

.field private volatile clipR:Z

.field private final eqProcessor:Lcom/multitrack/app/audio/ProQProcessor;

.field private final exportEq:Lcom/multitrack/app/audio/ProQProcessor;

.field private volatile fromFrame:I

.field private lastClipSeq:I

.field private volatile levelDb:F

.field private volatile levelDbL:F

.field private volatile levelDbR:F

.field private volatile loop:Z

.field private final mainHandler$delegate:Lkotlin/Lazy;

.field private masterGain:F

.field private final mixL:[F

.field private final mixR:[F

.field private onStopped:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final peakRing:[Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

.field private peakSeq:I

.field private peakSlot:I

.field private volatile pendingSeek:I

.field private volatile playheadFrame:I

.field private volatile playing:Z

.field private volatile running:Z

.field private volatile stopAt:I

.field private volatile thread:Ljava/lang/Thread;

.field private volatile track:Landroid/media/AudioTrack;

.field private volatile useFloatOut:Z


# direct methods
.method public static synthetic $r8$lambda$Du95UhCMg9Au8OYp_RFXJX0HcsY(Lcom/multitrack/app/audio/AudioEngine;)V
    .locals 0

    invoke-static {p0}, Lcom/multitrack/app/audio/AudioEngine;->renderLoop$lambda$12(Lcom/multitrack/app/audio/AudioEngine;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lZ7okaYrw3k1kZ2B2FHuniM0IjA(Lcom/multitrack/app/audio/AudioEngine;Landroid/media/AudioTrack;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/audio/AudioEngine;->start$lambda$1(Lcom/multitrack/app/audio/AudioEngine;Landroid/media/AudioTrack;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/audio/AudioEngine$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/AudioEngine$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/audio/AudioEngine;->Companion:Lcom/multitrack/app/audio/AudioEngine$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/AudioEngine;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, -0x1

    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->stopAt:I

    .line 54
    const/high16 v1, -0x3d900000    # -60.0f

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    .line 56
    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    .line 57
    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    .line 72
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->pendingSeek:I

    .line 78
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->masterGain:F

    .line 84
    sget-object v1, Lcom/multitrack/app/audio/AudioEngine$mainHandler$2;->INSTANCE:Lcom/multitrack/app/audio/AudioEngine$mainHandler$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, p0, Lcom/multitrack/app/audio/AudioEngine;->mainHandler$delegate:Lkotlin/Lazy;

    .line 87
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/multitrack/app/audio/AudioEngine;->useFloatOut:Z

    .line 90
    new-instance v1, Lcom/multitrack/app/audio/ProQProcessor;

    invoke-direct {v1}, Lcom/multitrack/app/audio/ProQProcessor;-><init>()V

    iput-object v1, p0, Lcom/multitrack/app/audio/AudioEngine;->eqProcessor:Lcom/multitrack/app/audio/ProQProcessor;

    .line 92
    new-instance v1, Lcom/multitrack/app/audio/ProQProcessor;

    invoke-direct {v1}, Lcom/multitrack/app/audio/ProQProcessor;-><init>()V

    iput-object v1, p0, Lcom/multitrack/app/audio/AudioEngine;->exportEq:Lcom/multitrack/app/audio/ProQProcessor;

    .line 95
    const/16 v1, 0x400

    new-array v2, v1, [F

    iput-object v2, p0, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    .line 96
    new-array v1, v1, [F

    iput-object v1, p0, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    .line 120
    const/16 v1, 0x40

    new-array v2, v1, [Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    new-instance v4, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

    invoke-direct {v4}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;-><init>()V

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iput-object v2, p0, Lcom/multitrack/app/audio/AudioEngine;->peakRing:[Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

    .line 124
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->lastClipSeq:I

    invoke-static {p0}, Lcom/cyril/app/CyrFfmpeg;->setEngine(Ljava/lang/Object;)V

    .line 42
    return-void
.end method

.method private final accumulate(II[F[FI)V
    .locals 32
    .param p1, "startFrame"    # I
    .param p2, "count"    # I
    .param p3, "outL"    # [F
    .param p4, "outR"    # [F
    .param p5, "offset"    # I

    .line 468
    move/from16 v0, p1

    sget-object v1, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v1}, Lcom/multitrack/app/model/Project;->getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v1

    .line 469
    .local v1, "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_14

    if-gtz p2, :cond_0

    move-object/from16 v16, v1

    goto/16 :goto_9

    .line 470
    :cond_0
    const/4 v2, 0x0

    .line 471
    .local v2, "anySolo":Z
    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/model/Track;

    .line 472
    .local v4, "t":Lcom/multitrack/app/model/Track;
    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getSolo()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 473
    const/4 v2, 0x1

    .line 474
    nop

    .line 477
    .end local v4    # "t":Lcom/multitrack/app/model/Track;
    :cond_2
    move-object/from16 v3, p0

    iget v4, v3, Lcom/multitrack/app/audio/AudioEngine;->masterGain:F

    .line 478
    .local v4, "mg":F
    add-int v5, v0, p2

    .line 480
    .local v5, "blockEnd":I
    const/4 v6, 0x0

    .local v6, "ti":I
    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v7

    :goto_0
    if-ge v6, v7, :cond_13

    .line 481
    invoke-virtual {v1, v6}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/multitrack/app/model/Track;

    .line 482
    .local v8, "tr":Lcom/multitrack/app/model/Track;
    invoke-virtual {v8}, Lcom/multitrack/app/model/Track;->getMute()Z

    move-result v9

    if-nez v9, :cond_12

    .line 483
    if-eqz v2, :cond_4

    invoke-virtual {v8}, Lcom/multitrack/app/model/Track;->getSolo()Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_1

    :cond_3
    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    goto/16 :goto_8

    .line 484
    :cond_4
    :goto_1
    invoke-virtual {v8}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_11

    .line 486
    invoke-virtual {v8}, Lcom/multitrack/app/model/Track;->getVolume()F

    move-result v9

    .line 487
    .local v9, "vol":F
    const/4 v10, 0x0

    cmpg-float v10, v9, v10

    if-nez v10, :cond_5

    const/4 v10, 0x1

    goto :goto_2

    :cond_5
    const/4 v10, 0x0

    :goto_2
    if-nez v10, :cond_10

    .line 489
    const/4 v10, 0x0

    .local v10, "ci":I
    invoke-virtual {v8}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v11

    invoke-virtual {v11}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v11

    :goto_3
    if-ge v10, v11, :cond_f

    .line 490
    invoke-virtual {v8}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v12

    invoke-virtual {v12, v10}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/multitrack/app/model/Clip;

    .line 491
    .local v12, "c":Lcom/multitrack/app/model/Clip;
    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v13

    .line 492
    .local v13, "cs":I
    if-ge v13, v5, :cond_e

    .line 493
    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v14

    add-int/2addr v14, v13

    .line 494
    .local v14, "ce":I
    if-le v14, v0, :cond_d

    .line 495
    invoke-static {v0, v13}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 496
    .local v15, "a":I
    move-object/from16 v16, v1

    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .local v16, "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    invoke-static {v5, v14}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 497
    .local v1, "b":I
    if-le v1, v15, :cond_c

    .line 499
    move/from16 v17, v2

    .end local v2    # "anySolo":Z
    .local v17, "anySolo":Z
    sget-object v2, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v2

    if-nez v2, :cond_6

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    move/from16 v30, v9

    goto/16 :goto_7

    .line 500
    .local v2, "buf":Lcom/multitrack/app/audio/PcmBuffer;
    :cond_6
    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v3

    .line 501
    .local v3, "bl":[F
    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v18

    .line 502
    .local v18, "br":[F
    move/from16 v19, v5

    .end local v5    # "blockEnd":I
    .local v19, "blockEnd":I
    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v5

    move-object/from16 v20, v2

    .end local v2    # "buf":Lcom/multitrack/app/audio/PcmBuffer;
    .local v20, "buf":Lcom/multitrack/app/audio/PcmBuffer;
    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 507
    .local v2, "limit":I
    invoke-virtual {v8}, Lcom/multitrack/app/model/Track;->getPan()F

    move-result v5

    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getPan()F

    move-result v21

    add-float v5, v5, v21

    move/from16 v21, v7

    const/high16 v7, -0x40800000    # -1.0f

    move-object/from16 v22, v8

    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .local v22, "tr":Lcom/multitrack/app/model/Track;
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v5, v7, v8}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    invoke-static {v5}, Lcom/multitrack/app/audio/DspKt;->panBalance(F)Lcom/multitrack/app/audio/PanGain;

    move-result-object v5

    .line 508
    .local v5, "pg":Lcom/multitrack/app/audio/PanGain;
    invoke-virtual {v5}, Lcom/multitrack/app/audio/PanGain;->getL()F

    move-result v7

    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v8

    mul-float/2addr v7, v8

    mul-float/2addr v7, v9

    mul-float/2addr v7, v4

    .line 509
    .local v7, "gl":F
    invoke-virtual {v5}, Lcom/multitrack/app/audio/PanGain;->getR()F

    move-result v8

    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v23

    mul-float v8, v8, v23

    mul-float/2addr v8, v9

    mul-float/2addr v8, v4

    .line 510
    .local v8, "gr":F
    move/from16 v23, v4

    .end local v4    # "mg":F
    .local v23, "mg":F
    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getFadeIn()I

    move-result v4

    .line 511
    .local v4, "fadeIn":I
    move-object/from16 v24, v5

    .end local v5    # "pg":Lcom/multitrack/app/audio/PanGain;
    .local v24, "pg":Lcom/multitrack/app/audio/PanGain;
    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getFadeOut()I

    move-result v5

    .line 512
    .local v5, "fadeOut":I
    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v25

    .line 513
    .local v25, "len":I
    sub-int v26, p5, v0

    .line 515
    .local v26, "o":I
    move/from16 v27, v15

    move/from16 v0, v27

    .local v0, "g":I
    :goto_4
    if-ge v0, v1, :cond_b

    .line 516
    move/from16 v27, v1

    .end local v1    # "b":I
    .local v27, "b":I
    sub-int v1, v0, v13

    .line 517
    .local v1, "rel":I
    if-ge v1, v2, :cond_a

    .line 518
    const/high16 v28, 0x3f800000    # 1.0f

    .line 519
    .local v28, "env":F
    if-lez v4, :cond_7

    if-ge v1, v4, :cond_7

    move/from16 v29, v2

    .end local v2    # "limit":I
    .local v29, "limit":I
    int-to-float v2, v1

    move/from16 v30, v9

    .end local v9    # "vol":F
    .local v30, "vol":F
    int-to-float v9, v4

    div-float v28, v2, v9

    goto :goto_5

    .end local v29    # "limit":I
    .end local v30    # "vol":F
    .restart local v2    # "limit":I
    .restart local v9    # "vol":F
    :cond_7
    move/from16 v29, v2

    move/from16 v30, v9

    .line 520
    .end local v2    # "limit":I
    .end local v9    # "vol":F
    .restart local v29    # "limit":I
    .restart local v30    # "vol":F
    :goto_5
    if-lez v5, :cond_9

    .line 521
    sub-int v2, v25, v1

    .line 522
    .local v2, "tail":I
    if-ge v2, v5, :cond_8

    int-to-float v9, v2

    move/from16 v31, v2

    .end local v2    # "tail":I
    .local v31, "tail":I
    int-to-float v2, v5

    div-float/2addr v9, v2

    mul-float v28, v28, v9

    goto :goto_6

    .end local v31    # "tail":I
    .restart local v2    # "tail":I
    :cond_8
    move/from16 v31, v2

    .line 524
    .end local v2    # "tail":I
    :cond_9
    :goto_6
    add-int v2, v26, v0

    .line 525
    .local v2, "i":I
    aget v9, p3, v2

    aget v31, v3, v1

    mul-float v31, v31, v7

    mul-float v31, v31, v28

    add-float v9, v9, v31

    aput v9, p3, v2

    .line 526
    aget v9, p4, v2

    aget v31, v18, v1

    mul-float v31, v31, v8

    mul-float v31, v31, v28

    add-float v9, v9, v31

    aput v9, p4, v2

    .line 515
    .end local v1    # "rel":I
    .end local v2    # "i":I
    .end local v28    # "env":F
    add-int/lit8 v0, v0, 0x1

    move/from16 v1, v27

    move/from16 v2, v29

    move/from16 v9, v30

    goto :goto_4

    .line 517
    .end local v29    # "limit":I
    .end local v30    # "vol":F
    .restart local v1    # "rel":I
    .local v2, "limit":I
    .restart local v9    # "vol":F
    :cond_a
    move/from16 v29, v2

    move/from16 v30, v9

    .end local v2    # "limit":I
    .end local v9    # "vol":F
    .restart local v29    # "limit":I
    .restart local v30    # "vol":F
    goto :goto_7

    .line 515
    .end local v27    # "b":I
    .end local v29    # "limit":I
    .end local v30    # "vol":F
    .local v1, "b":I
    .restart local v2    # "limit":I
    .restart local v9    # "vol":F
    :cond_b
    move/from16 v27, v1

    move/from16 v29, v2

    move/from16 v30, v9

    .end local v1    # "b":I
    .end local v2    # "limit":I
    .end local v9    # "vol":F
    .restart local v27    # "b":I
    .restart local v29    # "limit":I
    .restart local v30    # "vol":F
    goto :goto_7

    .line 497
    .end local v0    # "g":I
    .end local v3    # "bl":[F
    .end local v7    # "gl":F
    .end local v17    # "anySolo":Z
    .end local v18    # "br":[F
    .end local v19    # "blockEnd":I
    .end local v20    # "buf":Lcom/multitrack/app/audio/PcmBuffer;
    .end local v22    # "tr":Lcom/multitrack/app/model/Track;
    .end local v23    # "mg":F
    .end local v24    # "pg":Lcom/multitrack/app/audio/PanGain;
    .end local v25    # "len":I
    .end local v26    # "o":I
    .end local v27    # "b":I
    .end local v29    # "limit":I
    .end local v30    # "vol":F
    .restart local v1    # "b":I
    .local v2, "anySolo":Z
    .local v4, "mg":F
    .local v5, "blockEnd":I
    .local v8, "tr":Lcom/multitrack/app/model/Track;
    .restart local v9    # "vol":F
    :cond_c
    move/from16 v27, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    move/from16 v30, v9

    .end local v1    # "b":I
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .end local v9    # "vol":F
    .restart local v17    # "anySolo":Z
    .restart local v19    # "blockEnd":I
    .restart local v22    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v23    # "mg":F
    .restart local v27    # "b":I
    .restart local v30    # "vol":F
    goto :goto_7

    .line 494
    .end local v15    # "a":I
    .end local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v17    # "anySolo":Z
    .end local v19    # "blockEnd":I
    .end local v22    # "tr":Lcom/multitrack/app/model/Track;
    .end local v23    # "mg":F
    .end local v27    # "b":I
    .end local v30    # "vol":F
    .local v1, "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v2    # "anySolo":Z
    .restart local v4    # "mg":F
    .restart local v5    # "blockEnd":I
    .restart local v8    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v9    # "vol":F
    :cond_d
    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    move/from16 v30, v9

    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .end local v9    # "vol":F
    .restart local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v17    # "anySolo":Z
    .restart local v19    # "blockEnd":I
    .restart local v22    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v23    # "mg":F
    .restart local v30    # "vol":F
    goto :goto_7

    .line 492
    .end local v14    # "ce":I
    .end local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v17    # "anySolo":Z
    .end local v19    # "blockEnd":I
    .end local v22    # "tr":Lcom/multitrack/app/model/Track;
    .end local v23    # "mg":F
    .end local v30    # "vol":F
    .restart local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v2    # "anySolo":Z
    .restart local v4    # "mg":F
    .restart local v5    # "blockEnd":I
    .restart local v8    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v9    # "vol":F
    :cond_e
    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    move/from16 v30, v9

    .line 489
    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .end local v9    # "vol":F
    .end local v12    # "c":Lcom/multitrack/app/model/Clip;
    .end local v13    # "cs":I
    .restart local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v17    # "anySolo":Z
    .restart local v19    # "blockEnd":I
    .restart local v22    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v23    # "mg":F
    .restart local v30    # "vol":F
    :goto_7
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v3, p0

    move/from16 v0, p1

    move-object/from16 v1, v16

    move/from16 v2, v17

    move/from16 v5, v19

    move/from16 v7, v21

    move-object/from16 v8, v22

    move/from16 v4, v23

    move/from16 v9, v30

    goto/16 :goto_3

    .end local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v17    # "anySolo":Z
    .end local v19    # "blockEnd":I
    .end local v22    # "tr":Lcom/multitrack/app/model/Track;
    .end local v23    # "mg":F
    .end local v30    # "vol":F
    .restart local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v2    # "anySolo":Z
    .restart local v4    # "mg":F
    .restart local v5    # "blockEnd":I
    .restart local v8    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v9    # "vol":F
    :cond_f
    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    move/from16 v30, v9

    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .end local v9    # "vol":F
    .restart local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v17    # "anySolo":Z
    .restart local v19    # "blockEnd":I
    .restart local v22    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v23    # "mg":F
    .restart local v30    # "vol":F
    goto :goto_8

    .line 487
    .end local v10    # "ci":I
    .end local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v17    # "anySolo":Z
    .end local v19    # "blockEnd":I
    .end local v22    # "tr":Lcom/multitrack/app/model/Track;
    .end local v23    # "mg":F
    .end local v30    # "vol":F
    .restart local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v2    # "anySolo":Z
    .restart local v4    # "mg":F
    .restart local v5    # "blockEnd":I
    .restart local v8    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v9    # "vol":F
    :cond_10
    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    move/from16 v30, v9

    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .end local v9    # "vol":F
    .restart local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v17    # "anySolo":Z
    .restart local v19    # "blockEnd":I
    .restart local v22    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v23    # "mg":F
    .restart local v30    # "vol":F
    goto :goto_8

    .line 484
    .end local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v17    # "anySolo":Z
    .end local v19    # "blockEnd":I
    .end local v22    # "tr":Lcom/multitrack/app/model/Track;
    .end local v23    # "mg":F
    .end local v30    # "vol":F
    .restart local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v2    # "anySolo":Z
    .restart local v4    # "mg":F
    .restart local v5    # "blockEnd":I
    .restart local v8    # "tr":Lcom/multitrack/app/model/Track;
    :cond_11
    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v17    # "anySolo":Z
    .restart local v19    # "blockEnd":I
    .restart local v22    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v23    # "mg":F
    goto :goto_8

    .line 482
    .end local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v17    # "anySolo":Z
    .end local v19    # "blockEnd":I
    .end local v22    # "tr":Lcom/multitrack/app/model/Track;
    .end local v23    # "mg":F
    .restart local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v2    # "anySolo":Z
    .restart local v4    # "mg":F
    .restart local v5    # "blockEnd":I
    .restart local v8    # "tr":Lcom/multitrack/app/model/Track;
    :cond_12
    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v23, v4

    move/from16 v19, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    .line 480
    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    .end local v8    # "tr":Lcom/multitrack/app/model/Track;
    .restart local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v17    # "anySolo":Z
    .restart local v19    # "blockEnd":I
    .restart local v23    # "mg":F
    :goto_8
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, p0

    move/from16 v0, p1

    move-object/from16 v1, v16

    move/from16 v2, v17

    move/from16 v5, v19

    move/from16 v7, v21

    move/from16 v4, v23

    goto/16 :goto_0

    .line 530
    .end local v6    # "ti":I
    .end local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v17    # "anySolo":Z
    .end local v19    # "blockEnd":I
    .end local v23    # "mg":F
    .restart local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v2    # "anySolo":Z
    .restart local v4    # "mg":F
    .restart local v5    # "blockEnd":I
    :cond_13
    return-void

    .line 469
    .end local v2    # "anySolo":Z
    .end local v4    # "mg":F
    .end local v5    # "blockEnd":I
    :cond_14
    move-object/from16 v16, v1

    .end local v1    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .restart local v16    # "tracks":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    :goto_9
    return-void
.end method

.method private final clampS16(F)S
    .locals 2
    .param p1, "v"    # F

    .line 561
    move v0, p1

    .line 562
    .local v0, "x":F
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    .line 563
    :cond_0
    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1

    const/high16 v0, -0x40800000    # -1.0f

    .line 564
    :cond_1
    :goto_0
    const/16 v1, 0x7fff

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    int-to-short v1, v1

    return v1
.end method

.method private final clearPeakRing()V
    .locals 6

    .line 336
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine;->peakRing:[Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .local v4, "s":Lcom/multitrack/app/audio/AudioEngine$PeakSlot;
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->setFromFrame(I)V

    .end local v4    # "s":Lcom/multitrack/app/audio/AudioEngine$PeakSlot;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 337
    :cond_0
    iput v2, p0, Lcom/multitrack/app/audio/AudioEngine;->peakSlot:I

    .line 338
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine;->peakSeq:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->lastClipSeq:I

    .line 339
    return-void
.end method

.method private final createAudioTrack()Landroid/media/AudioTrack;
    .locals 15

    .line 165
    const/4 v0, 0x0

    const/16 v1, 0xc

    const v2, 0xac44

    const/4 v3, 0x4

    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/multitrack/app/audio/AudioEngine;

    .local v4, "$this$createAudioTrack_u24lambda_u242":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v5, 0x0

    .line 167
    .local v5, "$i$a$-runCatching-AudioEngine$createAudioTrack$floatOk$1":I
    nop

    .line 168
    nop

    .line 169
    nop

    .line 166
    invoke-static {v2, v1, v3}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v6

    .line 170
    if-lez v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    move v6, v0

    .line 166
    :goto_0
    nop

    .end local v4    # "$this$createAudioTrack_u24lambda_u242":Lcom/multitrack/app/audio/AudioEngine;
    .end local v5    # "$i$a$-runCatching-AudioEngine$createAudioTrack$floatOk$1":I
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 165
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 171
    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v4}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v4, v0

    :cond_1
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 165
    nop

    .line 172
    .local v0, "floatOk":Z
    const/4 v4, 0x2

    if-eqz v0, :cond_2

    move v5, v3

    goto :goto_2

    :cond_2
    move v5, v4

    .line 173
    .local v5, "encoding":I
    :goto_2
    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move v3, v4

    .line 174
    .local v3, "bytesPerSample":I
    :goto_3
    iput-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->useFloatOut:Z

    .line 175
    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/multitrack/app/audio/AudioEngine;

    .local v4, "$this$createAudioTrack_u24lambda_u243":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v13, 0x0

    .line 177
    .local v13, "$i$a$-runCatching-AudioEngine$createAudioTrack$1":I
    new-instance v14, Landroid/media/AudioTrack;

    .line 178
    nop

    .line 179
    nop

    .line 180
    nop

    .line 181
    nop

    .line 182
    nop

    .line 183
    invoke-static {v2, v1, v5}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v1

    .line 184
    mul-int/lit16 v2, v3, 0x800

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 186
    nop

    .line 177
    const/4 v7, 0x3

    const v8, 0xac44

    const/16 v9, 0xc

    const/4 v12, 0x1

    move-object v6, v14

    move v10, v5

    invoke-direct/range {v6 .. v12}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    .line 175
    .end local v4    # "$this$createAudioTrack_u24lambda_u243":Lcom/multitrack/app/audio/AudioEngine;
    .end local v13    # "$i$a$-runCatching-AudioEngine$createAudioTrack$1":I
    invoke-static {v14}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 188
    :goto_4
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v1, 0x0

    :cond_4
    check-cast v1, Landroid/media/AudioTrack;

    .line 175
    return-object v1
.end method

.method private final dbOf(F)F
    .locals 4
    .param p1, "peak"    # F

    .line 374
    const v0, 0x3727c5ac    # 1.0E-5f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    const/high16 v0, -0x3d900000    # -60.0f

    goto :goto_0

    :cond_0
    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    mul-double/2addr v0, v2

    double-to-float v0, v0

    :goto_0
    return v0
.end method

.method private final fillBlock([FI)I
    .locals 22
    .param p1, "out"    # [F
    .param p2, "start"    # I

    .line 377
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const/16 v8, 0x400

    .line 378
    .local v8, "frames":I
    iget-object v0, v6, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    const/4 v9, 0x0

    invoke-static {v0, v9}, Ljava/util/Arrays;->fill([FF)V

    .line 379
    iget-object v0, v6, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    invoke-static {v0, v9}, Ljava/util/Arrays;->fill([FF)V

    .line 380
    const/4 v0, 0x0

    iput-boolean v0, v6, Lcom/multitrack/app/audio/AudioEngine;->blockEnded:Z

    .line 381
    move/from16 v10, p2

    iput v10, v6, Lcom/multitrack/app/audio/AudioEngine;->blockNext:I

    .line 383
    sget-object v1, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v1}, Lcom/multitrack/app/model/Project;->projectLength()I

    move-result v11

    .line 384
    .local v11, "end":I
    const/4 v12, 0x1

    if-gtz v11, :cond_0

    .line 385
    invoke-static {v7, v9}, Ljava/util/Arrays;->fill([FF)V

    .line 386
    iput-boolean v12, v6, Lcom/multitrack/app/audio/AudioEngine;->blockEnded:Z

    .line 387
    const/high16 v1, -0x3d900000    # -60.0f

    iput v1, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    .line 388
    iput v1, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    .line 389
    iput v1, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    .line 390
    return v0

    .line 393
    :cond_0
    iget v1, v6, Lcom/multitrack/app/audio/AudioEngine;->stopAt:I

    if-gt v12, v1, :cond_1

    if-gt v1, v11, :cond_1

    move v1, v12

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    if-eqz v1, :cond_2

    iget v1, v6, Lcom/multitrack/app/audio/AudioEngine;->stopAt:I

    invoke-static {v1, v11}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_1

    :cond_2
    move v1, v11

    :goto_1
    move v13, v1

    .line 394
    .local v13, "stopMark":I
    iget-boolean v1, v6, Lcom/multitrack/app/audio/AudioEngine;->loop:Z

    if-eqz v1, :cond_4

    iget v1, v6, Lcom/multitrack/app/audio/AudioEngine;->stopAt:I

    if-gt v12, v1, :cond_3

    if-gt v1, v11, :cond_3

    move v1, v12

    goto :goto_2

    :cond_3
    move v1, v0

    :goto_2
    if-nez v1, :cond_4

    move v0, v12

    :cond_4
    move v14, v0

    .line 395
    .local v14, "canWrap":Z
    move/from16 v0, p2

    .line 396
    .local v0, "g":I
    const/4 v1, 0x0

    .line 397
    .local v1, "filled":I
    const/4 v2, 0x0

    .line 398
    .local v2, "peakL":F
    const/4 v3, 0x0

    move v15, v1

    move v5, v2

    move v4, v3

    .line 399
    .end local v1    # "filled":I
    .end local v2    # "peakL":F
    .local v4, "peakR":F
    .local v5, "peakL":F
    .local v15, "filled":I
    :goto_3
    if-ge v15, v8, :cond_d

    .line 400
    if-lt v0, v13, :cond_6

    .line 401
    if-eqz v14, :cond_5

    .line 402
    const/4 v0, 0x0

    move v3, v0

    goto :goto_4

    .line 404
    :cond_5
    iput-boolean v12, v6, Lcom/multitrack/app/audio/AudioEngine;->blockEnded:Z

    .line 405
    move v9, v4

    move v10, v5

    move v3, v15

    goto/16 :goto_8

    .line 400
    :cond_6
    move v3, v0

    .line 408
    .end local v0    # "g":I
    .local v3, "g":I
    :goto_4
    sub-int v0, v8, v15

    sub-int v1, v13, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v21

    .line 409
    .local v21, "n":I
    if-gtz v21, :cond_7

    .line 410
    iput-boolean v12, v6, Lcom/multitrack/app/audio/AudioEngine;->blockEnded:Z

    .line 411
    move v0, v3

    move v9, v4

    move v10, v5

    move v3, v15

    goto/16 :goto_8

    .line 413
    :cond_7
    iget-object v2, v6, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    iget-object v1, v6, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    move-object/from16 v0, p0

    move-object/from16 v16, v1

    move v1, v3

    move-object/from16 v17, v2

    move/from16 v2, v21

    move v12, v3

    .end local v3    # "g":I
    .local v12, "g":I
    move-object/from16 v3, v17

    move v9, v4

    .end local v4    # "peakR":F
    .local v9, "peakR":F
    move-object/from16 v4, v16

    move v10, v5

    .end local v5    # "peakL":F
    .local v10, "peakL":F
    move v5, v15

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/audio/AudioEngine;->accumulate(II[F[FI)V

    .line 417
    iget-object v0, v6, Lcom/multitrack/app/audio/AudioEngine;->eqProcessor:Lcom/multitrack/app/audio/ProQProcessor;

    iget-object v1, v6, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    iget-object v2, v6, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    const v20, 0xac44

    move v3, v15

    .end local v15    # "filled":I
    .local v3, "filled":I
    move-object v15, v0

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v3

    move/from16 v19, v21

    invoke-virtual/range {v15 .. v20}, Lcom/multitrack/app/audio/ProQProcessor;->process([F[FIII)V

    .line 418
    const/4 v0, 0x0

    .line 419
    .local v0, "sL":F
    const/4 v1, 0x0

    .line 420
    .local v1, "sR":F
    move v2, v3

    .local v2, "i":I
    add-int v15, v3, v21

    :goto_5
    if-ge v2, v15, :cond_a

    .line 421
    iget-object v4, v6, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    aget v4, v4, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 422
    .local v4, "l":F
    iget-object v5, v6, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    aget v5, v5, v2

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 423
    .local v5, "r":F
    cmpl-float v16, v4, v0

    if-lez v16, :cond_8

    move v0, v4

    .line 424
    :cond_8
    cmpl-float v16, v5, v1

    if-lez v16, :cond_9

    move v1, v5

    .line 420
    .end local v4    # "l":F
    .end local v5    # "r":F
    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 426
    .end local v2    # "i":I
    :cond_a
    cmpl-float v2, v0, v10

    if-lez v2, :cond_b

    move v2, v0

    move v5, v2

    .end local v10    # "peakL":F
    .local v2, "peakL":F
    goto :goto_6

    .end local v2    # "peakL":F
    .restart local v10    # "peakL":F
    :cond_b
    move v5, v10

    .line 427
    .end local v10    # "peakL":F
    .local v5, "peakL":F
    :goto_6
    cmpl-float v2, v1, v9

    if-lez v2, :cond_c

    move v2, v1

    move v4, v2

    .end local v9    # "peakR":F
    .local v2, "peakR":F
    goto :goto_7

    .end local v2    # "peakR":F
    .restart local v9    # "peakR":F
    :cond_c
    move v4, v9

    .line 428
    .end local v9    # "peakR":F
    .local v4, "peakR":F
    :goto_7
    add-int v2, v12, v21

    invoke-direct {v6, v12, v2, v0, v1}, Lcom/multitrack/app/audio/AudioEngine;->recordPeak(IIFF)V

    .line 429
    add-int v15, v3, v21

    .line 430
    .end local v3    # "filled":I
    .restart local v15    # "filled":I
    add-int v0, v12, v21

    move/from16 v10, p2

    const/4 v9, 0x0

    const/4 v12, 0x1

    .end local v1    # "sR":F
    .end local v12    # "g":I
    .end local v21    # "n":I
    .local v0, "g":I
    goto/16 :goto_3

    .line 399
    :cond_d
    move v9, v4

    move v10, v5

    move v3, v15

    .line 432
    .end local v4    # "peakR":F
    .end local v5    # "peakL":F
    .end local v15    # "filled":I
    .restart local v3    # "filled":I
    .restart local v9    # "peakR":F
    .restart local v10    # "peakL":F
    :goto_8
    iput v0, v6, Lcom/multitrack/app/audio/AudioEngine;->blockNext:I

    .line 434
    if-ge v3, v8, :cond_e

    .line 435
    iget-object v1, v6, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    const/4 v2, 0x0

    invoke-static {v1, v3, v8, v2}, Ljava/util/Arrays;->fill([FIIF)V

    .line 436
    iget-object v1, v6, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    invoke-static {v1, v3, v8, v2}, Ljava/util/Arrays;->fill([FIIF)V

    .line 438
    :cond_e
    if-lez v3, :cond_f

    .line 439
    sget-object v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->INSTANCE:Lcom/multitrack/app/audio/SpectrumAnalyzer;

    iget-object v2, v6, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    iget-object v4, v6, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    invoke-virtual {v1, v2, v4, v3}, Lcom/multitrack/app/audio/SpectrumAnalyzer;->push([F[FI)V

    .line 442
    :cond_f
    invoke-direct {v6, v10}, Lcom/multitrack/app/audio/AudioEngine;->dbOf(F)F

    move-result v1

    iput v1, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    .line 443
    invoke-direct {v6, v9}, Lcom/multitrack/app/audio/AudioEngine;->dbOf(F)F

    move-result v1

    iput v1, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    .line 444
    iget v1, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    iget v2, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v6, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    .line 449
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    if-ge v1, v3, :cond_10

    .line 450
    mul-int/lit8 v2, v1, 0x2

    iget-object v4, v6, Lcom/multitrack/app/audio/AudioEngine;->mixL:[F

    aget v4, v4, v1

    aput v4, v7, v2

    .line 451
    mul-int/lit8 v2, v1, 0x2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    iget-object v4, v6, Lcom/multitrack/app/audio/AudioEngine;->mixR:[F

    aget v4, v4, v1

    aput v4, v7, v2

    .line 449
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 453
    .end local v1    # "i":I
    :cond_10
    move v1, v3

    .restart local v1    # "i":I
    :goto_a
    if-ge v1, v8, :cond_11

    .line 454
    mul-int/lit8 v2, v1, 0x2

    const/4 v4, 0x0

    aput v4, v7, v2

    .line 455
    mul-int/lit8 v2, v1, 0x2

    const/4 v5, 0x1

    add-int/2addr v2, v5

    aput v4, v7, v2

    .line 453
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 457
    .end local v1    # "i":I
    :cond_11
    return v3
.end method

.method private final getMainHandler()Landroid/os/Handler;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine;->mainHandler$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    return-object v0
.end method

.method private final publishAudibleLevel(I)V
    .locals 5
    .param p1, "pos"    # I

    .line 347
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine;->peakRing:[Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 348
    .local v3, "s":Lcom/multitrack/app/audio/AudioEngine$PeakSlot;
    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getFromFrame()I

    move-result v4

    if-ltz v4, :cond_2

    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getFromFrame()I

    move-result v4

    if-lt p1, v4, :cond_2

    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getToFrame()I

    move-result v4

    if-ge p1, v4, :cond_2

    .line 352
    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getToFrame()I

    move-result v0

    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getFromFrame()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const v1, 0xac44

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 353
    .local v0, "dt":F
    sget-object v1, Lcom/multitrack/app/audio/AudioEngine;->Companion:Lcom/multitrack/app/audio/AudioEngine$Companion;

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getPeakL()F

    move-result v4

    invoke-direct {p0, v4}, Lcom/multitrack/app/audio/AudioEngine;->dbOf(F)F

    move-result v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/multitrack/app/audio/AudioEngine$Companion;->meterStep$app_debug(FFF)F

    move-result v1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    .line 354
    sget-object v1, Lcom/multitrack/app/audio/AudioEngine;->Companion:Lcom/multitrack/app/audio/AudioEngine$Companion;

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getPeakR()F

    move-result v4

    invoke-direct {p0, v4}, Lcom/multitrack/app/audio/AudioEngine;->dbOf(F)F

    move-result v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/multitrack/app/audio/AudioEngine$Companion;->meterStep$app_debug(FFF)F

    move-result v1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    .line 355
    iget v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    .line 358
    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getId()I

    move-result v1

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->lastClipSeq:I

    if-eq v1, v2, :cond_1

    .line 359
    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getId()I

    move-result v1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->lastClipSeq:I

    .line 360
    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getPeakL()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    const/4 v4, 0x1

    if-ltz v1, :cond_0

    iput-boolean v4, p0, Lcom/multitrack/app/audio/AudioEngine;->clipL:Z

    .line 361
    :cond_0
    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->getPeakR()F

    move-result v1

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1

    iput-boolean v4, p0, Lcom/multitrack/app/audio/AudioEngine;->clipR:Z

    .line 363
    :cond_1
    return-void

    .line 347
    .end local v0    # "dt":F
    .end local v3    # "s":Lcom/multitrack/app/audio/AudioEngine$PeakSlot;
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 367
    :cond_3
    const v0, 0x3cbe37c6

    .line 368
    .restart local v0    # "dt":F
    sget-object v1, Lcom/multitrack/app/audio/AudioEngine;->Companion:Lcom/multitrack/app/audio/AudioEngine$Companion;

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    const/high16 v3, -0x3d900000    # -60.0f

    invoke-virtual {v1, v2, v3, v0}, Lcom/multitrack/app/audio/AudioEngine$Companion;->meterStep$app_debug(FFF)F

    move-result v1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    .line 369
    sget-object v1, Lcom/multitrack/app/audio/AudioEngine;->Companion:Lcom/multitrack/app/audio/AudioEngine$Companion;

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    invoke-virtual {v1, v2, v3, v0}, Lcom/multitrack/app/audio/AudioEngine$Companion;->meterStep$app_debug(FFF)F

    move-result v1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    .line 370
    iget v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    .line 371
    return-void
.end method

.method private final recordPeak(IIFF)V
    .locals 3
    .param p1, "fromFrame"    # I
    .param p2, "toFrame"    # I
    .param p3, "l"    # F
    .param p4, "r"    # F

    .line 325
    if-gt p2, p1, :cond_0

    return-void

    .line 326
    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine;->peakRing:[Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

    iget v1, p0, Lcom/multitrack/app/audio/AudioEngine;->peakSlot:I

    aget-object v0, v0, v1

    .line 327
    .local v0, "s":Lcom/multitrack/app/audio/AudioEngine$PeakSlot;
    invoke-virtual {v0, p1}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->setFromFrame(I)V

    .line 328
    invoke-virtual {v0, p2}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->setToFrame(I)V

    .line 329
    invoke-virtual {v0, p3}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->setPeakL(F)V

    .line 330
    invoke-virtual {v0, p4}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->setPeakR(F)V

    .line 331
    iget v1, p0, Lcom/multitrack/app/audio/AudioEngine;->peakSeq:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/multitrack/app/audio/AudioEngine;->peakSeq:I

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->setId(I)V

    .line 332
    iget v1, p0, Lcom/multitrack/app/audio/AudioEngine;->peakSlot:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/multitrack/app/audio/AudioEngine;->peakRing:[Lcom/multitrack/app/audio/AudioEngine$PeakSlot;

    array-length v2, v2

    rem-int/2addr v1, v2

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->peakSlot:I

    .line 333
    return-void
.end method

.method private final renderLoop(Landroid/media/AudioTrack;)V
    .locals 19
    .param p1, "at"    # Landroid/media/AudioTrack;

    .line 198
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/16 v0, 0x800

    new-array v3, v0, [F

    .line 199
    .local v3, "fbuf":[F
    iget-boolean v4, v1, Lcom/multitrack/app/audio/AudioEngine;->useFloatOut:Z

    if-eqz v4, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-array v0, v0, [S

    :goto_0
    move-object v4, v0

    .line 200
    .local v4, "sbuf":[S
    iget v6, v1, Lcom/multitrack/app/audio/AudioEngine;->fromFrame:I

    .line 201
    .local v6, "localFrom":I
    move v7, v6

    .line 202
    .local v7, "segStart":I
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v0, "$this$renderLoop_u24lambda_u244":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v8, 0x0

    .line 202
    .local v8, "$i$a$-runCatching-AudioEngine$renderLoop$segHead$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v9

    .end local v0    # "$this$renderLoop_u24lambda_u244":Lcom/multitrack/app/audio/AudioEngine;
    .end local v8    # "$i$a$-runCatching-AudioEngine$renderLoop$segHead$1":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    move-object v0, v9

    :cond_1
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 203
    .local v9, "segHead":I
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v0, "$this$renderLoop_u24lambda_u245":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v10, 0x0

    .line 203
    .local v10, "$i$a$-runCatching-AudioEngine$renderLoop$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/media/AudioTrack;->play()V

    .end local v0    # "$this$renderLoop_u24lambda_u245":Lcom/multitrack/app/audio/AudioEngine;
    .end local v10    # "$i$a$-runCatching-AudioEngine$renderLoop$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    :goto_2
    iget-boolean v0, v1, Lcom/multitrack/app/audio/AudioEngine;->running:Z

    if-eqz v0, :cond_e

    .line 207
    iget v10, v1, Lcom/multitrack/app/audio/AudioEngine;->pendingSeek:I

    .line 208
    .local v10, "seek":I
    const/4 v11, -0x1

    if-ltz v10, :cond_3

    .line 209
    iput v11, v1, Lcom/multitrack/app/audio/AudioEngine;->pendingSeek:I

    .line 210
    move v6, v10

    .line 211
    move v7, v10

    .line 212
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v0, "$this$renderLoop_u24lambda_u246":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v12, 0x0

    .line 212
    .local v12, "$i$a$-runCatching-AudioEngine$renderLoop$2":I
    invoke-virtual/range {p1 .. p1}, Landroid/media/AudioTrack;->pause()V

    .end local v0    # "$this$renderLoop_u24lambda_u246":Lcom/multitrack/app/audio/AudioEngine;
    .end local v12    # "$i$a$-runCatching-AudioEngine$renderLoop$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    :goto_3
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v0, "$this$renderLoop_u24lambda_u247":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v12, 0x0

    .line 213
    .local v12, "$i$a$-runCatching-AudioEngine$renderLoop$3":I
    invoke-virtual/range {p1 .. p1}, Landroid/media/AudioTrack;->flush()V

    .end local v0    # "$this$renderLoop_u24lambda_u247":Lcom/multitrack/app/audio/AudioEngine;
    .end local v12    # "$i$a$-runCatching-AudioEngine$renderLoop$3":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    :goto_4
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v0, "$this$renderLoop_u24lambda_u248":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v12, 0x0

    .line 214
    .local v12, "$i$a$-runCatching-AudioEngine$renderLoop$4":I
    invoke-virtual/range {p1 .. p1}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v13

    .end local v0    # "$this$renderLoop_u24lambda_u248":Lcom/multitrack/app/audio/AudioEngine;
    .end local v12    # "$i$a$-runCatching-AudioEngine$renderLoop$4":I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_5
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    move-object v0, v12

    :cond_2
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 215
    :try_start_5
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v0, "$this$renderLoop_u24lambda_u249":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v12, 0x0

    .line 215
    .local v12, "$i$a$-runCatching-AudioEngine$renderLoop$5":I
    invoke-virtual/range {p1 .. p1}, Landroid/media/AudioTrack;->play()V

    .end local v0    # "$this$renderLoop_u24lambda_u249":Lcom/multitrack/app/audio/AudioEngine;
    .end local v12    # "$i$a$-runCatching-AudioEngine$renderLoop$5":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    :goto_6
    iget-object v0, v1, Lcom/multitrack/app/audio/AudioEngine;->eqProcessor:Lcom/multitrack/app/audio/ProQProcessor;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/ProQProcessor;->reset()V

    .line 217
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/AudioEngine;->clearPeakRing()V

    .line 218
    iput v10, v1, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    .line 221
    :cond_3
    invoke-direct {v1, v3, v6}, Lcom/multitrack/app/audio/AudioEngine;->fillBlock([FI)I

    move-result v12

    .line 222
    .local v12, "consumed":I
    iget-boolean v0, v1, Lcom/multitrack/app/audio/AudioEngine;->running:Z

    if-eqz v0, :cond_d

    .line 224
    nop

    .line 225
    :try_start_6
    iget-boolean v0, v1, Lcom/multitrack/app/audio/AudioEngine;->useFloatOut:Z

    if-eqz v0, :cond_4

    .line 226
    array-length v0, v3

    invoke-virtual {v2, v3, v8, v0, v8}, Landroid/media/AudioTrack;->write([FIII)I

    move-result v0

    move v11, v0

    goto :goto_8

    .line 228
    :cond_4
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v0, v4

    .line 229
    .local v0, "sb":[S
    const/4 v13, 0x0

    .local v13, "i":I
    array-length v14, v3

    :goto_7
    if-ge v13, v14, :cond_5

    aget v15, v3, v13

    invoke-direct {v1, v15}, Lcom/multitrack/app/audio/AudioEngine;->clampS16(F)S

    move-result v15

    aput-short v15, v0, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    .line 230
    .end local v13    # "i":I
    :cond_5
    array-length v13, v0

    invoke-virtual {v2, v0, v8, v13}, Landroid/media/AudioTrack;->write([SII)I

    move-result v11
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .end local v0    # "sb":[S
    :goto_8
    goto :goto_9

    .line 232
    :catchall_6
    move-exception v0

    .line 234
    .local v0, "t":Ljava/lang/Throwable;
    nop

    .line 224
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_9
    nop

    .line 236
    .local v11, "written":I
    if-ltz v11, :cond_c

    .line 239
    :try_start_7
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v0, "$this$renderLoop_u24lambda_u2410":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v13, 0x0

    .line 239
    .local v13, "$i$a$-runCatching-AudioEngine$renderLoop$head$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v14

    .end local v0    # "$this$renderLoop_u24lambda_u2410":Lcom/multitrack/app/audio/AudioEngine;
    .end local v13    # "$i$a$-runCatching-AudioEngine$renderLoop$head$1":I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v0

    sget-object v13, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_a
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    move-object v0, v13

    :cond_6
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 240
    .local v0, "head":I
    int-to-long v13, v0

    move/from16 v16, v6

    .end local v6    # "localFrom":I
    .local v16, "localFrom":I
    int-to-long v5, v9

    sub-long/2addr v13, v5

    const-wide v5, 0xffffffffL

    and-long/2addr v5, v13

    long-to-int v5, v5

    .line 241
    .local v5, "played":I
    sget-object v6, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v6}, Lcom/multitrack/app/model/Project;->projectLength()I

    move-result v6

    .line 242
    .local v6, "end":I
    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v13

    add-int/2addr v13, v7

    .line 243
    .local v13, "pos":I
    if-lez v6, :cond_7

    if-le v13, v6, :cond_7

    sub-int/2addr v13, v6

    .line 244
    :cond_7
    iput v13, v1, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    .line 246
    invoke-direct {v1, v13}, Lcom/multitrack/app/audio/AudioEngine;->publishAudibleLevel(I)V

    .line 248
    iget v14, v1, Lcom/multitrack/app/audio/AudioEngine;->blockNext:I

    .line 249
    .end local v16    # "localFrom":I
    .local v14, "localFrom":I
    iget-boolean v15, v1, Lcom/multitrack/app/audio/AudioEngine;->blockEnded:Z

    if-eqz v15, :cond_b

    .line 250
    iget v15, v1, Lcom/multitrack/app/audio/AudioEngine;->stopAt:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v16

    .line 587
    .local v16, "it":I
    const/16 v17, 0x0

    .line 250
    .local v17, "$i$a$-takeIf-AudioEngine$renderLoop$e$1":I
    if-lez v16, :cond_8

    const/16 v18, 0x1

    goto :goto_b

    :cond_8
    move/from16 v18, v8

    .end local v16    # "it":I
    .end local v17    # "$i$a$-takeIf-AudioEngine$renderLoop$e$1":I
    :goto_b
    if-eqz v18, :cond_9

    goto :goto_c

    :cond_9
    const/4 v15, 0x0

    :goto_c
    if-eqz v15, :cond_a

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    goto :goto_d

    :cond_a
    move v15, v6

    .line 251
    .local v15, "e":I
    :goto_d
    iput v15, v1, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    .line 252
    iput-boolean v8, v1, Lcom/multitrack/app/audio/AudioEngine;->running:Z

    .line 253
    iput-boolean v8, v1, Lcom/multitrack/app/audio/AudioEngine;->playing:Z

    .line 254
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/AudioEngine;->getMainHandler()Landroid/os/Handler;

    move-result-object v8

    move/from16 v17, v0

    .end local v0    # "head":I
    .local v17, "head":I
    new-instance v0, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda1;-><init>(Lcom/multitrack/app/audio/AudioEngine;)V

    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 255
    move v6, v14

    goto :goto_f

    .line 249
    .end local v15    # "e":I
    .end local v17    # "head":I
    .restart local v0    # "head":I
    :cond_b
    move/from16 v17, v0

    .end local v0    # "head":I
    .restart local v17    # "head":I
    move v6, v14

    goto/16 :goto_2

    .line 236
    .end local v5    # "played":I
    .end local v13    # "pos":I
    .end local v14    # "localFrom":I
    .end local v17    # "head":I
    .local v6, "localFrom":I
    :cond_c
    move/from16 v16, v6

    .end local v6    # "localFrom":I
    .local v16, "localFrom":I
    goto :goto_e

    .line 222
    .end local v11    # "written":I
    .end local v16    # "localFrom":I
    .restart local v6    # "localFrom":I
    :cond_d
    move/from16 v16, v6

    .line 258
    .end local v6    # "localFrom":I
    .end local v10    # "seek":I
    .end local v12    # "consumed":I
    .restart local v16    # "localFrom":I
    :goto_e
    move/from16 v6, v16

    .end local v16    # "localFrom":I
    .restart local v6    # "localFrom":I
    :cond_e
    :goto_f
    return-void
.end method

.method private static final renderLoop$lambda$12(Lcom/multitrack/app/audio/AudioEngine;)V
    .locals 1
    .param p0, "this$0"    # Lcom/multitrack/app/audio/AudioEngine;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    invoke-direct {p0}, Lcom/multitrack/app/audio/AudioEngine;->stopRenderer()V

    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine;->onStopped:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static synthetic start$default(Lcom/multitrack/app/audio/AudioEngine;IZIILjava/lang/Object;)V
    .locals 0

    .line 132
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, -0x1

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/multitrack/app/audio/AudioEngine;->start(IZI)V

    return-void
.end method

.method private static final start$lambda$1(Lcom/multitrack/app/audio/AudioEngine;Landroid/media/AudioTrack;)V
    .locals 1
    .param p0, "this$0"    # Lcom/multitrack/app/audio/AudioEngine;
    .param p1, "$at"    # Landroid/media/AudioTrack;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$at"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    invoke-direct {p0, p1}, Lcom/multitrack/app/audio/AudioEngine;->renderLoop(Landroid/media/AudioTrack;)V

    return-void
.end method

.method private final stopRenderer()V
    .locals 6

    .line 296
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->running:Z

    .line 297
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine;->thread:Ljava/lang/Thread;

    .line 298
    .local v0, "t":Ljava/lang/Thread;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/multitrack/app/audio/AudioEngine;->thread:Ljava/lang/Thread;

    .line 299
    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    if-eq v0, v2, :cond_0

    .line 300
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v2, "$this$stopRenderer_u24lambda_u2413":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v3, 0x0

    .line 300
    .local v3, "$i$a$-runCatching-AudioEngine$stopRenderer$1":I
    const-wide/16 v4, 0x12c

    invoke-virtual {v0, v4, v5}, Ljava/lang/Thread;->join(J)V

    .end local v2    # "$this$stopRenderer_u24lambda_u2413":Lcom/multitrack/app/audio/AudioEngine;
    .end local v3    # "$i$a$-runCatching-AudioEngine$stopRenderer$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/multitrack/app/audio/AudioEngine;->track:Landroid/media/AudioTrack;

    .line 303
    .local v2, "at":Landroid/media/AudioTrack;
    iput-object v1, p0, Lcom/multitrack/app/audio/AudioEngine;->track:Landroid/media/AudioTrack;

    .line 304
    const/4 v1, -0x1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->pendingSeek:I

    .line 305
    if-eqz v2, :cond_1

    .line 306
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/audio/AudioEngine;

    .local v1, "$this$stopRenderer_u24lambda_u2414":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v3, 0x0

    .line 307
    .local v3, "$i$a$-runCatching-AudioEngine$stopRenderer$2":I
    invoke-virtual {v2}, Landroid/media/AudioTrack;->pause()V

    .line 308
    invoke-virtual {v2}, Landroid/media/AudioTrack;->flush()V

    .line 309
    invoke-virtual {v2}, Landroid/media/AudioTrack;->stop()V

    .line 310
    invoke-virtual {v2}, Landroid/media/AudioTrack;->release()V

    .line 311
    nop

    .end local v1    # "$this$stopRenderer_u24lambda_u2414":Lcom/multitrack/app/audio/AudioEngine;
    .end local v3    # "$i$a$-runCatching-AudioEngine$stopRenderer$2":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 306
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public final clearClip()V
    .locals 1

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->clipL:Z

    .line 67
    iput-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->clipR:Z

    .line 68
    return-void
.end method

.method public final getClipL()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->clipL:Z

    return v0
.end method

.method public final getClipR()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->clipR:Z

    return v0
.end method

.method public final getLevelDb()F
    .locals 1

    .line 54
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    return v0
.end method

.method public final getLevelDbL()F
    .locals 1

    .line 56
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    return v0
.end method

.method public final getLevelDbR()F
    .locals 1

    .line 57
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    return v0
.end method

.method public final getMasterGain()F
    .locals 1

    .line 78
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine;->masterGain:F

    return v0
.end method

.method public final getOnStopped()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine;->onStopped:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public final getPlayheadFrame()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    return v0
.end method

.method public final getPosition()I
    .locals 1

    .line 127
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    return v0
.end method

.method public final isPlaying()Z
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playing:Z

    return v0
.end method

.method public final pause()V
    .locals 1

    .line 261
    iget-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playing:Z

    if-nez v0, :cond_0

    return-void

    .line 262
    :cond_0
    invoke-direct {p0}, Lcom/multitrack/app/audio/AudioEngine;->stopRenderer()V

    .line 263
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playing:Z

    .line 264
    return-void
.end method

.method public final renderMix()Lcom/multitrack/app/audio/AudioEngine$MixResult;
    .locals 14

    .line 538
    sget-object v0, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v0}, Lcom/multitrack/app/model/Project;->projectLength()I

    move-result v0

    .line 539
    .local v0, "end":I
    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return-object v1

    .line 540
    :cond_0
    sget-object v2, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project;->getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 541
    :cond_1
    new-array v1, v0, [F

    .line 542
    .local v1, "left":[F
    new-array v2, v0, [F

    .line 543
    .local v2, "right":[F
    const/16 v3, 0x2000

    new-array v10, v3, [F

    .line 544
    .local v10, "bufL":[F
    new-array v11, v3, [F

    .line 545
    .local v11, "bufR":[F
    const/4 v4, 0x0

    move v12, v4

    .line 546
    .local v12, "pos":I
    :goto_0
    if-ge v12, v0, :cond_2

    .line 547
    sub-int v4, v0, v12

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 548
    .local v13, "n":I
    const/4 v4, 0x0

    invoke-static {v10, v4}, Ljava/util/Arrays;->fill([FF)V

    .line 549
    invoke-static {v11, v4}, Ljava/util/Arrays;->fill([FF)V

    .line 550
    const/4 v9, 0x0

    move-object v4, p0

    move v5, v12

    move v6, v13

    move-object v7, v10

    move-object v8, v11

    invoke-direct/range {v4 .. v9}, Lcom/multitrack/app/audio/AudioEngine;->accumulate(II[F[FI)V

    .line 551
    const/4 v4, 0x0

    invoke-static {v10, v4, v1, v12, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 552
    invoke-static {v11, v4, v2, v12, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 553
    add-int/2addr v12, v13

    .end local v13    # "n":I
    goto :goto_0

    .line 555
    :cond_2
    iget-object v3, p0, Lcom/multitrack/app/audio/AudioEngine;->exportEq:Lcom/multitrack/app/audio/ProQProcessor;

    invoke-virtual {v3}, Lcom/multitrack/app/audio/ProQProcessor;->reset()V

    .line 556
    iget-object v3, p0, Lcom/multitrack/app/audio/AudioEngine;->exportEq:Lcom/multitrack/app/audio/ProQProcessor;

    const v4, 0xac44

    invoke-virtual {v3, v1, v2, v4}, Lcom/multitrack/app/audio/ProQProcessor;->processBuffer([F[FI)V

    .line 557
    new-instance v3, Lcom/multitrack/app/audio/AudioEngine$MixResult;

    invoke-direct {v3, v1, v2, v0}, Lcom/multitrack/app/audio/AudioEngine$MixResult;-><init>([F[FI)V

    return-object v3
.end method

.method public final resume()V
    .locals 7

    .line 267
    iget-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playing:Z

    if-eqz v0, :cond_0

    return-void

    .line 268
    :cond_0
    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    iget-boolean v3, p0, Lcom/multitrack/app/audio/AudioEngine;->loop:Z

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/multitrack/app/audio/AudioEngine;->start$default(Lcom/multitrack/app/audio/AudioEngine;IZIILjava/lang/Object;)V

    .line 269
    return-void
.end method

.method public final declared-synchronized seek(I)V
    .locals 2
    .param p1, "frame"    # I

    monitor-enter p0

    .line 284
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 285
    .local v0, "f":I
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    .line 286
    iget-boolean v1, p0, Lcom/multitrack/app/audio/AudioEngine;->playing:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/multitrack/app/audio/AudioEngine;->running:Z

    if-eqz v1, :cond_0

    .line 287
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->pendingSeek:I

    goto :goto_0

    .line 289
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioEngine;
    :cond_0
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->fromFrame:I

    .line 290
    const/4 v1, -0x1

    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->pendingSeek:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 292
    :goto_0
    monitor-exit p0

    return-void

    .line 283
    .end local v0    # "f":I
    .end local p1    # "frame":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final setClipL(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 62
    iput-boolean p1, p0, Lcom/multitrack/app/audio/AudioEngine;->clipL:Z

    return-void
.end method

.method public final setClipR(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 63
    iput-boolean p1, p0, Lcom/multitrack/app/audio/AudioEngine;->clipR:Z

    return-void
.end method

.method public final setLevelDb(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 54
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    return-void
.end method

.method public final setLevelDbL(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 56
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    return-void
.end method

.method public final setLevelDbR(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 57
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    return-void
.end method

.method public final setLoop(Z)V
    .locals 0
    .param p1, "v"    # Z

    .line 128
    iput-boolean p1, p0, Lcom/multitrack/app/audio/AudioEngine;->loop:Z

    return-void
.end method

.method public final setMasterGain(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 78
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine;->masterGain:F

    return-void
.end method

.method public final setOnStopped(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .param p1, "<set-?>"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lcom/multitrack/app/audio/AudioEngine;->onStopped:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final setPlayheadFrame(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 48
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    return-void
.end method

.method public final declared-synchronized start(IZI)V
    .locals 7
    .param p1, "from"    # I
    .param p2, "loopEnabled"    # Z
    .param p3, "endAt"    # I

    monitor-enter p0

    .line 133
    :try_start_0
    invoke-direct {p0}, Lcom/multitrack/app/audio/AudioEngine;->stopRenderer()V

    .line 134
    iput-boolean p2, p0, Lcom/multitrack/app/audio/AudioEngine;->loop:Z

    .line 135
    iput p3, p0, Lcom/multitrack/app/audio/AudioEngine;->stopAt:I

    .line 136
    sget-object v0, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v0}, Lcom/multitrack/app/model/Project;->projectLength()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 137
    .local v0, "end":I
    if-gtz v0, :cond_0

    monitor-exit p0

    return-void

    .line 138
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v1

    .line 139
    .local v1, "f":I
    const/4 v2, -0x1

    iput v2, p0, Lcom/multitrack/app/audio/AudioEngine;->pendingSeek:I

    .line 140
    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->fromFrame:I

    .line 141
    iput v1, p0, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    .line 142
    const/high16 v2, -0x3d900000    # -60.0f

    iput v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDb:F

    .line 143
    iput v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbL:F

    .line 144
    iput v2, p0, Lcom/multitrack/app/audio/AudioEngine;->levelDbR:F

    .line 146
    invoke-virtual {p0}, Lcom/multitrack/app/audio/AudioEngine;->clearClip()V

    .line 147
    invoke-direct {p0}, Lcom/multitrack/app/audio/AudioEngine;->clearPeakRing()V

    .line 148
    iget-object v2, p0, Lcom/multitrack/app/audio/AudioEngine;->eqProcessor:Lcom/multitrack/app/audio/ProQProcessor;

    invoke-virtual {v2}, Lcom/multitrack/app/audio/ProQProcessor;->reset()V

    .line 149
    sget-object v2, Lcom/multitrack/app/audio/SpectrumAnalyzer;->INSTANCE:Lcom/multitrack/app/audio/SpectrumAnalyzer;

    invoke-virtual {v2}, Lcom/multitrack/app/audio/SpectrumAnalyzer;->clear()V

    .line 151
    invoke-direct {p0}, Lcom/multitrack/app/audio/AudioEngine;->createAudioTrack()Landroid/media/AudioTrack;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v2, :cond_1

    monitor-exit p0

    return-void

    .line 152
    .local v2, "at":Landroid/media/AudioTrack;
    :cond_1
    :try_start_2
    iput-object v2, p0, Lcom/multitrack/app/audio/AudioEngine;->track:Landroid/media/AudioTrack;

    .line 153
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/multitrack/app/audio/AudioEngine;->running:Z

    .line 154
    iput-boolean v3, p0, Lcom/multitrack/app/audio/AudioEngine;->playing:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 155
    :try_start_3
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/multitrack/app/audio/AudioEngine;

    .line 587
    .local v4, "$this$start_u24lambda_u240":Lcom/multitrack/app/audio/AudioEngine;
    const/4 v5, 0x0

    .line 155
    .local v5, "$i$a$-runCatching-AudioEngine$start$1":I
    invoke-virtual {v2}, Landroid/media/AudioTrack;->play()V

    .end local v4    # "$this$start_u24lambda_u240":Lcom/multitrack/app/audio/AudioEngine;
    .end local v5    # "$i$a$-runCatching-AudioEngine$start$1":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    :try_start_4
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    :goto_0
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v2}, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda0;-><init>(Lcom/multitrack/app/audio/AudioEngine;Landroid/media/AudioTrack;)V

    const-string v6, "cyril-mix-render"

    invoke-direct {v4, v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 157
    .local v4, "t":Ljava/lang/Thread;
    invoke-virtual {v4, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 158
    const/16 v3, 0xa

    invoke-virtual {v4, v3}, Ljava/lang/Thread;->setPriority(I)V

    .line 159
    iput-object v4, p0, Lcom/multitrack/app/audio/AudioEngine;->thread:Ljava/lang/Thread;

    .line 160
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 161
    monitor-exit p0

    return-void

    .line 132
    .end local v0    # "end":I
    .end local v1    # "f":I
    .end local v2    # "at":Landroid/media/AudioTrack;
    .end local v4    # "t":Ljava/lang/Thread;
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioEngine;
    .end local p1    # "from":I
    .end local p2    # "loopEnabled":Z
    .end local p3    # "endAt":I
    :catchall_1
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1
.end method

.method public final stop()V
    .locals 1

    .line 272
    invoke-direct {p0}, Lcom/multitrack/app/audio/AudioEngine;->stopRenderer()V

    .line 273
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playing:Z

    .line 274
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->playheadFrame:I

    .line 275
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine;->fromFrame:I

    .line 276
    return-void
.end method
