.class final Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->WaveClipView(Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;FFFLandroidx/compose/runtime/Composer;I)V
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
.field final synthetic $clip:Lcom/multitrack/app/model/Clip;

.field final synthetic $density:F

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $selected:Z

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/ui/Geom;ZF)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$clip:Lcom/multitrack/app/model/Clip;

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$geom:Lcom/multitrack/app/ui/Geom;

    iput-boolean p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$selected:Z

    iput p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$density:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 18

    move-object/from16 v1, p0

    const-string v0, "$this$Canvas"

    move-object/from16 v15, p1

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/EditorState;->getDragActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/EditorState;->getDraggingClipId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$clip:Lcom/multitrack/app/model/Clip;

    invoke-virtual {v2}, Lcom/multitrack/app/model/Clip;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$clip:Lcom/multitrack/app/model/Clip;

    iget-object v3, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$geom:Lcom/multitrack/app/ui/Geom;

    iget-boolean v11, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$selected:Z

    iget v13, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$density:F

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v2, p1

    const/16 v16, 0x0

    nop

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getPeaks()[F

    move-result-object v4

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v5

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v6

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v7

    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v7

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getColor()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/multitrack/app/ui/TimelineViewsKt;->access$toColor(Ljava/lang/String;)J

    move-result-wide v8

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getFadeIn()I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v3}, Lcom/multitrack/app/ui/Geom;->getSpp()F

    move-result v12

    div-float/2addr v10, v12

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getFadeOut()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v3}, Lcom/multitrack/app/ui/Geom;->getSpp()F

    move-result v14

    div-float/2addr v12, v14

    nop

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getName()Ljava/lang/String;

    move-result-object v14

    nop

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getPeaksR()[F

    move-result-object v0

    invoke-virtual {v3}, Lcom/multitrack/app/ui/Geom;->getLanePx()F

    move-result v17

    invoke-virtual {v3}, Lcom/multitrack/app/ui/Geom;->getDensity()F

    move-result v3

    div-float v17, v17, v3

    const/high16 v3, 0x42b40000    # 90.0f

    cmpl-float v3, v17, v3

    if-lez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    move/from16 v17, v3

    move-object v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move-wide v7, v8

    move v9, v10

    move v10, v12

    move-object v12, v14

    move-object v14, v0

    move/from16 v15, v17

    iget-object v0, v1, Lcom/multitrack/app/ui/TimelineViewsKt$WaveClipView$4;->$clip:Lcom/multitrack/app/model/Clip;

    invoke-static {v0}, Lcom/cyril/app/CyrSpectrogram;->setCurrentClip(Lcom/multitrack/app/model/Clip;)V

    invoke-static/range {v2 .. v15}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->drawWaveform-Yod850M(Landroidx/compose/ui/graphics/drawscope/DrawScope;[FIFFJFFZLjava/lang/String;F[FZ)V

    nop

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method
