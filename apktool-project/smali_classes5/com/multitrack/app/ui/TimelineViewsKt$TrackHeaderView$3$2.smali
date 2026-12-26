.class final Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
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
.field final synthetic $dragDy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field final synthetic $track:Lcom/multitrack/app/model/Track;


# direct methods
.method constructor <init>(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/Geom;Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/model/Track;",
            "Lcom/multitrack/app/ui/Geom;",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$track:Lcom/multitrack/app/model/Track;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$geom:Lcom/multitrack/app/ui/Geom;

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 8

    sget-object v0, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v0}, Lcom/multitrack/app/model/Project;->getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$track:Lcom/multitrack/app/model/Track;

    invoke-virtual {v0, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-ltz v0, :cond_2

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$TrackHeaderView$lambda$7(Landroidx/compose/runtime/MutableState;)F

    move-result v3

    iget-object v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$geom:Lcom/multitrack/app/ui/Geom;

    invoke-virtual {v4}, Lcom/multitrack/app/ui/Geom;->getLanePx()F

    move-result v4

    div-float/2addr v3, v4

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    iget-object v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$TrackHeaderView$lambda$7(Landroidx/compose/runtime/MutableState;)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget-object v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$geom:Lcom/multitrack/app/ui/Geom;

    invoke-virtual {v6}, Lcom/multitrack/app/ui/Geom;->getLanePx()F

    move-result v6

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v7

    cmpl-float v5, v5, v6

    if-lez v5, :cond_1

    iget-object v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$TrackHeaderView$lambda$7(Landroidx/compose/runtime/MutableState;)F

    move-result v5

    cmpl-float v5, v5, v2

    if-lez v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    const/4 v5, -0x1

    :goto_0
    move v3, v5

    :cond_1
    add-int v5, v0, v3

    sget-object v6, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v6}, Lcom/multitrack/app/model/Project;->getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-static {v5, v1, v6}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    if-eq v4, v0, :cond_2

    sget-object v5, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v5, v0, v4}, Lcom/multitrack/app/model/Project;->moveTrack(II)V

    iget-object v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v5, v4}, Lcom/multitrack/app/ui/EditorState;->focusTrackByIndex(I)V

    :cond_2
    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$dragDy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3, v2}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$TrackHeaderView$lambda$8(Landroidx/compose/runtime/MutableState;F)V

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$3$2;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2, v1}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$TrackHeaderView$lambda$11(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method
