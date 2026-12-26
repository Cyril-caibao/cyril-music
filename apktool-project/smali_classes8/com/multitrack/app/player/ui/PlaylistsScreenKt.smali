.class public final Lcom/multitrack/app/player/ui/PlaylistsScreenKt;
.super Ljava/lang/Object;
.source "PlaylistsScreen.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlaylistsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt\n+ 2 Effects.kt\nandroidx/compose/runtime/EffectsKt\n+ 3 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 4 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 5 Effects.kt\nandroidx/compose/runtime/EffectsKt$rememberCoroutineScope$1\n+ 6 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 7 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 8 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 9 Composer.kt\nandroidx/compose/runtime/Updater\n+ 10 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 11 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 12 Dp.kt\nandroidx/compose/ui/unit/Dp\n+ 13 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,223:1\n487#2,4:224\n491#2,2:232\n495#2:238\n25#3:228\n456#3,8:293\n464#3,3:307\n456#3,8:329\n464#3,3:343\n467#3,3:353\n467#3,3:360\n1116#4,3:229\n1119#4,3:235\n1116#4,6:240\n1116#4,6:246\n1116#4,6:252\n1116#4,6:258\n1116#4,6:264\n1116#4,6:270\n1116#4,6:347\n1116#4,6:365\n1116#4,6:371\n1116#4,6:377\n487#5:234\n74#6:239\n74#7,6:276\n80#7:310\n84#7:364\n79#8,11:282\n79#8,11:318\n92#8:356\n92#8:363\n3737#9,6:301\n3737#9,6:337\n154#10:311\n154#10:358\n87#11,6:312\n93#11:346\n97#11:357\n51#12:359\n81#13:383\n81#13:384\n107#13,2:385\n81#13:387\n107#13,2:388\n81#13:390\n107#13,2:391\n81#13:393\n107#13,2:394\n81#13:396\n107#13,2:397\n81#13:399\n107#13,2:400\n*S KotlinDebug\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt\n*L\n49#1:224,4\n49#1:232,2\n49#1:238\n49#1:228\n93#1:293,8\n93#1:307,3\n94#1:329,8\n94#1:343,3\n94#1:353,3\n93#1:360,3\n49#1:229,3\n49#1:235,3\n52#1:240,6\n53#1:246,6\n54#1:252,6\n56#1:258,6\n57#1:264,6\n58#1:270,6\n107#1:347,6\n170#1:365,6\n178#1:371,6\n206#1:377,6\n49#1:234\n50#1:239\n93#1:276,6\n93#1:310\n93#1:364\n93#1:282,11\n94#1:318,11\n94#1:356\n93#1:363\n93#1:301,6\n94#1:337,6\n95#1:311\n115#1:358\n94#1:312,6\n94#1:346\n94#1:357\n115#1:359\n51#1:383\n52#1:384\n52#1:385,2\n53#1:387\n53#1:388,2\n54#1:390\n54#1:391,2\n56#1:393\n56#1:394,2\n57#1:396\n57#1:397,2\n58#1:399\n58#1:400,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u001a5\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0010\u0008\u0002\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0005H\u0007\u00a2\u0006\u0002\u0010\u0007\u00a8\u0006\u0008\u00b2\u0006\u0010\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u008a\u0084\u0002\u00b2\u0006\n\u0010\u000c\u001a\u00020\rX\u008a\u008e\u0002\u00b2\u0006\n\u0010\u000e\u001a\u00020\u000fX\u008a\u008e\u0002\u00b2\u0006\u000c\u0010\u0010\u001a\u0004\u0018\u00010\u000bX\u008a\u008e\u0002\u00b2\u0006\u000c\u0010\u0011\u001a\u0004\u0018\u00010\u000bX\u008a\u008e\u0002\u00b2\u0006\n\u0010\u0012\u001a\u00020\u000fX\u008a\u008e\u0002\u00b2\u0006\u000c\u0010\u0013\u001a\u0004\u0018\u00010\u000fX\u008a\u008e\u0002\u00b2\u0006\n\u0010\u0014\u001a\u00020\rX\u008a\u008e\u0002"
    }
    d2 = {
        "PlaylistsScreen",
        "",
        "container",
        "Lcom/multitrack/app/player/AppContainer;",
        "onBack",
        "Lkotlin/Function0;",
        "onPlayed",
        "(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V",
        "app_debug",
        "playlists",
        "",
        "Lcom/multitrack/app/player/data/PlaylistEntity;",
        "creating",
        "",
        "name",
        "",
        "exporting",
        "renaming",
        "renameText",
        "message",
        "menu"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final PlaylistsScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
    .locals 95
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v10, p2

    move/from16 v11, p4

    const-string v0, "container"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onPlayed"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x76335b95

    move-object/from16 v1, p3

    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v15

    const-string v1, "C(PlaylistsScreen)48@2210L24,49@2295L7,50@2364L43,51@2428L34,52@2479L31,53@2532L50,55@2649L50,56@2722L31,57@2773L42,60@2873L505,74@3446L761,92@4213L3824,205@9476L20,204@9432L679:PlaylistsScreen.kt#e73xl1"

    invoke-static {v15, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v1, p4

    and-int/lit8 v2, p5, 0x1

    if-eqz v2, :cond_0

    or-int/lit8 v1, v1, 0x6

    goto :goto_1

    :cond_0
    and-int/lit8 v2, v11, 0xe

    if-nez v2, :cond_2

    invoke-interface {v15, v9}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v1, v2

    :cond_2
    :goto_1
    and-int/lit8 v2, p5, 0x2

    if-eqz v2, :cond_3

    or-int/lit8 v1, v1, 0x30

    move-object/from16 v3, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v3, v11, 0x70

    if-nez v3, :cond_5

    move-object/from16 v3, p1

    invoke-interface {v15, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x20

    goto :goto_2

    :cond_4
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v1, v4

    goto :goto_3

    :cond_5
    move-object/from16 v3, p1

    :goto_3
    and-int/lit8 v4, p5, 0x4

    if-eqz v4, :cond_6

    or-int/lit16 v1, v1, 0x180

    goto :goto_5

    :cond_6
    and-int/lit16 v4, v11, 0x380

    if-nez v4, :cond_8

    invoke-interface {v15, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const/16 v4, 0x100

    goto :goto_4

    :cond_7
    const/16 v4, 0x80

    :goto_4
    or-int/2addr v1, v4

    :cond_8
    :goto_5
    move v14, v1

    and-int/lit16 v1, v14, 0x2db

    const/16 v4, 0x92

    if-ne v1, v4, :cond_a

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_6

    :cond_9
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v34, v3

    move-object v5, v9

    move/from16 v38, v14

    move-object v6, v15

    goto/16 :goto_1c

    :cond_a
    :goto_6
    if-eqz v2, :cond_b

    const/4 v1, 0x0

    move-object/from16 v34, v1

    goto :goto_7

    :cond_b
    move-object/from16 v34, v3

    :goto_7
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, -0x1

    const-string v2, "com.multitrack.app.player.ui.PlaylistsScreen (PlaylistsScreen.kt:47)"

    invoke-static {v0, v14, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_c
    const/4 v13, 0x0

    move v0, v13

    const/4 v1, 0x0

    const v2, 0x2e20b340

    invoke-interface {v15, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v2, "CC(rememberCoroutineScope)489@20472L144:Effects.kt#9igjgp"

    invoke-static {v15, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    nop

    move-object v2, v15

    move v3, v13

    const/4 v4, 0x0

    const v5, -0x1d58f75c

    invoke-interface {v15, v5}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v5, "CC(remember):Composables.kt#9igjgp"

    invoke-static {v15, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v5, 0x0

    move-object v6, v15

    const/4 v8, 0x0

    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    const/16 v16, 0x0

    sget-object v17, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v12, v7, :cond_d

    const/4 v7, 0x0

    nop

    const/16 v17, 0x0

    sget-object v17, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    move-object/from16 v13, v17

    check-cast v13, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v13, v2}, Landroidx/compose/runtime/EffectsKt;->createCompositionCoroutineScope(Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    move/from16 v17, v0

    new-instance v0, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;

    invoke-direct {v0, v13}, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    nop

    invoke-interface {v6, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_8

    :cond_d
    move/from16 v17, v0

    move-object v0, v12

    :goto_8
    nop

    nop

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    check-cast v0, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;

    invoke-virtual {v0}, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    move-object v13, v3

    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    check-cast v0, Landroidx/compose/runtime/CompositionLocal;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const v3, 0x789c5f52

    const-string v4, "CC:CompositionLocal.kt#9igjgp"

    invoke-static {v15, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    move-object v12, v3

    check-cast v12, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/PlayerDb;->playlistDao()Lcom/multitrack/app/player/data/PlaylistDao;

    move-result-object v0

    invoke-interface {v0}, Lcom/multitrack/app/player/data/PlaylistDao;->observeAll()Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    const/16 v5, 0x38

    const/4 v6, 0x2

    const/4 v3, 0x0

    move-object v4, v15

    invoke-static/range {v1 .. v6}, Landroidx/compose/runtime/SnapshotStateKt;->collectAsState(Lkotlinx/coroutines/flow/Flow;Ljava/lang/Object;Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;II)Landroidx/compose/runtime/State;

    move-result-object v35

    const v0, 0x20f8b706

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v8, "CC(remember):PlaylistsScreen.kt#9igjgp"

    invoke-static {v15, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object v0, v15

    const/4 v1, 0x0

    move v2, v1

    const/4 v1, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    sget-object v5, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v5}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    if-ne v3, v5, :cond_e

    const/4 v5, 0x0

    move/from16 v16, v1

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v7, 0x2

    invoke-static {v1, v6, v7, v6}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    nop

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_9

    :cond_e
    move/from16 v16, v1

    move-object v1, v3

    :goto_9
    nop

    nop

    move-object v7, v1

    check-cast v7, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    const v0, 0x20f8bd63

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v15, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v0, 0x0

    move v1, v0

    move-object v0, v15

    const/4 v2, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    sget-object v5, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v5}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v5

    const-string v6, ""

    if-ne v3, v5, :cond_f

    const/4 v5, 0x0

    move/from16 v17, v1

    move/from16 v18, v2

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v6, v2, v1, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v5

    move-object v1, v5

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_a

    :cond_f
    move/from16 v17, v1

    move/from16 v18, v2

    move-object v1, v3

    :goto_a
    nop

    nop

    move-object v5, v1

    check-cast v5, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    const v0, 0x20f8c416

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v15, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v0, 0x0

    move v1, v0

    move-object v0, v15

    const/4 v2, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    sget-object v17, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v1

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v3, v1, :cond_10

    const/4 v1, 0x0

    move/from16 v17, v1

    move/from16 v19, v2

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v2, v2, v1, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v17

    move-object/from16 v1, v17

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_b

    :cond_10
    move/from16 v19, v2

    move-object v1, v3

    :goto_b
    nop

    nop

    move-object/from16 v36, v1

    check-cast v36, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    const v0, 0x20f8d2b6

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v15, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object v0, v15

    const/4 v1, 0x0

    move v2, v1

    const/4 v1, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    sget-object v17, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v1

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v3, v1, :cond_11

    const/4 v1, 0x0

    move/from16 v17, v1

    move/from16 v19, v2

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v2, v2, v1, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v17

    move-object/from16 v1, v17

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_c

    :cond_11
    move/from16 v19, v2

    move-object v1, v3

    :goto_c
    nop

    nop

    move-object v4, v1

    check-cast v4, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    const v0, 0x20f8dbc3

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v15, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object v0, v15

    const/4 v1, 0x0

    move v2, v1

    const/4 v1, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    const/16 v17, 0x0

    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v19, v1

    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v3, v1, :cond_12

    const/4 v1, 0x0

    move/from16 v18, v1

    move/from16 v20, v2

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v6, v2, v1, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v6

    move-object v1, v6

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_d

    :cond_12
    move/from16 v20, v2

    move-object v1, v3

    :goto_d
    nop

    nop

    move-object v6, v1

    check-cast v6, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    const v0, 0x20f8e22e

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v15, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object v0, v15

    const/4 v1, 0x0

    move v2, v1

    const/4 v1, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    const/16 v17, 0x0

    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v19, v1

    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v3, v1, :cond_13

    const/4 v1, 0x0

    move/from16 v18, v1

    move/from16 p3, v2

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v2, v2, v1, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    nop

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_e

    :cond_13
    move/from16 p3, v2

    move-object v1, v3

    :goto_e
    nop

    nop

    move-object v3, v1

    check-cast v3, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$CreateDocument;

    const-string v1, "audio/x-mpegurl"

    invoke-direct {v0, v1}, Landroidx/activity/result/contract/ActivityResultContracts$CreateDocument;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v17, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;

    move-object/from16 v0, v17

    move-object v1, v13

    move-object v10, v2

    move-object/from16 v2, v36

    move-object/from16 p3, v3

    move-object/from16 v3, p0

    move-object/from16 v37, v4

    move-object v4, v12

    move-object v11, v5

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Landroid/content/Context;Landroidx/compose/runtime/MutableState;)V

    move-object/from16 v0, v17

    check-cast v0, Lkotlin/jvm/functions/Function1;

    const/16 v1, 0x8

    invoke-static {v10, v0, v15, v1}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v10

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1;

    invoke-direct {v2, v13, v9, v12, v5}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Landroid/content/Context;Landroidx/compose/runtime/MutableState;)V

    check-cast v2, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v2, v15, v1}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v4

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v3, v2}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v17

    sget-object v0, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/PColors;->getBg-0d7_KjU()J

    move-result-wide v18

    const/16 v21, 0x2

    const/16 v22, 0x0

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/foundation/layout/WindowInsetsPadding_androidKt;->statusBarsPadding(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v25

    const/4 v0, 0x0

    move/from16 v26, v0

    const/16 v27, 0x0

    const v0, -0x1cd0f17e

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v0, "CC(Column)P(2,3,1)77@3865L61,78@3931L133:Column.kt#2w3rfo"

    invoke-static {v15, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v0}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v2

    sget-object v0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v0

    shr-int/lit8 v17, v26, 0x3

    and-int/lit8 v17, v17, 0xe

    shr-int/lit8 v18, v26, 0x3

    and-int/lit8 v18, v18, 0x70

    or-int v1, v17, v18

    invoke-static {v2, v0, v15, v1}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v1

    shl-int/lit8 v17, v26, 0x3

    and-int/lit8 v17, v17, 0x70

    move/from16 v28, v17

    const/16 v29, 0x0

    const v3, -0x4ee9b9da

    invoke-interface {v15, v3}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v3, "CC(Layout)P(!1,2)78@3182L23,80@3272L420:Layout.kt#80mrfh"

    invoke-static {v15, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object/from16 v31, v0

    const/4 v0, 0x0

    invoke-static {v15, v0}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v32

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v0

    sget-object v18, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v18 .. v18}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v18

    invoke-static/range {v25 .. v25}, Landroidx/compose/ui/layout/LayoutKt;->modifierMaterializerOf(Landroidx/compose/ui/Modifier;)Lkotlin/jvm/functions/Function3;

    move-result-object v19

    move-object/from16 v33, v2

    shl-int/lit8 v2, v28, 0x9

    and-int/lit16 v2, v2, 0x1c00

    or-int/lit8 v2, v2, 0x6

    move-object/from16 v38, v19

    move/from16 v39, v2

    move-object/from16 v2, v18

    const/16 v40, 0x0

    move-object/from16 v41, v5

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v5

    instance-of v5, v5, Landroidx/compose/runtime/Applier;

    if-nez v5, :cond_14

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    :cond_14
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-interface {v15, v2}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_f

    :cond_15
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->useNode()V

    :goto_f
    invoke-static {v15}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    const/16 v18, 0x0

    sget-object v19, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v42, v2

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v5, v1, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v5, v0, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    const/16 v19, 0x0

    move-object/from16 v20, v5

    const/16 v21, 0x0

    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v22

    if-nez v22, :cond_17

    move-object/from16 v43, v0

    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v44, v1

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_10

    :cond_16
    move-object/from16 v1, v20

    goto :goto_11

    :cond_17
    move-object/from16 v43, v0

    move-object/from16 v44, v1

    :goto_10
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v1, v20

    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0, v2}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    :goto_11
    nop

    nop

    nop

    nop

    nop

    invoke-static {v15}, Landroidx/compose/runtime/SkippableUpdater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/runtime/SkippableUpdater;->box-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/SkippableUpdater;

    move-result-object v0

    shr-int/lit8 v1, v39, 0x3

    and-int/lit8 v1, v1, 0x70

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v5, v38

    invoke-interface {v5, v0, v15, v1}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7ab4aae9

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    shr-int/lit8 v1, v39, 0x9

    and-int/lit8 v38, v1, 0xe

    move-object v2, v15

    const/16 v45, 0x0

    const v1, 0x107e0298

    const-string v0, "C79@3979L9:Column.kt#2w3rfo"

    invoke-static {v2, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v1, v26, 0x6

    and-int/lit8 v1, v1, 0x70

    or-int/lit8 v46, v1, 0x6

    move-object/from16 v47, v0

    check-cast v47, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, v2

    const/16 v60, 0x0

    const v0, -0x101f6eab    # -1.3900068E29f

    move-object/from16 v53, v2

    const-string v2, "C93@4308L840,111@5158L2873:PlaylistsScreen.kt#e73xl1"

    invoke-static {v1, v0, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    move-object/from16 v30, v5

    move-object/from16 p3, v12

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v12, 0x1

    invoke-static {v0, v2, v12, v5}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/16 v2, 0xc

    const/4 v5, 0x0

    int-to-float v12, v2

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    const/4 v5, 0x6

    const/4 v12, 0x0

    move/from16 v16, v12

    int-to-float v12, v5

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    invoke-static {v0, v2, v5}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v0

    sget-object v2, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v2

    nop

    const/16 v5, 0x186

    const/4 v12, 0x0

    move/from16 v48, v12

    const v12, 0x2952b718

    invoke-interface {v1, v12}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v12, "CC(Row)P(2,1,3)90@4553L58,91@4616L130:Row.kt#2w3rfo"

    invoke-static {v1, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v12, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v12}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v12

    shr-int/lit8 v16, v5, 0x3

    and-int/lit8 v16, v16, 0xe

    shr-int/lit8 v19, v5, 0x3

    and-int/lit8 v19, v19, 0x70

    or-int v9, v16, v19

    invoke-static {v12, v2, v1, v9}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v9

    shl-int/lit8 v16, v5, 0x3

    and-int/lit8 v16, v16, 0x70

    move/from16 v49, v16

    const/16 v50, 0x0

    move-object/from16 v51, v2

    const v2, -0x4ee9b9da

    invoke-interface {v1, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v3

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v2

    sget-object v16, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v16

    invoke-static {v0}, Landroidx/compose/ui/layout/LayoutKt;->modifierMaterializerOf(Landroidx/compose/ui/Modifier;)Lkotlin/jvm/functions/Function3;

    move-result-object v17

    move-object/from16 v52, v0

    shl-int/lit8 v0, v49, 0x9

    and-int/lit16 v0, v0, 0x1c00

    or-int/lit8 v0, v0, 0x6

    nop

    move-object/from16 v55, v17

    move-object/from16 v56, v16

    const/16 v57, 0x0

    move-object/from16 v58, v12

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v12

    instance-of v12, v12, Landroidx/compose/runtime/Applier;

    if-nez v12, :cond_18

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    :cond_18
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v12

    if-eqz v12, :cond_19

    move-object/from16 v12, v56

    invoke-interface {v1, v12}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_12

    :cond_19
    move-object/from16 v12, v56

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->useNode()V

    :goto_12
    move-object/from16 v56, v12

    invoke-static {v1}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v12

    const/16 v16, 0x0

    sget-object v17, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v61, v11

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v11

    invoke-static {v12, v9, v11}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v11, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v11

    invoke-static {v12, v2, v11}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v11, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v11

    const/16 v17, 0x0

    move-object/from16 v19, v12

    const/16 v20, 0x0

    invoke-interface/range {v19 .. v19}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v21

    if-nez v21, :cond_1b

    move-object/from16 v59, v2

    invoke-interface/range {v19 .. v19}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v62, v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    goto :goto_13

    :cond_1a
    move-object/from16 v9, v19

    goto :goto_14

    :cond_1b
    move-object/from16 v59, v2

    move-object/from16 v62, v9

    :goto_13
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v9, v19

    invoke-interface {v9, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v12, v2, v11}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    :goto_14
    nop

    nop

    nop

    nop

    nop

    invoke-static {v1}, Landroidx/compose/runtime/SkippableUpdater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/runtime/SkippableUpdater;->box-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/SkippableUpdater;

    move-result-object v2

    shr-int/lit8 v9, v0, 0x3

    and-int/lit8 v9, v9, 0x70

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v11, v55

    invoke-interface {v11, v2, v1, v9}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v2, 0x7ab4aae9

    invoke-interface {v1, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    shr-int/lit8 v2, v0, 0x9

    and-int/lit8 v2, v2, 0xe

    move-object v9, v1

    const/4 v12, 0x0

    move/from16 v55, v0

    const v0, -0x1378c42b

    move/from16 v63, v2

    const-string v2, "C92@4661L9:Row.kt#2w3rfo"

    invoke-static {v9, v0, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v2, v5, 0x6

    and-int/lit8 v2, v2, 0x70

    or-int/lit8 v2, v2, 0x6

    check-cast v0, Landroidx/compose/foundation/layout/RowScope;

    move-object/from16 v89, v9

    const/16 v90, 0x0

    move/from16 v91, v2

    const v2, 0x46fa44d8

    move/from16 v92, v3

    const-string v3, "C102@4703L82,103@4798L179,106@5011L19,106@4990L148:PlaylistsScreen.kt#e73xl1"

    move/from16 v93, v5

    move-object/from16 v5, v89

    invoke-static {v5, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v2, -0x6910b535

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v2, "98@4527L149"

    invoke-static {v5, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    if-eqz v34, :cond_1c

    sget-object v2, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->getLambda-1$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v21

    shr-int/lit8 v2, v14, 0x3

    and-int/lit8 v2, v2, 0xe

    const/high16 v3, 0x30000

    or-int v23, v2, v3

    const/16 v24, 0x1e

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v16, v34

    move-object/from16 v22, v5

    invoke-static/range {v16 .. v24}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    :cond_1c
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    sget-object v2, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/PColors;->getText-0d7_KjU()J

    move-result-wide v66

    const/16 v2, 0x11

    invoke-static {v2}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v68

    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v17, v2

    check-cast v17, Landroidx/compose/ui/Modifier;

    const/16 v20, 0x2

    const/16 v21, 0x0

    const/high16 v18, 0x3f800000    # 1.0f

    const/16 v19, 0x0

    move-object/from16 v16, v0

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/RowScope;->weight$default(Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v65

    const/16 v87, 0x0

    const v88, 0x1fff0

    const-string v64, "\u6b4c\u5355"

    const/16 v70, 0x0

    const/16 v71, 0x0

    const/16 v72, 0x0

    const-wide/16 v73, 0x0

    const/16 v75, 0x0

    const/16 v76, 0x0

    const-wide/16 v77, 0x0

    const/16 v79, 0x0

    const/16 v80, 0x0

    const/16 v81, 0x0

    const/16 v82, 0x0

    const/16 v83, 0x0

    const/16 v84, 0x0

    const/16 v86, 0xc06

    move-object/from16 v85, v5

    invoke-static/range {v64 .. v88}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    new-instance v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$1$1;

    invoke-direct {v2, v4}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$1$1;-><init>(Landroidx/activity/compose/ManagedActivityResultLauncher;)V

    move-object/from16 v16, v2

    check-cast v16, Lkotlin/jvm/functions/Function0;

    sget-object v2, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->getLambda-2$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v21

    const/high16 v23, 0x30000

    const/16 v24, 0x1e

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v22, v5

    invoke-static/range {v16 .. v24}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    const v2, -0x691074ab

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v5, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v2, 0x0

    move v3, v2

    move-object v2, v5

    const/16 v16, 0x0

    move-object/from16 v64, v0

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    const/16 v17, 0x0

    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v19, v3

    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v0, v3, :cond_1d

    const/4 v3, 0x0

    move-object/from16 v18, v0

    new-instance v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$1$2$1;

    invoke-direct {v0, v7}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$1$2$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    nop

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_15

    :cond_1d
    move-object/from16 v18, v0

    :goto_15
    nop

    nop

    move-object/from16 v16, v0

    check-cast v16, Lkotlin/jvm/functions/Function0;

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    sget-object v0, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->getLambda-3$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v21

    const v23, 0x30006

    const/16 v24, 0x1e

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v22, v5

    invoke-static/range {v16 .. v24}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endNode()V

    nop

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v48, v0

    check-cast v48, Landroidx/compose/ui/Modifier;

    const/16 v51, 0x2

    const/16 v52, 0x0

    const/high16 v49, 0x3f800000    # 1.0f

    const/16 v50, 0x0

    invoke-static/range {v47 .. v52}, Landroidx/compose/foundation/layout/ColumnScope;->weight$default(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v48

    sget-object v0, Lcom/multitrack/app/player/ui/BottomBarSize;->INSTANCE:Lcom/multitrack/app/player/ui/BottomBarSize;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/BottomBarSize;->getInset-D9Ej5fM()F

    move-result v0

    const/16 v2, 0xc

    const/4 v3, 0x0

    int-to-float v5, v2

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    nop

    const/4 v3, 0x0

    add-float v5, v0, v2

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v19

    const/16 v20, 0x7

    const/16 v21, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/PaddingKt;->PaddingValues-a9UjIt4$default(FFFFILjava/lang/Object;)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v50

    new-instance v9, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;

    move-object/from16 v11, v31

    move-object/from16 v12, v43

    move-object v0, v9

    move-object/from16 v17, v1

    move-object/from16 v16, v44

    move-object/from16 v1, v35

    move-object/from16 v18, v33

    move-object/from16 v19, v42

    move-object/from16 v20, v53

    move-object v2, v13

    const/4 v5, 0x1

    move-object/from16 v3, p0

    move-object/from16 v42, v4

    move-object/from16 v4, p2

    move/from16 v22, v14

    move-object/from16 v21, v30

    move-object/from16 v43, v41

    move v14, v5

    move-object v5, v6

    move-object/from16 v41, v6

    move-object/from16 v6, v37

    move-object/from16 v44, v7

    move-object v7, v10

    move-object v14, v8

    move-object/from16 v8, v36

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;-><init>(Landroidx/compose/runtime/State;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V

    move-object/from16 v56, v9

    check-cast v56, Lkotlin/jvm/functions/Function1;

    const/16 v58, 0x0

    const/16 v59, 0xfa

    const/16 v49, 0x0

    const/16 v51, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    move-object/from16 v57, v17

    invoke-static/range {v48 .. v59}, Landroidx/compose/foundation/lazy/LazyDslKt;->LazyColumn(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/lazy/LazyListState;Landroidx/compose/foundation/layout/PaddingValues;ZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/foundation/gestures/FlingBehavior;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    invoke-static/range {v17 .. v17}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-static/range {v20 .. v20}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endNode()V

    nop

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-static/range {v43 .. v43}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$17(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x20fb76d7

    invoke-interface {v15, v1}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v1, "*169@8117L18,168@8073L216"

    invoke-static {v15, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    if-nez v0, :cond_1e

    move-object/from16 v7, p3

    move-object v8, v13

    move-object v6, v14

    move-object v4, v15

    move/from16 v38, v22

    move-object/from16 v11, v43

    const/4 v5, 0x1

    const/4 v9, 0x0

    goto/16 :goto_17

    :cond_1e
    const/4 v1, 0x0

    const v2, 0x1000ca15

    invoke-interface {v15, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v15, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v2, 0x0

    move v3, v2

    move-object v4, v15

    const/4 v5, 0x0

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_1f

    const/4 v8, 0x0

    new-instance v9, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$2$1$1;

    move-object/from16 v11, v43

    invoke-direct {v9, v11}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$2$1$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v9, Lkotlin/jvm/functions/Function0;

    move-object v8, v9

    invoke-interface {v4, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_16

    :cond_1f
    move-object/from16 v11, v43

    move-object v8, v6

    :goto_16
    nop

    nop

    move-object v12, v8

    check-cast v12, Lkotlin/jvm/functions/Function0;

    move-object/from16 v7, p3

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    new-instance v3, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$2$2;

    invoke-direct {v3, v11}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$2$2;-><init>(Landroidx/compose/runtime/MutableState;)V

    const v4, 0x3a90d58b

    const/4 v5, 0x1

    invoke-static {v15, v4, v5, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move v9, v2

    move-object v8, v13

    move-object v13, v3

    new-instance v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$2$3;

    invoke-direct {v2, v0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$2$3;-><init>(Ljava/lang/String;)V

    const v3, -0x6a6266da

    invoke-static {v15, v3, v5, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Lkotlin/jvm/functions/Function2;

    const/4 v2, 0x0

    move-object v6, v14

    move/from16 v38, v22

    move-object v14, v2

    move-object v4, v15

    move-object v15, v2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const v31, 0x180036

    const/16 v32, 0x0

    const/16 v33, 0x3fbc

    move-object/from16 v30, v4

    invoke-static/range {v12 .. v33}, Landroidx/compose/material3/AndroidAlertDialog_androidKt;->AlertDialog-Oix01E0(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJJJFLandroidx/compose/ui/window/DialogProperties;Landroidx/compose/runtime/Composer;III)V

    nop

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_17
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-static/range {v37 .. v37}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$11(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/data/PlaylistEntity;

    move-result-object v1

    const v0, 0x20fb9a87

    invoke-interface {v4, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v0, "*177@8379L19,176@8335L1061"

    invoke-static {v4, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    if-nez v1, :cond_20

    move v2, v5

    move-object/from16 v94, v6

    move-object/from16 v9, v37

    move-object/from16 v3, v41

    move-object v6, v4

    goto/16 :goto_19

    :cond_20
    const/16 v39, 0x0

    const v0, 0x1000ead6

    invoke-interface {v4, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v4, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move v0, v9

    move-object v2, v4

    const/4 v3, 0x0

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    sget-object v14, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v14}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v14

    if-ne v12, v14, :cond_21

    const/4 v14, 0x0

    new-instance v15, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$1$1;

    move-object/from16 v9, v37

    invoke-direct {v15, v9}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$1$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v15, Lkotlin/jvm/functions/Function0;

    move-object v14, v15

    invoke-interface {v2, v14}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_18

    :cond_21
    move-object/from16 v9, v37

    move-object v14, v12

    :goto_18
    nop

    nop

    move-object v12, v14

    check-cast v12, Lkotlin/jvm/functions/Function0;

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    new-instance v13, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$2;

    move-object v0, v13

    move-object v2, v8

    move-object/from16 v3, v41

    move-object v14, v4

    move-object v4, v9

    move v15, v5

    move-object/from16 v5, p0

    move-object/from16 v94, v6

    move-object v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$2;-><init>(Lcom/multitrack/app/player/data/PlaylistEntity;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;)V

    const v0, 0x64ec4370

    invoke-static {v14, v0, v15, v13}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lkotlin/jvm/functions/Function2;

    new-instance v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$3;

    invoke-direct {v0, v9}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$3;-><init>(Landroidx/compose/runtime/MutableState;)V

    const v2, -0x1201a3d2

    invoke-static {v14, v2, v15, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function2;

    move v2, v15

    move-object v15, v0

    sget-object v0, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->getLambda-13$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v17

    new-instance v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$4;

    invoke-direct {v0, v3}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$3$4;-><init>(Landroidx/compose/runtime/MutableState;)V

    const v4, -0x44667eb5

    invoke-static {v14, v4, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lkotlin/jvm/functions/Function2;

    const/4 v0, 0x0

    move-object v6, v14

    move-object v14, v0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const v31, 0x1b0c36

    const/16 v32, 0x0

    const/16 v33, 0x3f94

    move-object/from16 v30, v6

    invoke-static/range {v12 .. v33}, Landroidx/compose/material3/AndroidAlertDialog_androidKt;->AlertDialog-Oix01E0(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJJJFLandroidx/compose/ui/window/DialogProperties;Landroidx/compose/runtime/Composer;III)V

    nop

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_19
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-static/range {v44 .. v44}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$2(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-eqz v0, :cond_23

    const v0, 0x20fc27f8

    invoke-interface {v6, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    move-object/from16 v0, v94

    invoke-static {v6, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object v0, v6

    const/4 v1, 0x0

    const/4 v4, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    const/4 v12, 0x0

    sget-object v13, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v13}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v13

    if-ne v5, v13, :cond_22

    const/4 v13, 0x0

    new-instance v14, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$4$1;

    move-object/from16 v15, v44

    invoke-direct {v14, v15}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$4$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v14, Lkotlin/jvm/functions/Function0;

    move-object v13, v14

    invoke-interface {v0, v13}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_1a

    :cond_22
    move-object/from16 v15, v44

    move-object v13, v5

    :goto_1a
    nop

    nop

    move-object v12, v13

    check-cast v12, Lkotlin/jvm/functions/Function0;

    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    new-instance v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$5;

    move-object/from16 v5, p0

    move-object/from16 v1, v61

    invoke-direct {v0, v8, v15, v1, v5}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$5;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;)V

    const v4, -0x60d6de9e

    invoke-static {v6, v4, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lkotlin/jvm/functions/Function2;

    new-instance v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$6;

    invoke-direct {v0, v15}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$6;-><init>(Landroidx/compose/runtime/MutableState;)V

    const v4, -0x476a2a1c

    invoke-static {v6, v4, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function2;

    move-object v4, v15

    move-object v15, v0

    sget-object v0, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->getLambda-17$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v17

    new-instance v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$7;

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$7;-><init>(Landroidx/compose/runtime/MutableState;)V

    const v14, 0x5eb8e4a7

    invoke-static {v6, v14, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const v31, 0x1b0c36

    const/16 v32, 0x0

    const/16 v33, 0x3f94

    move-object/from16 v30, v6

    invoke-static/range {v12 .. v33}, Landroidx/compose/material3/AndroidAlertDialog_androidKt;->AlertDialog-Oix01E0(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJJJFLandroidx/compose/ui/window/DialogProperties;Landroidx/compose/runtime/Composer;III)V

    goto :goto_1b

    :cond_23
    move-object/from16 v5, p0

    move-object/from16 v4, v44

    move-object/from16 v1, v61

    :goto_1b
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_24
    :goto_1c
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v7

    if-eqz v7, :cond_25

    new-instance v8, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$8;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, v34

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$8;-><init>(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;II)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    invoke-interface {v7, v8}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_25
    return-void
.end method

.method private static final PlaylistsScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;>;)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, p0

    const/4 v3, 0x0

    invoke-interface {v2}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final PlaylistsScreen$lambda$11(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/data/PlaylistEntity;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;)",
            "Lcom/multitrack/app/player/data/PlaylistEntity;"
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/PlaylistEntity;

    return-object v0
.end method

.method private static final PlaylistsScreen$lambda$12(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, p0

    const/4 v3, 0x0

    invoke-interface {v2, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method

.method private static final PlaylistsScreen$lambda$14(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private static final PlaylistsScreen$lambda$15(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, p0

    const/4 v3, 0x0

    invoke-interface {v2, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method

.method private static final PlaylistsScreen$lambda$17(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private static final PlaylistsScreen$lambda$18(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, p0

    const/4 v3, 0x0

    invoke-interface {v2, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method

.method private static final PlaylistsScreen$lambda$2(Landroidx/compose/runtime/MutableState;)Z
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

.method private static final PlaylistsScreen$lambda$3(Landroidx/compose/runtime/MutableState;Z)V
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

.method private static final PlaylistsScreen$lambda$5(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private static final PlaylistsScreen$lambda$6(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, p0

    const/4 v3, 0x0

    invoke-interface {v2, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method

.method private static final PlaylistsScreen$lambda$8(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/data/PlaylistEntity;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;)",
            "Lcom/multitrack/app/player/data/PlaylistEntity;"
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/PlaylistEntity;

    return-object v0
.end method

.method private static final PlaylistsScreen$lambda$9(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, p0

    const/4 v3, 0x0

    invoke-interface {v2, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;
    .locals 1

    invoke-static {p0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$12(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$12(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V

    return-void
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$14(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$14(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$15(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$15(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$18(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$18(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$3(Landroidx/compose/runtime/MutableState;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$3(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$5(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$5(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$6(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$6(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$8(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/data/PlaylistEntity;
    .locals 1

    invoke-static {p0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$8(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/data/PlaylistEntity;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$PlaylistsScreen$lambda$9(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen$lambda$9(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V

    return-void
.end method
