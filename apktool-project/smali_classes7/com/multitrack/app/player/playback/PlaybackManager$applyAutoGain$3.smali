.class final Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;
.super Lkotlin/jvm/internal/Lambda;
.source "PlaybackManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;->applyAutoGain(Landroidx/media3/common/Player;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Float;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "gain",
        "",
        "invoke",
        "(Ljava/lang/Float;)V"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;

.field final synthetic this$0:Lcom/multitrack/app/player/playback/PlaybackManager;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lcom/multitrack/app/player/data/SongEntity;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iput-object p2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->$song:Lcom/multitrack/app/player/data/SongEntity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 550
    move-object v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->invoke(Ljava/lang/Float;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Float;)V
    .locals 5
    .param p1, "gain"    # Ljava/lang/Float;

    .line 551
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v0}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getAutoGainSongId$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v1}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getController$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Landroidx/media3/session/MediaController;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/Player;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$applyAutoGain$3;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$rampVolume(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;FJ)V

    .line 552
    :cond_0
    return-void
.end method
