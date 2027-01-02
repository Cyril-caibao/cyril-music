.class public final Lcom/multitrack/app/player/playback/PlaybackManager;
.super Ljava/lang/Object;
.source "PlaybackManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlaybackManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaybackManager.kt\ncom/multitrack/app/player/playback/PlaybackManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,632:1\n1#2:633\n350#3,7:634\n777#3:641\n788#3:642\n1864#3,2:643\n789#3,2:645\n1866#3:647\n791#3:648\n350#3,7:649\n777#3:656\n788#3:657\n1864#3,2:658\n789#3,2:660\n1866#3:662\n791#3:663\n1549#3:664\n1620#3,3:665\n1549#3:668\n1620#3,3:669\n1477#3:672\n1502#3,3:673\n1505#3,3:683\n1549#3:686\n1620#3,3:687\n1549#3:690\n1620#3,3:691\n777#3:694\n788#3:695\n1864#3,2:696\n789#3,2:698\n1866#3:700\n791#3:701\n1549#3:702\n1620#3,3:703\n350#3,7:706\n372#4,7:676\n*S KotlinDebug\n*F\n+ 1 PlaybackManager.kt\ncom/multitrack/app/player/playback/PlaybackManager\n*L\n232#1:634,7\n322#1:641\n322#1:642\n322#1:643,2\n322#1:645,2\n322#1:647\n322#1:648\n324#1:649,7\n325#1:656\n325#1:657\n325#1:658,2\n325#1:660,2\n325#1:662\n325#1:663\n329#1:664\n329#1:665,3\n350#1:668\n350#1:669,3\n353#1:672\n353#1:673,3\n353#1:683,3\n355#1:686\n355#1:687,3\n362#1:690\n362#1:691,3\n430#1:694\n430#1:695\n430#1:696,2\n430#1:698,2\n430#1:700\n430#1:701\n440#1:702\n440#1:703,3\n528#1:706,7\n353#1:676,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009b\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0010\u0007\n\u0002\u0008\u0013\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001 \u0008\u0007\u0018\u00002\u00020\u0001:\u0001jB\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J8\u00101\u001a\u0002022\u0006\u00103\u001a\u00020\r2\u0008\u0008\u0002\u00104\u001a\u00020\u00162\n\u0008\u0002\u00105\u001a\u0004\u0018\u00010\u001a2\n\u0008\u0002\u00106\u001a\u0004\u0018\u00010\rH\u0086@\u00a2\u0006\u0002\u00107J\u0018\u00108\u001a\u0002022\u0006\u00109\u001a\u00020\u00182\u0006\u0010:\u001a\u00020$H\u0002J\u0010\u0010;\u001a\u0002022\u0006\u0010:\u001a\u00020<H\u0002J\u0012\u0010=\u001a\u0004\u0018\u00010>2\u0006\u0010?\u001a\u00020(H\u0002J\u0010\u0010@\u001a\u0002022\u0006\u0010A\u001a\u00020BH\u0002J\u0006\u0010C\u001a\u000202J\u0006\u0010D\u001a\u000202J\u0006\u0010E\u001a\u000202J\u0006\u0010F\u001a\u00020\u0016J\u0006\u0010G\u001a\u000202J\u0006\u0010H\u001a\u000202J\u0006\u0010I\u001a\u000202J\u0006\u0010J\u001a\u000202J\u0014\u0010K\u001a\u0002022\u000c\u0010L\u001a\u0008\u0012\u0004\u0012\u00020\r0\'J\u0010\u0010M\u001a\u00020\u001a2\u0006\u00109\u001a\u00020<H\u0002J\u001a\u0010N\u001a\u0002022\u0008\u0008\u0002\u0010O\u001a\u00020\r2\u0008\u0008\u0002\u0010P\u001a\u00020\u0016J\u0006\u0010Q\u001a\u000202J\u0010\u0010R\u001a\u0002022\u0006\u0010:\u001a\u00020<H\u0002J\"\u0010S\u001a\u0002022\u0008\u0010:\u001a\u0004\u0018\u00010<2\u0006\u0010T\u001a\u00020U2\u0006\u0010V\u001a\u00020\rH\u0002J\u0006\u0010W\u001a\u00020\u001aJ\u0006\u0010X\u001a\u000202J\u000e\u0010Y\u001a\u00020\u0016H\u0086@\u00a2\u0006\u0002\u0010ZJ\u000e\u0010[\u001a\u0002022\u0006\u0010\\\u001a\u00020\rJ\u000e\u0010]\u001a\u0002022\u0006\u0010\\\u001a\u00020\rJ\u000e\u0010^\u001a\u0002022\u0006\u0010_\u001a\u00020\u0016J\u000e\u0010`\u001a\u0002022\u0006\u0010a\u001a\u00020\u001aJ\u000e\u0010b\u001a\u0002022\u0006\u0010c\u001a\u00020UJ\u0008\u0010d\u001a\u000202H\u0002J\u0008\u0010e\u001a\u000202H\u0002J\u0006\u0010f\u001a\u000202J\u0006\u0010g\u001a\u000202J\u000c\u0010h\u001a\u00020i*\u00020(H\u0002R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u000f\u001a\u0004\u0018\u00010\r8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R\u0012\u0010\u0012\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001d\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u001eR\u0010\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010!R\u000e\u0010\"\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010&\u001a\u0008\u0012\u0004\u0012\u00020(0\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010*\u001a\u0008\u0012\u0004\u0012\u00020(0\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0017\u0010+\u001a\u0008\u0012\u0004\u0012\u00020\u000b0,\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008-\u0010.R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006k"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/PlaybackManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "queueRepo",
        "Lcom/multitrack/app/player/data/QueueRepository;",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "(Landroid/content/Context;Lcom/multitrack/app/player/data/QueueRepository;Lkotlinx/coroutines/CoroutineScope;)V",
        "_state",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lcom/multitrack/app/player/playback/PlaybackUi;",
        "abEnd",
        "",
        "abStart",
        "activeQueue",
        "getActiveQueue",
        "()Ljava/lang/Long;",
        "activeQueueId",
        "Ljava/lang/Long;",
        "autoGainSongId",
        "connecting",
        "",
        "controller",
        "Landroidx/media3/session/MediaController;",
        "errAttempts",
        "",
        "errSongId",
        "errTotal",
        "expectedIndex",
        "Ljava/lang/Integer;",
        "listener",
        "com/multitrack/app/player/playback/PlaybackManager$listener$1",
        "Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;",
        "manualShuffle",
        "pending",
        "Lcom/multitrack/app/player/playback/PlaybackManager$Pending;",
        "queueCursor",
        "queueOrder",
        "",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "sleepAt",
        "songs",
        "state",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "ticker",
        "Lkotlinx/coroutines/Job;",
        "activate",
        "",
        "queueId",
        "autoPlay",
        "startIndex",
        "startSongId",
        "(JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "apply",
        "c",
        "p",
        "applyAutoGain",
        "Landroidx/media3/common/Player;",
        "artworkUri",
        "Landroid/net/Uri;",
        "song",
        "autoRecover",
        "error",
        "Landroidx/media3/common/PlaybackException;",
        "clearAb",
        "connect",
        "cycleRepeat",
        "isAutoGainOn",
        "markA",
        "markB",
        "next",
        "onAppBackground",
        "onQueueReordered",
        "newSongIds",
        "originalIndexOfCurrent",
        "persistCursor",
        "positionMs",
        "resetPosition",
        "prev",
        "publish",
        "rampVolume",
        "target",
        "",
        "songId",
        "remainingSleepMinutes",
        "repostNotification",
        "restoreLastIfAny",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "seekRelative",
        "ms",
        "seekTo",
        "setAutoGain",
        "on",
        "setSleepMinutes",
        "minutes",
        "setSpeed",
        "v",
        "startTicker",
        "syncAb",
        "toggle",
        "toggleShuffle",
        "toMediaItem",
        "Landroidx/media3/common/MediaItem;",
        "Pending",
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
.field private final _state:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;"
        }
    .end annotation
.end field

.field private abEnd:J

.field private abStart:J

.field private activeQueueId:Ljava/lang/Long;

.field private autoGainSongId:J

.field private connecting:Z

.field private final context:Landroid/content/Context;

.field private controller:Landroidx/media3/session/MediaController;

.field private errAttempts:I

.field private errSongId:J

.field private errTotal:I

.field private expectedIndex:Ljava/lang/Integer;

.field private final listener:Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;

.field private manualShuffle:Z

.field private pending:Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

.field private queueCursor:I

.field private queueOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private sleepAt:J

.field private songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;"
        }
    .end annotation
.end field

.field private ticker:Lkotlinx/coroutines/Job;


