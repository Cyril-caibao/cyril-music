.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$3$6;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->NowPlayingScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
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


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$3$6;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$3$6;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$NowPlayingScreen$3$6;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v0}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/multitrack/app/player/playback/PlaybackManager;->setSleepMinutes(I)V

    return-void
.end method
