.class final Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;
.super Lkotlin/jvm/internal/Lambda;
.source "AnalysisScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/AnalysisScreenKt;->MeterBar(FFLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nAnalysisScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AnalysisScreen.kt\ncom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,830:1\n154#2:831\n1855#3,2:832\n*S KotlinDebug\n*F\n+ 1 AnalysisScreen.kt\ncom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2\n*L\n433#1:831\n475#1:832,2\n*E\n"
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
.field final synthetic $db:F

.field final synthetic $hold:F

.field final synthetic $paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(FFLandroid/graphics/Paint;)V
    .locals 1

    iput p1, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$db:F

    iput p2, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$hold:F

    iput-object p3, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$paint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v1

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v2

    const/16 v2, 0xc

    const/4 v3, 0x0

    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    invoke-interface {v15, v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const/4 v13, 0x2

    int-to-float v1, v13

    div-float v12, v14, v1

    nop

    const-wide v1, 0xff151515L

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    const/4 v11, 0x0

    invoke-static {v11, v11}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v1

    invoke-static {v1, v14}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v6

    invoke-static {v12, v12}, Landroidx/compose/ui/geometry/CornerRadiusKt;->CornerRadius(FF)J

    move-result-wide v8

    const/16 v16, 0xf0

    const/16 v17, 0x0

    const/4 v10, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v1, p1

    move/from16 v11, v18

    move/from16 v22, v12

    move-object/from16 v12, v19

    move/from16 v18, v13

    move/from16 v13, v20

    move/from16 v23, v14

    move/from16 v14, v16

    move-object/from16 v15, v17

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    const/high16 v1, -0x3d900000    # -60.0f

    move/from16 v16, v1

    :goto_0
    const/high16 v17, 0x40c00000    # 6.0f

    cmpg-float v1, v16, v17

    const/16 v19, 0x1

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    if-gtz v1, :cond_3

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v1

    invoke-static/range {v16 .. v16}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$frac(F)F

    move-result v2

    mul-float v14, v1, v2

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    move/from16 v19, v20

    :goto_1
    nop

    if-eqz v19, :cond_1

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v1

    goto :goto_2

    :cond_1
    const v1, 0x33ffffff

    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v1

    :goto_2
    move-wide v2, v1

    const/4 v13, 0x0

    invoke-static {v14, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    move/from16 v12, v23

    invoke-static {v14, v12}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    if-eqz v19, :cond_2

    const v1, 0x3fe66666    # 1.8f

    move v8, v1

    goto :goto_3

    :cond_2
    move v8, v15

    :goto_3
    const/16 v15, 0x1f0

    const/16 v20, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v1, p1

    move/from16 v24, v12

    move-object/from16 v12, v21

    move/from16 v13, v23

    move/from16 v21, v14

    move v14, v15

    move-object/from16 v15, v20

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    add-float v16, v16, v17

    move/from16 v23, v24

    goto :goto_0

    :cond_3
    move/from16 v24, v23

    iget v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$db:F

    const/high16 v2, -0x3d120000    # -119.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v1

    iget v2, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$db:F

    invoke-static {v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$frac(F)F

    move-result v2

    mul-float v14, v1, v2

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, v14, v1

    if-lez v1, :cond_4

    nop

    invoke-static {}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$getBAR_BRUSH$p()Landroidx/compose/ui/graphics/Brush;

    move-result-object v2

    const/4 v13, 0x0

    invoke-static {v13, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v3

    move/from16 v12, v24

    invoke-static {v14, v12}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v5

    move/from16 v11, v22

    invoke-static {v11, v11}, Landroidx/compose/ui/geometry/CornerRadiusKt;->CornerRadius(FF)J

    move-result-wide v7

    const/16 v17, 0xf0

    const/16 v21, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v1, p1

    move/from16 v24, v11

    move-object/from16 v11, v22

    move/from16 v25, v12

    move/from16 v12, v23

    move/from16 v13, v17

    move/from16 v17, v14

    move-object/from16 v14, v21

    invoke-static/range {v1 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-ZuiqVtQ$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Brush;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_4

    :cond_4
    move/from16 v17, v14

    move/from16 v25, v24

    move/from16 v24, v22

    goto :goto_4

    :cond_5
    move/from16 v25, v24

    move/from16 v24, v22

    :goto_4
    iget v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$hold:F

    const/high16 v2, -0x3d940000    # -59.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_7

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v1

    iget v2, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$hold:F

    invoke-static {v2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$frac(F)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v2

    sub-float/2addr v2, v15

    invoke-static {v1, v15, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v15

    nop

    iget v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$hold:F

    const/4 v14, 0x0

    cmpl-float v1, v1, v14

    if-lez v1, :cond_6

    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getDanger-0d7_KjU()J

    move-result-wide v1

    goto :goto_5

    :cond_6
    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getText-0d7_KjU()J

    move-result-wide v1

    :goto_5
    move-wide v2, v1

    invoke-static {v15, v14}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    move/from16 v13, v25

    invoke-static {v15, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    nop

    const/16 v17, 0x1f0

    const/16 v21, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v22, 0x0

    move-object/from16 v1, p1

    move/from16 v23, v13

    move/from16 v13, v22

    move/from16 v14, v17

    move/from16 v17, v15

    move-object/from16 v15, v21

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_6

    :cond_7
    move/from16 v23, v25

    :goto_6
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Integer;

    const/16 v2, -0x30

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v20

    const/16 v2, -0x24

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v19

    const/16 v2, -0x18

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v18

    const/16 v2, -0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v2, 0x4

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$MeterBar$2;->$paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    const/4 v8, 0x0

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v11

    invoke-interface {v11}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v11

    invoke-static {v11}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v11

    nop

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v12

    invoke-static {v12, v13}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v12

    int-to-float v13, v7

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$frac(F)F

    move-result v13

    mul-float/2addr v12, v13

    const/high16 v13, 0x40000000    # 2.0f

    div-float v13, v10, v13

    sub-float/2addr v12, v13

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v13

    invoke-static {v13, v14}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v13

    sub-float/2addr v13, v10

    const/4 v14, 0x0

    invoke-static {v12, v14, v13}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v12

    const/16 v13, 0x9

    invoke-static {v13}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v14

    move-object/from16 v13, p1

    invoke-interface {v13, v14, v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx--R2X_6o(J)F

    move-result v14

    add-float v14, v23, v14

    nop

    invoke-virtual {v11, v9, v12, v14, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    nop

    nop

    goto :goto_7

    :cond_8
    move-object/from16 v13, p1

    return-void
.end method
