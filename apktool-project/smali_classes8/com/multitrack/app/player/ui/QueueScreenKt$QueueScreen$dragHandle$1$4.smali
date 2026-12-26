.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;
.super Lkotlin/jvm/internal/Lambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "change",
        "Landroidx/compose/ui/input/pointer/PointerInputChange;",
        "delta",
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
.field final synthetic $dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $localEntries$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $rowHeightPx:F


# direct methods
.method constructor <init>(FLandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$rowHeightPx:F

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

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

    invoke-virtual {p0, v0, v1, v2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V
    .locals 6

    const-string v0, "change"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$29(Landroidx/compose/runtime/MutableIntState;)I

    move-result v0

    if-gez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$32(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v1

    invoke-static {p2, p3}, Landroidx/compose/ui/geometry/Offset;->getY-impl(J)F

    move-result v2

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$33(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$29(Landroidx/compose/runtime/MutableIntState;)I

    move-result v0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$20(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    :goto_0
    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$32(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    iget v3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$rowHeightPx:F

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$32(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v3

    iget v4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$rowHeightPx:F

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$33(Landroidx/compose/runtime/MutableFloatState;F)V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$32(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    iget v3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$rowHeightPx:F

    neg-float v3, v3

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    if-lez v0, :cond_2

    add-int/lit8 v2, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, -0x1

    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$32(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v3

    iget v5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$rowHeightPx:F

    add-float/2addr v3, v5

    invoke-static {v2, v3}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$33(Landroidx/compose/runtime/MutableFloatState;F)V

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$29(Landroidx/compose/runtime/MutableIntState;)I

    move-result v2

    if-eq v0, v2, :cond_3

    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v2, v0}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$30(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$4;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$21(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    :cond_3
    return-void
.end method
