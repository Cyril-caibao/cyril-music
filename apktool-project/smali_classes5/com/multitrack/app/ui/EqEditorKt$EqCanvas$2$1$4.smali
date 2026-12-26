.class final Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;
.super Lkotlin/jvm/internal/Lambda;
.source "EqEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/PointerInputChange;",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEqEditor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EqEditor.kt\ncom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,753:1\n288#2,2:754\n*S KotlinDebug\n*F\n+ 1 EqEditor.kt\ncom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4\n*L\n413#1:754,2\n*E\n"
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
        "amount",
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
.field final synthetic $$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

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


# direct methods
.method constructor <init>(Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    iput-object p2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->$dragId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->$dragQ$delegate:Landroidx/compose/runtime/MutableState;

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

    invoke-virtual {p0, v0, v1, v2}, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V
    .locals 8

    const-string v0, "change"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    iget-object v0, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->$dragId$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqCanvas$lambda$27(Landroidx/compose/runtime/MutableState;)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v1}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    const/4 v2, 0x0

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/multitrack/app/audio/EqBand;

    const/4 v6, 0x0

    invoke-virtual {v5}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v7

    if-ne v7, v0, :cond_2

    const/4 v7, 0x1

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    :goto_0
    if-eqz v7, :cond_1

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    check-cast v4, Lcom/multitrack/app/audio/EqBand;

    if-nez v4, :cond_4

    return-void

    :cond_4
    move-object v1, v4

    iget-object v2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    invoke-interface {v2}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/unit/IntSize;->getWidth-impl(J)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->$$this$pointerInput:Landroidx/compose/ui/input/pointer/PointerInputScope;

    invoke-interface {v3}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/ui/unit/IntSize;->getHeight-impl(J)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$plotOf(FF)Lcom/multitrack/app/ui/Plot;

    move-result-object v2

    iget-object v3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->$dragQ$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqCanvas$lambda$30(Landroidx/compose/runtime/MutableState;)Z

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_5

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getQ()F

    move-result v3

    invoke-static {p2, p3}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v5

    invoke-virtual {v2}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v6

    div-float/2addr v5, v6

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v5, v6

    add-float/2addr v5, v4

    mul-float/2addr v3, v5

    const v4, 0x3dcccccd    # 0.1f

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    sget-object v4, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    new-instance v5, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$1;

    invoke-direct {v5, v3}, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$1;-><init>(F)V

    check-cast v5, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v4, v0, v5}, Lcom/multitrack/app/audio/ProQ;->update(ILkotlin/jvm/functions/Function1;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getFreq()F

    move-result v3

    invoke-static {v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$freqToFrac(F)F

    move-result v3

    invoke-static {p2, p3}, Landroidx/compose/ui/geometry/Offset;->getX-impl(J)F

    move-result v5

    invoke-virtual {v2}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v6

    div-float/2addr v5, v6

    add-float/2addr v3, v5

    const/4 v5, 0x0

    invoke-static {v3, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v5

    sget-object v6, Lcom/multitrack/app/audio/EqType;->LOW_SHELF:Lcom/multitrack/app/audio/EqType;

    if-eq v5, v6, :cond_6

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v5

    sget-object v6, Lcom/multitrack/app/audio/EqType;->HIGH_SHELF:Lcom/multitrack/app/audio/EqType;

    if-ne v5, v6, :cond_7

    :cond_6
    const/high16 v4, 0x40000000    # 2.0f

    :cond_7
    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v5

    invoke-static {p2, p3}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v6

    invoke-virtual {v2}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v7

    div-float/2addr v6, v7

    const/4 v7, 0x2

    int-to-float v7, v7

    mul-float/2addr v6, v7

    const/high16 v7, 0x41200000    # 10.0f

    mul-float/2addr v6, v7

    mul-float/2addr v6, v4

    sub-float/2addr v5, v6

    const/high16 v6, -0x3ee00000    # -10.0f

    invoke-static {v5, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    sget-object v6, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    new-instance v7, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$2;

    invoke-direct {v7, v1, v3, v5}, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$2;-><init>(Lcom/multitrack/app/audio/EqBand;FF)V

    check-cast v7, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v6, v0, v7}, Lcom/multitrack/app/audio/ProQ;->update(ILkotlin/jvm/functions/Function1;)V

    :goto_2
    return-void
.end method
