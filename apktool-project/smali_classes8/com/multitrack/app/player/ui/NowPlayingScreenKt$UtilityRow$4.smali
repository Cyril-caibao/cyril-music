.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->UtilityRow(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/playback/PlaybackUi;Lcom/multitrack/app/player/data/SongEntity;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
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


# instance fields
.field final synthetic $$changed:I

.field final synthetic $$changed1:I

.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $lyricsMode:Z

.field final synthetic $onAddToPlaylist:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onAskExtreme:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onEditSong:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenAnalysis:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenFx:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenQueue:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenSleep:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenSpeed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onToggleLyrics:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playback:Lcom/multitrack/app/player/playback/PlaybackUi;

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/playback/PlaybackUi;Lcom/multitrack/app/player/data/SongEntity;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;II)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;II)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$song:Lcom/multitrack/app/player/data/SongEntity;

    move/from16 v4, p4

    iput-boolean v4, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$lyricsMode:Z

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onToggleLyrics:Lkotlin/jvm/functions/Function0;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onAddToPlaylist:Lkotlin/jvm/functions/Function0;

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onEditSong:Lkotlin/jvm/functions/Function0;

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenQueue:Lkotlin/jvm/functions/Function0;

    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenFx:Lkotlin/jvm/functions/Function0;

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenAnalysis:Lkotlin/jvm/functions/Function0;

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onAskExtreme:Lkotlin/jvm/functions/Function0;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenSpeed:Lkotlin/jvm/functions/Function0;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenSleep:Lkotlin/jvm/functions/Function0;

    move/from16 v14, p14

    iput v14, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$$changed:I

    move/from16 v15, p15

    iput v15, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$$changed1:I

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-boolean v4, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$lyricsMode:Z

    iget-object v5, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onToggleLyrics:Lkotlin/jvm/functions/Function0;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onAddToPlaylist:Lkotlin/jvm/functions/Function0;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onEditSong:Lkotlin/jvm/functions/Function0;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenQueue:Lkotlin/jvm/functions/Function0;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenFx:Lkotlin/jvm/functions/Function0;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenAnalysis:Lkotlin/jvm/functions/Function0;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onAskExtreme:Lkotlin/jvm/functions/Function0;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenSpeed:Lkotlin/jvm/functions/Function0;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$onOpenSleep:Lkotlin/jvm/functions/Function0;

    iget v14, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$$changed:I

    or-int/lit8 v14, v14, 0x1

    invoke-static {v14}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v15

    iget v14, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$4;->$$changed1:I

    invoke-static {v14}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v16

    move-object/from16 v14, p1

    invoke-static/range {v1 .. v16}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$UtilityRow(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/playback/PlaybackUi;Lcom/multitrack/app/player/data/SongEntity;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V

    return-void
.end method
