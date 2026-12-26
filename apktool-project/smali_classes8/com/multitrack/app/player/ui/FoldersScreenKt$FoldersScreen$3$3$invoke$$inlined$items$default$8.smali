.class public final Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;
.super Lkotlin/jvm/internal/Lambda;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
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
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$items$4\n+ 2 FoldersScreen.kt\ncom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,426:1\n203#2,6:427\n238#2:439\n253#2:440\n1116#3,6:433\n*S KotlinDebug\n*F\n+ 1 FoldersScreen.kt\ncom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3\n*L\n208#1:433,6\n*E\n"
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

.field final synthetic $current$inlined:Lcom/multitrack/app/player/data/FolderEntity;

.field final synthetic $items:Ljava/util/List;

.field final synthetic $onEditTags$inlined:Lkotlin/jvm/functions/Function1;

.field final synthetic $onPlayed$inlined:Lkotlin/jvm/functions/Function0;

.field final synthetic $scope$inlined:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/data/FolderEntity;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    iput-object p1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$items:Ljava/util/List;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$current$inlined:Lcom/multitrack/app/player/data/FolderEntity;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$onPlayed$inlined:Lkotlin/jvm/functions/Function0;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$onEditTags$inlined:Lkotlin/jvm/functions/Function1;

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

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .locals 24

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

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v3, v5

    goto :goto_1

    :cond_1
    move-object/from16 v4, p1

    :goto_1
    and-int/lit8 v5, p4, 0x70

    if-nez v5, :cond_3

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v3, v5

    :cond_3
    and-int/lit16 v5, v3, 0x2db

    const/16 v7, 0x92

    if-ne v5, v7, :cond_5

    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_3

    :cond_4
    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_7

    :cond_5
    :goto_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v5

    if-eqz v5, :cond_6

    const/4 v5, -0x1

    const-string v7, "androidx.compose.foundation.lazy.items.<anonymous> (LazyDsl.kt:148)"

    const v8, -0x25b7f321

    invoke-static {v8, v3, v5, v7}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_6
    iget-object v5, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$items:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    and-int/lit8 v7, v3, 0xe

    check-cast v5, Lcom/multitrack/app/player/data/SongEntity;

    move-object/from16 v8, p1

    move-object/from16 v21, v8

    move-object/from16 v15, p3

    const/16 v22, 0x0

    const v8, 0x45adfa05

    invoke-interface {v15, v8}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v8, "C*207@9370L336,202@9142L2681:FoldersScreen.kt#e73xl1"

    invoke-static {v15, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v8, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v8}, Lcom/multitrack/app/player/AppContainer;->getArt()Lcom/multitrack/app/player/data/ArtRepository;

    move-result-object v16

    iget-object v8, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-static {v8}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$6(Landroidx/compose/runtime/MutableState;)Z

    move-result v8

    const/16 v17, 0x0

    const/4 v14, 0x1

    if-eqz v8, :cond_7

    iget-object v8, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-static {v8}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$9(Landroidx/compose/runtime/MutableState;)Ljava/util/Set;

    move-result-object v8

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    move/from16 v18, v14

    goto :goto_4

    :cond_7
    move/from16 v18, v17

    :goto_4
    nop

    nop

    nop

    new-instance v19, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$current$inlined:Lcom/multitrack/app/player/data/FolderEntity;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$container$inlined:Lcom/multitrack/app/player/AppContainer;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$onPlayed$inlined:Lkotlin/jvm/functions/Function0;

    move-object/from16 v20, v8

    move-object/from16 v8, v19

    move-object/from16 v23, v9

    move-object v9, v5

    move-object/from16 v14, v23

    move-object v6, v15

    move-object/from16 v15, v20

    invoke-direct/range {v8 .. v15}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$1;-><init>(Lcom/multitrack/app/player/data/SongEntity;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/FolderEntity;Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;)V

    move-object/from16 v11, v19

    check-cast v11, Lkotlin/jvm/functions/Function0;

    const v8, 0x2b89d115

    invoke-interface {v6, v8}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v8, "CC(remember):FoldersScreen.kt#9igjgp"

    invoke-static {v6, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v8, v7, 0x70

    xor-int/lit8 v8, v8, 0x30

    const/16 v9, 0x20

    if-le v8, v9, :cond_8

    invoke-interface {v6, v5}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    :cond_8
    and-int/lit8 v8, v7, 0x30

    const/16 v9, 0x20

    if-ne v8, v9, :cond_a

    :cond_9
    const/16 v17, 0x1

    :cond_a
    move/from16 v8, v17

    move-object v9, v6

    const/4 v10, 0x0

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    if-nez v8, :cond_c

    sget-object v14, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v14}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v14

    if-ne v12, v14, :cond_b

    goto :goto_5

    :cond_b
    move-object v1, v12

    goto :goto_6

    :cond_c
    :goto_5
    const/4 v14, 0x0

    new-instance v15, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$2$1;

    iget-object v1, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selecting$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$selected$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-direct {v15, v5, v1, v2}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$2$1;-><init>(Lcom/multitrack/app/player/data/SongEntity;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    check-cast v15, Lkotlin/jvm/functions/Function0;

    move-object v1, v15

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    :goto_6
    nop

    nop

    move-object v12, v1

    check-cast v12, Lkotlin/jvm/functions/Function0;

    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    new-instance v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$3;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;->$onEditTags$inlined:Lkotlin/jvm/functions/Function1;

    invoke-direct {v1, v2, v5}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$4$3;-><init>(Lkotlin/jvm/functions/Function1;Lcom/multitrack/app/player/data/SongEntity;)V

    const v2, 0x5f391f95

    const/4 v8, 0x1

    invoke-static {v6, v2, v8, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    shr-int/lit8 v2, v7, 0x3

    and-int/lit8 v2, v2, 0xe

    const v8, 0x6000180

    or-int/2addr v2, v8

    sget v8, Lcom/multitrack/app/player/data/ArtRepository;->$stable:I

    shl-int/lit8 v8, v8, 0x3

    or-int v19, v2, v8

    const/4 v10, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x2c0

    move-object v8, v5

    move-object/from16 v9, v16

    move/from16 v13, v18

    move-object/from16 v16, v1

    move-object/from16 v18, v6

    invoke-static/range {v8 .. v20}, Lcom/multitrack/app/player/ui/SongRowKt;->SongRow(Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/ArtRepository;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZZLandroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_d
    :goto_7
    return-void
.end method
