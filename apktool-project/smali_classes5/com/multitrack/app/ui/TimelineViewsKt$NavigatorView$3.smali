.class final Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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

.field final synthetic $navSec:F

.field final synthetic $overview:[F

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

.field final synthetic $projectSec:F

.field final synthetic $spanSec:F

.field final synthetic $startSec:F

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(FF[FLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;FLandroidx/compose/runtime/MutableFloatState;FLcom/multitrack/app/ui/EditorState;F)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF[F",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "F",
            "Landroidx/compose/runtime/MutableFloatState;",
            "F",
            "Lcom/multitrack/app/ui/EditorState;",
            "F)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$projectSec:F

    iput p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$navSec:F

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$overview:[F

    iput-object p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$previewing:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    iput p6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$startSec:F

    iput-object p7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    iput p8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$spanSec:F

    iput-object p9, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iput p10, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$d:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 41

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v15, p1

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v14

    iget v2, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$projectSec:F

    iget v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$navSec:F

    div-float/2addr v2, v3

    const/4 v13, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v2, v13, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v17

    mul-float v2, v1, v17

    float-to-int v2, v2

    const/4 v11, 0x1

    invoke-static {v2, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v10

    iget-object v2, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$overview:[F

    array-length v9, v2

    const/4 v2, 0x0

    move v7, v2

    :goto_0
    const/4 v2, 0x0

    if-ge v7, v10, :cond_1

    int-to-float v3, v7

    int-to-float v4, v10

    div-float/2addr v3, v4

    int-to-float v4, v9

    mul-float/2addr v3, v4

    float-to-int v3, v3

    add-int/lit8 v4, v9, -0x1

    invoke-static {v3, v2, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v18

    iget-object v2, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$overview:[F

    aget v19, v2, v18

    const v2, 0x3b83126f    # 0.004f

    cmpg-float v2, v19, v2

    if-lez v2, :cond_0

    const v2, 0x3f5c28f6    # 0.86f

    mul-float/2addr v2, v14

    mul-float v2, v2, v19

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v3, v14

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v20

    nop

    const-wide v2, 0xff5c8fd6L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    int-to-float v2, v7

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v14, v5

    div-float v8, v20, v5

    sub-float/2addr v6, v8

    invoke-static {v2, v6}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v21

    int-to-float v2, v7

    div-float v6, v14, v5

    div-float v5, v20, v5

    add-float/2addr v6, v5

    invoke-static {v2, v6}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v23

    nop

    const/16 v16, 0x1f0

    const/16 v25, 0x0

    const/high16 v26, 0x3f800000    # 1.0f

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v2, p1

    move-wide/from16 v5, v21

    move/from16 v21, v7

    move-wide/from16 v7, v23

    move/from16 v22, v9

    move/from16 v9, v26

    move/from16 v23, v10

    move/from16 v10, v27

    move-object/from16 v11, v28

    move/from16 v12, v29

    move-object/from16 v13, v30

    move/from16 v33, v14

    move/from16 v14, v31

    move/from16 v15, v16

    move-object/from16 v16, v25

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_1

    :cond_0
    move/from16 v21, v7

    move/from16 v22, v9

    move/from16 v23, v10

    move/from16 v33, v14

    :goto_1
    add-int/lit8 v7, v21, 0x1

    move-object/from16 v15, p1

    move/from16 v9, v22

    move/from16 v10, v23

    move/from16 v14, v33

    const/4 v11, 0x1

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    goto/16 :goto_0

    :cond_1
    move/from16 v21, v7

    move/from16 v22, v9

    move/from16 v23, v10

    move/from16 v33, v14

    iget-object v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$previewing:Landroidx/compose/runtime/MutableState;

    invoke-interface {v3}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    invoke-interface {v3}, Landroidx/compose/runtime/MutableFloatState;->getValue()Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    goto :goto_2

    :cond_2
    iget v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$startSec:F

    :goto_2
    move/from16 v18, v3

    iget-object v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$previewing:Landroidx/compose/runtime/MutableState;

    invoke-interface {v3}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    invoke-interface {v3}, Landroidx/compose/runtime/MutableFloatState;->getValue()Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    goto :goto_3

    :cond_3
    iget v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$spanSec:F

    :goto_3
    move/from16 v19, v3

    iget v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$navSec:F

    div-float v3, v18, v3

    mul-float/2addr v3, v1

    const/4 v15, 0x0

    invoke-static {v3, v15, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v14

    sub-float v3, v1, v14

    invoke-static {v3, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v13

    iget v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$navSec:F

    div-float v3, v19, v3

    mul-float v12, v3, v1

    invoke-static {v12}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {v12}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_4

    const/4 v11, 0x1

    goto :goto_4

    :cond_4
    move v11, v2

    :goto_4
    if-eqz v11, :cond_5

    invoke-static {v12, v15, v13}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    goto :goto_5

    :cond_5
    move v2, v13

    :goto_5
    move v11, v2

    const v2, 0x1affffff

    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v3

    invoke-static {v14, v15}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    move/from16 v10, v33

    invoke-static {v11, v10}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v7

    const/16 v16, 0x78

    const/16 v20, 0x0

    const/4 v9, 0x0

    const/16 v21, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v2, p1

    move/from16 v34, v10

    move-object/from16 v10, v21

    move/from16 v35, v11

    move-object/from16 v11, v24

    move/from16 v21, v12

    move/from16 v12, v25

    move/from16 v24, v13

    move/from16 v13, v16

    move/from16 v25, v1

    move v1, v14

    move-object/from16 v14, v20

    invoke-static/range {v2 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    nop

    const-wide v2, 0xff4fa8e0L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    invoke-static {v1, v15}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    move/from16 v14, v34

    move/from16 v13, v35

    invoke-static {v13, v14}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v7

    nop

    new-instance v2, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/16 v38, 0x1e

    const/16 v39, 0x0

    const/high16 v33, 0x3fc00000    # 1.5f

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    move-object/from16 v32, v2

    invoke-direct/range {v32 .. v39}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v10, v2

    check-cast v10, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v16, 0x68

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v2, p1

    move/from16 v26, v13

    move/from16 v13, v16

    move/from16 v40, v14

    move-object/from16 v14, v20

    invoke-static/range {v2 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    iget v14, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$navSec:F

    iget-object v2, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v2}, Lcom/multitrack/app/ui/EditorState;->getPlayheadFrame()I

    move-result v2

    int-to-float v2, v2

    const v3, 0xac44

    int-to-float v3, v3

    mul-float/2addr v3, v14

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v15, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v20

    const-wide v2, 0xffedededL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    mul-float v2, v20, v25

    invoke-static {v2, v15}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    mul-float v2, v20, v25

    move/from16 v15, v40

    invoke-static {v2, v15}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v7

    const/16 v16, 0x1f0

    const/16 v27, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v28, 0x0

    move-object/from16 v2, p1

    move/from16 v29, v14

    move/from16 v14, v28

    move/from16 v28, v15

    move/from16 v15, v16

    move-object/from16 v16, v27

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$d:F

    move-object v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v6, 0x66a7b2c0

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v3, v6

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    nop

    nop

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v3

    invoke-interface {v3}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v3

    invoke-static {v3}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v3

    const/high16 v4, 0x40c00000    # 6.0f

    iget v5, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$d:F

    mul-float/2addr v5, v4

    const/high16 v4, 0x41300000    # 11.0f

    iget v6, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$3;->$d:F

    mul-float/2addr v6, v4

    const-string v4, "\u5168\u66f2\u6982\u89c8 \u00b7 \u62d6\u7a97\u53e3\u5e73\u79fb / \u4e24\u7aef\u628a\u624b\u7f29\u653e"

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
