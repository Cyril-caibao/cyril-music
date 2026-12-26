.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->ProgressRow(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/playback/PlaybackUi;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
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
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $duration:J

.field final synthetic $scrubValue$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scrubbing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "J",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-wide p2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$duration:J

    iput-object p4, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$scrubValue$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$scrubbing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v0}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$scrubValue$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$ProgressRow$lambda$54(Landroidx/compose/runtime/MutableState;)F

    move-result v1

    iget-wide v2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$duration:J

    long-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/multitrack/app/player/playback/PlaybackManager;->seekTo(J)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$ProgressRow$1$2;->$scrubbing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$ProgressRow$lambda$52(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method
