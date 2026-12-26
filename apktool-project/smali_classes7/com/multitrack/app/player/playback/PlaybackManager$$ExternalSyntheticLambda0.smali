.class public final synthetic Lcom/multitrack/app/player/playback/PlaybackManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/multitrack/app/player/playback/PlaybackManager;

.field public final synthetic f$1:Lcom/google/common/util/concurrent/ListenableFuture;


# direct methods
.method public synthetic constructor <init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/google/common/util/concurrent/ListenableFuture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$$ExternalSyntheticLambda0;->f$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iput-object p2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$$ExternalSyntheticLambda0;->f$1:Lcom/google/common/util/concurrent/ListenableFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$$ExternalSyntheticLambda0;->f$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$$ExternalSyntheticLambda0;->f$1:Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-static {v0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager;->$r8$lambda$mMWQKhixyq2tWveGA54RjTVEbaY(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/google/common/util/concurrent/ListenableFuture;)V

    return-void
.end method
