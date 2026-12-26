.class final Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "off",
        "Landroidx/compose/ui/geometry/Offset;",
        "invoke-k-4lQ0M",
        "(J)V"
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
.field final synthetic $$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

.field final synthetic $g:[F

.field final synthetic $mode:[I

.field final synthetic $navS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $previewSpan:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $previewStart:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $previewing:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $spanS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $startS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/State;[FLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;[ILandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;[F",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;[I",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$navS:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    iput-object p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$startS:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$spanS:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$mode:[I

    iput-object p7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$previewing:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    iput-object p9, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 8

    iget-object v0, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    invoke-interface {v0}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/unit/IntSize;->getWidth-impl(J)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v0

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$navS:Landroidx/compose/runtime/State;

    invoke-interface {v1}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$startS:Landroidx/compose/runtime/State;

    invoke-interface {v3}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$spanS:Landroidx/compose/runtime/State;

    invoke-interface {v3}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/4 v5, 0x1

    aput v3, v2, v5

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    const/4 v3, 0x2

    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v6

    aput v6, v2, v3

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    aget v2, v2, v4

    div-float/2addr v2, v1

    mul-float/2addr v2, v0

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    aget v3, v3, v4

    iget-object v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    aget v6, v6, v5

    add-float/2addr v3, v6

    div-float/2addr v3, v1

    mul-float/2addr v3, v0

    iget-object v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$mode:[I

    aput v4, v6, v4

    iget-object v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$previewing:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-interface {v6, v7}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    iget-object v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    iget-object v7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    aget v4, v7, v4

    invoke-interface {v6, v4}, Landroidx/compose/runtime/MutableFloatState;->setValue(F)V

    iget-object v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;->$g:[F

    aget v5, v6, v5

    invoke-interface {v4, v5}, Landroidx/compose/runtime/MutableFloatState;->setValue(F)V

    return-void
.end method
