.class final Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Bars.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/PointerInputChange;",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBars.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Bars.kt\ncom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,1106:1\n174#2:1107\n174#2:1108\n*S KotlinDebug\n*F\n+ 1 Bars.kt\ncom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1\n*L\n783#1:1107\n784#1:1108\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "change",
        "Landroidx/compose/ui/input/pointer/PointerInputChange;",
        "drag",
        "Landroidx/compose/ui/geometry/Offset;",
        "invoke-Uv8p0NA",
        "(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V"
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
.field final synthetic $density:F

.field final synthetic $hDp$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $maxH:F

.field final synthetic $maxW:F

.field final synthetic $onSizeChange:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/unit/Dp;",
            "Landroidx/compose/ui/unit/Dp;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $safeMinH:F

.field final synthetic $safeMinW:F

.field final synthetic $wDp$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(FFFFFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFFF",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/ui/unit/Dp;",
            "-",
            "Landroidx/compose/ui/unit/Dp;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$density:F

    iput p2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$safeMinW:F

    iput p3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$maxW:F

    iput p4, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$safeMinH:F

    iput p5, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$maxH:F

    iput-object p6, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$onSizeChange:Lkotlin/jvm/functions/Function2;

    iput-object p7, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/input/pointer/PointerInputChange;

    move-object v1, p2

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V
    .locals 5

    const-string v0, "change"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$1(Landroidx/compose/runtime/MutableState;)F

    move-result v0

    invoke-static {p2, p3}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v1

    iget v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$density:F

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$safeMinW:F

    iget v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$maxW:F

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    iget-object v1, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$4(Landroidx/compose/runtime/MutableState;)F

    move-result v1

    invoke-static {p2, p3}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v2

    iget v3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$density:F

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$safeMinH:F

    iget v3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$maxH:F

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    iget-object v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    move v3, v0

    const/4 v4, 0x0

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    invoke-static {v2, v3}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$2(Landroidx/compose/runtime/MutableState;F)V

    iget-object v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    move v3, v1

    const/4 v4, 0x0

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    invoke-static {v2, v3}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$5(Landroidx/compose/runtime/MutableState;F)V

    iget-object v2, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$onSizeChange:Lkotlin/jvm/functions/Function2;

    if-eqz v2, :cond_0

    iget-object v3, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$wDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$1(Landroidx/compose/runtime/MutableState;)F

    move-result v3

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object v3

    iget-object v4, p0, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1$4$3$1$1$1;->$hDp$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lcom/multitrack/app/ui/BarsKt$ResizableWindow$1;->access$invoke$lambda$4(Landroidx/compose/runtime/MutableState;)F

    move-result v4

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
