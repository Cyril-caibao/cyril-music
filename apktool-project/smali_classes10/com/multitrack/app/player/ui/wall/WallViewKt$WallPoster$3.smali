.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;
.super Lkotlin/jvm/internal/Lambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt;->WallPoster(Lcom/multitrack/app/player/ui/wall/WallInstance;ILcom/multitrack/app/player/ui/wall/WallRect;Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/State;ZZZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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

.field final synthetic $art:Lcom/multitrack/app/player/data/ArtRepository;

.field final synthetic $index:I

.field final synthetic $instance:Lcom/multitrack/app/player/ui/wall/WallInstance;

.field final synthetic $isActive:Z

.field final synthetic $isCurrent:Z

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

.field final synthetic $rect:Lcom/multitrack/app/player/ui/wall/WallRect;

.field final synthetic $reduceMotion:Z

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/ui/wall/WallInstance;ILcom/multitrack/app/player/ui/wall/WallRect;Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/State;ZZZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;II)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "I",
            "Lcom/multitrack/app/player/ui/wall/WallRect;",
            "Lcom/multitrack/app/player/data/SongEntity;",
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
            ">;ZZZ",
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

    iput-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$instance:Lcom/multitrack/app/player/ui/wall/WallInstance;

    move/from16 v2, p2

    iput v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$index:I

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$rect:Lcom/multitrack/app/player/ui/wall/WallRect;

    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$song:Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$art:Lcom/multitrack/app/player/data/ArtRepository;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$lyricsOf:Lkotlin/jvm/functions/Function2;

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$playback:Landroidx/compose/runtime/State;

    move/from16 v8, p8

    iput-boolean v8, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$isCurrent:Z

    move/from16 v9, p9

    iput-boolean v9, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$isActive:Z

    move/from16 v10, p10

    iput-boolean v10, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$reduceMotion:Z

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onOpenPlayer:Lkotlin/jvm/functions/Function0;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onTogglePlay:Lkotlin/jvm/functions/Function0;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onNext:Lkotlin/jvm/functions/Function0;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onPrev:Lkotlin/jvm/functions/Function0;

    move/from16 v15, p15

    iput v15, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$$changed:I

    move/from16 v1, p16

    iput v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$$changed1:I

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$instance:Lcom/multitrack/app/player/ui/wall/WallInstance;

    iget v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$index:I

    iget-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$rect:Lcom/multitrack/app/player/ui/wall/WallRect;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$art:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$lyricsOf:Lkotlin/jvm/functions/Function2;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$playback:Landroidx/compose/runtime/State;

    iget-boolean v8, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$isCurrent:Z

    iget-boolean v9, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$isActive:Z

    iget-boolean v10, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$reduceMotion:Z

    iget-object v11, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onOpenPlayer:Lkotlin/jvm/functions/Function0;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onTogglePlay:Lkotlin/jvm/functions/Function0;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onNext:Lkotlin/jvm/functions/Function0;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$onPrev:Lkotlin/jvm/functions/Function0;

    move-object/from16 v18, v1

    iget v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$$changed:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v16

    iget v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$3;->$$changed1:I

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v17

    move-object/from16 v1, v18

    invoke-static/range {v1 .. v17}, Lcom/multitrack/app/player/ui/wall/WallViewKt;->access$WallPoster(Lcom/multitrack/app/player/ui/wall/WallInstance;ILcom/multitrack/app/player/ui/wall/WallRect;Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/State;ZZZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V

    return-void
.end method
