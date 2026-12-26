.class public final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;
.super Lkotlin/jvm/internal/Lambda;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function4<",
        "Landroidx/compose/foundation/lazy/LazyItemScope;",
        "Ljava/lang/Integer;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$items$4\n+ 2 QueueScreen.kt\ncom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,426:1\n321#2,4:427\n325#2,4:437\n340#2,5:441\n345#2:452\n327#2,3:453\n326#2:456\n339#2,8:457\n384#2:465\n1116#3,6:431\n1116#3,6:446\n*S KotlinDebug\n*F\n+ 1 QueueScreen.kt\ncom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5\n*L\n324#1:431,6\n344#1:446,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002*\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u000b\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "Landroidx/compose/foundation/lazy/LazyItemScope;",
        "it",
        "",
        "invoke",
        "(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V",
        "androidx/compose/foundation/lazy/LazyDslKt$items$4"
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
.field final synthetic $canDrag$inlined:Z

.field final synthetic $container$inlined:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $currentId$inlined:Ljava/lang/Long;

.field final synthetic $dragIndex$delegate$inlined:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $dragOffset$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $dragging$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $entries$inlined:Ljava/util/List;

.field final synthetic $items:Ljava/util/List;

.field final synthetic $localEntries$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $onEditTags$inlined:Lkotlin/jvm/functions/Function1;

.field final synthetic $pendingOrder$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $playback$delegate$inlined:Landroidx/compose/runtime/State;

.field final synthetic $rowHeightPx$inlined:F

