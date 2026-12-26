.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;
.super Lkotlin/jvm/internal/Lambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt;->QueueScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nQueueScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueScreen.kt\ncom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n+ 3 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,392:1\n139#2,12:393\n81#3:405\n107#3,2:406\n*S KotlinDebug\n*F\n+ 1 QueueScreen.kt\ncom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5\n*L\n320#1:393,12\n324#1:405\n324#1:406,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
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
.field final synthetic $canDrag:Z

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

.field final synthetic $entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $filtered:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/collections/IndexedValue<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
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

.field final synthetic $onEditTags:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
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

.field final synthetic $playback$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $queues$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $rowHeightPx:F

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
.method constructor <init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;ZLjava/lang/Long;Ljava/util/List;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;FLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/State;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/collections/IndexedValue<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/State<",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ">;Z",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;F",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$filtered:Ljava/util/List;

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$playback$delegate:Landroidx/compose/runtime/State;

    move/from16 v7, p7

    iput-boolean v7, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$canDrag:Z

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$currentId:Ljava/lang/Long;

    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$entries:Ljava/util/List;

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    move/from16 v14, p14

    iput v14, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$rowHeightPx:F

    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$onEditTags:Lkotlin/jvm/functions/Function1;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$queues$delegate:Landroidx/compose/runtime/State;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method public static final synthetic access$invoke$lambda$4$lambda$1(Landroidx/compose/runtime/MutableState;)Z
    .locals 1

    invoke-static {p0}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->invoke$lambda$4$lambda$1(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    return v0
.end method

.method public static final synthetic access$invoke$lambda$4$lambda$2(Landroidx/compose/runtime/MutableState;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->invoke$lambda$4$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method

.method private static final invoke$lambda$4$lambda$1(Landroidx/compose/runtime/MutableState;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static final invoke$lambda$4$lambda$2(Landroidx/compose/runtime/MutableState;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object v3, p0

    const/4 v4, 0x0

    invoke-interface {v3, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 30

    move-object/from16 v0, p0

    const-string v1, "$this$LazyColumn"

    move-object/from16 v8, p1

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$filtered:Ljava/util/List;

    sget-object v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$1;->INSTANCE:Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$1;

    check-cast v2, Lkotlin/jvm/functions/Function1;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$playback$delegate:Landroidx/compose/runtime/State;

    iget-boolean v3, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$canDrag:Z

    iget-object v4, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$currentId:Ljava/lang/Long;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$entries:Ljava/util/List;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$pendingOrder$delegate:Landroidx/compose/runtime/MutableState;

    iget v8, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$rowHeightPx:F

    move/from16 v23, v8

    iget-object v8, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$onEditTags:Lkotlin/jvm/functions/Function1;

    move-object/from16 v25, p1

    nop

    sget-object v16, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$1;

    move-object/from16 v0, v16

    check-cast v0, Lkotlin/jvm/functions/Function1;

    const/16 v26, 0x0

    nop

    move-object/from16 v24, v8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-eqz v2, :cond_0

    move-object/from16 v16, v9

    new-instance v9, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$2;

    invoke-direct {v9, v2, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v9, Lkotlin/jvm/functions/Function1;

    goto :goto_0

    :cond_0
    move-object/from16 v16, v9

    const/4 v9, 0x0

    :goto_0
    move-object/from16 v27, v2

    new-instance v2, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$3;

    invoke-direct {v2, v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v2, Lkotlin/jvm/functions/Function1;

    move-object/from16 v28, v0

    new-instance v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;

    move-object/from16 v29, v9

    move-object/from16 v22, v16

    move-object v9, v0

    move-object/from16 v21, v10

    move-object v10, v1

    move/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    invoke-direct/range {v9 .. v24}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;ZLjava/lang/Long;Ljava/util/List;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;FLkotlin/jvm/functions/Function1;)V

    const v3, -0x25b7f321

    const/4 v4, 0x1

    invoke-static {v3, v4, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function4;

    move-object/from16 v3, v25

    move-object/from16 v9, v29

    invoke-interface {v3, v8, v9, v2, v0}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$filtered:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$3;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->$queues$delegate:Landroidx/compose/runtime/State;

    invoke-direct {v1, v2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$3;-><init>(Landroidx/compose/runtime/State;)V

    const v2, 0x8d9cb1

    invoke-static {v2, v4, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function3;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    :cond_1
    return-void
.end method
