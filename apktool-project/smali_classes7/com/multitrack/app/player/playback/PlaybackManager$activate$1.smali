.class final Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "PlaybackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;->activate(JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.multitrack.app.player.playback.PlaybackManager"
    f = "PlaybackManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xdf,
        0xe0,
        0xf5
    }
    m = "activate"
    n = {
        "this",
        "startIndex",
        "startSongId",
        "queueId",
        "autoPlay",
        "this",
        "startIndex",
        "startSongId",
        "queue",
        "queueId",
        "autoPlay",
        "this",
        "queue",
        "list",
        "autoPlay",
        "idx",
        "pos"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "J$0",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "Z$0",
        "I$0",
        "J$0"
    }
.end annotation


# instance fields
.field I$0:I

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field Z$0:Z

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/multitrack/app/player/playback/PlaybackManager;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/playback/PlaybackManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->result:Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->label:I

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$activate$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    const/4 v6, 0x0

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v7}, Lcom/multitrack/app/player/playback/PlaybackManager;->activate(JZLjava/lang/Integer;Ljava/lang/Long;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
