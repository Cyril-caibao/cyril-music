.class final Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->TrackLaneView(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;ILandroidx/compose/runtime/Composer;I)V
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
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $$changed:I

.field final synthetic $drawKey:I

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field final synthetic $track:Lcom/multitrack/app/model/Track;


# direct methods
.method constructor <init>(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;II)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$track:Lcom/multitrack/app/model/Track;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$geom:Lcom/multitrack/app/ui/Geom;

    iput p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$drawKey:I

    iput p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$$changed:I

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 6

    iget-object v0, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$track:Lcom/multitrack/app/model/Track;

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$geom:Lcom/multitrack/app/ui/Geom;

    iget v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$drawKey:I

    iget v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackLaneView$3;->$$changed:I

    or-int/lit8 v4, v4, 0x1

    invoke-static {v4}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v5

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/ui/TimelineViewsKt;->TrackLaneView(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;ILandroidx/compose/runtime/Composer;I)V

    return-void
.end method
