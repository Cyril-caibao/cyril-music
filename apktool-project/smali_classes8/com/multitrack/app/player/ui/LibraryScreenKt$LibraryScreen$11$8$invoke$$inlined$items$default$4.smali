.class public final Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;
.super Lkotlin/jvm/internal/Lambda;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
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
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$items$4\n+ 2 LibraryScreen.kt\ncom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,426:1\n281#2:427\n284#2,3:434\n283#2,3:437\n282#2:440\n307#2:441\n315#2:448\n371#2:449\n1116#3,6:428\n1116#3,6:442\n*S KotlinDebug\n*F\n+ 1 LibraryScreen.kt\ncom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8\n*L\n281#1:428,6\n307#1:442,6\n*E\n"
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
.field final synthetic $container$inlined:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $items:Ljava/util/List;

.field final synthetic $onEditTags$inlined:Lkotlin/jvm/functions/Function1;

.field final synthetic $onPlayed$inlined:Lkotlin/jvm/functions/Function0;

.field final synthetic $scope$inlined:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $sorted$inlined:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    iput-object p1, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$items:Ljava/util/List;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$sorted$inlined:Ljava/util/List;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$onPlayed$inlined:Lkotlin/jvm/functions/Function0;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$onEditTags$inlined:Lkotlin/jvm/functions/Function1;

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

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "C148@6730L22:LazyDsl.kt#428nma"

    invoke-static {v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v3, p4

    and-int/lit8 v4, p4, 0xe

    const/4 v5, 0x2

    if-nez v4, :cond_1

    move-object/from16 v4, p1

    invoke-interface {v2, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    move v6, v5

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

    const/16 v8, 0x92

    if-ne v6, v8, :cond_5

    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_3

    :cond_4
    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move/from16 v24, v3

    goto/16 :goto_8

    :cond_5
    :goto_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v6, -0x1

    const-string v8, "androidx.compose.foundation.lazy.items.<anonymous> (LazyDsl.kt:148)"

    const v9, -0x25b7f321

    invoke-static {v9, v3, v6, v8}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_6
    iget-object v6, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$items:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    and-int/lit8 v8, v3, 0xe

    check-cast v6, Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v9, p1

    move-object/from16 v22, v9

    move-object/from16 v15, p3

    const/16 v23, 0x0

    const v9, -0x41ba0947

    invoke-interface {v15, v9}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v9, "C*280@13195L34,306@14646L267,281@13246L5104:LibraryScreen.kt#e73xl1"

    invoke-static {v15, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const v9, 0xe6547fd

    invoke-interface {v15, v9}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v14, "CC(remember):LibraryScreen.kt#9igjgp"

    invoke-static {v15, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v9, 0x0

    move-object v10, v15

    const/4 v11, 0x0

    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    const/16 v18, 0x0

    if-ne v12, v7, :cond_7

    const/4 v7, 0x0

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2, v5, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    nop

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_4

    :cond_7
    move-object v1, v12

    :goto_4
    nop

    nop

    check-cast v1, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    iget-object v2, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v2}, Lcom/multitrack/app/player/AppContainer;->getArt()Lcom/multitrack/app/player/data/ArtRepository;

    move-result-object v2

    iget-object v5, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lcom/multitrack/app/player/ui/LibraryScreenKt;->access$LibraryScreen$lambda$11(Landroidx/compose/runtime/MutableState;)Z

    move-result v5

    if-eqz v5, :cond_8

    iget-object v5, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lcom/multitrack/app/player/ui/LibraryScreenKt;->access$LibraryScreen$lambda$14(Landroidx/compose/runtime/MutableState;)Ljava/util/Set;

    move-result-object v5

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/4 v5, 0x1

    goto :goto_5

    :cond_8
    move/from16 v5, v18

    :goto_5
    nop

    nop

    nop

    new-instance v19, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$2$1;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$sorted$inlined:Ljava/util/List;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$onPlayed$inlined:Lkotlin/jvm/functions/Function0;

    move-object/from16 v16, v9

    move-object/from16 v9, v19

    move-object/from16 v21, v10

    move-object v10, v6

    move/from16 v24, v3

    move-object v3, v14

    move-object/from16 v14, v21

    move-object v4, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v7

    invoke-direct/range {v9 .. v16}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$2$1;-><init>(Lcom/multitrack/app/player/data/SongEntity;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Lkotlin/jvm/functions/Function0;)V

    move-object/from16 v7, v19

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const v9, 0xe65fe46

    invoke-interface {v4, v9}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v4, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, v8, 0x70

    xor-int/lit8 v3, v3, 0x30

    const/16 v9, 0x20

    if-le v3, v9, :cond_9

    invoke-interface {v4, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    :cond_9
    and-int/lit8 v3, v8, 0x30

    const/16 v9, 0x20

    if-ne v3, v9, :cond_b

    :cond_a
    const/16 v18, 0x1

    :cond_b
    move/from16 v3, v18

    move-object v9, v4

    const/4 v10, 0x0

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v11

    const/4 v12, 0x0

    if-nez v3, :cond_d

    sget-object v13, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v13}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v13

    if-ne v11, v13, :cond_c

    goto :goto_6

    :cond_c
    move/from16 v16, v3

    move-object v3, v11

    goto :goto_7

    :cond_d
    :goto_6
    const/4 v13, 0x0

    new-instance v14, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$2$2$1;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    move/from16 v16, v3

    iget-object v3, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-direct {v14, v6, v15, v3}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$2$2$1;-><init>(Lcom/multitrack/app/player/data/SongEntity;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    check-cast v14, Lkotlin/jvm/functions/Function0;

    move-object v3, v14

    invoke-interface {v9, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    :goto_7
    nop

    nop

    check-cast v3, Lkotlin/jvm/functions/Function0;

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    new-instance v15, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$2$3;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$onEditTags$inlined:Lkotlin/jvm/functions/Function1;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$sorted$inlined:Ljava/util/List;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$onPlayed$inlined:Lkotlin/jvm/functions/Function0;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    move/from16 v19, v5

    iget-object v5, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$invoke$$inlined$items$default$4;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    move-object/from16 v17, v9

    move-object v9, v15

    move-object/from16 v16, v10

    move-object v10, v1

    move-object/from16 v18, v12

    move-object v12, v6

    move-object v0, v15

    move-object/from16 v15, v18

    move-object/from16 v18, v5

    invoke-direct/range {v9 .. v18}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$8$2$3;-><init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function1;Lcom/multitrack/app/player/data/SongEntity;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    const v5, -0x71a0f780

    const/4 v9, 0x1

    invoke-static {v4, v5, v9, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lkotlin/jvm/functions/Function2;

    shr-int/lit8 v0, v8, 0x3

    and-int/lit8 v0, v0, 0xe

    const v5, 0x6000180

    or-int/2addr v0, v5

    sget v5, Lcom/multitrack/app/player/data/ArtRepository;->$stable:I

    shl-int/lit8 v5, v5, 0x3

    or-int v20, v0, v5

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x2c0

    move-object v9, v6

    move-object v10, v2

    move-object v12, v7

    move-object v13, v3

    move/from16 v14, v19

    move-object/from16 v19, v4

    invoke-static/range {v9 .. v21}, Lcom/multitrack/app/player/ui/SongRowKt;->SongRow(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/ArtRepository;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZZLandroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_e
    :goto_8
    return-void
.end method
