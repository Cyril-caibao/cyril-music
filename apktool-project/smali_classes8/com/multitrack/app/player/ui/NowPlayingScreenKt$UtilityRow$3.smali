.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->UtilityRow(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/playback/PlaybackUi;Lcom/multitrack/app/player/data/SongEntity;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNowPlayingScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NowPlayingScreen.kt\ncom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,869:1\n1116#2,6:870\n1116#2,6:876\n1116#2,6:882\n*S KotlinDebug\n*F\n+ 1 NowPlayingScreen.kt\ncom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3\n*L\n408#1:870,6\n409#1:876,6\n567#1:882,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001H\u000b\u00a2\u0006\u0004\u0008\u0002\u0010\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke",
        "(Landroidx/compose/runtime/Composer;I)V"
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
.field final synthetic $aiMenuOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $menuOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onAskExtreme:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onEditSong:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenAnalysis:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenFx:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenSleep:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onOpenSpeed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playback:Lcom/multitrack/app/player/playback/PlaybackUi;


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Landroid/content/Context;Lcom/multitrack/app/player/playback/PlaybackUi;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroid/content/Context;",
            "Lcom/multitrack/app/player/playback/PlaybackUi;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenFx:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenAnalysis:Lkotlin/jvm/functions/Function0;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onAskExtreme:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onEditSong:Lkotlin/jvm/functions/Function0;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenSpeed:Lkotlin/jvm/functions/Function0;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenSleep:Lkotlin/jvm/functions/Function0;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$aiMenuOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p10, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$context:Landroid/content/Context;

    iput-object p11, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v12, p1

    move/from16 v13, p2

    const-string v1, "C407@17107L19,407@17024L102,408@17196L20,408@17143L8044,566@25307L22,566@25252L1317:NowPlayingScreen.kt#e73xl1"

    invoke-static {v12, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v13, 0xb

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_4

    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.multitrack.app.player.ui.UtilityRow.<anonymous> (NowPlayingScreen.kt:407)"

    const v3, -0x1e408a4c

    invoke-static {v3, v13, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Landroidx/compose/material/icons/Icons$Rounded;->INSTANCE:Landroidx/compose/material/icons/Icons$Rounded;

    invoke-static {v1}, Landroidx/compose/material/icons/rounded/MoreVertKt;->getMoreVert(Landroidx/compose/material/icons/Icons$Rounded;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v2

    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getTextDim-0d7_KjU()J

    move-result-wide v3

    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v10, 0x1

    invoke-static {v1, v5, v10, v6}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v5

    const v1, -0x7b699517

    invoke-interface {v12, v1}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v14, "CC(remember):NowPlayingScreen.kt#9igjgp"

    invoke-static {v12, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v1, 0x0

    iget-object v6, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v7, p1

    const/4 v8, 0x0

    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v9

    const/4 v11, 0x0

    sget-object v15, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v15}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v9, v15, :cond_3

    const/4 v15, 0x0

    new-instance v10, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$1$1;

    invoke-direct {v10, v6}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$1$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v10, Lkotlin/jvm/functions/Function0;

    move-object v6, v10

    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_1

    :cond_3
    move-object v6, v9

    :goto_1
    nop

    nop

    check-cast v6, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    const/16 v8, 0x6c06

    const/4 v9, 0x0

    const-string v1, "\u66f4\u591a"

    move-object/from16 v7, p1

    invoke-static/range {v1 .. v9}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->ToolAction-T042LqI(Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;JLandroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$UtilityRow$lambda$38(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    const v2, -0x7b6989f6

    invoke-interface {v12, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v12, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v2, 0x0

    iget-object v3, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v4, p1

    const/4 v5, 0x0

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_4

    const/4 v8, 0x0

    new-instance v9, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$2$1;

    invoke-direct {v9, v3}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$2$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v9, Lkotlin/jvm/functions/Function0;

    move-object v3, v9

    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_2

    :cond_4
    move-object v3, v6

    :goto_2
    nop

    nop

    move-object v2, v3

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    new-instance v3, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenFx:Lkotlin/jvm/functions/Function0;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenAnalysis:Lkotlin/jvm/functions/Function0;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onAskExtreme:Lkotlin/jvm/functions/Function0;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onEditSong:Lkotlin/jvm/functions/Function0;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenSpeed:Lkotlin/jvm/functions/Function0;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$onOpenSleep:Lkotlin/jvm/functions/Function0;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$aiMenuOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$context:Landroid/content/Context;

    move-object/from16 v28, v14

    iget-object v14, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v23, v10

    move-object/from16 v24, v11

    move-object/from16 v25, v15

    move-object/from16 v26, v13

    move-object/from16 v27, v14

    invoke-direct/range {v16 .. v27}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Landroid/content/Context;Lcom/multitrack/app/player/playback/PlaybackUi;)V

    const v4, -0x55a33a59

    const/4 v5, 0x1

    invoke-static {v12, v4, v5, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function3;

    const v10, 0x180030

    const/16 v11, 0x3c

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v9, p1

    invoke-static/range {v1 .. v11}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenu-4kj-_NE(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;JLandroidx/compose/foundation/ScrollState;Landroidx/compose/ui/window/PopupProperties;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$aiMenuOpen$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$UtilityRow$lambda$41(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    const v2, -0x7b659414

    invoke-interface {v12, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    move-object/from16 v2, v28

    invoke-static {v12, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v2, 0x0

    iget-object v3, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3;->$aiMenuOpen$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v4, p1

    const/4 v5, 0x0

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_5

    const/4 v8, 0x0

    new-instance v9, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$4$1;

    invoke-direct {v9, v3}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$4$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v9, Lkotlin/jvm/functions/Function0;

    move-object v3, v9

    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_3

    :cond_5
    move-object v3, v6

    :goto_3
    nop

    nop

    move-object v2, v3

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    sget-object v3, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt;

    invoke-virtual {v3}, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt;->getLambda-12$app_debug()Lkotlin/jvm/functions/Function3;

    move-result-object v8

    const v10, 0x180030

    const/16 v11, 0x3c

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v9, p1

    invoke-static/range {v1 .. v11}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenu-4kj-_NE(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;JLandroidx/compose/foundation/ScrollState;Landroidx/compose/ui/window/PopupProperties;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_6
    :goto_4
    return-void
.end method
