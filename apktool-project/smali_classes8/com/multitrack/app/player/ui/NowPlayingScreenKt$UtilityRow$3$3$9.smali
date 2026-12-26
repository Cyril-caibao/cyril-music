.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$9;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$9;->$context:Landroid/content/Context;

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$9;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 32

    move-object/from16 v0, p0

    move/from16 v1, p2

    const-string v2, "C480@20920L508:NowPlayingScreen.kt#e73xl1"

    move-object/from16 v7, p1

    invoke-static {v7, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0xb

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_4

    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.multitrack.app.player.ui.UtilityRow.<anonymous>.<anonymous>.<anonymous> (NowPlayingScreen.kt:477)"

    const v4, -0x708ba50d

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v2, Lcom/multitrack/app/player/NotificationCheck;->INSTANCE:Lcom/multitrack/app/player/NotificationCheck;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$9;->$context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/multitrack/app/player/NotificationCheck;->runtimeGranted(Landroid/content/Context;)Z

    move-result v2

    sget-object v3, Lcom/multitrack/app/player/NotificationCheck;->INSTANCE:Lcom/multitrack/app/player/NotificationCheck;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$9;->$context:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/multitrack/app/player/NotificationCheck;->enabled(Landroid/content/Context;)Z

    move-result v28

    if-eqz v28, :cond_3

    sget-object v3, Lcom/multitrack/app/player/NotificationCheck;->INSTANCE:Lcom/multitrack/app/player/NotificationCheck;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$9;->$context:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/multitrack/app/player/NotificationCheck;->mediaShown(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    move/from16 v29, v3

    nop

    if-nez v2, :cond_4

    const-string v3, "\u901a\u77e5\u680f\u64ad\u653e\u5668\uff1a\u672a\u6388\u6743\u901a\u77e5\uff08\u70b9\u6b64\u5f00\u542f\uff09"

    goto :goto_2

    :cond_4
    if-nez v28, :cond_5

    const-string v3, "\u901a\u77e5\u680f\u64ad\u653e\u5668\uff1a\u88ab\u7cfb\u7edf\u5173\u95ed\uff08\u70b9\u6b64\u5f00\u542f\uff09"

    goto :goto_2

    :cond_5
    if-eqz v29, :cond_6

    const-string v3, "\u901a\u77e5\u680f\u64ad\u653e\u5668\uff1a\u5df2\u663e\u793a \u00b7 \u70b9\u6b64\u91cd\u53d1"

    goto :goto_2

    :cond_6
    const-string v3, "\u901a\u77e5\u680f\u64ad\u653e\u5668\uff1a\u672a\u663e\u793a \u00b7 \u70b9\u6b64\u91cd\u53d1"

    :goto_2
    nop

    const/16 v4, 0xd

    invoke-static {v4}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v30

    sget-object v4, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    if-eqz v29, :cond_7

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/PColors;->getTextDim-0d7_KjU()J

    move-result-wide v4

    goto :goto_3

    :cond_7
    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/PColors;->getAccent-0d7_KjU()J

    move-result-wide v4

    :goto_3
    move-wide v5, v4

    nop

    nop

    nop

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0xc00

    const/16 v26, 0x0

    const v27, 0x1fff2

    move-wide/from16 v7, v30

    move-object/from16 v24, p1

    invoke-static/range {v3 .. v27}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_8
    :goto_4
    return-void
.end method