# direct methods
.method public static synthetic $r8$lambda$mMWQKhixyq2tWveGA54RjTVEbaY(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/google/common/util/concurrent/ListenableFuture;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->connect$lambda$9(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/google/common/util/concurrent/ListenableFuture;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/PlaybackManager;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/multitrack/app/player/data/QueueRepository;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 28
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "queueRepo"    # Lcom/multitrack/app/player/data/QueueRepository;
    .param p3, "scope"    # Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "context"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "queueRepo"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "scope"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    .line 48
    iput-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    .line 49
    iput-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 52
    new-instance v4, Lcom/multitrack/app/player/playback/PlaybackUi;

    move-object v5, v4

    const/16 v26, 0x3fff

    const/16 v27, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    invoke-direct/range {v5 .. v27}, Lcom/multitrack/app/player/playback/PlaybackUi;-><init>(ZZJJIIJFZIJJJLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    iput-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 53
    iget-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v4}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    iput-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->state:Lkotlinx/coroutines/flow/StateFlow;

    .line 60
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    .line 62
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueOrder:Ljava/util/List;

    .line 65
    const-wide/16 v4, -0x1

    iput-wide v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    .line 66
    iput-wide v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    .line 71
    iput-wide v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->autoGainSongId:J

    .line 88
    new-instance v6, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;

    invoke-direct {v6, v0}, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;)V

    iput-object v6, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->listener:Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;

    .line 112
    iput-wide v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->errSongId:J

    .line 46
    return-void
.end method

.method public static final synthetic access$autoRecover(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/PlaybackException;)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "error"    # Landroidx/media3/common/PlaybackException;

    .line 46
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->autoRecover(Landroidx/media3/common/PlaybackException;)V

    return-void
.end method

.method public static final synthetic access$getAbEnd$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J
    .locals 2
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 46
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    return-wide v0
.end method

.method public static final synthetic access$getAbStart$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J
    .locals 2
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 46
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    return-wide v0
.end method

.method public static final synthetic access$getAutoGainSongId$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J
    .locals 2
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 46
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->autoGainSongId:J

    return-wide v0
.end method

.method public static final synthetic access$getController$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Landroidx/media3/session/MediaController;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 46
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    return-object v0
.end method

.method public static final synthetic access$getQueueRepo$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Lcom/multitrack/app/player/data/QueueRepository;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 46
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    return-object v0
.end method

.method public static final synthetic access$getSleepAt$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J
    .locals 2
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 46
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->sleepAt:J

    return-wide v0
.end method

.method public static final synthetic access$get_state$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 46
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object v0
.end method

.method public static final synthetic access$originalIndexOfCurrent(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;)I
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "c"    # Landroidx/media3/common/Player;

    .line 46
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->originalIndexOfCurrent(Landroidx/media3/common/Player;)I

    move-result v0

    return v0
.end method

.method public static final synthetic access$publish(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "p"    # Landroidx/media3/common/Player;

    .line 46
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->publish(Landroidx/media3/common/Player;)V

    return-void
.end method

.method public static final synthetic access$rampVolume(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;FJ)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "p"    # Landroidx/media3/common/Player;
    .param p2, "target"    # F
    .param p3, "songId"    # J

    .line 46
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/multitrack/app/player/playback/PlaybackManager;->rampVolume(Landroidx/media3/common/Player;FJ)V

    return-void
.end method

.method public static final synthetic access$setErrTotal$p(Lcom/multitrack/app/player/playback/PlaybackManager;I)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "<set-?>"    # I

    .line 46
    iput p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->errTotal:I

    return-void
.end method

.method public static final synthetic access$setExpectedIndex$p(Lcom/multitrack/app/player/playback/PlaybackManager;Ljava/lang/Integer;)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 46
    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->expectedIndex:Ljava/lang/Integer;

    return-void
.end method

.method public static final synthetic access$setQueueCursor$p(Lcom/multitrack/app/player/playback/PlaybackManager;I)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "<set-?>"    # I

    .line 46
    iput p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueCursor:I

    return-void
.end method

.method public static final synthetic access$setSleepAt$p(Lcom/multitrack/app/player/playback/PlaybackManager;J)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "<set-?>"    # J

    .line 46
    iput-wide p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->sleepAt:J

    return-void
.end method

.method public static synthetic activate$default(Lcom/multitrack/app/player/playback/PlaybackManager;JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 217
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    .line 219
    const/4 p3, 0x1

    move v3, p3

    goto :goto_0

    .line 217
    :cond_0
    move v3, p3

    :goto_0
    and-int/lit8 p3, p7, 0x4

    const/4 p8, 0x0

    if-eqz p3, :cond_1

    .line 220
    move-object v4, p8

    goto :goto_1

    .line 217
    :cond_1
    move-object v4, p4

    :goto_1
    and-int/lit8 p3, p7, 0x8

    if-eqz p3, :cond_2

    .line 221
    move-object v5, p8

    goto :goto_2

    .line 217
    :cond_2
    move-object v5, p5

    :goto_2
    move-object v0, p0

    move-wide v1, p1

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/multitrack/app/player/playback/PlaybackManager;->activate(JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final apply(Landroidx/media3/session/MediaController;Lcom/multitrack/app/player/playback/PlaybackManager$Pending;)V
    .locals 23
    .param p1, "c"    # Landroidx/media3/session/MediaController;
    .param p2, "p"    # Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    .line 426
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getList()Ljava/util/List;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getIndex()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/data/SongEntity;

    .line 427
    .local v2, "target":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v3, 0x0

    .line 428
    .local v3, "ordered":Ljava/util/List;
    const/4 v4, 0x0

    .line 429
    .local v4, "startIdx":I
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getShuffle()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 430
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getList()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 694
    .local v8, "$i$f$filterIndexed":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v7

    .local v10, "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 695
    .local v11, "$i$f$filterIndexedTo":I
    move-object v12, v10

    .local v12, "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 696
    .local v13, "$i$f$forEachIndexed":I
    const/4 v14, 0x0

    .line 697
    .local v14, "index$iv$iv$iv":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_3

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .local v16, "item$iv$iv$iv":Ljava/lang/Object;
    add-int/lit8 v17, v14, 0x1

    .end local v14    # "index$iv$iv$iv":I
    .local v17, "index$iv$iv$iv":I
    if-gez v14, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .local v14, "index$iv$iv":I
    :cond_0
    move-object/from16 v18, v16

    .local v18, "element$iv$iv":Ljava/lang/Object;
    const/16 v19, 0x0

    .line 698
    .local v19, "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move-object/from16 v6, v18

    .end local v18    # "element$iv$iv":Ljava/lang/Object;
    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v6

    check-cast v18, Lcom/multitrack/app/player/data/SongEntity;

    move/from16 v18, v14

    .local v18, "i":I
    const/16 v20, 0x0

    .line 430
    .local v20, "$i$a$-filterIndexed-PlaybackManager$apply$1":I
    move-object/from16 v21, v2

    .end local v2    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .local v21, "target":Lcom/multitrack/app/player/data/SongEntity;
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getIndex()I

    move-result v2

    move-object/from16 v22, v3

    move/from16 v3, v18

    .end local v18    # "i":I
    .local v3, "i":I
    .local v22, "ordered":Ljava/util/List;
    if-eq v3, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 698
    .end local v3    # "i":I
    .end local v20    # "$i$a$-filterIndexed-PlaybackManager$apply$1":I
    :goto_1
    if-eqz v2, :cond_2

    invoke-interface {v9, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 699
    :cond_2
    nop

    .line 697
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .end local v14    # "index$iv$iv":I
    .end local v19    # "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move/from16 v14, v17

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    .end local v16    # "item$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 700
    .end local v17    # "index$iv$iv$iv":I
    .end local v21    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .end local v22    # "ordered":Ljava/util/List;
    .restart local v2    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .local v3, "ordered":Ljava/util/List;
    .local v14, "index$iv$iv$iv":I
    :cond_3
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    .line 701
    .end local v2    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .end local v3    # "ordered":Ljava/util/List;
    .end local v12    # "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEachIndexed":I
    .end local v14    # "index$iv$iv$iv":I
    .restart local v21    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .restart local v22    # "ordered":Ljava/util/List;
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$filterIndexedTo":I
    move-object v2, v9

    check-cast v2, Ljava/util/List;

    .line 694
    nop

    .end local v7    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterIndexed":I
    check-cast v2, Ljava/lang/Iterable;

    .line 430
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->shuffled(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v5, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 431
    .end local v22    # "ordered":Ljava/util/List;
    .local v2, "ordered":Ljava/util/List;
    const/4 v3, 0x0

    .end local v4    # "startIdx":I
    .local v3, "startIdx":I
    goto :goto_2

    .line 433
    .end local v21    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .local v2, "target":Lcom/multitrack/app/player/data/SongEntity;
    .local v3, "ordered":Ljava/util/List;
    .restart local v4    # "startIdx":I
    :cond_4
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    .end local v2    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .end local v3    # "ordered":Ljava/util/List;
    .restart local v21    # "target":Lcom/multitrack/app/player/data/SongEntity;
    .restart local v22    # "ordered":Ljava/util/List;
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getList()Ljava/util/List;

    move-result-object v2

    .line 434
    .end local v22    # "ordered":Ljava/util/List;
    .local v2, "ordered":Ljava/util/List;
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getIndex()I

    move-result v3

    .line 436
    .end local v4    # "startIdx":I
    .local v3, "startIdx":I
    :goto_2
    iput-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    .line 437
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getShuffle()Z

    move-result v4

    iput-boolean v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    .line 438
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getRepeat()I

    move-result v4

    # 4.1.7：保留单曲循环(1)。原逻辑把所有非 0 都改成 2，切歌/重新应用队列后单曲循环会变成列表循环。
    invoke-virtual {v1, v4}, Landroidx/media3/session/MediaController;->setRepeatMode(I)V

    :goto_3

    .line 439
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroidx/media3/session/MediaController;->setShuffleModeEnabled(Z)V

    .line 440
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 702
    .local v5, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 703
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 704
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/multitrack/app/player/data/SongEntity;

    .local v11, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v12, 0x0

    .line 440
    .local v12, "$i$a$-map-PlaybackManager$apply$2":I
    invoke-direct {v0, v11}, Lcom/multitrack/app/player/playback/PlaybackManager;->toMediaItem(Lcom/multitrack/app/player/data/SongEntity;)Landroidx/media3/common/MediaItem;

    move-result-object v11

    .line 704
    .end local v11    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v12    # "$i$a$-map-PlaybackManager$apply$2":I
    invoke-interface {v6, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 705
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    check-cast v6, Ljava/util/List;

    .line 702
    nop

    .line 440
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getPos()J

    move-result-wide v4

    invoke-virtual {v1, v6, v3, v4, v5}, Landroidx/media3/session/MediaController;->setMediaItems(Ljava/util/List;IJ)V

    .line 441
    invoke-virtual/range {p1 .. p1}, Landroidx/media3/session/MediaController;->prepare()V

    .line 442
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->getAutoPlay()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroidx/media3/session/MediaController;->play()V

    goto :goto_5

    :cond_7
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroidx/media3/session/MediaController;->setPlayWhenReady(Z)V

    .line 445
    :goto_5
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v4

    .line 446
    .local v4, "targetId":J
    iget-object v6, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v7, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;

    const/4 v8, 0x0

    invoke-direct {v7, v0, v4, v5, v8}, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;JLkotlin/coroutines/Continuation;)V

    move-object v9, v7

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 461
    return-void
.end method

.method private final applyAutoGain(Landroidx/media3/common/Player;)V
    .locals 6
    .param p1, "p"    # Landroidx/media3/common/Player;

    .line 538
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentMediaItemIndex()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/SongEntity;

    if-nez v0, :cond_0

    return-void

    .line 539
    .local v0, "song":Lcom/multitrack/app/player/data/SongEntity;
    :cond_0
    invoke-virtual {v0}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->autoGainSongId:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    return-void

    .line 540
    :cond_1
    invoke-virtual {v0}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->autoGainSongId:J

    .line 541
    sget-object v1, Lcom/multitrack/app/player/playback/Loudness;->INSTANCE:Lcom/multitrack/app/player/playback/Loudness;

    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/multitrack/app/player/playback/Loudness;->enabled(Landroid/content/Context;)Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cond_2

    .line 542
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 633
    .local v1, "$this$applyAutoGain_u24lambda_u2428":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v3, 0x0

    .line 542
    .local v3, "$i$a$-runCatching-PlaybackManager$applyAutoGain$1":I
    invoke-interface {p1, v2}, Landroidx/media3/common/Player;->setVolume(F)V

    .end local v1    # "$this$applyAutoGain_u24lambda_u2428":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v3    # "$i$a$-runCatching-PlaybackManager$applyAutoGain$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    :goto_0
    return-void

    .line 545
    :cond_2
    sget-object v1, Lcom/multitrack/app/player/playback/Loudness;->INSTANCE:Lcom/multitrack/app/player/playback/Loudness;

    iget-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v3, v0}, Lcom/multitrack/app/player/playback/Loudness;->cachedGain(Landroid/content/Context;Lcom/multitrack/app/player/data/SongEntity;)Ljava/lang/Float;

    move-result-object v1

    .line 546
    .local v1, "known":Ljava/lang/Float;
    if-eqz v1, :cond_3

    .line 547
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/multitrack/app/player/playback/PlaybackManager;->rampVolume(Landroidx/media3/common/Player;FJ)V

    goto :goto_2

    .line 549
    :cond_3
    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 633
    .local v3, "$this$applyAutoGain_u24lambda_u2429":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v4, 0x0

    .line 549
    .local v4, "$i$a$-runCatching-PlaybackManager$applyAutoGain$2":I
    invoke-interface {p1, v2}, Landroidx/media3/common/Player;->setVolume(F)V

    .end local v3    # "$this$applyAutoGain_u24lambda_u2429":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v4    # "$i$a$-runCatching-PlaybackManager$applyAutoGain$2":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    :goto_1
    sget-object v2, Lcom/multitrack/app/player/playback/Loudness;->INSTANCE:Lcom/multitrack/app/player/playback/Loudness;

    iget-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    new-instance v4, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;

    invoke-direct {v4, p0, v0}, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/multitrack/app/player/data/SongEntity;)V

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v2, v3, v0, v4}, Lcom/multitrack/app/player/playback/Loudness;->measureAsync(Landroid/content/Context;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/jvm/functions/Function1;)V

    .line 555
    :goto_2
    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentMediaItemIndex()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/data/SongEntity;

    if-eqz v2, :cond_4

    .line 633
    .local v2, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v3, 0x0

    .line 555
    .local v3, "$i$a$-let-PlaybackManager$applyAutoGain$4":I
    sget-object v4, Lcom/multitrack/app/player/playback/Loudness;->INSTANCE:Lcom/multitrack/app/player/playback/Loudness;

    iget-object v5, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-virtual {v4, v5, v2}, Lcom/multitrack/app/player/playback/Loudness;->prefetch(Landroid/content/Context;Lcom/multitrack/app/player/data/SongEntity;)V

    .line 556
    .end local v2    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v3    # "$i$a$-let-PlaybackManager$applyAutoGain$4":I
    :cond_4
    return-void
.end method

.method private final artworkUri(Lcom/multitrack/app/player/data/SongEntity;)Landroid/net/Uri;
    .locals 10
    .param p1, "song"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 625
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "covers/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 626
    .local v0, "custom":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    cmp-long v1, v1, v4

    if-lez v1, :cond_0

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    return-object v1

    .line 627
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "art/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 628
    .local v1, "cached":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    return-object v2

    .line 629
    :cond_1
    const/4 v2, 0x0

    return-object v2
.end method

.method private final autoRecover(Landroidx/media3/common/PlaybackException;)V
    .locals 45
    .param p1, "error"    # Landroidx/media3/common/PlaybackException;

    .line 126
    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    .line 127
    .local v2, "c":Landroidx/media3/session/MediaController;
    if-eqz v2, :cond_e

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_b

    .line 136
    :cond_0
    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getCurrentMediaItemIndex()I

    move-result v3

    .line 137
    .local v3, "idx":I
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/SongEntity;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v4

    goto :goto_1

    .line 138
    :cond_1
    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v0, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 137
    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    goto :goto_1

    .line 138
    :cond_3
    const-wide/16 v4, -0x1

    .line 137
    :goto_1
    nop

    .line 139
    .local v4, "songId":J
    iget-wide v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errSongId:J

    cmp-long v0, v4, v6

    const/4 v6, 0x0

    if-eqz v0, :cond_4

    iput-wide v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errSongId:J

    iput v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errAttempts:I

    .line 140
    :cond_4
    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errAttempts:I

    const/4 v7, 0x1

    add-int/2addr v0, v7

    iput v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errAttempts:I

    .line 141
    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errTotal:I

    add-int/2addr v0, v7

    iput v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errTotal:I

    .line 142
    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errTotal:I

    const/16 v8, 0xa

    if-le v0, v8, :cond_5

    # 4.2.0：错误自动恢复触发的暂停不抢播
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onInternalPause()V

    .line 143
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 633
    .local v0, "$this$autoRecover_u24lambda_u241":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v6, 0x0

    .line 143
    .local v6, "$i$a$-runCatching-PlaybackManager$autoRecover$2":I
    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->pause()V

    .end local v0    # "$this$autoRecover_u24lambda_u241":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v6    # "$i$a$-runCatching-PlaybackManager$autoRecover$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    :goto_2
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/multitrack/app/player/playback/PlaybackUi;

    .line 145
    nop

    .line 144
    nop

    .line 146
    invoke-virtual/range {p1 .. p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u8fde\u7eed\u591a\u6b21\u64ad\u653e\u5931\u8d25\uff0c\u5df2\u505c\u6b62\u81ea\u52a8\u6062\u590d\uff08"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\uff09"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    .line 144
    const/16 v28, 0x1ffd

    const/16 v29, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const-wide/16 v25, 0x0

    invoke-static/range {v7 .. v29}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v6

    invoke-interface {v0, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 148
    return-void

    .line 151
    :cond_5
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getPlayWhenReady()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    move v0, v6

    goto :goto_4

    :cond_7
    :goto_3
    move v0, v7

    :goto_4
    move v8, v0

    .line 152
    .local v8, "wasPlaying":Z
    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getDuration()J

    move-result-wide v9

    .line 153
    .local v9, "dur":J
    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    invoke-static {v11, v12, v13, v14}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v11

    .line 155
    .local v11, "pos":J
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v9, v15

    if-eqz v0, :cond_8

    cmp-long v0, v9, v13

    if-lez v0, :cond_8

    const/16 v0, 0x3e8

    int-to-long v6, v0

    add-long/2addr v6, v11

    cmp-long v0, v6, v9

    if-ltz v0, :cond_8

    const/4 v6, 0x1

    goto :goto_5

    :cond_8
    const/4 v6, 0x0

    .line 157
    .local v6, "tailBad":Z
    :goto_5
    const/4 v0, 0x0

    .local v0, "jumpTo":I
    move v7, v3

    .line 158
    .end local v0    # "jumpTo":I
    .local v7, "jumpTo":I
    const/16 v17, 0x0

    .line 159
    .local v17, "msg":Ljava/lang/String;
    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errAttempts:I

    const/4 v13, 0x3

    if-gt v0, v13, :cond_b

    if-nez v6, :cond_b

    .line 161
    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errAttempts:I

    int-to-long v13, v0

    const-wide/16 v20, 0x3e8

    mul-long v13, v13, v20

    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->errAttempts:I

    move-wide/from16 v20, v4

    .end local v4    # "songId":J
    .local v20, "songId":J
    int-to-long v4, v0

    mul-long/2addr v13, v4

    .line 162
    .local v13, "step":J
    cmp-long v0, v9, v15

    if-eqz v0, :cond_9

    const-wide/16 v4, 0x0

    cmp-long v0, v9, v4

    if-lez v0, :cond_9

    .line 163
    add-long v4, v11, v13

    const-wide/16 v15, 0x1

    move/from16 v18, v6

    move/from16 v19, v7

    .end local v6    # "tailBad":Z
    .end local v7    # "jumpTo":I
    .local v18, "tailBad":Z
    .local v19, "jumpTo":I
    sub-long v6, v9, v15

    invoke-static {v4, v5, v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v4

    goto :goto_6

    .line 162
    .end local v18    # "tailBad":Z
    .end local v19    # "jumpTo":I
    .restart local v6    # "tailBad":Z
    .restart local v7    # "jumpTo":I
    :cond_9
    move/from16 v18, v6

    move/from16 v19, v7

    .line 164
    .end local v6    # "tailBad":Z
    .end local v7    # "jumpTo":I
    .restart local v18    # "tailBad":Z
    .restart local v19    # "jumpTo":I
    add-long v4, v11, v13

    .line 162
    :goto_6
    nop

    .line 165
    .local v4, "target":J
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager;

    .local v0, "$this$autoRecover_u24lambda_u242":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v6, 0x0

    .line 166
    .local v6, "$i$a$-runCatching-PlaybackManager$autoRecover$3":I
    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->prepare()V

    .line 167
    invoke-virtual {v2, v4, v5}, Landroidx/media3/session/MediaController;->seekTo(J)V

    .line 168
    if-eqz v8, :cond_a

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->play()V

    .line 169
    :cond_a
    nop

    .end local v0    # "$this$autoRecover_u24lambda_u242":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v6    # "$i$a$-runCatching-PlaybackManager$autoRecover$3":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 165
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    :goto_7
    const-string v0, "\u8fd9\u6bb5\u6587\u4ef6\u6709\u70b9\u95ee\u9898\uff0c\u5df2\u8df3\u8fc7\u635f\u574f\u7684\u90e8\u5206\u7ee7\u7eed\u64ad\u653e"

    move/from16 v7, v19

    .end local v4    # "target":J
    .end local v13    # "step":J
    .end local v17    # "msg":Ljava/lang/String;
    .local v0, "msg":Ljava/lang/String;
    goto :goto_9

    .line 159
    .end local v0    # "msg":Ljava/lang/String;
    .end local v18    # "tailBad":Z
    .end local v19    # "jumpTo":I
    .end local v20    # "songId":J
    .local v4, "songId":J
    .local v6, "tailBad":Z
    .restart local v7    # "jumpTo":I
    .restart local v17    # "msg":Ljava/lang/String;
    :cond_b
    move-wide/from16 v20, v4

    move/from16 v18, v6

    move/from16 v19, v7

    .line 172
    .end local v4    # "songId":J
    .end local v6    # "tailBad":Z
    .end local v7    # "jumpTo":I
    .restart local v18    # "tailBad":Z
    .restart local v19    # "jumpTo":I
    .restart local v20    # "songId":J
    add-int/lit8 v0, v3, 0x1

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v4

    rem-int v7, v0, v4

    .line 173
    .end local v19    # "jumpTo":I
    .restart local v7    # "jumpTo":I
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager;

    .local v0, "$this$autoRecover_u24lambda_u243":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v4, 0x0

    .line 174
    .local v4, "$i$a$-runCatching-PlaybackManager$autoRecover$4":I
    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->prepare()V

    .line 175
    invoke-virtual {v2, v7}, Landroidx/media3/session/MediaController;->seekToDefaultPosition(I)V

    .line 176
    if-eqz v8, :cond_c

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->play()V

    .line 177
    :cond_c
    nop

    .end local v0    # "$this$autoRecover_u24lambda_u243":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v4    # "$i$a$-runCatching-PlaybackManager$autoRecover$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 173
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    :goto_8
    const-string v0, "\u8fd9\u9996\u6b4c\u635f\u574f\u7684\u90e8\u5206\u592a\u591a\uff0c\u5df2\u81ea\u52a8\u5207\u5230\u4e0b\u4e00\u9996"

    .line 180
    .end local v17    # "msg":Ljava/lang/String;
    .local v0, "msg":Ljava/lang/String;
    :goto_9
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->expectedIndex:Ljava/lang/Integer;

    .line 181
    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v22, v5

    check-cast v22, Lcom/multitrack/app/player/playback/PlaybackUi;

    .line 182
    nop

    .line 181
    nop

    .line 183
    iget-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/player/data/SongEntity;

    if-eqz v5, :cond_d

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v5

    move-wide/from16 v31, v5

    goto :goto_a

    :cond_d
    move-wide/from16 v31, v20

    .line 181
    :goto_a
    nop

    .line 184
    nop

    .line 181
    const/16 v43, 0x1faf

    const/16 v44, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const-wide/16 v27, 0x0

    const/16 v30, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const-wide/16 v38, 0x0

    const-wide/16 v40, 0x0

    move/from16 v29, v7

    move-object/from16 v42, v0

    invoke-static/range {v22 .. v44}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v5

    invoke-interface {v4, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 186
    return-void

    .line 128
    .end local v0    # "msg":Ljava/lang/String;
    .end local v3    # "idx":I
    .end local v7    # "jumpTo":I
    .end local v8    # "wasPlaying":Z
    .end local v9    # "dur":J
    .end local v11    # "pos":J
    .end local v18    # "tailBad":Z
    .end local v20    # "songId":J
    :cond_e
    :goto_b
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/multitrack/app/player/playback/PlaybackUi;

    .line 129
    nop

    .line 128
    nop

    .line 130
    invoke-virtual/range {p1 .. p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object v3

    .line 131
    invoke-virtual/range {p1 .. p1}, Landroidx/media3/common/PlaybackException;->getCause()Ljava/lang/Throwable;

    move-result-object v5

    if-eqz v5, :cond_f

    .line 633
    nop

    .local v5, "it":Ljava/lang/Throwable;
    const/4 v6, 0x0

    .line 131
    .local v6, "$i$a$-let-PlaybackManager$autoRecover$1":I
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\uff1a"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .end local v5    # "it":Ljava/lang/Throwable;
    .end local v6    # "$i$a$-let-PlaybackManager$autoRecover$1":I
    if-nez v5, :cond_10

    :cond_f
    const-string v5, ""

    :cond_10
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u64ad\u653e\u5931\u8d25 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 128
    const/16 v25, 0x1ffd

    const/16 v26, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    invoke-static/range {v4 .. v26}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v3

    invoke-interface {v0, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 133
    return-void
.end method

.method private static final connect$lambda$9(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/google/common/util/concurrent/ListenableFuture;)V
    .locals 29
    .param p0, "this$0"    # Lcom/multitrack/app/player/playback/PlaybackManager;
    .param p1, "$future"    # Lcom/google/common/util/concurrent/ListenableFuture;

    move-object/from16 v1, p0

    const-string v0, "this$0"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$future"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 633
    .local v0, "$this$connect_u24lambda_u249_u24lambda_u245":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v3, 0x0

    .line 194
    .local v3, "$i$a$-runCatching-PlaybackManager$connect$1$1":I
    invoke-interface/range {p1 .. p1}, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroidx/media3/session/MediaController;

    .line 633
    nop

    .local v5, "it":Landroidx/media3/session/MediaController;
    const/4 v6, 0x0

    .line 194
    .local v6, "$i$a$-also-PlaybackManager$connect$1$1$1":I
    iget-object v7, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->listener:Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;

    check-cast v7, Landroidx/media3/common/Player$Listener;

    invoke-virtual {v5, v7}, Landroidx/media3/session/MediaController;->addListener(Landroidx/media3/common/Player$Listener;)V

    .end local v5    # "it":Landroidx/media3/session/MediaController;
    .end local v6    # "$i$a$-also-PlaybackManager$connect$1$1$1":I
    check-cast v4, Landroidx/media3/session/MediaController;

    iput-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    .end local v0    # "$this$connect_u24lambda_u249_u24lambda_u245":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v3    # "$i$a$-runCatching-PlaybackManager$connect$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 195
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    .local v0, "t":Ljava/lang/Throwable;
    const/4 v3, 0x0

    .line 196
    .local v3, "$i$a$-onFailure-PlaybackManager$connect$1$2":I
    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/multitrack/app/player/playback/PlaybackUi;

    .line 197
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u64ad\u653e\u670d\u52a1\u6ca1\u8d77\u6765\uff1a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    .line 196
    const/16 v27, 0x1fff

    const/16 v28, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    invoke-static/range {v6 .. v28}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v5

    invoke-interface {v4, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 199
    nop

    .line 195
    .end local v0    # "t":Ljava/lang/Throwable;
    .end local v3    # "$i$a$-onFailure-PlaybackManager$connect$1$2":I
    nop

    .line 200
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->connecting:Z

    .line 201
    iget-object v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/multitrack/app/player/playback/PlaybackUi;

    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v4, :cond_1

    const/4 v0, 0x1

    :cond_1
    move v6, v0

    const/16 v26, 0x3ffe

    const/16 v27, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    invoke-static/range {v5 .. v27}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v0

    invoke-interface {v3, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 202
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_2

    .local v0, "c":Landroidx/media3/session/MediaController;
    const/4 v3, 0x0

    .line 203
    .local v3, "$i$a$-let-PlaybackManager$connect$1$3":I
    move-object v4, v0

    check-cast v4, Landroidx/media3/common/Player;

    invoke-direct {v1, v4}, Lcom/multitrack/app/player/playback/PlaybackManager;->publish(Landroidx/media3/common/Player;)V

    .line 204
    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->pending:Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    if-eqz v4, :cond_2

    .local v4, "p":Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
    const/4 v5, 0x0

    .line 205
    .local v5, "$i$a$-let-PlaybackManager$connect$1$3$1":I
    const/4 v6, 0x0

    iput-object v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->pending:Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    .line 206
    invoke-direct {v1, v0, v4}, Lcom/multitrack/app/player/playback/PlaybackManager;->apply(Landroidx/media3/session/MediaController;Lcom/multitrack/app/player/playback/PlaybackManager$Pending;)V

    .line 207
    nop

    .line 204
    .end local v4    # "p":Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
    .end local v5    # "$i$a$-let-PlaybackManager$connect$1$3$1":I
    nop

    .line 202
    .end local v0    # "c":Landroidx/media3/session/MediaController;
    .end local v3    # "$i$a$-let-PlaybackManager$connect$1$3":I
    :cond_2
    nop

    .line 209
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/player/playback/PlaybackManager;->startTicker()V

    .line 210
    return-void
.end method

.method private final originalIndexOfCurrent(Landroidx/media3/common/Player;)I
    .locals 13
    .param p1, "c"    # Landroidx/media3/common/Player;

    .line 527
    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-object v0, v0, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v0, :cond_6

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 528
    .local v2, "id":J
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueOrder:Ljava/util/List;

    .local v0, "$this$indexOfFirst$iv":Ljava/util/List;
    const/4 v4, 0x0

    .line 706
    .local v4, "$i$f$indexOfFirst":I
    const/4 v5, 0x0

    .line 707
    .local v5, "index$iv":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 708
    .local v7, "item$iv":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lcom/multitrack/app/player/data/SongEntity;

    .local v9, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v10, 0x0

    .line 528
    .local v10, "$i$a$-indexOfFirst-PlaybackManager$originalIndexOfCurrent$1":I
    invoke-virtual {v9}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v11

    cmp-long v11, v11, v2

    if-nez v11, :cond_0

    move v9, v8

    goto :goto_1

    :cond_0
    move v9, v1

    .line 708
    .end local v9    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v10    # "$i$a$-indexOfFirst-PlaybackManager$originalIndexOfCurrent$1":I
    :goto_1
    if-eqz v9, :cond_1

    .line 709
    goto :goto_2

    .line 710
    :cond_1
    nop

    .end local v7    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 712
    :cond_2
    const/4 v6, -0x1

    move v5, v6

    .line 528
    .end local v0    # "$this$indexOfFirst$iv":Ljava/util/List;
    .end local v4    # "$i$f$indexOfFirst":I
    .end local v5    # "index$iv":I
    :goto_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 633
    .local v4, "it":I
    const/4 v5, 0x0

    .line 528
    .local v5, "$i$a$-takeIf-PlaybackManager$originalIndexOfCurrent$2":I
    if-ltz v4, :cond_3

    goto :goto_3

    :cond_3
    move v8, v1

    .end local v4    # "it":I
    .end local v5    # "$i$a$-takeIf-PlaybackManager$originalIndexOfCurrent$2":I
    :goto_3
    if-eqz v8, :cond_4

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_5
    return v1

    .line 527
    .end local v2    # "id":J
    :cond_6
    return v1
.end method

.method public static synthetic persistCursor$default(Lcom/multitrack/app/player/playback/PlaybackManager;JZILjava/lang/Object;)V
    .locals 0

    .line 583
    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->state:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {p1}, Lcom/multitrack/app/player/playback/PlaybackUi;->getPositionMs()J

    move-result-wide p1

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/multitrack/app/player/playback/PlaybackManager;->persistCursor(JZ)V

    return-void
.end method

.method private final publish(Landroidx/media3/common/Player;)V
    .locals 72
    .param p1, "p"    # Landroidx/media3/common/Player;

    # 4.2.3：播放/暂停/拖动期间每约 2 秒持久化一次进度，防止划掉任务或系统杀进程丢进度
    invoke-static/range {p0 .. p0}, Lcom/cyril/app/CyrPlaybackGuard;->persistTick(Ljava/lang/Object;)V

    .line 491
    move-object/from16 v0, p0

    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getCurrentMediaItemIndex()I

    move-result v1

    .line 492
    .local v1, "real":I
    iget-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->expectedIndex:Ljava/lang/Integer;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    .line 493
    .local v2, "shown":I
    :goto_0
    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->expectedIndex:Ljava/lang/Integer;

    if-eqz v3, :cond_2

    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->expectedIndex:Ljava/lang/Integer;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v1, v3, :cond_2

    const/4 v3, 0x0

    iput-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->expectedIndex:Ljava/lang/Integer;

    .line 494
    :cond_2
    :goto_1
    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-static {v3, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lcom/multitrack/app/player/data/SongEntity;

    .line 495
    .local v24, "shownSong":Lcom/multitrack/app/player/data/SongEntity;
    const-wide/16 v3, 0x0

    if-eqz v24, :cond_3

    invoke-virtual/range {v24 .. v24}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v5

    :goto_2
    move-wide v12, v5

    goto :goto_3

    :cond_3
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v5

    if-eqz v5, :cond_4

    iget-object v5, v5, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v5, :cond_4

    invoke-static {v5}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_2

    :cond_4
    move-wide v12, v3

    .line 496
    .local v12, "id":J
    :goto_3
    new-instance v25, Lcom/multitrack/app/player/playback/PlaybackUi;

    .line 497
    nop

    .line 498
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v5

    .line 499
    if-eq v2, v1, :cond_5

    move-wide v6, v3

    goto :goto_4

    :cond_5
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v6

    invoke-static {v6, v7, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v6

    .line 500
    :goto_4
    if-eqz v24, :cond_6

    invoke-virtual/range {v24 .. v24}, Lcom/multitrack/app/player/data/SongEntity;->getDurationMs()J

    move-result-wide v3

    goto :goto_5

    :cond_6
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v8

    invoke-static {v8, v9, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    :goto_5
    move-wide v8, v3

    .line 501
    nop

    .line 502
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getMediaItemCount()I

    move-result v11

    .line 503
    nop

    .line 504
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;

    move-result-object v3

    iget v14, v3, Landroidx/media3/common/PlaybackParameters;->speed:F

    .line 505
    iget-boolean v15, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    .line 506
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getRepeatMode()I

    move-result v16

    .line 507
    iget-wide v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    move-wide/from16 v17, v3

    .line 508
    iget-wide v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    move-wide/from16 v19, v3

    .line 509
    iget-wide v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->sleepAt:J

    move-wide/from16 v21, v3

    .line 512
    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v3}, Lcom/multitrack/app/player/playback/PlaybackUi;->getError()Ljava/lang/String;

    move-result-object v23

    .line 496
    const/4 v4, 0x1

    move-object/from16 v3, v25

    move v10, v2

    invoke-direct/range {v3 .. v23}, Lcom/multitrack/app/player/playback/PlaybackUi;-><init>(ZZJJIIJFZIJJJLjava/lang/String;)V

    .local v3, "next":Lcom/multitrack/app/player/playback/PlaybackUi;
    move-object/from16 v26, v3

    # 4.0.69：把当前显示歌曲的实时进度写给歌词特效总线（只读状态，不改播放逻辑）
    invoke-virtual/range {v26 .. v26}, Lcom/multitrack/app/player/playback/PlaybackUi;->getSongId()J
    move-result-wide v27
    invoke-virtual/range {v26 .. v26}, Lcom/multitrack/app/player/playback/PlaybackUi;->getPositionMs()J
    move-result-wide v29
    invoke-virtual/range {v26 .. v26}, Lcom/multitrack/app/player/playback/PlaybackUi;->isPlaying()Z
    move-result v31
    invoke-virtual/range {v26 .. v26}, Lcom/multitrack/app/player/playback/PlaybackUi;->getDurationMs()J
    move-result-wide v32
    const-string v34, ""
    const-string v35, ""
    move-object/from16 v36, v24
    if-eqz v36, :cyr_lfx_no_song
    invoke-virtual/range {v36 .. v36}, Lcom/multitrack/app/player/data/SongEntity;->getPath()Ljava/lang/String;
    move-result-object v34
    invoke-virtual/range {v36 .. v36}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;
    move-result-object v35
    :cyr_lfx_no_song
    invoke-static/range {v27 .. v35}, Lcom/cyril/app/CyrLyricFxBus;->update(JJZJLjava/lang/String;Ljava/lang/String;)V

    # 4.2.3：时间线短暂为空（setMediaItems/prepare/恢复期间）时 currentMediaItem==null，
    # originalIndexOfCurrent 默认返回 0；不能用这个 0 覆盖刚刚恢复好的 queueCursor，
    # 否则持久化会把队列游标写回第 0 首。只有存在当前媒体项时才更新游标索引。
    .line 514
    invoke-interface/range {p1 .. p1}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v4

    if-nez v4, :cond_pub_cursor

    invoke-direct/range {p0 .. p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->originalIndexOfCurrent(Landroidx/media3/common/Player;)I

    move-result v4

    iput v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueCursor:I

    :cond_pub_cursor
    .line 515
    invoke-direct/range {p0 .. p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->applyAutoGain(Landroidx/media3/common/Player;)V

    .line 516
    iget-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/player/playback/PlaybackUi;

    .local v4, "prev":Lcom/multitrack/app/player/playback/PlaybackUi;
    move-object/from16 v49, v4

    .line 519
    const/16 v47, 0x3ffb

    const/16 v48, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v29, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const-wide/16 v40, 0x0

    const-wide/16 v42, 0x0

    const-wide/16 v44, 0x0

    const/16 v46, 0x0

    invoke-static/range {v26 .. v48}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v5

    const/16 v70, 0x3ffb

    const/16 v71, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const-wide/16 v52, 0x0

    const-wide/16 v54, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const-wide/16 v58, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const-wide/16 v63, 0x0

    const-wide/16 v65, 0x0

    const-wide/16 v67, 0x0

    const/16 v69, 0x0

    invoke-static/range {v49 .. v71}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    .line 520
    .local v5, "sameExceptPosition":Z
    if-eqz v5, :cond_7

    invoke-virtual {v3}, Lcom/multitrack/app/player/playback/PlaybackUi;->getPositionMs()J

    move-result-wide v6

    invoke-virtual {v4}, Lcom/multitrack/app/player/playback/PlaybackUi;->getPositionMs()J

    move-result-wide v8

    sub-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide/16 v8, 0x14

    cmp-long v6, v6, v8

    if-gez v6, :cond_7

    return-void

    .line 521
    :cond_7
    iget-object v6, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v6, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 522
    return-void
.end method

.method private final rampVolume(Landroidx/media3/common/Player;FJ)V
    .locals 11
    .param p1, "p"    # Landroidx/media3/common/Player;
    .param p2, "target"    # F
    .param p3, "songId"    # J

    .line 559
    if-nez p1, :cond_0

    return-void

    .line 560
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 633
    .local v0, "$this$rampVolume_u24lambda_u2431":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v1, 0x0

    .line 560
    .local v1, "$i$a$-runCatching-PlaybackManager$rampVolume$from$1":I
    invoke-interface {p1}, Landroidx/media3/common/Player;->getVolume()F

    move-result v2

    .end local v0    # "$this$rampVolume_u24lambda_u2431":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v1    # "$i$a$-runCatching-PlaybackManager$rampVolume$from$1":I
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, v1

    :cond_1
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 561
    .local v0, "from":F
    sub-float v1, v0, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_2

    .line 562
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 633
    .local v1, "$this$rampVolume_u24lambda_u2432":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v2, 0x0

    .line 562
    .local v2, "$i$a$-runCatching-PlaybackManager$rampVolume$1":I
    invoke-interface {p1, p2}, Landroidx/media3/common/Player;->setVolume(F)V

    .end local v1    # "$this$rampVolume_u24lambda_u2432":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v2    # "$i$a$-runCatching-PlaybackManager$rampVolume$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 563
    :goto_1
    return-void

    .line 565
    :cond_2
    iget-object v9, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v10, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;

    const/4 v8, 0x0

    move-object v1, v10

    move-object v2, p0

    move-wide v3, p3

    move-object v5, p1

    move v6, v0

    move v7, p2

    invoke-direct/range {v1 .. v8}, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;JLandroidx/media3/common/Player;FFLkotlin/coroutines/Continuation;)V

    move-object v5, v10

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, v9

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 573
    return-void
.end method

.method private final startTicker()V
    .locals 9

    .line 464
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->ticker:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 465
    :cond_0
    iget-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;

    invoke-direct {v0, p0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->ticker:Lkotlinx/coroutines/Job;

    .line 486
    return-void
.end method

.method private final syncAb()V
    .locals 26

    .line 401
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackUi;

    iget-wide v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    move-wide/from16 v17, v4

    iget-wide v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    move-wide/from16 v19, v4

    const/16 v24, 0x33ff

    const/16 v25, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    invoke-static/range {v3 .. v25}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 402
    return-void
.end method

.method private final toMediaItem(Lcom/multitrack/app/player/data/SongEntity;)Landroidx/media3/common/MediaItem;
    .locals 3
    .param p1, "$this$toMediaItem"    # Lcom/multitrack/app/player/data/SongEntity;

    .line 605
    new-instance v0, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v0}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    .line 606
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setMediaId(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    .line 607
    invoke-static {p1}, Lcom/cyril/app/CyrPlay;->uri(Lcom/multitrack/app/player/data/SongEntity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setUri(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    .line 609
    new-instance v1, Landroidx/media3/common/MediaMetadata$Builder;

    invoke-direct {v1}, Landroidx/media3/common/MediaMetadata$Builder;-><init>()V

    .line 610
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getTitle()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/media3/common/MediaMetadata$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    .line 611
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getArtist()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/media3/common/MediaMetadata$Builder;->setArtist(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    .line 612
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/SongEntity;->getAlbum()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/media3/common/MediaMetadata$Builder;->setAlbumTitle(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    .line 615
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->artworkUri(Lcom/multitrack/app/player/data/SongEntity;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media3/common/MediaMetadata$Builder;->setArtworkUri(Landroid/net/Uri;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    .line 616
    invoke-virtual {v1}, Landroidx/media3/common/MediaMetadata$Builder;->build()Landroidx/media3/common/MediaMetadata;

    move-result-object v1

    .line 608
    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setMediaMetadata(Landroidx/media3/common/MediaMetadata;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    .line 618
    invoke-virtual {v0}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final activate(JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 42
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p6

    instance-of v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;

    iget v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v1, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v10, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->result:Ljava/lang/Object;

    .local v10, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 217
    iget v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    const/4 v12, 0x0

    const/4 v13, 0x1

    packed-switch v3, :pswitch_data_0

    .end local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v10    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v10    # "$result":Ljava/lang/Object;
    :pswitch_0
    const/4 v0, 0x0

    .local v0, "$i$a$-runCatching-PlaybackManager$activate$2":I
    iget-wide v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->J$0:J

    .local v3, "pos":J
    iget v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->I$0:I

    .local v5, "idx":I
    iget-boolean v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->Z$0:Z

    .local v6, "autoPlay":Z
    iget-object v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    .local v7, "list":Ljava/util/List;
    iget-object v8, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$1:Ljava/lang/Object;

    check-cast v8, Lcom/multitrack/app/player/data/QueueEntity;

    .local v8, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    iget-object v9, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/multitrack/app/player/playback/PlaybackManager;

    .local v9, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :try_start_0
    invoke-static {v10}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_b

    .line 245
    .end local v0    # "$i$a$-runCatching-PlaybackManager$activate$2":I
    :catchall_0
    move-exception v0

    goto/16 :goto_c

    .line 217
    .end local v3    # "pos":J
    .end local v5    # "idx":I
    .end local v6    # "autoPlay":Z
    .end local v7    # "list":Ljava/util/List;
    .end local v8    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v9    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :pswitch_1
    iget-boolean v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->Z$0:Z

    .local v3, "autoPlay":Z
    iget-wide v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->J$0:J

    .local v4, "queueId":J
    iget-object v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$3:Ljava/lang/Object;

    check-cast v6, Lcom/multitrack/app/player/data/QueueEntity;

    .local v6, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    iget-object v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Long;

    .local v7, "startSongId":Ljava/lang/Long;
    iget-object v8, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    .local v8, "startIndex":Ljava/lang/Integer;
    iget-object v9, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/multitrack/app/player/playback/PlaybackManager;

    .restart local v9    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    invoke-static {v10}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v14, v4

    move-object v4, v9

    move v9, v3

    move-object v3, v10

    goto/16 :goto_2

    .end local v3    # "autoPlay":Z
    .end local v4    # "queueId":J
    .end local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v7    # "startSongId":Ljava/lang/Long;
    .end local v8    # "startIndex":Ljava/lang/Integer;
    .end local v9    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :pswitch_2
    iget-boolean v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->Z$0:Z

    .restart local v3    # "autoPlay":Z
    iget-wide v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->J$0:J

    .restart local v4    # "queueId":J
    iget-object v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Long;

    .local v6, "startSongId":Ljava/lang/Long;
    iget-object v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    .local v7, "startIndex":Ljava/lang/Integer;
    iget-object v8, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/multitrack/app/player/playback/PlaybackManager;

    .local v8, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    invoke-static {v10}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v10

    move-object/from16 v41, v7

    move-object v7, v6

    move-object/from16 v6, v41

    goto :goto_1

    .end local v3    # "autoPlay":Z
    .end local v4    # "queueId":J
    .end local v6    # "startSongId":Ljava/lang/Long;
    .end local v7    # "startIndex":Ljava/lang/Integer;
    .end local v8    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :pswitch_3
    invoke-static {v10}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v8, p0

    .restart local v8    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    move-object/from16 v3, p4

    .local v3, "startIndex":Ljava/lang/Integer;
    move-wide/from16 v4, p1

    .restart local v4    # "queueId":J
    move/from16 v6, p3

    .local v6, "autoPlay":Z
    move-object/from16 v7, p5

    .line 223
    .local v7, "startSongId":Ljava/lang/Long;
    iget-object v9, v8, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object v8, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$2:Ljava/lang/Object;

    iput-wide v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->J$0:J

    iput-boolean v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->Z$0:Z

    iput v13, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    invoke-virtual {v9, v4, v5, v1}, Lcom/multitrack/app/player/data/QueueRepository;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v0, :cond_1

    .line 217
    return-object v0

    .line 223
    :cond_1
    move/from16 v41, v6

    move-object v6, v3

    move/from16 v3, v41

    .local v3, "autoPlay":Z
    .local v6, "startIndex":Ljava/lang/Integer;
    :goto_1
    check-cast v9, Lcom/multitrack/app/player/data/QueueEntity;

    if-nez v9, :cond_2

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 224
    .local v9, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :cond_2
    iget-object v14, v8, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object v8, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$2:Ljava/lang/Object;

    iput-object v9, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$3:Ljava/lang/Object;

    iput-wide v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->J$0:J

    iput-boolean v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->Z$0:Z

    const/4 v15, 0x2

    iput v15, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    invoke-virtual {v14, v4, v5, v1}, Lcom/multitrack/app/player/data/QueueRepository;->songs(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v0, :cond_3

    .line 217
    return-object v0

    .line 224
    :cond_3
    move-object/from16 v41, v9

    move v9, v3

    move-object v3, v14

    move-wide v14, v4

    move-object v4, v8

    move-object v8, v6

    move-object/from16 v6, v41

    .line 217
    .end local v3    # "autoPlay":Z
    .local v4, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .local v6, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v8, "startIndex":Ljava/lang/Integer;
    .local v9, "autoPlay":Z
    .local v14, "queueId":J
    :goto_2
    move-object v5, v3

    check-cast v5, Ljava/util/List;

    .line 225
    .local v5, "list":Ljava/util/List;
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 226
    :cond_4
    invoke-virtual {v4}, Lcom/multitrack/app/player/playback/PlaybackManager;->connect()V

    .line 227
    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    iput-object v3, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->activeQueueId:Ljava/lang/Long;

    .line 228
    iput-object v5, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    .line 229
    iput-object v5, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->queueOrder:Ljava/util/List;

    .line 232
    const/4 v3, -0x1

    if-eqz v7, :cond_8

    move-object/from16 v16, v7

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->longValue()J

    move-result-wide v16

    .line 633
    .local v16, "sid":J
    const/16 v18, 0x0

    .line 232
    .local v18, "$i$a$-let-PlaybackManager$activate$byId$1":I
    move-object/from16 v19, v5

    .local v19, "$this$indexOfFirst$iv":Ljava/util/List;
    const/16 v20, 0x0

    .line 634
    .local v20, "$i$f$indexOfFirst":I
    const/16 v21, 0x0

    .line 635
    .local v21, "index$iv":I
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22

    .end local v19    # "$this$indexOfFirst$iv":Ljava/util/List;
    :goto_3
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_7

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .line 636
    .local v19, "item$iv":Ljava/lang/Object;
    check-cast v19, Lcom/multitrack/app/player/data/SongEntity;

    .local v19, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/16 v23, 0x0

    .line 232
    .local v23, "$i$a$-indexOfFirst-PlaybackManager$activate$byId$1$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v24

    cmp-long v24, v24, v16

    if-nez v24, :cond_5

    move/from16 v19, v13

    goto :goto_4

    :cond_5
    move/from16 v19, v12

    .line 636
    .end local v19    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v23    # "$i$a$-indexOfFirst-PlaybackManager$activate$byId$1$1":I
    :goto_4
    if-eqz v19, :cond_6

    .line 637
    .end local v16    # "sid":J
    move/from16 v3, v21

    goto :goto_5

    .line 638
    .restart local v16    # "sid":J
    :cond_6
    add-int/lit8 v21, v21, 0x1

    goto :goto_3

    .line 640
    .end local v16    # "sid":J
    :cond_7
    nop

    .line 232
    .end local v20    # "$i$f$indexOfFirst":I
    .end local v21    # "index$iv":I
    :goto_5
    nop

    .line 233
    .end local v18    # "$i$a$-let-PlaybackManager$activate$byId$1":I
    .local v3, "byId":I
    :cond_8
    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v16

    add-int/lit8 v2, v16, -0x1

    invoke-static {v11, v12, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_6

    :cond_9
    const/4 v2, 0x0

    .line 236
    .local v2, "hinted":Ljava/lang/Integer;
    :goto_6
    nop

    .line 237
    if-eqz v2, :cond_b

    if-eqz v7, :cond_a

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v11}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v16

    .end local v7    # "startSongId":Ljava/lang/Long;
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    cmp-long v7, v16, v18

    if-nez v7, :cond_b

    :cond_a
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_7

    .line 238
    :cond_b
    if-ltz v3, :cond_c

    move v7, v3

    goto :goto_7

    .line 239
    :cond_c
    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_7

    .line 240
    .end local v2    # "hinted":Ljava/lang/Integer;
    :cond_d
    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorIndex()I

    move-result v2

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v13

    invoke-static {v2, v12, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    .line 236
    :goto_7
    move v2, v7

    .line 242
    .local v2, "idx":I
    iput v2, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->queueCursor:I

    .line 243
    if-gez v3, :cond_f

    if-eqz v8, :cond_e

    goto :goto_8

    :cond_e
    move v3, v12

    .end local v3    # "byId":I
    .end local v8    # "startIndex":Ljava/lang/Integer;
    goto :goto_9

    :cond_f
    :goto_8
    move v3, v13

    .line 244
    .local v3, "explicit":Z
    :goto_9
    if-eqz v3, :cond_10

    const-wide/16 v7, 0x0

    goto :goto_a

    :cond_10
    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueEntity;->getCursorPositionMs()J

    move-result-wide v7

    .line 245
    .local v7, "pos":J
    :goto_a
    if-eqz v3, :cond_12

    .end local v3    # "explicit":Z
    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, v4

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackManager;

    move-object v11, v3

    .line 633
    .local v11, "$this$activate_u24lambda_u2412":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/16 v16, 0x0

    .line 245
    .local v16, "$i$a$-runCatching-PlaybackManager$activate$2":I
    iget-object v3, v11, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$1:Ljava/lang/Object;

    iput-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$2:Ljava/lang/Object;

    const/4 v12, 0x0

    iput-object v12, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->L$3:Ljava/lang/Object;

    iput-boolean v9, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->Z$0:Z

    iput v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->I$0:I

    iput-wide v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->J$0:J

    const/4 v12, 0x3

    iput v12, v1, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-wide/16 v18, 0x0

    move-object v12, v4

    move-object/from16 v20, v5

    .end local v4    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v5    # "list":Ljava/util/List;
    .local v12, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .local v20, "list":Ljava/util/List;
    move-wide v4, v14

    move-object/from16 v21, v6

    .end local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v21, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    move v6, v2

    move-wide/from16 v22, v7

    .end local v7    # "pos":J
    .local v22, "pos":J
    move-wide/from16 v7, v22

    move/from16 v18, v9

    .end local v9    # "autoPlay":Z
    .local v18, "autoPlay":Z
    move-object v9, v1

    :try_start_2
    invoke-virtual/range {v3 .. v9}, Lcom/multitrack/app/player/data/QueueRepository;->saveCursor(JIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v11    # "$this$activate_u24lambda_u2412":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v14    # "queueId":J
    if-ne v3, v0, :cond_11

    .line 217
    return-object v0

    .line 245
    :cond_11
    move v5, v2

    move-object v9, v12

    move/from16 v0, v16

    move/from16 v6, v18

    move-object/from16 v7, v20

    move-object/from16 v8, v21

    move-wide/from16 v3, v22

    .end local v2    # "idx":I
    .end local v12    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v16    # "$i$a$-runCatching-PlaybackManager$activate$2":I
    .end local v18    # "autoPlay":Z
    .end local v20    # "list":Ljava/util/List;
    .end local v21    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v22    # "pos":J
    .restart local v0    # "$i$a$-runCatching-PlaybackManager$activate$2":I
    .local v3, "pos":J
    .local v5, "idx":I
    .local v6, "autoPlay":Z
    .local v7, "list":Ljava/util/List;
    .local v8, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v9, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :goto_b
    :try_start_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v0    # "$i$a$-runCatching-PlaybackManager$activate$2":I
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_d

    .end local v3    # "pos":J
    .end local v5    # "idx":I
    .end local v6    # "autoPlay":Z
    .end local v7    # "list":Ljava/util/List;
    .end local v8    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v9    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .restart local v2    # "idx":I
    .restart local v12    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .restart local v18    # "autoPlay":Z
    .restart local v20    # "list":Ljava/util/List;
    .restart local v21    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .restart local v22    # "pos":J
    :catchall_1
    move-exception v0

    move v5, v2

    move-object v9, v12

    move/from16 v6, v18

    move-object/from16 v7, v20

    move-object/from16 v8, v21

    move-wide/from16 v3, v22

    goto :goto_c

    .end local v12    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v18    # "autoPlay":Z
    .end local v20    # "list":Ljava/util/List;
    .end local v21    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v22    # "pos":J
    .restart local v4    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .local v5, "list":Ljava/util/List;
    .local v6, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v7, "pos":J
    .local v9, "autoPlay":Z
    :catchall_2
    move-exception v0

    move-object v12, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-wide/from16 v22, v7

    move/from16 v18, v9

    move v5, v2

    move-object v9, v12

    move/from16 v6, v18

    move-object/from16 v7, v20

    move-object/from16 v8, v21

    move-wide/from16 v3, v22

    .end local v2    # "idx":I
    .end local v4    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .restart local v3    # "pos":J
    .local v5, "idx":I
    .local v6, "autoPlay":Z
    .local v7, "list":Ljava/util/List;
    .restart local v8    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v9, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :goto_c
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_d
    move-wide/from16 v21, v3

    move-object v4, v9

    move v9, v6

    move-object v6, v8

    goto :goto_e

    .end local v8    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .restart local v2    # "idx":I
    .local v3, "explicit":Z
    .restart local v4    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .local v5, "list":Ljava/util/List;
    .local v6, "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v7, "pos":J
    .local v9, "autoPlay":Z
    .restart local v14    # "queueId":J
    :cond_12
    move-object v12, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-wide/from16 v22, v7

    move/from16 v18, v9

    .end local v4    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v5    # "list":Ljava/util/List;
    .end local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v7    # "pos":J
    .end local v9    # "autoPlay":Z
    .restart local v12    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .restart local v18    # "autoPlay":Z
    .restart local v20    # "list":Ljava/util/List;
    .restart local v21    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .restart local v22    # "pos":J
    move v5, v2

    move-object/from16 v7, v20

    move-wide/from16 v21, v22

    .line 246
    .end local v2    # "idx":I
    .end local v3    # "explicit":Z
    .end local v12    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v14    # "queueId":J
    .end local v18    # "autoPlay":Z
    .end local v20    # "list":Ljava/util/List;
    .end local v22    # "pos":J
    .restart local v4    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .local v5, "idx":I
    .restart local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    .local v7, "list":Ljava/util/List;
    .restart local v9    # "autoPlay":Z
    .local v21, "pos":J
    :goto_e
    new-instance v0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    .line 247
    nop

    .line 248
    nop

    .line 249
    nop

    .line 250
    .end local v21    # "pos":J
    if-eqz v9, :cond_13

    move/from16 v23, v13

    goto :goto_f

    :cond_13
    const/16 v23, 0x0

    .line 251
    .end local v9    # "autoPlay":Z
    :goto_f
    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueEntity;->getRepeatMode()I

    move-result v24

    .line 252
    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueEntity;->getShuffleMode()I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_14

    move/from16 v25, v13

    goto :goto_10

    :cond_14
    const/16 v25, 0x0

    .line 246
    .end local v6    # "queue":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_10
    move-object/from16 v18, v0

    move-object/from16 v19, v7

    move/from16 v20, v5

    invoke-direct/range {v18 .. v25}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;-><init>(Ljava/util/List;IJZIZ)V

    .line 254
    .local v0, "cfg":Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->expectedIndex:Ljava/lang/Integer;

    .line 257
    iget-object v2, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v3, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Lcom/multitrack/app/player/playback/PlaybackUi;

    .line 259
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v26

    .line 260
    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v27

    .line 262
    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getDurationMs()J

    move-result-wide v23

    .line 257
    .end local v7    # "list":Ljava/util/List;
    nop

    .line 261
    nop

    .line 262
    nop

    .line 258
    nop

    .line 259
    .end local v5    # "idx":I
    nop

    .line 260
    nop

    .line 257
    const/16 v39, 0x3f83

    const/16 v40, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const-wide/16 v32, 0x0

    const-wide/16 v34, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    move/from16 v25, v5

    invoke-static/range {v18 .. v40}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 264
    iget-object v2, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    .line 265
    .local v2, "c":Landroidx/media3/session/MediaController;
    if-nez v2, :cond_15

    .line 266
    .end local v2    # "c":Landroidx/media3/session/MediaController;
    iput-object v0, v4, Lcom/multitrack/app/player/playback/PlaybackManager;->pending:Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    goto :goto_11

    .line 268
    .restart local v2    # "c":Landroidx/media3/session/MediaController;
    :cond_15
    invoke-direct {v4, v2, v0}, Lcom/multitrack/app/player/playback/PlaybackManager;->apply(Landroidx/media3/session/MediaController;Lcom/multitrack/app/player/playback/PlaybackManager$Pending;)V

    .line 270
    .end local v0    # "cfg":Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
    .end local v2    # "c":Landroidx/media3/session/MediaController;
    .end local v4    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :goto_11
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final clearAb()V
    .locals 2

    .line 395
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    .line 396
    iput-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    .line 397
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/PlaybackManager;->syncAb()V

    .line 398
    return-void
.end method

.method public final connect()V
    .locals 5

    # 4.2.4：暂停态划掉任务后 PlaybackService 会 stopSelf 销毁，旧的 MediaController 已断开；
    # 原实现只判 controller==null 导致永远不再重连、恢复装载到断开控制器上失败。
    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v1, :cond_cyr_conn_begin

    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_cyr_conn_clear

    return-void

    :cond_cyr_conn_clear
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    :cond_cyr_conn_begin

    .line 189
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->connecting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->connecting:Z

    .line 191
    new-instance v0, Landroidx/media3/session/SessionToken;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    const-class v4, Lcom/multitrack/app/player/playback/PlaybackService;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {v0, v1, v2}, Landroidx/media3/session/SessionToken;-><init>(Landroid/content/Context;Landroid/content/ComponentName;)V

    .line 192
    .local v0, "token":Landroidx/media3/session/SessionToken;
    new-instance v1, Landroidx/media3/session/MediaController$Builder;

    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Landroidx/media3/session/MediaController$Builder;-><init>(Landroid/content/Context;Landroidx/media3/session/SessionToken;)V

    invoke-virtual {v1}, Landroidx/media3/session/MediaController$Builder;->buildAsync()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v1

    const-string v2, "buildAsync(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    .local v1, "future":Lcom/google/common/util/concurrent/ListenableFuture;
    new-instance v2, Lcom/multitrack/app/player/playback/PlaybackManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager$$ExternalSyntheticLambda0;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/google/common/util/concurrent/ListenableFuture;)V

    .line 210
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 193
    invoke-interface {v1, v2, v3}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 211
    return-void

    .line 189
    .end local v0    # "token":Landroidx/media3/session/SessionToken;
    .end local v1    # "future":Lcom/google/common/util/concurrent/ListenableFuture;
    :cond_1
    :goto_0
    return-void
.end method

.method public final cycleRepeat()V
    .locals 2

    .line 415
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    .line 416
    .local v0, "c":Landroidx/media3/session/MediaController;
    :cond_0
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getRepeatMode()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 419
    :pswitch_0
    const/4 v1, 0x0

    goto :goto_0

    .line 418
    :pswitch_1
    const/4 v1, 0x1

    goto :goto_0

    .line 417
    :pswitch_2
    const/4 v1, 0x2

    .line 416
    :goto_0
    invoke-virtual {v0, v1}, Landroidx/media3/session/MediaController;->setRepeatMode(I)V

    .line 421
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final getActiveQueue()Ljava/lang/Long;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->activeQueueId:Ljava/lang/Long;

    return-object v0
.end method

.method public final getState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->state:Lkotlinx/coroutines/flow/StateFlow;

    return-object v0
.end method

.method public final isAutoGainOn()Z
    .locals 2

    .line 575
    sget-object v0, Lcom/multitrack/app/player/playback/Loudness;->INSTANCE:Lcom/multitrack/app/player/playback/Loudness;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/Loudness;->enabled(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public final markA()V
    .locals 6

    .line 378
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->state:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackUi;->getPositionMs()J

    move-result-wide v0

    .line 379
    .local v0, "pos":J
    iput-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    .line 380
    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    iget-wide v4, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    cmp-long v2, v2, v4

    if-gtz v2, :cond_0

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    .line 381
    :cond_0
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/PlaybackManager;->syncAb()V

    .line 382
    return-void
.end method

.method public final markB()V
    .locals 8

    .line 385
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->state:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackUi;->getPositionMs()J

    move-result-wide v0

    .line 386
    .local v0, "pos":J
    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    const/16 v6, 0x1f4

    int-to-long v6, v6

    add-long/2addr v2, v6

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    .line 388
    :cond_0
    const/16 v2, 0x1388

    int-to-long v2, v2

    sub-long v2, v0, v2

    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abStart:J

    .line 390
    :cond_1
    iput-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->abEnd:J

    .line 391
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/PlaybackManager;->syncAb()V

    .line 392
    return-void
.end method

.method public final next()V
    .locals 1

    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onUserTouch()V

    .line 278
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->seekToNextMediaItem()V

    :cond_0
    return-void
.end method

.method public final onAppBackground()V
    .locals 6

    .line 590
    const/4 v4, 0x3

    const/4 v5, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->persistCursor$default(Lcom/multitrack/app/player/playback/PlaybackManager;JZILjava/lang/Object;)V

    return-void
.end method

.method public final onQueueReordered(Ljava/util/List;)V
    .locals 20
    .param p1, "newSongIds"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "newSongIds"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 348
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    :cond_0
    move-object v3, v0

    .line 349
    .local v3, "c":Landroidx/media3/session/MediaController;
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ne v0, v4, :cond_f

    invoke-virtual {v3}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v0

    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eq v0, v4, :cond_1

    goto/16 :goto_9

    .line 350
    :cond_1
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 668
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v0

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 669
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 670
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/multitrack/app/player/data/SongEntity;

    .local v11, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v12, 0x0

    .line 350
    .local v12, "$i$a$-map-PlaybackManager$onQueueReordered$1":I
    invoke-virtual {v11}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v11

    .end local v11    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v12    # "$i$a$-map-PlaybackManager$onQueueReordered$1":I
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 670
    invoke-interface {v5, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 671
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    check-cast v5, Ljava/util/List;

    .line 668
    nop

    .line 350
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 353
    :cond_3
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$groupBy$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 672
    .local v4, "$i$f$groupBy":I
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v5, Ljava/util/Map;

    .local v5, "destination$iv$iv":Ljava/util/Map;
    move-object v7, v0

    .local v7, "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 673
    .local v8, "$i$f$groupByTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 674
    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/multitrack/app/player/data/SongEntity;

    .restart local v11    # "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v12, 0x0

    .line 353
    .local v12, "$i$a$-groupBy-PlaybackManager$onQueueReordered$pool$1":I
    invoke-virtual {v11}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v11

    .end local v11    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v12    # "$i$a$-groupBy-PlaybackManager$onQueueReordered$pool$1":I
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 674
    nop

    .line 675
    .local v11, "key$iv$iv":Ljava/lang/Object;
    move-object v12, v5

    .local v12, "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    const/4 v13, 0x0

    .line 676
    .local v13, "$i$f$getOrPut":I
    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 677
    .local v14, "value$iv$iv$iv":Ljava/lang/Object;
    if-nez v14, :cond_4

    .line 678
    const/4 v15, 0x0

    .line 675
    .local v15, "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    check-cast v16, Ljava/util/List;

    .line 678
    .end local v15    # "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    move-object/from16 v15, v16

    .line 679
    .local v15, "answer$iv$iv$iv":Ljava/lang/Object;
    invoke-interface {v12, v11, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 680
    nop

    .end local v15    # "answer$iv$iv$iv":Ljava/lang/Object;
    goto :goto_2

    .line 682
    :cond_4
    move-object v15, v14

    .line 677
    :goto_2
    nop

    .line 675
    .end local v12    # "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    .end local v13    # "$i$f$getOrPut":I
    .end local v14    # "value$iv$iv$iv":Ljava/lang/Object;
    move-object v12, v15

    check-cast v12, Ljava/util/List;

    .line 683
    .local v12, "list$iv$iv":Ljava/util/List;
    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 685
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    .end local v11    # "key$iv$iv":Ljava/lang/Object;
    .end local v12    # "list$iv$iv":Ljava/util/List;
    :cond_5
    nop

    .line 672
    .end local v5    # "destination$iv$iv":Ljava/util/Map;
    .end local v7    # "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$groupByTo":I
    nop

    .line 353
    .end local v0    # "$this$groupBy$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$groupBy":I
    move-object v4, v5

    .line 354
    .local v4, "pool":Ljava/util/Map;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v5, v0

    .line 355
    .local v5, "used":Ljava/util/HashMap;
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 686
    .local v7, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v0

    .local v9, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 687
    .local v10, "$i$f$mapTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/4 v13, 0x0

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 688
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v12

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .local v14, "id":J
    const/16 v16, 0x0

    .line 356
    .local v16, "$i$a$-map-PlaybackManager$onQueueReordered$reordered$1":I
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-nez v6, :cond_6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    :cond_6
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "k":I
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 357
    move-object/from16 v17, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .local v17, "$this$map$iv":Ljava/lang/Iterable;
    move-object v0, v5

    check-cast v0, Ljava/util/Map;

    add-int/lit8 v18, v6, 0x1

    move-object/from16 v19, v5

    .end local v5    # "used":Ljava/util/HashMap;
    .local v19, "used":Ljava/util/HashMap;
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v13, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_8

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/SongEntity;

    if-nez v0, :cond_7

    goto :goto_4

    .line 688
    .end local v6    # "k":I
    .end local v14    # "id":J
    .end local v16    # "$i$a$-map-PlaybackManager$onQueueReordered$reordered$1":I
    :cond_7
    invoke-interface {v8, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v17

    move-object/from16 v5, v19

    const/16 v6, 0xa

    goto :goto_3

    .line 358
    .restart local v6    # "k":I
    .restart local v14    # "id":J
    .restart local v16    # "$i$a$-map-PlaybackManager$onQueueReordered$reordered$1":I
    :cond_8
    :goto_4
    return-void

    .line 689
    .end local v6    # "k":I
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    .end local v14    # "id":J
    .end local v16    # "$i$a$-map-PlaybackManager$onQueueReordered$reordered$1":I
    .end local v17    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v19    # "used":Ljava/util/HashMap;
    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v5    # "used":Ljava/util/HashMap;
    :cond_9
    move-object/from16 v17, v0

    move-object/from16 v19, v5

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "used":Ljava/util/HashMap;
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo":I
    .restart local v17    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v19    # "used":Ljava/util/HashMap;
    move-object v0, v8

    check-cast v0, Ljava/util/List;

    .line 686
    nop

    .line 355
    .end local v7    # "$i$f$map":I
    .end local v17    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v5, v0

    .line 362
    .local v5, "reordered":Ljava/util/List;
    iget-object v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 690
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v0, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v0

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 691
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 692
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/multitrack/app/player/data/SongEntity;

    .local v12, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v14, 0x0

    .line 362
    .local v14, "$i$a$-map-PlaybackManager$onQueueReordered$live$1":I
    invoke-virtual {v12}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v14

    .end local v12    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v14    # "$i$a$-map-PlaybackManager$onQueueReordered$live$1":I
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 692
    invoke-interface {v7, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 693
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_a
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    check-cast v7, Ljava/util/List;

    .line 690
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v7, Ljava/util/Collection;

    .line 362
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v6

    .line 363
    .local v6, "live":Ljava/util/List;
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v7

    move v8, v0

    .end local v0    # "i":I
    .local v8, "i":I
    :goto_6
    if-ge v8, v7, :cond_d

    .line 364
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v9

    .line 365
    .local v9, "j":I
    if-ltz v9, :cond_c

    if-ne v9, v8, :cond_b

    goto :goto_8

    .line 366
    :cond_b
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 633
    .local v0, "$this$onQueueReordered_u24lambda_u2423":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v10, 0x0

    .line 366
    .local v10, "$i$a$-runCatching-PlaybackManager$onQueueReordered$2":I
    invoke-virtual {v3, v9, v8}, Landroidx/media3/session/MediaController;->moveMediaItem(II)V

    .end local v0    # "$this$onQueueReordered_u24lambda_u2423":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v10    # "$i$a$-runCatching-PlaybackManager$onQueueReordered$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    :goto_7
    invoke-interface {v6, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v6, v8, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 363
    .end local v9    # "j":I
    :cond_c
    :goto_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 369
    .end local v8    # "i":I
    :cond_d
    iput-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    .line 371
    iget-boolean v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    if-nez v0, :cond_e

    iput-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->queueOrder:Ljava/util/List;

    .line 372
    :cond_e
    invoke-virtual {v3}, Landroidx/media3/session/MediaController;->getCurrentMediaItemIndex()I

    move-result v0

    invoke-static {v0, v13}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    iput v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->queueCursor:I

    .line 373
    move-object v0, v3

    check-cast v0, Landroidx/media3/common/Player;

    invoke-direct {v1, v0}, Lcom/multitrack/app/player/playback/PlaybackManager;->publish(Landroidx/media3/common/Player;)V

    .line 374
    return-void

    .line 349
    .end local v4    # "pool":Ljava/util/Map;
    .end local v5    # "reordered":Ljava/util/List;
    .end local v6    # "live":Ljava/util/List;
    .end local v19    # "used":Ljava/util/HashMap;
    :cond_f
    :goto_9
    return-void
.end method

.method public final persistCursor(JZ)V
    .locals 16
    .param p1, "positionMs"    # J
    .param p3, "resetPosition"    # Z

    .line 584
    move-object/from16 v8, p0

    iget-object v0, v8, Lcom/multitrack/app/player/playback/PlaybackManager;->activeQueueId:Ljava/lang/Long;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 585
    .local v2, "qid":J
    iget v9, v8, Lcom/multitrack/app/player/playback/PlaybackManager;->queueCursor:I

    .line 586
    .local v9, "idx":I
    if-eqz p3, :cond_0

    const-wide/16 v0, 0x0

    move-wide v5, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p1

    .line 587
    .local v5, "pos":J
    :goto_0
    iget-object v10, v8, Lcom/multitrack/app/player/playback/PlaybackManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v12, Lcom/multitrack/app/player/playback/PlaybackManager$persistCursor$1;

    const/4 v7, 0x0

    move-object v0, v12

    move-object/from16 v1, p0

    move v4, v9

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/player/playback/PlaybackManager$persistCursor$1;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;JIJLkotlin/coroutines/Continuation;)V

    move-object v13, v12

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 588
    return-void

    .line 584
    .end local v2    # "qid":J
    .end local v5    # "pos":J
    .end local v9    # "idx":I
    :cond_1
    return-void
.end method

.method public final prev()V
    .locals 1

    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onUserTouch()V

    .line 279
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->seekToPreviousMediaItem()V

    :cond_0
    return-void
.end method

.method public final remainingSleepMinutes()I
    .locals 6

    .line 411
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->sleepAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 412
    :cond_0
    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->sleepAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xea60

    div-long/2addr v2, v4

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    long-to-int v0, v2

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    :goto_0
    return v1
.end method

.method public final repostNotification()V
    .locals 7

    .line 288
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    .line 289
    .local v0, "c":Landroidx/media3/session/MediaController;
    :cond_0
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 290
    :cond_1
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackManager;

    .local v1, "$this$repostNotification_u24lambda_u2413":Lcom/multitrack/app/player/playback/PlaybackManager;
    const/4 v2, 0x0

    .line 291
    .local v2, "$i$a$-runCatching-PlaybackManager$repostNotification$1":I
    iget-object v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    .line 292
    new-instance v4, Landroid/content/Intent;

    iget-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    const-class v6, Lcom/multitrack/app/player/playback/PlaybackService;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 293
    const-string v5, "com.multitrack.app.action.REPOST_NOTIFICATION"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 291
    invoke-virtual {v3, v4}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v3

    .line 290
    .end local v1    # "$this$repostNotification_u24lambda_u2413":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v2    # "$i$a$-runCatching-PlaybackManager$repostNotification$1":I
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    :goto_0
    return-void
.end method

.method public final restoreLastIfAny(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    # 4.4.0：从 CYR/多轨返回播放页的宽限期内（或播放器仍在播放/队列已装载时）禁止“恢复上次队列”把歌曲重新装载成暂停态
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->shouldSkipRestore()Z
    move-result v0
    if-eqz v0, :cond_cyr_restore_ok_440

    const/4 v0, 0x0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0

    :cond_cyr_restore_ok_440
    # 4.2.4：恢复前按同步快照修复队列（歌曲重扫换 id/队列被清/进度被写 0 兜底）
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->repairFromSnapshot()V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p1

    instance-of v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;

    iget v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v12

    # 4.2.2：移除首次启动恢复入口的 isQueueLoaded 提前返回，避免冷启动被误判为已加载而跳过恢复
    .line 597
    iget v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    const/4 v13, 0x1

    const/4 v4, 0x0

    packed-switch v3, :pswitch_data_0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_1
    iget-wide v5, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->J$0:J

    .local v5, "qid":J
    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackManager;

    .local v3, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v1

    move-object v14, v3

    move-wide v15, v5

    goto :goto_3

    .end local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v5    # "qid":J
    :pswitch_2
    iget-wide v5, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->J$0:J

    .restart local v5    # "qid":J
    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackManager;

    .restart local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v1

    goto :goto_2

    .end local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v5    # "qid":J
    :pswitch_3
    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackManager;

    .restart local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v1

    goto :goto_1

    .end local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :pswitch_4
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p0

    .line 598
    .restart local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    iget-object v5, v3, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->L$0:Ljava/lang/Object;

    iput v13, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    invoke-virtual {v5, v0}, Lcom/multitrack/app/player/data/QueueRepository;->activeQueueIdOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v12, :cond_1

    .line 597
    return-object v12

    .line 598
    :cond_1
    :goto_1
    check-cast v5, Ljava/lang/Long;

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 599
    .restart local v5    # "qid":J
    iget-object v7, v3, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->L$0:Ljava/lang/Object;

    iput-wide v5, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->J$0:J

    const/4 v8, 0x2

    iput v8, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    invoke-virtual {v7, v5, v6, v0}, Lcom/multitrack/app/player/data/QueueRepository;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v12, :cond_2

    .line 597
    return-object v12

    .line 599
    :cond_2
    :goto_2
    if-nez v7, :cond_3

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    return-object v4

    .line 600
    :cond_3
    iget-object v7, v3, Lcom/multitrack/app/player/playback/PlaybackManager;->queueRepo:Lcom/multitrack/app/player/data/QueueRepository;

    iput-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->L$0:Ljava/lang/Object;

    iput-wide v5, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->J$0:J

    const/4 v8, 0x3

    iput v8, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    invoke-virtual {v7, v5, v6, v0}, Lcom/multitrack/app/player/data/QueueRepository;->songs(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v12, :cond_4

    .line 597
    return-object v12

    .line 600
    :cond_4
    move-object v14, v3

    move-wide v15, v5

    .end local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v5    # "qid":J
    .local v14, "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .local v15, "qid":J
    :goto_3
    check-cast v7, Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 601
    :cond_5
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->L$0:Ljava/lang/Object;

    const/4 v3, 0x4

    iput v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0xc

    const/4 v11, 0x0

    move-object v3, v14

    move-wide v4, v15

    move-object v9, v0

    invoke-static/range {v3 .. v11}, Lcom/multitrack/app/player/playback/PlaybackManager;->activate$default(Lcom/multitrack/app/player/playback/PlaybackManager;JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .end local v14    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    .end local v15    # "qid":J
    if-ne v3, v12, :cond_6

    .line 597
    return-object v12

    .line 602
    :cond_6
    :goto_4
    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 598
    .restart local v3    # "this":Lcom/multitrack/app/player/playback/PlaybackManager;
    :cond_7
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    return-object v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final seekRelative(J)V
    .locals 9
    .param p1, "ms"    # J

    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onUserTouch()V

    .line 300
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_0

    return-void

    .line 301
    .local v0, "c":Landroidx/media3/session/MediaController;
    :cond_0
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v1

    add-long v3, v1, p1

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getDuration()J

    move-result-wide v1

    const-wide/16 v5, 0x0

    invoke-static {v1, v2, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v7

    invoke-static/range {v3 .. v8}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroidx/media3/session/MediaController;->seekTo(J)V

    # 4.2.3：±10 秒等相对拖动后写入游标
    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lcom/multitrack/app/player/playback/PlaybackManager;->persistCursor(JZ)V

    .line 302
    return-void
.end method

.method public final seekTo(J)V
    .locals 3
    .param p1, "ms"    # J

    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onUserTouch()V

    .line 297
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Landroidx/media3/session/MediaController;->seekTo(J)V

    # 4.2.3：拖动进度后立即写入游标
    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1}, Lcom/multitrack/app/player/playback/PlaybackManager;->persistCursor(JZ)V

    :cond_0
    return-void
.end method

.method public final setAutoGain(Z)V
    .locals 3
    .param p1, "on"    # Z

    .line 578
    sget-object v0, Lcom/multitrack/app/player/playback/Loudness;->INSTANCE:Lcom/multitrack/app/player/playback/Loudness;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lcom/multitrack/app/player/playback/Loudness;->setEnabled(Landroid/content/Context;Z)V

    .line 579
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->autoGainSongId:J

    .line 580
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_0

    .line 633
    .local v0, "it":Landroidx/media3/session/MediaController;
    const/4 v1, 0x0

    .line 580
    .local v1, "$i$a$-let-PlaybackManager$setAutoGain$1":I
    move-object v2, v0

    check-cast v2, Landroidx/media3/common/Player;

    invoke-direct {p0, v2}, Lcom/multitrack/app/player/playback/PlaybackManager;->applyAutoGain(Landroidx/media3/common/Player;)V

    .line 581
    .end local v0    # "it":Landroidx/media3/session/MediaController;
    .end local v1    # "$i$a$-let-PlaybackManager$setAutoGain$1":I
    :cond_0
    return-void
.end method

.method public final setSleepMinutes(I)V
    .locals 27
    .param p1, "minutes"    # I

    .line 406
    move-object/from16 v0, p0

    move/from16 v1, p1

    if-gtz v1, :cond_0

    const-wide/16 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    int-to-long v4, v1

    const-wide/32 v6, 0xea60

    mul-long/2addr v4, v6

    add-long/2addr v2, v4

    :goto_0
    iput-wide v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->sleepAt:J

    .line 407
    iget-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/multitrack/app/player/playback/PlaybackUi;

    iget-wide v5, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->sleepAt:J

    move-wide/from16 v22, v5

    const/16 v25, 0x2fff

    const/16 v26, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v24, 0x0

    invoke-static/range {v4 .. v26}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 408
    return-void
.end method

.method public final setSpeed(F)V
    .locals 25
    .param p1, "v"    # F

    .line 305
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    if-eqz v1, :cond_0

    move/from16 v13, p1

    invoke-virtual {v1, v13}, Landroidx/media3/session/MediaController;->setPlaybackSpeed(F)V

    goto :goto_0

    :cond_0
    move/from16 v13, p1

    .line 306
    :goto_0
    iget-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/playback/PlaybackUi;

    const/16 v23, 0x3f7f

    const/16 v24, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    move/from16 v13, p1

    invoke-static/range {v2 .. v24}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 307
    return-void
.end method

.method public final toggle()V
    .locals 4

    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onUserTouch()V

    .line 273
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    .line 274
    .local v0, "c":Landroidx/media3/session/MediaController;
    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/PlaybackManager;->connect()V

    return-void

    .line 275
    :cond_0
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    # 4.2.0：界面按钮暂停标记为用户主动暂停，取消返回播放页保护
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onUserPause()V

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->pause()V

    # 4.2.3：暂停时立即把当前位置写入队列游标
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lcom/multitrack/app/player/playback/PlaybackManager;->persistCursor(JZ)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->play()V

    .line 276
    :goto_0
    return-void
.end method

.method public final toggleShuffle()V
    .locals 45

    .line 311
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->controller:Landroidx/media3/session/MediaController;

    .line 312
    .local v1, "c":Landroidx/media3/session/MediaController;
    iget-boolean v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    iput-boolean v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    .line 313
    if-nez v1, :cond_0

    .line 314
    iget-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/multitrack/app/player/playback/PlaybackUi;

    iget-boolean v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    move/from16 v16, v3

    const/16 v25, 0x3eff

    const/16 v26, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    invoke-static/range {v4 .. v26}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 315
    return-void

    .line 317
    :cond_0
    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->getCurrentMediaItemIndex()I

    move-result v2

    .line 318
    .local v2, "curIdx":I
    iget-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    invoke-static {v4, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/player/data/SongEntity;

    if-nez v4, :cond_1

    return-void

    .line 319
    .local v4, "cur":Lcom/multitrack/app/player/data/SongEntity;
    :cond_1
    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    invoke-static {v5, v6, v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    .line 320
    .local v5, "pos":J
    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->isPlaying()Z

    move-result v7

    .line 321
    .local v7, "playing":Z
    iget-boolean v8, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    if-eqz v8, :cond_6

    .line 322
    iget-object v8, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 641
    .local v10, "$i$f$filterIndexed":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v8

    .local v12, "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 642
    .local v13, "$i$f$filterIndexedTo":I
    move-object v14, v12

    .local v14, "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 643
    .local v15, "$i$f$forEachIndexed":I
    const/16 v16, 0x0

    .line 644
    .local v16, "index$iv$iv$iv":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "item$iv$iv$iv":Ljava/lang/Object;
    add-int/lit8 v19, v16, 0x1

    .end local v16    # "index$iv$iv$iv":I
    .local v19, "index$iv$iv$iv":I
    if-gez v16, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .local v16, "index$iv$iv":I
    :cond_2
    move-object/from16 v20, v18

    .local v20, "element$iv$iv":Ljava/lang/Object;
    const/16 v21, 0x0

    .line 645
    .local v21, "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move-object/from16 v3, v20

    .end local v20    # "element$iv$iv":Ljava/lang/Object;
    .local v3, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v3

    check-cast v20, Lcom/multitrack/app/player/data/SongEntity;

    move/from16 v20, v16

    .local v20, "i":I
    const/16 v23, 0x0

    .line 322
    .local v23, "$i$a$-filterIndexed-PlaybackManager$toggleShuffle$rest$1":I
    move/from16 v9, v20

    .end local v20    # "i":I
    .local v9, "i":I
    if-eq v9, v2, :cond_3

    const/4 v9, 0x1

    goto :goto_1

    :cond_3
    const/4 v9, 0x0

    .line 645
    .end local v9    # "i":I
    .end local v23    # "$i$a$-filterIndexed-PlaybackManager$toggleShuffle$rest$1":I
    :goto_1
    if-eqz v9, :cond_4

    invoke-interface {v11, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 646
    :cond_4
    nop

    .line 644
    .end local v3    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "index$iv$iv":I
    .end local v21    # "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move/from16 v16, v19

    const/4 v3, 0x1

    .end local v18    # "item$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 647
    .end local v19    # "index$iv$iv$iv":I
    .local v16, "index$iv$iv$iv":I
    :cond_5
    nop

    .line 648
    .end local v14    # "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEachIndexed":I
    .end local v16    # "index$iv$iv$iv":I
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$filterIndexedTo":I
    move-object v3, v11

    check-cast v3, Ljava/util/List;

    .line 641
    nop

    .end local v8    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterIndexed":I
    check-cast v3, Ljava/lang/Iterable;

    .line 322
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->shuffled(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    move/from16 v21, v2

    goto/16 :goto_a

    .line 324
    :cond_6
    iget-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueOrder:Ljava/util/List;

    .local v3, "$this$indexOfFirst$iv":Ljava/util/List;
    const/4 v8, 0x0

    .line 649
    .local v8, "$i$f$indexOfFirst":I
    const/4 v9, 0x0

    .line 650
    .local v9, "index$iv":I
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 651
    .local v11, "item$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/multitrack/app/player/data/SongEntity;

    .local v12, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v13, 0x0

    .line 324
    .local v13, "$i$a$-indexOfFirst-PlaybackManager$toggleShuffle$rest$oi$1":I
    invoke-virtual {v12}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v14

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v16

    cmp-long v14, v14, v16

    if-nez v14, :cond_7

    const/4 v12, 0x1

    goto :goto_3

    :cond_7
    const/4 v12, 0x0

    .line 651
    .end local v12    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v13    # "$i$a$-indexOfFirst-PlaybackManager$toggleShuffle$rest$oi$1":I
    :goto_3
    if-eqz v12, :cond_8

    .line 652
    goto :goto_4

    .line 653
    :cond_8
    nop

    .end local v11    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 655
    :cond_9
    const/4 v10, -0x1

    move v9, v10

    .line 324
    .end local v3    # "$this$indexOfFirst$iv":Ljava/util/List;
    .end local v8    # "$i$f$indexOfFirst":I
    .end local v9    # "index$iv":I
    :goto_4
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .line 633
    .local v8, "it":I
    const/4 v9, 0x0

    .line 324
    .local v9, "$i$a$-takeIf-PlaybackManager$toggleShuffle$rest$oi$2":I
    if-ltz v8, :cond_a

    const/4 v8, 0x1

    goto :goto_5

    :cond_a
    const/4 v8, 0x0

    .end local v8    # "it":I
    .end local v9    # "$i$a$-takeIf-PlaybackManager$toggleShuffle$rest$oi$2":I
    :goto_5
    if-eqz v8, :cond_b

    goto :goto_6

    :cond_b
    const/4 v3, 0x0

    :goto_6
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_7

    :cond_c
    const/4 v3, 0x0

    .line 325
    .local v3, "oi":I
    :goto_7
    iget-object v8, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->queueOrder:Ljava/util/List;

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 656
    .local v9, "$i$f$filterIndexed":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 657
    .local v12, "$i$f$filterIndexedTo":I
    move-object v13, v11

    .local v13, "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 658
    .local v14, "$i$f$forEachIndexed":I
    const/4 v15, 0x0

    .line 659
    .local v15, "index$iv$iv$iv":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_8
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_10

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "item$iv$iv$iv":Ljava/lang/Object;
    add-int/lit8 v18, v15, 0x1

    .end local v15    # "index$iv$iv$iv":I
    .local v18, "index$iv$iv$iv":I
    if-gez v15, :cond_d

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .local v15, "index$iv$iv":I
    :cond_d
    move-object/from16 v19, v17

    .local v19, "element$iv$iv":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 660
    .local v20, "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move/from16 v21, v2

    move-object/from16 v2, v19

    .end local v19    # "element$iv$iv":Ljava/lang/Object;
    .local v2, "element$iv$iv":Ljava/lang/Object;
    .local v21, "curIdx":I
    move-object/from16 v19, v2

    check-cast v19, Lcom/multitrack/app/player/data/SongEntity;

    move/from16 v19, v15

    .local v19, "i":I
    const/16 v23, 0x0

    .line 325
    .local v23, "$i$a$-filterIndexed-PlaybackManager$toggleShuffle$rest$2":I
    move-object/from16 v25, v8

    move/from16 v8, v19

    .end local v19    # "i":I
    .local v8, "i":I
    .local v25, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    if-eq v8, v3, :cond_e

    const/4 v8, 0x1

    goto :goto_9

    :cond_e
    const/4 v8, 0x0

    .line 660
    .end local v8    # "i":I
    .end local v23    # "$i$a$-filterIndexed-PlaybackManager$toggleShuffle$rest$2":I
    :goto_9
    if-eqz v8, :cond_f

    invoke-interface {v10, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 661
    :cond_f
    nop

    .line 659
    .end local v2    # "element$iv$iv":Ljava/lang/Object;
    .end local v15    # "index$iv$iv":I
    .end local v20    # "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move/from16 v15, v18

    move/from16 v2, v21

    move-object/from16 v8, v25

    .end local v17    # "item$iv$iv$iv":Ljava/lang/Object;
    goto :goto_8

    .line 662
    .end local v18    # "index$iv$iv$iv":I
    .end local v21    # "curIdx":I
    .end local v25    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .local v2, "curIdx":I
    .local v8, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .local v15, "index$iv$iv$iv":I
    :cond_10
    move/from16 v21, v2

    move-object/from16 v25, v8

    .line 663
    .end local v2    # "curIdx":I
    .end local v8    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .end local v13    # "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$forEachIndexed":I
    .end local v15    # "index$iv$iv$iv":I
    .restart local v21    # "curIdx":I
    .restart local v25    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$filterIndexedTo":I
    move-object v2, v10

    check-cast v2, Ljava/util/List;

    .line 656
    move-object v3, v2

    .line 321
    .end local v3    # "oi":I
    .end local v9    # "$i$f$filterIndexed":I
    .end local v25    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    :goto_a
    move-object v2, v3

    .line 327
    .local v2, "rest":Ljava/util/List;
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    move-object v8, v2

    check-cast v8, Ljava/lang/Iterable;

    invoke-static {v3, v8}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 328
    .local v3, "ordered":Ljava/util/List;
    iput-object v3, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->songs:Ljava/util/List;

    .line 329
    move-object v8, v3

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 664
    .local v9, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v8, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .restart local v10    # "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 665
    .local v12, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_11

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 666
    .local v14, "item$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/multitrack/app/player/data/SongEntity;

    .local v15, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/16 v16, 0x0

    .line 329
    .local v16, "$i$a$-map-PlaybackManager$toggleShuffle$1":I
    invoke-direct {v0, v15}, Lcom/multitrack/app/player/playback/PlaybackManager;->toMediaItem(Lcom/multitrack/app/player/data/SongEntity;)Landroidx/media3/common/MediaItem;

    move-result-object v15

    .line 666
    .end local v15    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v16    # "$i$a$-map-PlaybackManager$toggleShuffle$1":I
    invoke-interface {v10, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 667
    .end local v14    # "item$iv$iv":Ljava/lang/Object;
    :cond_11
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapTo":I
    check-cast v10, Ljava/util/List;

    .line 664
    nop

    .line 329
    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$map":I
    const/4 v8, 0x0

    invoke-virtual {v1, v10, v8, v5, v6}, Landroidx/media3/session/MediaController;->setMediaItems(Ljava/util/List;IJ)V

    .line 330
    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->prepare()V

    .line 331
    if-eqz v7, :cond_12

    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->play()V

    .line 332
    :cond_12
    iget-object v8, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v9, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v9}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v22, v9

    check-cast v22, Lcom/multitrack/app/player/playback/PlaybackUi;

    iget-boolean v9, v0, Lcom/multitrack/app/player/playback/PlaybackManager;->manualShuffle:Z

    move/from16 v34, v9

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v31

    const/16 v43, 0x3eaf

    const/16 v44, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const-wide/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const-wide/16 v38, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    invoke-static/range {v22 .. v44}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v9

    invoke-interface {v8, v9}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 333
    return-void
.end method
