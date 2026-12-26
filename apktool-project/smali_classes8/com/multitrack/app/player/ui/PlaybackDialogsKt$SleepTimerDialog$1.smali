.class final Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;
.super Lkotlin/jvm/internal/Lambda;
.source "PlaybackDialogs.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/PlaybackDialogsKt;->SleepTimerDialog(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nPlaybackDialogs.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaybackDialogs.kt\ncom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,143:1\n154#2:144\n*S KotlinDebug\n*F\n+ 1 PlaybackDialogs.kt\ncom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1\n*L\n98#1:144\n*E\n"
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
.field final synthetic $minutes$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $onCancel:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onDismiss:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onStart:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $remainingMinutes:I


# direct methods
.method constructor <init>(ILandroidx/compose/runtime/MutableFloatState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$remainingMinutes:I

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$minutes$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$onCancel:Lkotlin/jvm/functions/Function0;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$onStart:Lkotlin/jvm/functions/Function1;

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    const-string v1, "C97@3662L2005:PlaybackDialogs.kt#e73xl1"

    invoke-static {v14, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v15, 0xb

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

    const-string v2, "com.multitrack.app.player.ui.SleepTimerDialog.<anonymous> (PlaybackDialogs.kt:97)"

    const v3, 0xf94278a

    invoke-static {v3, v15, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getSurface-0d7_KjU()J

    move-result-wide v3

    const/16 v1, 0xe

    const/4 v2, 0x0

    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-static {v1}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v1

    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static {v2, v5, v7, v6}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    move-object v5, v1

    check-cast v5, Landroidx/compose/ui/graphics/Shape;

    new-instance v1, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1$1;

    iget v9, v0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$remainingMinutes:I

    iget-object v10, v0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$minutes$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$onCancel:Lkotlin/jvm/functions/Function0;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1;->$onStart:Lkotlin/jvm/functions/Function1;

    move-object v8, v1

    invoke-direct/range {v8 .. v13}, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SleepTimerDialog$1$1;-><init>(ILandroidx/compose/runtime/MutableFloatState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    const v6, -0x422a371

    invoke-static {v14, v6, v7, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const v12, 0xc00186

    const/16 v13, 0x78

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v1, v2

    move-object v2, v5

    move-wide v5, v6

    move v7, v8

    move v8, v9

    move-object v9, v11

    move-object/from16 v11, p1

    invoke-static/range {v1 .. v13}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
