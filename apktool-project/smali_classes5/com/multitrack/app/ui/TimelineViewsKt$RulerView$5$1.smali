.class final Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->RulerView(Lcom/multitrack/app/ui/Geom;IFLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "invoke"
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
.field final synthetic $d:F

.field final synthetic $drawKey:I

.field final synthetic $pxPerSecond:F

.field final synthetic $scrollPx:F


# direct methods
.method constructor <init>(IFFF)V
    .locals 1

    iput p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$drawKey:I

    iput p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$pxPerSecond:F

    iput p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$scrollPx:F

    iput p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$d:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 9

    const-string v0, "$this$Canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$drawKey:I

    iget v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$pxPerSecond:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    iget v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$scrollPx:F

    iget v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$pxPerSecond:F

    div-float v2, v1, v2

    :cond_0
    move v7, v2

    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v4

    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v5

    iget v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$pxPerSecond:F

    iget v8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$5$1;->$d:F

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->drawRulerWindow(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFF)V

    return-void
.end method
