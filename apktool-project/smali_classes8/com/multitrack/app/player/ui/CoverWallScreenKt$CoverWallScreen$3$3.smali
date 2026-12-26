.class final Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;
.super Lkotlin/jvm/internal/Lambda;
.source "CoverWallScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/multitrack/app/player/ui/wall/WallInstance;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "instance",
        "Lcom/multitrack/app/player/ui/wall/WallInstance;",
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

.field final synthetic $onPlayed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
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

.field final synthetic $tapMode$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/WallTapMode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/WallTapMode;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$onPlayed:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$active$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$tapMode$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$currentSongId$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallInstance;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->invoke(Lcom/multitrack/app/player/ui/wall/WallInstance;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lcom/multitrack/app/player/ui/wall/WallInstance;)V
    .locals 5

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getQueueIndex()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/SongEntity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$active$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2, v1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$11(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/ui/wall/WallInstance;)V

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$tapMode$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$13(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/ui/WallTapMode;

    move-result-object v2

    sget-object v3, Lcom/multitrack/app/player/ui/WallTapMode;->Player:Lcom/multitrack/app/player/ui/WallTapMode;

    if-ne v2, v3, :cond_1

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2, v3, v4, v0}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$playSong(Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/SongEntity;)V

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$onPlayed:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$active$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$10(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v1

    :goto_0
    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$active$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2, v1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$11(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/ui/wall/WallInstance;)V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$active$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, p1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$11(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/ui/wall/WallInstance;)V

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v1

    iget-object v3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$currentSongId$delegate:Landroidx/compose/runtime/State;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$15(Landroidx/compose/runtime/State;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$3;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2, v3, v4, v0}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$playSong(Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/SongEntity;)V

    :cond_4
    :goto_1
    return-void
.end method
