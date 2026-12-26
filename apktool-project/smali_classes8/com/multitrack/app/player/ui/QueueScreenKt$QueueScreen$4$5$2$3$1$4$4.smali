.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;
.super Lkotlin/jvm/internal/Lambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $index:I

.field final synthetic $menu$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method constructor <init>(ILjava/util/List;Ljava/lang/Long;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;",
            "Ljava/lang/Long;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/multitrack/app/player/AppContainer;",
            ")V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$index:I

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$entries:Ljava/util/List;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$currentId:Ljava/lang/Long;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 11

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->access$invoke$lambda$4$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    iget v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$index:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$index:I

    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ge v0, v2, :cond_0

    move v1, v3

    :cond_0
    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$currentId:Ljava/lang/Long;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$container:Lcom/multitrack/app/player/AppContainer;

    iget v6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4;->$index:I

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    const/4 v0, 0x0

    new-instance v10, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4$1$1;

    const/4 v7, 0x0

    move-object v2, v10

    move-wide v4, v8

    invoke-direct/range {v2 .. v7}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$4$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;JILkotlin/coroutines/Continuation;)V

    move-object v4, v10

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    nop

    return-void
.end method
