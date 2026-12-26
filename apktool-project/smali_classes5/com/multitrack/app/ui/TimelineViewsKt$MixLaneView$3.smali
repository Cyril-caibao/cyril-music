.class final Lcom/multitrack/app/ui/TimelineViewsKt$MixLaneView$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->MixLaneView(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;ILandroidx/compose/runtime/Composer;I)V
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
.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $overview:[F


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/Geom;[F)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$MixLaneView$3;->$geom:Lcom/multitrack/app/ui/Geom;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$MixLaneView$3;->$overview:[F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/TimelineViewsKt$MixLaneView$3;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 28

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v15, p1

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v1}, Lcom/multitrack/app/model/Project;->projectLength()I

    move-result v1

    int-to-float v1, v1

    const v2, 0xac44

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, v0, Lcom/multitrack/app/ui/TimelineViewsKt$MixLaneView$3;->$geom:Lcom/multitrack/app/ui/Geom;

    invoke-virtual {v2}, Lcom/multitrack/app/ui/Geom;->getPxPerSecond()F

    move-result v2

    mul-float/2addr v1, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v2, v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v14

    iget-object v2, v0, Lcom/multitrack/app/ui/TimelineViewsKt$MixLaneView$3;->$overview:[F

    array-length v13, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v12, v2, v3

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v2

    div-float/2addr v2, v3

    sub-float v17, v2, v3

    const/4 v2, 0x0

    move v11, v2

    :goto_0
    const/4 v2, 0x0

    if-ge v11, v14, :cond_1

    int-to-float v3, v11

    int-to-float v4, v14

    div-float/2addr v3, v4

    int-to-float v4, v13

    mul-float/2addr v3, v4

    float-to-int v3, v3

    add-int/lit8 v4, v13, -0x1

    const/4 v5, 0x0

    invoke-static {v3, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v18

    iget-object v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$MixLaneView$3;->$overview:[F

    aget v3, v3, v18

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v2, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v19

    const v2, 0x3b83126f    # 0.004f

    cmpg-float v2, v19, v2

    if-lez v2, :cond_0

    mul-float v20, v19, v17

    nop

    const-wide v2, 0xffe8c97aL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    int-to-float v2, v11

    sub-float v5, v12, v20

    invoke-static {v2, v5}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    int-to-float v2, v11

    add-float v7, v12, v20

    invoke-static {v2, v7}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v7

    nop

    const/16 v16, 0x1f0

    const/16 v21, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v2, p1

    move/from16 v26, v11

    move-object/from16 v11, v22

    move/from16 v27, v12

    move/from16 v12, v23

    move/from16 v22, v13

    move-object/from16 v13, v24

    move/from16 v23, v14

    move/from16 v14, v25

    move/from16 v15, v16

    move-object/from16 v16, v21

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_1

    :cond_0
    move/from16 v26, v11

    move/from16 v27, v12

    move/from16 v22, v13

    move/from16 v23, v14

    :goto_1
    add-int/lit8 v11, v26, 0x1

    move-object/from16 v15, p1

    move/from16 v13, v22

    move/from16 v14, v23

    move/from16 v12, v27

    goto :goto_0

    :cond_1
    move/from16 v26, v11

    move/from16 v27, v12

    move/from16 v22, v13

    move/from16 v23, v14

    const v3, 0x33ffffff

    invoke-static {v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v3

    move/from16 v15, v27

    invoke-static {v2, v15}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v7

    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v2

    invoke-static {v2, v15}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v7

    const/16 v16, 0x1f0

    const/16 v18, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v2, p1

    move/from16 v19, v15

    move/from16 v15, v16

    move-object/from16 v16, v18

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    return-void
.end method
