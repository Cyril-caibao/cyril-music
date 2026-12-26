.class public final Lcom/multitrack/app/ui/EditorScreenKt;
.super Ljava/lang/Object;
.source "EditorScreen.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEditorScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt\n+ 2 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 3 Effects.kt\nandroidx/compose/runtime/EffectsKt\n+ 4 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 5 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 6 Effects.kt\nandroidx/compose/runtime/EffectsKt$rememberCoroutineScope$1\n+ 7 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 8 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 9 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 10 Composer.kt\nandroidx/compose/runtime/Updater\n+ 11 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 12 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,940:1\n74#2:941\n487#3,4:942\n491#3,2:950\n495#3:956\n25#4:946\n456#4,8:982\n464#4,3:996\n456#4,8:1020\n464#4,3:1034\n467#4,3:1038\n467#4,3:1043\n1116#5,3:947\n1119#5,3:953\n1116#5,6:957\n487#6:952\n154#7:963\n154#7:964\n154#7:1000\n154#7:1001\n154#7:1002\n154#7:1048\n154#7:1049\n154#7:1050\n154#7:1051\n154#7:1052\n87#8,6:965\n93#8:999\n97#8:1047\n79#9,11:971\n79#9,11:1009\n92#9:1041\n92#9:1046\n3737#10,6:990\n3737#10,6:1028\n74#11,6:1003\n80#11:1037\n84#11:1042\n81#12:1053\n107#12,2:1054\n*S KotlinDebug\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt\n*L\n68#1:941\n69#1:942,4\n69#1:950,2\n69#1:956\n69#1:946\n748#1:982,8\n748#1:996,3\n767#1:1020,8\n767#1:1034,3\n767#1:1038,3\n748#1:1043,3\n69#1:947,3\n69#1:953,3\n72#1:957,6\n69#1:952\n751#1:963\n753#1:964\n762#1:1000\n763#1:1001\n765#1:1002\n889#1:1048\n890#1:1049\n891#1:1050\n892#1:1051\n893#1:1052\n748#1:965,6\n748#1:999\n748#1:1047\n748#1:971,11\n767#1:1009,11\n767#1:1041\n748#1:1046\n748#1:990,6\n767#1:1028,6\n767#1:1003,6\n767#1:1037\n767#1:1042\n72#1:1053\n72#1:1054,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0008\u001ag\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00072\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00072\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00072\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00072\u000e\u0008\u0002\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0007H\u0001\u00a2\u0006\u0002\u0010\u000c\u001a\u0015\u0010\r\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u000e\u001a\u0015\u0010\u000f\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\u0003\u00a2\u0006\u0002\u0010\u000e\u00a8\u0006\u0010\u00b2\u0006\n\u0010\u0011\u001a\u00020\u0003X\u008a\u008e\u0002\u00b2\u0006\n\u0010\u0012\u001a\u00020\u0013X\u008a\u008e\u0002\u00b2\u0006\n\u0010\u0014\u001a\u00020\u0015X\u008a\u008e\u0002\u00b2\u0006\n\u0010\u0016\u001a\u00020\u0017X\u008a\u008e\u0002\u00b2\u0006\n\u0010\u0018\u001a\u00020\u0013X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u0019\u001a\u00020\u0013X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u001a\u001a\u00020\u0013X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u001b\u001a\u00020\u0013X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u001c\u001a\u00020\u0013X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u001d\u001a\u00020\u0013X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u001e\u001a\u00020\u0013X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u001f\u001a\u00020\u0015X\u008a\u008e\u0002"
    }
    d2 = {
        "EditorMenuPanel",
        "",
        "menu",
        "",
        "state",
        "Lcom/multitrack/app/ui/EditorState;",
        "onImport",
        "Lkotlin/Function0;",
        "onExport",
        "onRecord",
        "onLyrics",
        "onCover",
        "(Ljava/lang/String;Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V",
        "EditorScreen",
        "(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/Composer;I)V",
        "LyricsStrip",
        "app_debug",
        "exportFormat",
        "laneMeasured",
        "",
        "followPlayhead",
        "",
        "manualHoldUntil",
        "",
        "ppsFollow",
        "laneWNow",
        "sppNow",
        "laneWLatest",
        "latestLineX",
        "latestScroll",
        "latestPps",
        "pinching"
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
.method public static final EditorMenuPanel(Ljava/lang/String;Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/multitrack/app/ui/EditorState;",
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
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p4

    const-string v0, "menu"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onImport"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onExport"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onRecord"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x3d37f5f2

    move-object/from16 v1, p7

    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v9

    const-string v1, "C(EditorMenuPanel)P(!1,6,3,2,5,4)886@43346L1793:EditorScreen.kt#157u8"

    invoke-static {v9, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, p9, 0x20

    if-eqz v1, :cond_0

    sget-object v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$1;->INSTANCE:Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$1;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    move-object v8, v1

    goto :goto_0

    :cond_0
    move-object/from16 v8, p5

    :goto_0
    and-int/lit8 v1, p9, 0x40

    if-eqz v1, :cond_1

    sget-object v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$2;->INSTANCE:Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    move-object v7, v1

    goto :goto_1

    :cond_1
    move-object/from16 v7, p6

    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.multitrack.app.ui.EditorMenuPanel (EditorScreen.kt:802)"

    move/from16 v6, p8

    invoke-static {v0, v6, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    goto :goto_2

    :cond_2
    move/from16 v6, p8

    :goto_2
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "\u53d6\u6d88\u9009\u62e9"

    const/4 v5, 0x5

    const/16 v16, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    sparse-switch v0, :sswitch_data_0

    :goto_3
    goto/16 :goto_6

    :sswitch_0
    const-string v0, "\u9009\u62e9"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    new-array v0, v5, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v5, Lcom/multitrack/app/ui/MenuRow;

    new-instance v15, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$7;

    invoke-direct {v15, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$7;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v15, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u5168\u90e8"

    invoke-direct {v5, v4, v15}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v5, v0, v16

    new-instance v4, Lcom/multitrack/app/ui/MenuRow;

    new-instance v5, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$8;

    invoke-direct {v5, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$8;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u5f53\u524d\u7247\u6bb5\u8303\u56f4"

    invoke-direct {v4, v15, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v4, v0, v2

    nop

    new-instance v4, Lcom/multitrack/app/ui/MenuRow;

    new-instance v5, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$9;

    invoke-direct {v5, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$9;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u4ece\u64ad\u653e\u5934\u5230\u7ed3\u675f"

    invoke-direct {v4, v15, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v4, v0, v3

    nop

    new-instance v3, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$10;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$10;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    invoke-direct {v3, v1, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v1, 0x3

    aput-object v3, v0, v1

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$11;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$11;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u7528\u9009\u533a\u4f5c\u4e3a\u566a\u58f0\u6837\u672c"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v3, 0x4

    aput-object v1, v0, v3

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_7

    :sswitch_1
    const-string v0, "\u89c6\u56fe"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$14;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$14;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u653e\u5927\u65f6\u95f4\u8f74"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v16

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$15;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$15;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u7f29\u5c0f\u65f6\u95f4\u8f74"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v2

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$16;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$16;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u6253\u5f00\u5747\u8861\u5668"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v3

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_7

    :sswitch_2
    const-string v0, "\u7f16\u8f91"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_3

    :cond_5
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/MenuRow;

    new-instance v5, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$4;

    invoke-direct {v5, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$4;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u5206\u5272\u9009\u4e2d\u7247\u6bb5"

    invoke-direct {v4, v15, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v4, v0, v16

    new-instance v4, Lcom/multitrack/app/ui/MenuRow;

    new-instance v5, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$5;

    invoke-direct {v5, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$5;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u5220\u9664\u9009\u4e2d\u7247\u6bb5"

    invoke-direct {v4, v15, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v4, v0, v2

    nop

    new-instance v4, Lcom/multitrack/app/ui/MenuRow;

    new-instance v5, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$6;

    invoke-direct {v5, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$6;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-direct {v4, v1, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v4, v0, v3

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_7

    :sswitch_3
    const-string v0, "\u7a97\u53e3"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_3

    :cond_6
    new-array v0, v3, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$36;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$36;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u56de\u5230\u5de5\u7a0b\u8d77\u70b9"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v16

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$37;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$37;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u5168\u5c4f\u5747\u8861\u5668"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v2

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_7

    :sswitch_4
    const-string v0, "\u6548\u679c"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_3

    :cond_7
    const/16 v0, 0x1e

    new-array v0, v0, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u5747\u8861\u5668"

    const/4 v15, 0x0

    invoke-direct {v1, v4, v15, v3, v15}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    aput-object v1, v0, v16

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$17;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$17;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u53c2\u6570\u5747\u8861\u5668\uff08Pro-Q\uff09"

    invoke-direct {v1, v15, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v2

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$18;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$18;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u56fe\u5f62\u5747\u8861\u5668\uff0810 \u6bb5\uff09"

    invoke-direct {v1, v15, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v3

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u632f\u5e45\u4e0e\u538b\u9650"

    const/4 v15, 0x0

    invoke-direct {v1, v4, v15, v3, v15}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v4, 0x3

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$19;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$19;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u5f3a\u5236\u9650\u5e45"

    invoke-direct {v1, v15, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v4, 0x4

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$20;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$20;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v15, "\u5355\u9891\u6bb5\u538b\u7f29\u5668"

    invoke-direct {v1, v15, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v5

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u5ef6\u8fdf\u4e0e\u56de\u58f0"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v4, 0x6

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$21;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$21;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u5ef6\u8fdf\uff08140ms / 30%\uff09"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v4, 0x7

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u8bca\u65ad"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0x8

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$22;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$22;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u9759\u97f3\u68c0\u6d4b"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x9

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$23;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$23;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u5220\u9664\u9759\u97f3"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0xa

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u8c03\u5236"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0xb

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$24;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$24;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u548c\u58f0"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0xc

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$25;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$25;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u98a4\u97f3"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0xd

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u964d\u566a / \u6062\u590d"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0xe

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$26;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$26;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u6d88\u9664\u9f7f\u97f3"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0xf

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$27;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$27;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u81ea\u9002\u5e94\u964d\u566a"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x10

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u6df7\u54cd"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0x11

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$28;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$28;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u5ba4\u5185\u6df7\u54cd"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x12

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u7acb\u4f53\u58f0\u58f0\u50cf"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0x13

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$29;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$29;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u7acb\u4f53\u58f0\u6269\u5c55\u5668"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x14

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u65f6\u95f4\u4e0e\u53d8\u8c03"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0x15

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$30;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$30;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u97f3\u9ad8\u6362\u6863\u5668 +2"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x16

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$31;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$31;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u4f38\u7f29 0.8 \u500d\u901f"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x17

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u7279\u6b8a\u6548\u679c"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0x18

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$32;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$32;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u626d\u66f2"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x19

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$33;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$33;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u4eba\u58f0\u589e\u5f3a"

    invoke-direct {v1, v5, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v4, 0x1a

    aput-object v1, v0, v4

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u2605 \u57fa\u7840"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5, v3, v5}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v3, 0x1b

    aput-object v1, v0, v3

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$34;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$34;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u5f52\u4e00\u5316"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v3, 0x1c

    aput-object v1, v0, v3

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$35;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$35;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u53cd\u8f6c"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/16 v3, 0x1d

    aput-object v1, v0, v3

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_7

    :sswitch_5
    const-string v0, "\u6587\u4ef6"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_3

    :cond_8
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u5bfc\u5165\u97f3\u9891\u2026"

    invoke-direct {v1, v4, v12}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v16

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u5bfc\u51fa\u6df7\u97f3\u2026"

    invoke-direct {v1, v4, v13}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v2

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v4, "\u5bfc\u5165\u6b4c\u8bcd (.lrc)\u2026"

    invoke-direct {v1, v4, v8}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v3

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v3, "\u5bfc\u5165\u5c01\u9762\u56fe\u7247\u2026"

    invoke-direct {v1, v3, v7}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v3, 0x3

    aput-object v1, v0, v3

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/ui/EditorState;->getLyrics()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v3, "\u6e05\u9664\u6b4c\u8bcd\uff08\u65e0\uff09"

    goto :goto_4

    :cond_9
    const-string v3, "\u6e05\u9664\u6b4c\u8bcd"

    :goto_4
    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$1;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$1;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    invoke-direct {v1, v3, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v3, 0x4

    aput-object v1, v0, v3

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/ui/EditorState;->getCover()Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_a

    const-string v3, "\u6e05\u9664\u5c01\u9762\uff08\u65e0\uff09"

    goto :goto_5

    :cond_a
    const-string v3, "\u6e05\u9664\u5c01\u9762"

    :goto_5
    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$2;

    invoke-direct {v4, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$2;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    invoke-direct {v1, v3, v4}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v5

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    const-string v3, "\u5f55\u97f3"

    invoke-direct {v1, v3, v14}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v3, 0x6

    aput-object v1, v0, v3

    nop

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$3;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$3;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u5de5\u7a0b\u4fe1\u606f"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    const/4 v3, 0x7

    aput-object v1, v0, v3

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_7

    :sswitch_6
    const-string v0, "\u5e2e\u52a9"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_3

    :cond_b
    new-array v0, v3, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$38;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$38;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u5173\u4e8e CyrilMusic"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v16

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$39;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$39;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u64cd\u4f5c\u63d0\u793a"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v2

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_7

    :sswitch_7
    const-string v0, "\u591a\u8f68"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_3

    :cond_c
    new-array v0, v3, [Lcom/multitrack/app/ui/MenuRow;

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    new-instance v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$12;

    invoke-direct {v3, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$12;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u6dfb\u52a0\u97f3\u8f68"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v16

    new-instance v1, Lcom/multitrack/app/ui/MenuRow;

    sget-object v3, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;->INSTANCE:Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;

    check-cast v3, Lkotlin/jvm/functions/Function0;

    const-string v4, "\u5168\u90e8\u53d6\u6d88\u72ec\u594f"

    invoke-direct {v1, v4, v3}, Lcom/multitrack/app/ui/MenuRow;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    aput-object v1, v0, v2

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_7

    :goto_6
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_7
    move-object v5, v0

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0xd6

    const/4 v3, 0x0

    int-to-float v4, v1

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/16 v1, 0x1ae

    const/4 v3, 0x0

    int-to-float v4, v1

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v3, v1, v2, v4}, Landroidx/compose/foundation/layout/SizeKt;->heightIn-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const-wide v15, 0xff2b2b2bL

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    const/4 v1, 0x4

    const/4 v4, 0x0

    int-to-float v15, v1

    invoke-static {v15}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-static {v1}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v0, v2, v3, v1}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    const-wide v2, 0xff4a4a4aL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    const/4 v4, 0x4

    const/4 v15, 0x0

    int-to-float v6, v4

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    invoke-static {v4}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v4

    check-cast v4, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v0, v1, v2, v3, v4}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v0, v2, v1, v3, v4}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v15

    new-instance v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;

    invoke-direct {v0, v5, v10, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;-><init>(Ljava/util/List;Ljava/lang/String;Lcom/multitrack/app/ui/EditorState;)V

    move-object/from16 v23, v0

    check-cast v23, Lkotlin/jvm/functions/Function1;

    const/16 v25, 0x0

    const/16 v26, 0xfe

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v24, v9

    invoke-static/range {v15 .. v26}, Landroidx/compose/foundation/lazy/LazyDslKt;->LazyColumn(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/lazy/LazyListState;Landroidx/compose/foundation/layout/PaddingValues;ZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/foundation/gestures/FlingBehavior;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_d
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v15

    if-eqz v15, :cond_e

    new-instance v16, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$4;

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v17, v5

    move-object/from16 v5, p4

    move-object v6, v8

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move/from16 v8, p8

    move-object/from16 v20, v9

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$4;-><init>(Ljava/lang/String;Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;II)V

    move-object/from16 v0, v16

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-interface {v15, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    goto :goto_8

    :cond_e
    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    :goto_8
    return-void

    :sswitch_data_0
    .sparse-switch
        0xb598e -> :sswitch_7
        0xbba3b -> :sswitch_6
        0xc9a4f -> :sswitch_5
        0xcab54 -> :sswitch_4
        0xf2c2c -> :sswitch_3
        0xff33b -> :sswitch_2
        0x1105f8 -> :sswitch_1
        0x11d400 -> :sswitch_0
    .end sparse-switch
.end method

.method public static final EditorScreen(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/Composer;I)V
    .locals 21

    move-object/from16 v10, p0

    move/from16 v11, p2

    const-string v0, "state"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x170002d2

    move-object/from16 v1, p1

    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v12

    const-string v1, "C(EditorScreen)67@2689L7,68@2713L24,71@2789L34,72@2849L168,78@3044L131,83@3233L134,86@3392L133,91@3574L232,99@3856L135,107@4032L53,110@4114L161,116@4281L68,120@4355L32937:EditorScreen.kt#157u8"

    invoke-static {v12, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    const-string v2, "com.multitrack.app.ui.EditorScreen (EditorScreen.kt:66)"

    invoke-static {v0, v11, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    check-cast v0, Landroidx/compose/runtime/CompositionLocal;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const v3, 0x789c5f52

    const-string v4, "CC:CompositionLocal.kt#9igjgp"

    invoke-static {v12, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v12, v0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    move-object v13, v3

    check-cast v13, Landroid/content/Context;

    move-object v0, v13

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_cyr_dsp

    move-object v0, v13

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/cyril/app/DspButton;->attach(Landroid/app/Activity;)V

    invoke-static {v0, v10}, Lcom/cyril/app/CyrUndo;->attach(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-static {v0, v10}, Lcom/cyril/app/CyrMultiChannel;->attach(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-static {v0, v10}, Lcom/cyril/app/CyrFusionFx;->attach(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-static {v0, v10}, Lcom/cyril/app/CyrSpatial;->attach(Landroid/app/Activity;Ljava/lang/Object;)V

    :cond_cyr_dsp
    const/4 v0, 0x0

    move v1, v0

    const/4 v2, 0x0

    const v3, 0x2e20b340

    invoke-interface {v12, v3}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v3, "CC(rememberCoroutineScope)489@20472L144:Effects.kt#9igjgp"

    invoke-static {v12, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    nop

    move-object v3, v12

    move v4, v0

    const/4 v5, 0x0

    const v6, -0x1d58f75c

    invoke-interface {v12, v6}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v6, "CC(remember):Composables.kt#9igjgp"

    invoke-static {v12, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v6, 0x0

    move-object v7, v12

    const/4 v8, 0x0

    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v9

    const/4 v14, 0x0

    sget-object v15, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v15}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v9, v15, :cond_1

    const/4 v15, 0x0

    nop

    const/16 v16, 0x0

    sget-object v16, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    move-object/from16 v0, v16

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0, v3}, Landroidx/compose/runtime/EffectsKt;->createCompositionCoroutineScope(Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    move/from16 v16, v1

    new-instance v1, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;

    invoke-direct {v1, v0}, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    move-object v0, v1

    invoke-interface {v7, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_0

    :cond_1
    move/from16 v16, v1

    move-object v0, v9

    :goto_0
    nop

    nop

    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    check-cast v0, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;

    invoke-virtual {v0}, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    move-object v3, v1

    const v0, -0x7ee46b87

    invoke-interface {v12, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v0, "CC(remember):EditorScreen.kt#9igjgp"

    invoke-static {v12, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v0, 0x0

    move-object v1, v12

    const/4 v2, 0x0

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    sget-object v6, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v6}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    if-ne v4, v6, :cond_2

    const/4 v6, 0x0

    const-string v8, "wav"

    const/4 v9, 0x2

    invoke-static {v8, v7, v9, v7}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v6

    nop

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    nop

    goto :goto_1

    :cond_2
    move-object v6, v4

    :goto_1
    nop

    nop

    move-object v14, v6

    check-cast v14, Landroidx/compose/runtime/MutableState;

    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$CreateDocument;

    const-string v1, "*/*"

    invoke-direct {v0, v1}, Landroidx/activity/result/contract/ActivityResultContracts$CreateDocument;-><init>(Ljava/lang/String;)V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$exportLauncher$1;

    invoke-direct {v1, v10, v14}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$exportLauncher$1;-><init>(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    const/16 v2, 0x8

    invoke-static {v0, v1, v12, v2}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v15

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$importLauncher$1;

    invoke-direct {v1, v10}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$importLauncher$1;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v12, v2}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v16

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$lyricsLauncher$1;

    invoke-direct {v1, v10}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$lyricsLauncher$1;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v12, v2}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v17

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$coverLauncher$1;

    invoke-direct {v1, v10}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$coverLauncher$1;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v12, v2}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v18

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$micPermission$1;

    invoke-direct {v1, v10, v13}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$micPermission$1;-><init>(Lcom/multitrack/app/ui/EditorState;Landroid/content/Context;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v12, v2}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v19

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$1;

    invoke-direct {v1, v10, v7}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$1;-><init>(Lcom/multitrack/app/ui/EditorState;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    const/16 v2, 0x46

    invoke-static {v0, v1, v12, v2}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$2;

    invoke-direct {v1, v10, v7}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$2;-><init>(Lcom/multitrack/app/ui/EditorState;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, v12, v2}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/ui/EditorState;->getToast()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$3;

    invoke-direct {v1, v10, v13, v7}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$3;-><init>(Lcom/multitrack/app/ui/EditorState;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    const/16 v2, 0x40

    invoke-static {v0, v1, v12, v2}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$4;

    invoke-direct {v1, v10}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$4;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    const/4 v9, 0x6

    invoke-static {v0, v1, v12, v9}, Landroidx/compose/runtime/EffectsKt;->DisposableEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    new-instance v8, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, v16

    move-object v4, v13

    move-object/from16 v5, v19

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    move-object/from16 p1, v13

    move-object v13, v8

    move-object v8, v15

    move-object/from16 v20, v15

    move v15, v9

    move-object v9, v14

    invoke-direct/range {v0 .. v9}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5;-><init>(Lcom/multitrack/app/ui/EditorState;Landroidx/activity/compose/ManagedActivityResultLauncher;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V

    const v0, -0xbd2d7e6

    const/4 v1, 0x1

    invoke-static {v12, v0, v1, v13}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v12, v15}, Lcom/multitrack/app/ui/theme/ThemeKt;->CyrilMusicTheme(Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$6;

    invoke-direct {v1, v10, v11}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$6;-><init>(Lcom/multitrack/app/ui/EditorState;I)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-interface {v0, v1}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_4
    return-void
.end method

.method private static final EditorScreen$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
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

.method private static final EditorScreen$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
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

.method private static final LyricsStrip(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/Composer;I)V
    .locals 110

    move-object/from16 v0, p0

    move/from16 v1, p2

    const v2, 0x7e1eb501

    move-object/from16 v3, p1

    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v3

    const-string v4, "C(LyricsStrip)747@37793L1353:EditorScreen.kt#157u8"

    invoke-static {v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, -0x1

    const-string v5, "com.multitrack.app.ui.LyricsStrip (EditorScreen.kt:739)"

    invoke-static {v2, v1, v4, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/ui/EditorState;->getLyrics()Ljava/util/List;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/ui/EditorState;->getCover()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    if-nez v4, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v5

    if-eqz v5, :cond_2

    new-instance v6, Lcom/multitrack/app/ui/EditorScreenKt$LyricsStrip$1;

    invoke-direct {v6, v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$LyricsStrip$1;-><init>(Lcom/multitrack/app/ui/EditorState;I)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    invoke-interface {v5, v6}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_2
    return-void

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/ui/EditorState;->getPlayheadFrame()I

    move-result v5

    int-to-float v5, v5

    const v6, 0xac44

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v2, v5}, Lcom/multitrack/app/lyrics/LrcKt;->currentLineIndex(Ljava/util/List;F)I

    move-result v6

    const-string v7, ""

    if-ltz v6, :cond_4

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/multitrack/app/lyrics/LrcLine;

    invoke-virtual {v8}, Lcom/multitrack/app/lyrics/LrcLine;->getText()Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    :cond_4
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/multitrack/app/lyrics/LrcLine;

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/multitrack/app/lyrics/LrcLine;->getText()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_6

    :cond_5
    move-object v8, v7

    :cond_6
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    add-int/lit8 v10, v6, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-ltz v10, :cond_7

    if-ge v10, v9, :cond_7

    move v9, v12

    goto :goto_1

    :cond_7
    move v9, v11

    :goto_1
    if-eqz v9, :cond_8

    add-int/lit8 v7, v6, 0x1

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/multitrack/app/lyrics/LrcLine;

    invoke-virtual {v7}, Lcom/multitrack/app/lyrics/LrcLine;->getText()Ljava/lang/String;

    move-result-object v7

    :cond_8
    sget-object v9, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v9, Landroidx/compose/ui/Modifier;

    const/4 v10, 0x0

    const/4 v13, 0x0

    invoke-static {v9, v10, v12, v13}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v9

    const/16 v14, 0x3a

    const/4 v15, 0x0

    int-to-float v12, v14

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v12

    invoke-static {v9, v12}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v14

    sget-object v9, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v9}, Lcom/multitrack/app/ui/theme/Palette;->getTimecodeBg-0d7_KjU()J

    move-result-wide v15

    const/16 v18, 0x2

    const/16 v19, 0x0

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v9

    const/16 v12, 0x8

    const/4 v14, 0x0

    int-to-float v15, v12

    invoke-static {v15}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v12

    const/4 v14, 0x2

    invoke-static {v9, v12, v10, v14, v13}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v9

    sget-object v10, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v10}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v10

    const/16 v12, 0x180

    const/16 v38, 0x0

    const v13, 0x2952b718

    invoke-interface {v3, v13}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v13, "CC(Row)P(2,1,3)90@4553L58,91@4616L130:Row.kt#2w3rfo"

    invoke-static {v3, v13}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v13, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v13}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v13

    shr-int/lit8 v14, v12, 0x3

    and-int/lit8 v14, v14, 0xe

    shr-int/lit8 v15, v12, 0x3

    and-int/lit8 v15, v15, 0x70

    or-int/2addr v14, v15

    invoke-static {v13, v10, v3, v14}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v14

    shl-int/lit8 v15, v12, 0x3

    and-int/lit8 v15, v15, 0x70

    move/from16 v39, v15

    const/16 v40, 0x0

    const v15, -0x4ee9b9da

    invoke-interface {v3, v15}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v15, "CC(Layout)P(!1,2)78@3182L23,80@3272L420:Layout.kt#80mrfh"

    invoke-static {v3, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {v3, v11}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v41

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v11

    sget-object v17, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v17

    invoke-static {v9}, Landroidx/compose/ui/layout/LayoutKt;->modifierMaterializerOf(Landroidx/compose/ui/Modifier;)Lkotlin/jvm/functions/Function3;

    move-result-object v18

    move-object/from16 v43, v2

    shl-int/lit8 v2, v39, 0x9

    and-int/lit16 v2, v2, 0x1c00

    move/from16 v44, v5

    const/4 v5, 0x6

    or-int/2addr v2, v5

    move-object/from16 v45, v17

    move-object/from16 v46, v18

    const/16 v47, 0x0

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v5

    instance-of v5, v5, Landroidx/compose/runtime/Applier;

    if-nez v5, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    :cond_9
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v5

    if-eqz v5, :cond_a

    move-object/from16 v5, v45

    invoke-interface {v3, v5}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_2

    :cond_a
    move-object/from16 v5, v45

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->useNode()V

    :goto_2
    move-object/from16 v45, v5

    invoke-static {v3}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    const/16 v18, 0x0

    sget-object v19, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move/from16 v48, v6

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    invoke-static {v5, v14, v6}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v6, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    invoke-static {v5, v11, v6}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v6, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    const/16 v19, 0x0

    move-object/from16 v20, v5

    const/16 v21, 0x0

    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v22

    if-nez v22, :cond_c

    move-object/from16 v49, v9

    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v50, v10

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b

    goto :goto_3

    :cond_b
    move-object/from16 v10, v20

    goto :goto_4

    :cond_c
    move-object/from16 v49, v9

    move-object/from16 v50, v10

    :goto_3
    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v10, v20

    invoke-interface {v10, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v9, v6}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    :goto_4
    nop

    nop

    nop

    nop

    nop

    invoke-static {v3}, Landroidx/compose/runtime/SkippableUpdater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    invoke-static {v5}, Landroidx/compose/runtime/SkippableUpdater;->box-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/SkippableUpdater;

    move-result-object v5

    shr-int/lit8 v6, v2, 0x3

    and-int/lit8 v6, v6, 0x70

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object/from16 v9, v46

    invoke-interface {v9, v5, v3, v6}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v5, 0x7ab4aae9

    invoke-interface {v3, v5}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    shr-int/lit8 v6, v2, 0x9

    and-int/lit8 v6, v6, 0xe

    move-object v10, v3

    const/16 v46, 0x0

    const v5, -0x1378c42b

    move/from16 v51, v2

    const-string v2, "C92@4661L9:Row.kt#2w3rfo"

    invoke-static {v10, v5, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v2, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v5, v12, 0x6

    and-int/lit8 v5, v5, 0x70

    const/16 v17, 0x6

    or-int/lit8 v5, v5, 0x6

    move-object/from16 v52, v2

    check-cast v52, Landroidx/compose/foundation/layout/RowScope;

    move-object v2, v10

    const/16 v78, 0x0

    move/from16 v79, v5

    const v5, -0x73a4a71

    move/from16 v80, v6

    const-string v6, "C766@38412L579:EditorScreen.kt#157u8"

    invoke-static {v2, v5, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v5, -0x73d899ed

    invoke-interface {v2, v5}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v5, "756@38070L282,764@38365L28"

    invoke-static {v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    if-eqz v4, :cond_d

    invoke-static {v4}, Landroidx/compose/ui/graphics/AndroidImageBitmap_androidKt;->asImageBitmap(Landroid/graphics/Bitmap;)Landroidx/compose/ui/graphics/ImageBitmap;

    move-result-object v19

    sget-object v5, Landroidx/compose/ui/layout/ContentScale;->Companion:Landroidx/compose/ui/layout/ContentScale$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/layout/ContentScale$Companion;->getCrop()Landroidx/compose/ui/layout/ContentScale;

    move-result-object v23

    sget-object v5, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v5, Landroidx/compose/ui/Modifier;

    const/16 v6, 0x2c

    const/16 v20, 0x0

    move-object/from16 v81, v4

    int-to-float v4, v6

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    invoke-static {v5, v4}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const/4 v5, 0x4

    const/4 v6, 0x0

    move/from16 v20, v6

    int-to-float v6, v5

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    invoke-static {v5}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v4, v5}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v21

    nop

    nop

    nop

    nop

    const-string v20, "\u5c01\u9762"

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x6038

    const/16 v29, 0xe8

    move-object/from16 v27, v2

    invoke-static/range {v19 .. v29}, Landroidx/compose/foundation/ImageKt;->Image-5h-nEew(Landroidx/compose/ui/graphics/ImageBitmap;Ljava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/Alignment;Landroidx/compose/ui/layout/ContentScale;FLandroidx/compose/ui/graphics/ColorFilter;ILandroidx/compose/runtime/Composer;II)V

    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/16 v5, 0x8

    const/4 v6, 0x0

    move/from16 v19, v6

    int-to-float v6, v5

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v4, v2, v5}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    goto :goto_5

    :cond_d
    move-object/from16 v81, v4

    :goto_5
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v53, v4

    check-cast v53, Landroidx/compose/ui/Modifier;

    const/16 v56, 0x2

    const/16 v57, 0x0

    const/high16 v54, 0x3f800000    # 1.0f

    const/16 v55, 0x0

    invoke-static/range {v52 .. v57}, Landroidx/compose/foundation/layout/RowScope;->weight$default(Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move/from16 v53, v6

    const v6, -0x1cd0f17e

    invoke-interface {v2, v6}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v6, "CC(Column)P(2,3,1)77@3865L61,78@3931L133:Column.kt#2w3rfo"

    invoke-static {v2, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v6, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v6}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v6

    sget-object v19, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    move-object/from16 v20, v14

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v14

    shr-int/lit8 v19, v5, 0x3

    and-int/lit8 v19, v19, 0xe

    shr-int/lit8 v21, v5, 0x3

    and-int/lit8 v21, v21, 0x70

    move-object/from16 v82, v9

    or-int v9, v19, v21

    invoke-static {v6, v14, v2, v9}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v9

    shl-int/lit8 v19, v5, 0x3

    and-int/lit8 v19, v19, 0x70

    move/from16 v54, v19

    const/16 v55, 0x0

    move-object/from16 v56, v6

    const v6, -0x4ee9b9da

    invoke-interface {v2, v6}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {v2, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v6, 0x0

    invoke-static {v2, v6}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v42

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v15

    sget-object v16, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v16

    invoke-static {v4}, Landroidx/compose/ui/layout/LayoutKt;->modifierMaterializerOf(Landroidx/compose/ui/Modifier;)Lkotlin/jvm/functions/Function3;

    move-result-object v19

    shl-int/lit8 v6, v54, 0x9

    and-int/lit16 v6, v6, 0x1c00

    const/16 v17, 0x6

    or-int/lit8 v6, v6, 0x6

    move-object/from16 v58, v19

    move-object/from16 v59, v16

    const/16 v60, 0x0

    move-object/from16 v61, v4

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v4

    instance-of v4, v4, Landroidx/compose/runtime/Applier;

    if-nez v4, :cond_e

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    :cond_e
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v4

    if-eqz v4, :cond_f

    move-object/from16 v4, v59

    invoke-interface {v2, v4}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_6

    :cond_f
    move-object/from16 v4, v59

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->useNode()V

    :goto_6
    move-object/from16 v59, v4

    invoke-static {v2}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    const/16 v16, 0x0

    sget-object v19, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v83, v11

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v11

    invoke-static {v4, v9, v11}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v11, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v11

    invoke-static {v4, v15, v11}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    sget-object v11, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v11

    const/16 v19, 0x0

    move-object/from16 v21, v4

    const/16 v22, 0x0

    invoke-interface/range {v21 .. v21}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v23

    if-nez v23, :cond_11

    move-object/from16 v62, v9

    invoke-interface/range {v21 .. v21}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v9

    move/from16 v84, v12

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v9, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    goto :goto_7

    :cond_10
    move-object/from16 v12, v21

    goto :goto_8

    :cond_11
    move-object/from16 v62, v9

    move/from16 v84, v12

    :goto_7
    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v12, v21

    invoke-interface {v12, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v4, v9, v11}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    :goto_8
    nop

    nop

    nop

    nop

    nop

    invoke-static {v2}, Landroidx/compose/runtime/SkippableUpdater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    invoke-static {v4}, Landroidx/compose/runtime/SkippableUpdater;->box-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/SkippableUpdater;

    move-result-object v4

    shr-int/lit8 v9, v6, 0x3

    and-int/lit8 v9, v9, 0x70

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v11, v58

    invoke-interface {v11, v4, v2, v9}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v4, 0x7ab4aae9

    invoke-interface {v2, v4}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    shr-int/lit8 v4, v6, 0x9

    and-int/lit8 v4, v4, 0xe

    move-object v9, v2

    const/4 v12, 0x0

    move/from16 v58, v4

    const v4, 0x107e0298

    move/from16 v63, v6

    const-string v6, "C79@3979L9:Column.kt#2w3rfo"

    invoke-static {v9, v4, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v4, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v6, v5, 0x6

    and-int/lit8 v6, v6, 0x70

    const/16 v16, 0x6

    or-int/lit8 v6, v6, 0x6

    check-cast v4, Landroidx/compose/foundation/layout/ColumnScope;

    move-object/from16 v64, v9

    const/16 v65, 0x0

    move-object/from16 v66, v4

    const v4, 0x66aad65b

    move/from16 v67, v5

    const-string v5, "C767@38465L228:EditorScreen.kt#157u8"

    move-object/from16 v19, v14

    move-object/from16 v14, v64

    invoke-static {v14, v4, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    move-object v4, v8

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_12

    const/4 v4, 0x1

    goto :goto_9

    :cond_12
    const/4 v4, 0x0

    :goto_9
    if-eqz v4, :cond_13

    move-object/from16 v85, v8

    goto :goto_a

    :cond_13
    const-string v4, "\uff08\u5c01\u9762\u5df2\u8f7d\u5165\uff09"

    move-object/from16 v85, v4

    :goto_a
    sget-object v4, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v4}, Lcom/multitrack/app/ui/theme/Palette;->getText-0d7_KjU()J

    move-result-wide v87

    const/16 v4, 0xd

    invoke-static {v4}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v89

    sget-object v4, Landroidx/compose/ui/text/style/TextOverflow;->Companion:Landroidx/compose/ui/text/style/TextOverflow$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/text/style/TextOverflow$Companion;->getEllipsis-gIe3tQ8()I

    move-result v100

    nop

    nop

    nop

    nop

    nop

    const/16 v86, 0x0

    const/16 v91, 0x0

    const/16 v92, 0x0

    const/16 v93, 0x0

    const-wide/16 v94, 0x0

    const/16 v96, 0x0

    const/16 v97, 0x0

    const-wide/16 v98, 0x0

    const/16 v101, 0x0

    const/16 v102, 0x1

    const/16 v103, 0x0

    const/16 v104, 0x0

    const/16 v105, 0x0

    const/16 v107, 0xc00

    const/16 v108, 0xc30

    const v109, 0x1d7f2

    move-object/from16 v106, v14

    invoke-static/range {v85 .. v109}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    const v4, -0x680ae429

    invoke-interface {v14, v4}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v4, "775@38747L220"

    invoke-static {v14, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object v4, v7

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_14

    const/4 v4, 0x1

    goto :goto_b

    :cond_14
    const/4 v4, 0x0

    :goto_b
    if-eqz v4, :cond_15

    sget-object v4, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v4}, Lcom/multitrack/app/ui/theme/Palette;->getTextWeak-0d7_KjU()J

    move-result-wide v4

    move-object/from16 v64, v15

    move-wide v15, v4

    const/16 v4, 0xa

    invoke-static {v4}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v17

    sget-object v4, Landroidx/compose/ui/text/style/TextOverflow;->Companion:Landroidx/compose/ui/text/style/TextOverflow$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/text/style/TextOverflow$Companion;->getEllipsis-gIe3tQ8()I

    move-result v28

    nop

    nop

    nop

    nop

    nop

    const/4 v4, 0x0

    move-object/from16 v69, v14

    move-object/from16 v68, v19

    move-object/from16 v5, v20

    move-object v14, v4

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0xc00

    const/16 v36, 0xc30

    const v37, 0x1d7f2

    move-object v4, v13

    move-object v13, v7

    move-object/from16 v34, v69

    invoke-static/range {v13 .. v37}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    goto :goto_c

    :cond_15
    move-object v4, v13

    move-object/from16 v69, v14

    move-object/from16 v64, v15

    move-object/from16 v68, v19

    move-object/from16 v5, v20

    :goto_c
    invoke-interface/range {v69 .. v69}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-static/range {v69 .. v69}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endNode()V

    nop

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    const v6, -0x73d8226f

    invoke-interface {v2, v6}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v6, "785@39049L81"

    invoke-static {v2, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/ui/EditorState;->getLyricsName()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_16

    const/4 v11, 0x1

    goto :goto_d

    :cond_16
    const/4 v11, 0x0

    :goto_d
    if-eqz v11, :cond_17

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/ui/EditorState;->getLyricsName()Ljava/lang/String;

    move-result-object v53

    sget-object v6, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v6}, Lcom/multitrack/app/ui/theme/Palette;->getTextDim-0d7_KjU()J

    move-result-wide v55

    const-wide/high16 v11, 0x4025000000000000L    # 10.5

    invoke-static {v11, v12}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(D)J

    move-result-wide v57

    const/16 v76, 0xc00

    const v77, 0x1dff2

    const/16 v54, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const-wide/16 v62, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    const-wide/16 v66, 0x0

    const/16 v68, 0x0

    const/16 v69, 0x0

    const/16 v70, 0x1

    const/16 v71, 0x0

    const/16 v72, 0x0

    const/16 v73, 0x0

    const/16 v75, 0xc00

    move-object/from16 v74, v2

    invoke-static/range {v53 .. v77}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    :cond_17
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    nop

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endNode()V

    nop

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    nop

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_18
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v2

    if-eqz v2, :cond_19

    new-instance v4, Lcom/multitrack/app/ui/EditorScreenKt$LyricsStrip$3;

    invoke-direct {v4, v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$LyricsStrip$3;-><init>(Lcom/multitrack/app/ui/EditorState;I)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    invoke-interface {v2, v4}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_19
    return-void
.end method

.method public static final synthetic access$EditorScreen$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/multitrack/app/ui/EditorScreenKt;->EditorScreen$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$EditorScreen$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/ui/EditorScreenKt;->EditorScreen$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$LyricsStrip(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/Composer;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/multitrack/app/ui/EditorScreenKt;->LyricsStrip(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
