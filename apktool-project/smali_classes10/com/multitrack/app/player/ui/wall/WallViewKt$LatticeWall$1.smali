.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt;->LatticeWall(Ljava/util/List;Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/State;JLcom/multitrack/app/player/ui/wall/WallInstance;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;III)V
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

.field final synthetic $$default:I

.field final synthetic $active:Lcom/multitrack/app/player/ui/wall/WallInstance;

.field final synthetic $art:Lcom/multitrack/app/player/data/ArtRepository;

.field final synthetic $currentSongId:J

.field final synthetic $lyricsOf:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Stanza;",
            ">;>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $modifier:Landroidx/compose/ui/Modifier;

.field final synthetic $onFollowActive:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onNext:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenPlayer:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onPrev:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onTapBlank:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onTapCard:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onTogglePlay:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playback:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $reduceMotion:Z

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/State;JLcom/multitrack/app/player/ui/wall/WallInstance;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZIII)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lcom/multitrack/app/player/data/ArtRepository;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Stanza;",
            ">;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;J",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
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
            "Landroidx/compose/ui/Modifier;",
            "ZIII)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$songs:Ljava/util/List;

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$art:Lcom/multitrack/app/player/data/ArtRepository;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$lyricsOf:Lkotlin/jvm/functions/Function2;

    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$playback:Landroidx/compose/runtime/State;

    move-wide/from16 v5, p5

    iput-wide v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$currentSongId:J

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onTapCard:Lkotlin/jvm/functions/Function1;

    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onFollowActive:Lkotlin/jvm/functions/Function1;

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onTapBlank:Lkotlin/jvm/functions/Function0;

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onOpenPlayer:Lkotlin/jvm/functions/Function0;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onTogglePlay:Lkotlin/jvm/functions/Function0;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onNext:Lkotlin/jvm/functions/Function0;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onPrev:Lkotlin/jvm/functions/Function0;

    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$modifier:Landroidx/compose/ui/Modifier;

    move/from16 v1, p16

    iput-boolean v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$reduceMotion:Z

    move/from16 v1, p17

    iput v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$$changed:I

    move/from16 v1, p18

    iput v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$$changed1:I

    move/from16 v1, p19

    iput v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$$default:I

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v17, p1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$songs:Ljava/util/List;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$art:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$lyricsOf:Lkotlin/jvm/functions/Function2;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$playback:Landroidx/compose/runtime/State;

    iget-wide v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$currentSongId:J

    iget-object v7, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onTapCard:Lkotlin/jvm/functions/Function1;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onFollowActive:Lkotlin/jvm/functions/Function1;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onTapBlank:Lkotlin/jvm/functions/Function0;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onOpenPlayer:Lkotlin/jvm/functions/Function0;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onTogglePlay:Lkotlin/jvm/functions/Function0;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onNext:Lkotlin/jvm/functions/Function0;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$onPrev:Lkotlin/jvm/functions/Function0;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$modifier:Landroidx/compose/ui/Modifier;

    move-object/from16 v21, v1

    iget-boolean v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$reduceMotion:Z

    move/from16 v16, v1

    iget v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$$changed:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v18

    iget v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$$changed1:I

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v19

    iget v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$1;->$$default:I

    move/from16 v20, v1

    move-object/from16 v1, v21

    invoke-static/range {v1 .. v20}, Lcom/multitrack/app/player/ui/wall/WallViewKt;->LatticeWall(Ljava/util/List;Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/State;JLcom/multitrack/app/player/ui/wall/WallInstance;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;III)V

    return-void
.end method