.field final synthetic $scope$inlined:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $serverEntries$delegate$inlined:Landroidx/compose/runtime/State;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;ZLjava/lang/Long;Ljava/util/List;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;FLkotlin/jvm/functions/Function1;)V
    .locals 0

    iput-object p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$items:Ljava/util/List;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragOffset$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragging$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragIndex$delegate$inlined:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$playback$delegate$inlined:Landroidx/compose/runtime/State;

    iput-boolean p7, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$canDrag$inlined:Z

    iput-object p8, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$currentId$inlined:Ljava/lang/Long;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$entries$inlined:Ljava/util/List;

    iput-object p10, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$serverEntries$delegate$inlined:Landroidx/compose/runtime/State;

    iput-object p11, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$localEntries$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p12, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iput-object p13, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$pendingOrder$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput p14, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$rowHeightPx$inlined:F

    iput-object p15, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$onEditTags$inlined:Lkotlin/jvm/functions/Function1;

    const/4 p2, 0x4

    invoke-direct {p0, p2}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyItemScope;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    move-object v2, p3

    check-cast v2, Landroidx/compose/runtime/Composer;

    move-object v3, p4

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .locals 53

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "C148@6730L22:LazyDsl.kt#428nma"

    invoke-static {v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v3, p4

    and-int/lit8 v4, p4, 0xe

    if-nez v4, :cond_1

    move-object/from16 v4, p1

    invoke-interface {v2, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v3, v6

    goto :goto_1

    :cond_1
    move-object/from16 v4, p1

    :goto_1
    and-int/lit8 v6, p4, 0x70

    if-nez v6, :cond_3

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v3, v6

    :cond_3
    and-int/lit16 v6, v3, 0x2db

    const/16 v7, 0x92

    if-ne v6, v7, :cond_5

    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_3

    :cond_4
    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move/from16 v47, v3

    goto/16 :goto_b

    :cond_5
    :goto_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v6, -0x1

    const-string v7, "androidx.compose.foundation.lazy.items.<anonymous> (LazyDsl.kt:148)"

    const v8, -0x25b7f321

    invoke-static {v8, v3, v6, v7}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_6
    iget-object v6, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$items:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    and-int/lit8 v7, v3, 0xe

    check-cast v6, Lkotlin/collections/IndexedValue;

    move-object/from16 v8, p1

    move-object/from16 v15, p3

    const/16 v22, 0x0

    const v9, -0x35903f76    # -3928098.5f

    invoke-interface {v15, v9}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v9, "C*323@13991L34,343@14914L52,325@14098L3264:QueueScreen.kt#e73xl1"

    invoke-static {v15, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-virtual {v6}, Lkotlin/collections/IndexedValue;->getIndex()I

    move-result v14

    invoke-virtual {v6}, Lkotlin/collections/IndexedValue;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/multitrack/app/player/data/QueueEntry;

    invoke-virtual {v9}, Lcom/multitrack/app/player/data/QueueEntry;->getSong()Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v46

    iget-object v9, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragging$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-static {v9}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$23(Landroidx/compose/runtime/MutableState;)Z

    move-result v9

    const/4 v11, 0x0

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragIndex$delegate$inlined:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v9}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$29(Landroidx/compose/runtime/MutableIntState;)I

    move-result v9

    if-ne v14, v9, :cond_7

    const/4 v9, 0x1

    goto :goto_4

    :cond_7
    move v9, v11

    :goto_4
    move v13, v9

    const v9, 0x71e29893

    invoke-interface {v15, v9}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v9, "CC(remember):QueueScreen.kt#9igjgp"

    invoke-static {v15, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move v12, v11

    move-object/from16 v16, v15

    const/16 v17, 0x0

    invoke-interface/range {v16 .. v16}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    const/16 v18, 0x0

    sget-object v19, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v5

    const/4 v11, 0x0

    if-ne v10, v5, :cond_8

    const/4 v5, 0x0

    const/16 v19, 0x0

    invoke-static/range {v19 .. v19}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v11, v2, v11}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    nop

    move-object/from16 v2, v16

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_5

    :cond_8
    move-object/from16 v2, v16

    const/16 v19, 0x0

    move-object v1, v10

    :goto_5
    nop

    nop

    check-cast v1, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    iget-object v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$playback$delegate$inlined:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$1(Landroidx/compose/runtime/State;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackUi;->getSongId()J

    move-result-wide v49

    iget-object v11, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$entries$inlined:Ljava/util/List;

    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/multitrack/app/player/data/QueueEntry;

    invoke-virtual {v11}, Lcom/multitrack/app/player/data/QueueEntry;->getSong()Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v11

    invoke-virtual {v11}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v11

    cmp-long v2, v49, v11

    if-nez v2, :cond_9

    const/16 v38, 0x1

    goto :goto_6

    :cond_9
    move/from16 v38, v19

    :goto_6
    iget-object v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v2}, Lcom/multitrack/app/player/AppContainer;->getArt()Lcom/multitrack/app/player/data/ArtRepository;

    move-result-object v10

    iget-boolean v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$canDrag$inlined:Z

    iget-object v5, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$currentId$inlined:Ljava/lang/Long;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$entries$inlined:Ljava/util/List;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$serverEntries$delegate$inlined:Landroidx/compose/runtime/State;

    move/from16 v47, v3

    iget-object v3, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$localEntries$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragging$delegate$inlined:Landroidx/compose/runtime/MutableState;

    move-object/from16 v48, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragIndex$delegate$inlined:Landroidx/compose/runtime/MutableIntState;

    move/from16 v49, v7

    iget-object v7, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragOffset$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v50, v10

    iget-object v10, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v51, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$pendingOrder$delegate$inlined:Landroidx/compose/runtime/MutableState;

    move-object/from16 v52, v8

    iget-object v8, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v17, v9

    iget v9, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$rowHeightPx$inlined:F

    move/from16 v23, v2

    move-object/from16 v24, v5

    invoke-static {v12, v14}, Lcom/multitrack/app/player/ui/QueueScreenKt;->QueueScreen$entryItemId(Ljava/util/List;I)Ljava/lang/Long;

    move-result-object v25

    move-object/from16 v26, v12

    move-object/from16 v27, v11

    move-object/from16 v28, v3

    move-object/from16 v29, v4

    move-object/from16 v30, v6

    move-object/from16 v31, v7

    move-object/from16 v32, v10

    move-object/from16 v33, v1

    move-object/from16 v34, v8

    move/from16 v35, v9

    move/from16 v36, v14

    invoke-static/range {v23 .. v36}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$dragHandle(ZLjava/lang/Long;Ljava/lang/Long;Ljava/util/List;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;FI)Landroidx/compose/ui/Modifier;

    move-result-object v1

    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    if-eqz v13, :cond_a

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_a
    const/4 v3, 0x0

    :goto_7
    invoke-static {v2, v3}, Landroidx/compose/ui/ZIndexModifierKt;->zIndex(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const v3, 0x71e30c05

    invoke-interface {v15, v3}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    move-object/from16 v3, v17

    invoke-static {v15, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-interface {v15, v13}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v3

    iget-object v4, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragOffset$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

    invoke-interface {v15, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    nop

    move-object v4, v15

    const/4 v5, 0x0

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    if-nez v3, :cond_c

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_b

    goto :goto_8

    :cond_b
    move-object v8, v6

    goto :goto_9

    :cond_c
    :goto_8
    const/4 v8, 0x0

    new-instance v9, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$dragOffset$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

    invoke-direct {v9, v13, v10}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;-><init>(ZLandroidx/compose/runtime/MutableFloatState;)V

    check-cast v9, Lkotlin/jvm/functions/Function1;

    move-object v8, v9

    invoke-interface {v4, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    :goto_9
    nop

    nop

    check-cast v8, Lkotlin/jvm/functions/Function1;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-static {v2, v8}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    move-object/from16 v4, v52

    if-eqz v13, :cond_d

    goto :goto_a

    :cond_d
    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static {v4, v3, v5, v6, v5}, Landroidx/compose/foundation/lazy/LazyItemScope;->animateItemPlacement$default(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/ui/Modifier;Landroidx/compose/animation/core/FiniteAnimationSpec;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    :goto_a
    invoke-interface {v2, v3}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    nop

    nop

    nop

    new-instance v3, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$2;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$currentId$inlined:Ljava/lang/Long;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move/from16 v20, v14

    move-object/from16 v21, v46

    invoke-direct/range {v16 .. v21}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$2;-><init>(Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;ILcom/multitrack/app/player/data/SongEntity;)V

    move-object v12, v3

    check-cast v12, Lkotlin/jvm/functions/Function0;

    nop

    nop

    new-instance v3, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$onEditTags$inlined:Lkotlin/jvm/functions/Function1;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$currentId$inlined:Ljava/lang/Long;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$invoke$$inlined$items$default$4;->$entries$inlined:Ljava/util/List;

    move-object/from16 v36, v3

    move-object/from16 v37, v51

    move-object/from16 v39, v5

    move-object/from16 v40, v46

    move-object/from16 v41, v6

    move-object/from16 v42, v7

    move-object/from16 v43, v8

    move/from16 v44, v14

    move-object/from16 v45, v9

    invoke-direct/range {v36 .. v45}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$3;-><init>(Landroidx/compose/runtime/MutableState;ZLkotlin/jvm/functions/Function1;Lcom/multitrack/app/player/data/SongEntity;Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;ILjava/util/List;)V

    const v5, 0x7e6a022c

    const/4 v6, 0x1

    invoke-static {v15, v5, v6, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lkotlin/jvm/functions/Function2;

    sget v3, Lcom/multitrack/app/player/data/ArtRepository;->$stable:I

    shl-int/lit8 v3, v3, 0x3

    const/high16 v5, 0x6180000

    or-int v20, v3, v5

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v21, 0x30

    move-object/from16 v9, v46

    move-object/from16 v10, v50

    move/from16 v11, v38

    move v7, v13

    move-object v13, v3

    move v3, v14

    move v14, v5

    move-object v5, v15

    move v15, v6

    move-object/from16 v16, v1

    move-object/from16 v18, v2

    move-object/from16 v19, v5

    invoke-static/range {v9 .. v21}, Lcom/multitrack/app/player/ui/SongRowKt;->SongRow(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/ArtRepository;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZZLandroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_e
    :goto_b
    return-void
.end method
