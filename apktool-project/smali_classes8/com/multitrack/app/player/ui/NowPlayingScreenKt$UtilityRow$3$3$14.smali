.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;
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
.field final synthetic $playback:Lcom/multitrack/app/player/playback/PlaybackUi;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackUi;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 28

    move-object/from16 v0, p0

    move/from16 v1, p2

    const-string v2, "C519@22850L484:NowPlayingScreen.kt#e73xl1"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0xb

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2

    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v4, "com.multitrack.app.player.ui.UtilityRow.<anonymous>.<anonymous>.<anonymous> (NowPlayingScreen.kt:519)"

    const v5, 0x591edc76

    invoke-static {v5, v1, v2, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    nop

    iget-object v2, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackUi;->getAbStartMs()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-gez v2, :cond_3

    const-string v2, "A-B\uff1a\u5728\u6b64\u8bbe A \u70b9"

    goto :goto_1

    :cond_3
    iget-object v2, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackUi;->getAbEndMs()J

    move-result-wide v4

    cmp-long v2, v4, v6

    const-string v4, "\uff09"

    if-gez v2, :cond_4

    iget-object v2, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackUi;->getAbStartMs()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/multitrack/app/player/ui/CommonKt;->formatTime(J)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "A-B\uff1a\u5728\u6b64\u8bbe B \u70b9\uff08A="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_4
    iget-object v2, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackUi;->getAbStartMs()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/multitrack/app/player/ui/CommonKt;->formatTime(J)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$UtilityRow$3$3$14;->$playback:Lcom/multitrack/app/player/playback/PlaybackUi;

    invoke-virtual {v5}, Lcom/multitrack/app/player/playback/PlaybackUi;->getAbEndMs()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/multitrack/app/player/ui/CommonKt;->formatTime(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "A-B\uff1a\u6e05\u9664\uff08"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "\u2013"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    nop

    const/16 v4, 0xd

    invoke-static {v4}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v7

    sget-object v4, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/PColors;->getText-0d7_KjU()J

    move-result-wide v5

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

    move-object v3, v2

    move-object/from16 v24, p1

    invoke-static/range {v3 .. v27}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_5
    :goto_2
    return-void
.end method
