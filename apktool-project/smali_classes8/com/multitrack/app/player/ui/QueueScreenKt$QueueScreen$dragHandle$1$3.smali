.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;
.super Lkotlin/jvm/internal/Lambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.field final synthetic $currentId:Ljava/lang/Long;

.field final synthetic $dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $localEntries$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $pendingOrder$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $serverEntries$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;",
            "Lcom/multitrack/app/player/AppContainer;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$currentId:Ljava/lang/Long;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$currentId:Ljava/lang/Long;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v7, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$3;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-static/range {v0 .. v8}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$finishDrag(Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;)V

    return-void
.end method
