.class final Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;
.super Lkotlin/jvm/internal/Lambda;
.source "CoverWallScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/CoverWallScreenKt;->CoverWallScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $active$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $currentSongId$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $queueId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $songs$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$currentSongId$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$active$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 6

    iget-object v0, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$currentSongId$delegate:Landroidx/compose/runtime/State;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$active$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$6;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$togglePlay(Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;)V

    return-void
.end method
