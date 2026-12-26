.class final Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "EqEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.field final synthetic $density:F

.field final synthetic $dragId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dragQ$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $hitR:F

.field final synthetic $qOffset:F


# direct methods
.method constructor <init>(Landroidx/compose/ui/input/pointer/PointerInputScope;FFFLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "FFF",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    iput p2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$qOffset:F

    iput p3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$density:F

    iput p4, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$hitR:F

    iput-object p5, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$dragId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$dragQ$delegate:Landroidx/compose/runtime/MutableState;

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 6

    iget-object v0, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    invoke-interface {v0}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/unit/IntSize;->getWidth-impl(J)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    invoke-interface {v1}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/unit/IntSize;->getHeight-impl(J)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/multitrack/app/ui/EqEditorKt;->access$plotOf(FF)Lcom/multitrack/app/ui/Plot;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$hitR:F

    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v2

    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v3

    invoke-static {v1, v2, v3, v0}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqCanvas$nearestTo(FFFLcom/multitrack/app/ui/Plot;)Lcom/multitrack/app/audio/EqBand;

    move-result-object v1

    iget-object v2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$dragId$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v4

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-static {v2, v4}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqCanvas$lambda$28(Landroidx/compose/runtime/MutableState;I)V

    iget-object v2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$dragQ$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2, v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqCanvas$lambda$31(Landroidx/compose/runtime/MutableState;Z)V

    if-eqz v1, :cond_1

    sget-object v2, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/multitrack/app/audio/ProQ;->setSelectedId(I)V

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getFreq()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/multitrack/app/ui/Plot;->x(F)F

    move-result v2

    iget v3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$qOffset:F

    add-float/2addr v2, v3

    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v3

    sub-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41d00000    # 26.0f

    iget v5, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$density:F

    mul-float/2addr v5, v4

    cmpg-float v3, v3, v5

    if-gez v3, :cond_1

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/multitrack/app/audio/EqType;->getUsesGain()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$1;->$dragQ$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqCanvas$lambda$31(Landroidx/compose/runtime/MutableState;Z)V

    :cond_1
    return-void
.end method
