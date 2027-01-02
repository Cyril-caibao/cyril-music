.class public final Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;
.super Ljava/lang/Object;
.source "PlaybackManager.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;-><init>(Landroid/content/Context;Lcom/multitrack/app/player/data/QueueRepository;Lkotlinx/coroutines/CoroutineScope;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0012\u0010\u000e\u001a\u00020\u00032\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "com/multitrack/app/player/playback/PlaybackManager$listener$1",
        "Landroidx/media3/common/Player$Listener;",
        "onEvents",
        "",
        "player",
        "Landroidx/media3/common/Player;",
        "events",
        "Landroidx/media3/common/Player$Events;",
        "onIsPlayingChanged",
        "isPlaying",
        "",
        "onPlayerError",
        "error",
        "Landroidx/media3/common/PlaybackException;",
        "onPlayerErrorChanged",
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
.field final synthetic this$0:Lcom/multitrack/app/player/playback/PlaybackManager;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackManager;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/multitrack/app/player/playback/PlaybackManager;

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEvents(Landroidx/media3/common/Player;Landroidx/media3/common/Player$Events;)V
    .locals 5
    .param p1, "player"    # Landroidx/media3/common/Player;
    .param p2, "events"    # Landroidx/media3/common/Player$Events;

    const-string v0, "player"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "events"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$publish(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;)V

    .line 91
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroidx/media3/common/Player$Events;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 92
    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$setExpectedIndex$p(Lcom/multitrack/app/player/playback/PlaybackManager;Ljava/lang/Integer;)V

    # 4.2.3：时间线变化时 Media3 会短暂出现 currentMediaItem==null（setMediaItems/prepare 期间），
    # 此时 originalIndexOfCurrent 默认返回 0，会把内存中刚恢复好的 queueCursor 重置为 0。
    # 这里先确认确实存在当前媒体项；并且不在时间线事件里写 0 进度（新歌进度由 publish 的
    # 2 秒节流持久化与暂停/seek/onPause 写入），彻底避免恢复/重排覆盖数据库里的已保存进度。
    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v4

    if-nez v4, :cond_0

    .line 93
    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v2, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$originalIndexOfCurrent(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$setQueueCursor$p(Lcom/multitrack/app/player/playback/PlaybackManager;I)V

    .line 96
    :cond_0
    return-void
.end method

.method public onIsPlayingChanged(Z)V
    .locals 2
    .param p1, "isPlaying"    # Z

    .line 100
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$setErrTotal$p(Lcom/multitrack/app/player/playback/PlaybackManager;I)V

    .line 101
    :cond_0
    return-void
.end method

.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 1
    .param p1, "error"    # Landroidx/media3/common/PlaybackException;

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$autoRecover(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/PlaybackException;)V

    return-void
.end method

.method public onPlayerErrorChanged(Landroidx/media3/common/PlaybackException;)V
    .locals 26
    .param p1, "error"    # Landroidx/media3/common/PlaybackException;

    .line 106
    move-object/from16 v0, p0

    if-nez p1, :cond_0

    iget-object v1, v0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v1}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$get_state$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v2, v0, Lcom/multitrack/app/player/playback/PlaybackManager$listener$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v2}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$get_state$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/multitrack/app/player/playback/PlaybackUi;

    const/16 v24, 0x1fff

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

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    invoke-static/range {v3 .. v25}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 107
    :cond_0
    return-void
.end method
