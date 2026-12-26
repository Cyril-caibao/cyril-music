.class public final Lcom/multitrack/app/player/playback/PlaybackService$onCreate$1;
.super Ljava/lang/Object;
.source "PlaybackService.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/multitrack/app/player/playback/PlaybackService$onCreate$1",
        "Landroidx/media3/common/Player$Listener;",
        "onAudioSessionIdChanged",
        "",
        "audioSessionId",
        "",
        "onIsPlayingChanged",
        "isPlaying",
        "",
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


# instance fields
.field final synthetic this$0:Lcom/multitrack/app/player/playback/PlaybackService;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackService;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/multitrack/app/player/playback/PlaybackService;

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackService$onCreate$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackService;

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioSessionIdChanged(I)V
    .locals 1
    .param p1, "audioSessionId"    # I

    .line 109
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v0, p1}, Lcom/multitrack/app/player/playback/AudioFx;->attach(I)V

    .line 110
    return-void
.end method

.method public onIsPlayingChanged(Z)V
    .locals 3
    .param p1, "isPlaying"    # Z

    .line 113
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService$onCreate$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackService;

    const-wide/16 v1, 0x708

    invoke-static {v0, v1, v2}, Lcom/multitrack/app/player/playback/PlaybackService;->access$scheduleVerify(Lcom/multitrack/app/player/playback/PlaybackService;J)V

    .line 114
    :cond_0
    return-void
.end method
