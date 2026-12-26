.class final Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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


# static fields
.field public static final INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-4$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-4$1;

    invoke-direct {v0}, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-4$1;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-4$1;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-4$1;

    return-void
.end method

.method constructor <init>()V
    .locals 1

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$NowPlayingScreenKt$lambda-4$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 27

    move/from16 v0, p2

    const-string v1, "C324@14170L289:NowPlayingScreen.kt#e73xl1"

    move-object/from16 v15, p1

    invoke-static {v15, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v0, 0xb

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.multitrack.app.player.ui.ComposableSingletons$NowPlayingScreenKt.lambda-4.<anonymous> (NowPlayingScreen.kt:324)"

    const v3, -0x6c95c682

    invoke-static {v3, v0, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    nop

    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getTextDim-0d7_KjU()J

    move-result-wide v4

    const/16 v1, 0xc

    invoke-static {v1}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v6

    const-string v2, "\u628a\u7cfb\u7edf\u5a92\u4f53\u97f3\u91cf\u62c9\u5230\u6700\u5927\uff0c\u518d\u53e0\u52a0 +9dB \u6570\u5b57\u589e\u76ca\u3001\u8865\u4e00\u70b9\u4f4e\u9891\u3001\u62c9\u5f00 3D \u5bbd\u5ea6\u3002\n\u51fa\u53e3\u6709 5ms \u524d\u89c6\u9650\u5e45\uff08\u5929\u82b1\u677f \u22121dBFS\uff09+ \u8f6f\u524a\u6ce2\uff1a\u4f1a\u660e\u663e\u66f4\u54cd\uff0c\u4f46\u4e0d\u4f1a\u70b8\u6210\u7834\u97f3\u3002\n\u6234\u8033\u673a\u65f6\u8bf7\u52a1\u5fc5\u5148\u8c03\u5c0f\u97f3\u91cf\u3002"

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0xc06

    const/16 v25, 0x0

    const v26, 0x1fff2

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
