.class final Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FoldersScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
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

.field final synthetic $current:Lcom/multitrack/app/player/data/FolderEntity;

.field final synthetic $onPlayed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $selecting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongEntity;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/FolderEntity;Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$current:Lcom/multitrack/app/player/data/FolderEntity;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    iget-object v0, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$6(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$9(Landroidx/compose/runtime/MutableState;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$9(Landroidx/compose/runtime/MutableState;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/collections/SetsKt;->minus(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$9(Landroidx/compose/runtime/MutableState;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/collections/SetsKt;->plus(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$10(Landroidx/compose/runtime/MutableState;Ljava/util/Set;)V

    return-void

    :cond_1
    iget-object v2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$current:Lcom/multitrack/app/player/data/FolderEntity;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-object v7, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    const/4 v8, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1$1;-><init>(Lcom/multitrack/app/player/data/FolderEntity;Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/SongEntity;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
