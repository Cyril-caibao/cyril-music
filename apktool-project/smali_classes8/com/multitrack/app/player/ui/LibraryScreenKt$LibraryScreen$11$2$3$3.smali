.class final Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;
.super Lkotlin/jvm/internal/Lambda;
.source "LibraryScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/LibraryScreenKt;->LibraryScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLibraryScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LibraryScreen.kt\ncom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,411:1\n1116#2,6:412\n*S KotlinDebug\n*F\n+ 1 LibraryScreen.kt\ncom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3\n*L\n200#1:412,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u000b\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "invoke",
        "(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V"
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
.field final synthetic $batchMenu$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $namingPlaylist$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $newPlaylistName$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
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

.field final synthetic $onPlayed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $picked:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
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


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$batchMenu$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$picked:Ljava/util/List;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$newPlaylistName$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$namingPlaylist$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$onEditTags:Lkotlin/jvm/functions/Function1;

    iput-object p10, p0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$onPlayed:Lkotlin/jvm/functions/Function0;

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v13, p2

    move/from16 v14, p3

    const-string v1, "$this$DropdownMenu"

    move-object/from16 v15, p1

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "C183@8534L459,191@9018L471,199@9569L227,199@9514L283,205@9822L205,209@10052L526:LibraryScreen.kt#e73xl1"

    invoke-static {v13, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v14, 0x51

    const/16 v2, 0x10

    if-ne v1, v2, :cond_1

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2

    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.multitrack.app.player.ui.LibraryScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (LibraryScreen.kt:183)"

    const v3, 0x6c64de0b

    invoke-static {v3, v14, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->getLambda-7$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    new-instance v9, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$1;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$batchMenu$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$picked:Ljava/util/List;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$1;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    move-object v2, v9

    check-cast v2, Lkotlin/jvm/functions/Function0;

    const/4 v11, 0x6

    const/16 v12, 0x1fc

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v10, p2

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->getLambda-8$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    new-instance v9, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$2;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$batchMenu$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$picked:Ljava/util/List;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$2;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    move-object v2, v9

    check-cast v2, Lkotlin/jvm/functions/Function0;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->getLambda-9$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    const v2, -0x8501b03

    invoke-interface {v13, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v2, "CC(remember):LibraryScreen.kt#9igjgp"

    invoke-static {v13, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$batchMenu$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$newPlaylistName$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$namingPlaylist$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v5, 0x0

    move-object/from16 v6, p2

    const/4 v7, 0x0

    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v8

    const/4 v9, 0x0

    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v8, v10, :cond_3

    const/4 v10, 0x0

    new-instance v11, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$3$1;

    invoke-direct {v11, v2, v3, v4}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$3$1;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    check-cast v11, Lkotlin/jvm/functions/Function0;

    move-object v2, v11

    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_1

    :cond_3
    move-object v2, v8

    :goto_1
    nop

    nop

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    const/16 v11, 0x36

    const/16 v12, 0x1fc

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v10, p2

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->getLambda-10$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    new-instance v2, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$4;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$picked:Ljava/util/List;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$onEditTags:Lkotlin/jvm/functions/Function1;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$batchMenu$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v2, v3, v4, v5}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$4;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    const/4 v11, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$LibraryScreenKt;->getLambda-11$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    new-instance v8, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$5;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$batchMenu$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$picked:Ljava/util/List;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3;->$onPlayed:Lkotlin/jvm/functions/Function0;

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/multitrack/app/player/ui/LibraryScreenKt$LibraryScreen$11$2$3$3$5;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Lkotlin/jvm/functions/Function0;)V

    move-object v2, v8

    check-cast v2, Lkotlin/jvm/functions/Function0;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_4
    :goto_2
    return-void
.end method
