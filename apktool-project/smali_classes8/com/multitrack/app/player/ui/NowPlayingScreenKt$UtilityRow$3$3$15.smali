.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $menuOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playback:Lcom/multitrack/app/player/playback/PlaybackUi;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackUi;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackUi;->getAbEndMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v0}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackManager;->markB()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackUi;->getAbStartMs()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v0}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackManager;->markA()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v0}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/multitrack/app/player/playback/PlaybackManager;->clearAb()V

    :goto_0
    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$15;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$UtilityRow$lambda$39(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method
