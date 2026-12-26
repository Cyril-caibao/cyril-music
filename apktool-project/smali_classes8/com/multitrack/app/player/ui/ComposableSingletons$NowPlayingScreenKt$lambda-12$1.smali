.class final Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt;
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
    value = "SMAP\nNowPlayingScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NowPlayingScreen.kt\ncom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,869:1\n154#2:870\n*S KotlinDebug\n*F\n+ 1 NowPlayingScreen.kt\ncom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1\n*L\n572#1:870\n*E\n"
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


# static fields
.field public static final INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1;

    invoke-direct {v0}, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1;

    return-void
.end method

.method constructor <init>()V
    .locals 1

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

    invoke-virtual {p0, v0, v1, v2}, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 28

    move/from16 v0, p3

    const-string v1, "$this$DropdownMenu"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "C567@25353L260,573@25634L223,578@25878L204,583@26103L206,588@26330L221:NowPlayingScreen.kt#e73xl1"

    move-object/from16 v15, p2

    invoke-static {v15, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v0, 0x51

    const/16 v3, 0x10

    if-ne v1, v3, :cond_1

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v3, "com.multitrack.app.player.ui.ComposableSingletons$NowPlayingScreenKt.lambda-12.<anonymous> (NowPlayingScreen.kt:567)"

    const v4, 0x78a9729e

    invoke-static {v4, v0, v1, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    const/16 v1, 0xb

    invoke-static {v1}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v7

    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getTextWeak-0d7_KjU()J

    move-result-wide v5

    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/16 v3, 0x10

    const/4 v4, 0x0

    int-to-float v9, v3

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    const/16 v4, 0xa

    const/4 v9, 0x0

    int-to-float v10, v4

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    const/16 v9, 0x10

    const/4 v10, 0x0

    int-to-float v11, v9

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x0

    int-to-float v12, v10

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v10

    invoke-static {v1, v3, v4, v9, v10}, Landroidx/compose/foundation/layout/PaddingKt;->padding-qDBjuR0(Landroidx/compose/ui/Modifier;FFFF)Landroidx/compose/ui/Modifier;

    move-result-object v4

    nop

    nop

    nop

    nop

    const-string v3, "AI \u5929\u97f3"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object v15, v1

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0xc36

    const/16 v26, 0x0

    const v27, 0x1fff0

    move-object/from16 v24, p2

    invoke-static/range {v3 .. v27}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    nop

    nop

    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getAiTrebleEnabled()Z

    move-result v5

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$1;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$1;

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function0;

    const/16 v8, 0xc36

    const-string v3, "\u9ad8\u9891\u8865\u5168\uff08LavaSR int8\uff09"

    const-string v4, "\u53ea\u5bf9\u7a84\u5e26\u66f2\u76ee\u8d85\u5206\uff0c\u5168\u5e26\u66f2\u76ee\u81ea\u52a8\u8df3\u8fc7"

    move-object/from16 v7, p2

    invoke-static/range {v3 .. v8}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$AiSwitchItem(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    nop

    nop

    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getDenoiseEnabled()Z

    move-result v5

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$2;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$2;

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function0;

    const-string v3, "AI \u964d\u566a"

    const-string v4, "\u538b\u7a33\u6001\u5e95\u566a\uff0c\u77ac\u6001\u548c\u4e50\u97f3\u4e0d\u52a8"

    invoke-static/range {v3 .. v8}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$AiSwitchItem(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    nop

    nop

    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoEqEnabled()Z

    move-result v5

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$3;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$3;

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function0;

    const-string v3, "AutoEQ \u81ea\u52a8\u5747\u8861"

    const-string v4, "\u6309\u672c\u66f2\u9891\u8c31\u5411\u57fa\u51c6\u66f2\u7ebf\u8865\u507f"

    invoke-static/range {v3 .. v8}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$AiSwitchItem(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    nop

    nop

    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoSpatialEnabled()Z

    move-result v5

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$4;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-12$1$4;

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function0;

    const-string v3, "\u81ea\u52a8 3D \u6269\u5c55"

    const-string v4, "\u7a84\u7d20\u6750\u52a0\u5bbd\uff0c\u672c\u8eab\u5f88\u5bbd\u7684\u7d20\u6750\u4e0d\u52a8"

    invoke-static/range {v3 .. v8}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->access$AiSwitchItem(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
