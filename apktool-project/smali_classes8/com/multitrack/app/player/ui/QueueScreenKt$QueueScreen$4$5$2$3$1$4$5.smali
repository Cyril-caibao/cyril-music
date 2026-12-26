.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nQueueScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueScreen.kt\ncom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,392:1\n1#2:393\n*E\n"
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

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;


# direct methods
.method constructor <init>(Ljava/lang/Long;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/SongEntity;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$currentId:Ljava/lang/Long;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$song:Lcom/multitrack/app/player/data/SongEntity;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 11

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->access$invoke$lambda$4$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$currentId:Ljava/lang/Long;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5;->$song:Lcom/multitrack/app/player/data/SongEntity;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    const/4 v0, 0x0

    new-instance v10, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5$1$1;

    const/4 v7, 0x0

    move-object v2, v10

    move-wide v4, v8

    invoke-direct/range {v2 .. v7}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3$1$4$5$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;JLcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)V

    move-object v4, v10

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method
