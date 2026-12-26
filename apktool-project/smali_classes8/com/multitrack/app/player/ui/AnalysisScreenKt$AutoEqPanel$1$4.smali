.class final Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;
.super Lkotlin/jvm/internal/Lambda;
.source "AnalysisScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/AnalysisScreenKt;->AutoEqPanel([FZFLandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nAnalysisScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AnalysisScreen.kt\ncom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,830:1\n154#2:831\n154#2:832\n154#2:833\n154#2:834\n*S KotlinDebug\n*F\n+ 1 AnalysisScreen.kt\ncom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4\n*L\n688#1:831\n689#1:832\n690#1:833\n726#1:834\n*E\n"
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
.field final synthetic $eq:[F

.field final synthetic $on:Z

.field final synthetic $scalePaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>([FZLandroid/graphics/Paint;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->$eq:[F

    iput-boolean p2, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->$on:Z

    iput-object p3, p0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->$scalePaint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x11

    const/4 v2, 0x0

    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v14

    const/4 v1, 0x2

    const/4 v2, 0x0

    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v16

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    invoke-interface {v15, v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v2

    sub-float v13, v1, v2

    add-float v1, v16, v13

    const/high16 v17, 0x40000000    # 2.0f

    div-float v12, v1, v17

    sub-float v1, v13, v16

    div-float v18, v1, v17

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v1

    sub-float v19, v1, v14

    const/high16 v1, 0x41200000    # 10.0f

    div-float v20, v19, v1

    const v1, 0x3f051eb8    # 0.52f

    mul-float v11, v20, v1

    const/high16 v10, 0x40c00000    # 6.0f

    nop

    const v1, 0x66ffffff

    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v2

    invoke-static {v14, v12}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v1

    invoke-static {v1, v12}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    nop

    nop

    sget-object v1, Landroidx/compose/ui/graphics/PathEffect;->Companion:Landroidx/compose/ui/graphics/PathEffect$Companion;

    const/4 v8, 0x2

    new-array v9, v8, [F

    fill-array-data v9, :array_0

    move/from16 v21, v10

    const/4 v10, 0x0

    const/4 v15, 0x0

    invoke-static {v1, v9, v15, v8, v10}, Landroidx/compose/ui/graphics/PathEffect$Companion;->dashPathEffect$default(Landroidx/compose/ui/graphics/PathEffect$Companion;[FFILjava/lang/Object;)Landroidx/compose/ui/graphics/PathEffect;

    move-result-object v10

    const/16 v22, 0x1d0

    const/16 v23, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v1, p1

    move/from16 v27, v21

    move/from16 v28, v11

    move/from16 v11, v24

    move/from16 v29, v12

    move-object/from16 v12, v25

    move/from16 v30, v13

    move/from16 v13, v26

    move/from16 v21, v14

    move/from16 v14, v22

    move-object/from16 v15, v23

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v1

    invoke-static {v1}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v1

    iget-object v2, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->$scalePaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x7

    invoke-static {v4}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v5

    move-object/from16 v15, p1

    invoke-interface {v15, v5, v6}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx--R2X_6o(J)F

    move-result v5

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v6

    add-float v5, v16, v5

    const-string v6, "+6"

    const/4 v14, 0x0

    invoke-virtual {v1, v6, v14, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-static {v4}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v4

    invoke-interface {v15, v4, v5}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx--R2X_6o(J)F

    move-result v4

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v5

    move/from16 v13, v29

    add-float v12, v13, v4

    const-string v4, " 0"

    invoke-virtual {v1, v4, v14, v12, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "\u22126"

    move/from16 v12, v30

    invoke-virtual {v1, v4, v14, v12, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    nop

    nop

    const/4 v1, 0x0

    move v11, v1

    :goto_0
    const/16 v1, 0xa

    if-ge v11, v1, :cond_5

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->$eq:[F

    aget v1, v1, v11

    move/from16 v10, v27

    neg-float v2, v10

    invoke-static {v1, v2, v10}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v22

    int-to-float v1, v11

    mul-float v1, v1, v20

    add-float v1, v21, v1

    div-float v2, v20, v17

    add-float v23, v1, v2

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3d4ccccd    # 0.05f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    nop

    iget-boolean v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->$on:Z

    if-eqz v1, :cond_0

    const-wide v1, 0xff5a5a5aL

    goto :goto_1

    :cond_0
    const-wide v1, 0xff2e2e2eL

    :goto_1
    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    move-wide v2, v1

    move/from16 v9, v28

    div-float v1, v9, v17

    sub-float v1, v23, v1

    invoke-static {v1, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    div-float v1, v9, v17

    add-float v1, v23, v1

    invoke-static {v1, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    nop

    const/16 v24, 0x1f0

    const/16 v25, 0x0

    const/high16 v8, 0x3fc00000    # 1.5f

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v1, p1

    move/from16 v32, v9

    move/from16 v9, v26

    move/from16 v26, v10

    move-object/from16 v10, v27

    move/from16 v27, v11

    move/from16 v11, v28

    move/from16 v28, v12

    move-object/from16 v12, v29

    move/from16 v29, v13

    move/from16 v13, v30

    move/from16 v30, v14

    move/from16 v14, v24

    move-object v0, v15

    move-object/from16 v15, v25

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    move-object/from16 v0, p0

    goto/16 :goto_6

    :cond_1
    move/from16 v26, v10

    move/from16 v27, v11

    move/from16 v29, v13

    move/from16 v30, v14

    move-object v0, v15

    move/from16 v32, v28

    move/from16 v28, v12

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->abs(F)F

    move-result v1

    div-float v1, v1, v26

    const/4 v2, 0x2

    const/4 v3, 0x0

    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    invoke-interface {v0, v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v2

    sub-float v2, v18, v2

    mul-float v15, v1, v2

    cmpl-float v1, v22, v30

    if-ltz v1, :cond_2

    sub-float v12, v29, v15

    goto :goto_2

    :cond_2
    move/from16 v12, v29

    :goto_2
    move v14, v12

    nop

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AutoEqPanel$1$4;->$on:Z

    if-nez v1, :cond_3

    const-wide v1, 0xff3a3a3aL

    :goto_3
    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    :goto_4
    move-wide v2, v1

    goto :goto_5

    :cond_3
    cmpl-float v1, v22, v30

    if-ltz v1, :cond_4

    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getAccent-0d7_KjU()J

    move-result-wide v1

    goto :goto_4

    :cond_4
    const-wide v1, 0xff5aa9e6L

    goto :goto_3

    :goto_5
    move/from16 v13, v32

    div-float v11, v13, v17

    sub-float v1, v23, v11

    invoke-static {v1, v14}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    invoke-static {v13, v15}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v6

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, v1}, Landroidx/compose/ui/geometry/CornerRadiusKt;->CornerRadius(FF)J

    move-result-wide v8

    const/16 v24, 0xf0

    const/16 v25, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v31, 0x0

    move-object/from16 v1, p1

    move/from16 v13, v31

    move/from16 v31, v14

    move/from16 v14, v24

    move/from16 v24, v15

    move-object/from16 v15, v25

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    :goto_6
    add-int/lit8 v11, v27, 0x1

    move-object/from16 v15, p1

    move/from16 v27, v26

    move/from16 v12, v28

    move/from16 v13, v29

    move/from16 v14, v30

    move/from16 v28, v32

    goto/16 :goto_0

    :cond_5
    return-void

    nop

    :array_0
    .array-data 4
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
    .end array-data
.end method
