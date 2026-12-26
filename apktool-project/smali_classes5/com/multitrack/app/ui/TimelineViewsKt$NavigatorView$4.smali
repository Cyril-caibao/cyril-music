.class final Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->NavigatorView(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;FFFFFILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $contentSeconds:F

.field final synthetic $drawKey:I

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $laneWidthPx:F

.field final synthetic $onScrollTo:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pxPerSecond:F

.field final synthetic $scrollPx:F

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field final synthetic $totalSeconds:F


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;FFFFFILkotlin/jvm/functions/Function1;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Lcom/multitrack/app/ui/Geom;",
            "FFFFFI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$geom:Lcom/multitrack/app/ui/Geom;

    iput p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$pxPerSecond:F

    iput p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$scrollPx:F

    iput p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$laneWidthPx:F

    iput p6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$contentSeconds:F

    iput p7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$totalSeconds:F

    iput p8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$drawKey:I

    iput-object p9, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$onScrollTo:Lkotlin/jvm/functions/Function1;

    iput p10, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$$changed:I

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 11

    iget-object v0, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$geom:Lcom/multitrack/app/ui/Geom;

    iget v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$pxPerSecond:F

    iget v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$scrollPx:F

    iget v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$laneWidthPx:F

    iget v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$contentSeconds:F

    iget v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$totalSeconds:F

    iget v7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$drawKey:I

    iget-object v8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$onScrollTo:Lkotlin/jvm/functions/Function1;

    iget v9, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$4;->$$changed:I

    or-int/lit8 v9, v9, 0x1

    invoke-static {v9}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v10

    move-object v9, p1

    invoke-static/range {v0 .. v10}, Lcom/multitrack/app/ui/TimelineViewsKt;->NavigatorView(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;FFFFFILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
