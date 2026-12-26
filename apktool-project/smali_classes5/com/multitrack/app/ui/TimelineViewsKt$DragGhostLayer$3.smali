.class final Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->DragGhostLayer(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;FFLandroidx/compose/runtime/Composer;I)V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTimelineViews.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TimelineViews.kt\ncom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3\n+ 2 DrawScope.kt\nandroidx/compose/ui/graphics/drawscope/DrawScopeKt\n*L\n1#1,817:1\n215#2,8:818\n262#2,8:826\n121#2,4:834\n270#2,3:838\n*S KotlinDebug\n*F\n+ 1 TimelineViews.kt\ncom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3\n*L\n593#1:818,8\n593#1:826,8\n594#1:834,4\n593#1:838,3\n*E\n"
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
.field final synthetic $c:Lcom/multitrack/app/model/Clip;

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $w:F

.field final synthetic $x:F

.field final synthetic $y:F


# direct methods
.method constructor <init>(FLcom/multitrack/app/ui/Geom;FFLcom/multitrack/app/model/Clip;)V
    .locals 1

    iput p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$y:F

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$geom:Lcom/multitrack/app/ui/Geom;

    iput p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$x:F

    iput p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$w:F

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$c:Lcom/multitrack/app/model/Clip;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 42

    move-object/from16 v1, p0

    const-string v0, "$this$Canvas"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$y:F

    iget v0, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$y:F

    iget-object v4, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$geom:Lcom/multitrack/app/ui/Geom;

    invoke-virtual {v4}, Lcom/multitrack/app/ui/Geom;->getLanePx()F

    move-result v4

    add-float/2addr v0, v4

    const/high16 v4, 0x40800000    # 4.0f

    sub-float v5, v0, v4

    iget v6, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$x:F

    iget v0, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$x:F

    iget v7, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$w:F

    add-float/2addr v7, v0

    const/4 v0, 0x0

    invoke-static {v6, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v14

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v8

    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v8

    invoke-static {v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v15

    invoke-static {v3, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v16

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v8

    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v0

    invoke-static {v5, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v17

    cmpg-float v0, v15, v14

    if-lez v0, :cond_2

    cmpg-float v0, v17, v16

    if-gtz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$c:Lcom/multitrack/app/model/Clip;

    iget v13, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$w:F

    iget-object v12, v1, Lcom/multitrack/app/ui/TimelineViewsKt$DragGhostLayer$3;->$geom:Lcom/multitrack/app/ui/Geom;

    move-object/from16 v32, p1

    nop

    sget-object v8, Landroidx/compose/ui/graphics/ClipOp;->Companion:Landroidx/compose/ui/graphics/ClipOp$Companion;

    invoke-virtual {v8}, Landroidx/compose/ui/graphics/ClipOp$Companion;->getIntersect-rtfAjoo()I

    move-result v33

    const/16 v34, 0x0

    move-object/from16 v35, v32

    const/16 v36, 0x0

    invoke-interface/range {v35 .. v35}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v11

    const/16 v37, 0x0

    invoke-interface {v11}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide v9

    invoke-interface {v11}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v8

    invoke-interface {v8}, Landroidx/compose/ui/graphics/Canvas;->save()V

    invoke-interface {v11}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v18

    const/16 v19, 0x0

    move-object/from16 v8, v18

    move-wide/from16 v38, v9

    move v9, v14

    move/from16 v10, v16

    move-object/from16 v40, v11

    move v11, v15

    move-object/from16 v20, v12

    move/from16 v12, v17

    move/from16 v21, v13

    move/from16 v13, v33

    invoke-interface/range {v8 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->clipRect-N_I0leg(FFFFI)V

    nop

    move-object/from16 v8, v35

    const/4 v9, 0x0

    move-object v10, v8

    const/4 v11, 0x0

    invoke-interface {v10}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v12

    invoke-interface {v12}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v12

    invoke-interface {v12, v6, v3}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V

    move-object v12, v10

    const/4 v13, 0x0

    :try_start_0
    sget-object v18, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v18, v12

    const/16 v41, 0x0

    nop

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getPeaks()[F

    move-result-object v19

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v22

    nop

    invoke-virtual/range {v20 .. v20}, Lcom/multitrack/app/ui/Geom;->getLanePx()F

    move-result v23

    sub-float v4, v23, v4

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getColor()Ljava/lang/String;

    move-result-object v23

    invoke-static/range {v23 .. v23}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$toColor(Ljava/lang/String;)J

    move-result-wide v23

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getFadeIn()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {v20 .. v20}, Lcom/multitrack/app/ui/Geom;->getSpp()F

    move-result v25

    div-float v25, v1, v25

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getFadeOut()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {v20 .. v20}, Lcom/multitrack/app/ui/Geom;->getSpp()F

    move-result v26

    div-float v26, v1, v26

    nop

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getName()Ljava/lang/String;

    move-result-object v28

    invoke-virtual/range {v20 .. v20}, Lcom/multitrack/app/ui/Geom;->getDensity()F

    move-result v29

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getPeaksR()[F

    move-result-object v30

    invoke-virtual/range {v20 .. v20}, Lcom/multitrack/app/ui/Geom;->getLanePx()F

    move-result v0

    invoke-virtual/range {v20 .. v20}, Lcom/multitrack/app/ui/Geom;->getDensity()F

    move-result v1

    div-float/2addr v0, v1

    const/high16 v1, 0x42b40000    # 90.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move/from16 v31, v0

    const/16 v27, 0x1

    move/from16 v20, v22

    move/from16 v22, v4

    invoke-static/range {v18 .. v31}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->drawWaveform-Yod850M(Landroidx/compose/ui/graphics/drawscope/DrawScope;[FIFFJFFZLjava/lang/String;F[FZ)V

    nop

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    nop

    nop

    invoke-interface {v10}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v0

    neg-float v1, v6

    neg-float v4, v3

    invoke-interface {v0, v1, v4}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V

    nop

    nop

    nop

    invoke-interface/range {v40 .. v40}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    move-wide/from16 v8, v38

    move-object/from16 v1, v40

    invoke-interface {v1, v8, v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    nop

    nop

    nop

    nop

    return-void

    :cond_2
    :goto_2
    return-void
.end method
