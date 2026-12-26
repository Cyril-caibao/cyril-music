.class final Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "PlaybackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;->restoreLastIfAny(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        0x1,
        0x1,
        0x2,
        0x2
    }
    l = {
        0x256,
        0x257,
        0x258,
        0x259
    }
    m = "restoreLastIfAny"
    n = {
        "this",
        "this",
        "qid",
        "this",
        "qid"
    }
    s = {
        "L$0",
        "L$0",
        "J$0",
        "L$0",
        "J$0"
    }
.end annotation


# instance fields
.field J$0:J

.field L$0:Ljava/lang/Object;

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
            "Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->result:Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->label:I

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$restoreLastIfAny$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager;->restoreLastIfAny(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
