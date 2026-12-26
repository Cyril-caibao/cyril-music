.class final Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;
.super Lkotlin/jvm/internal/Lambda;
.source "EqEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EqEditorKt;->EqCanvas([FFFLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3$WhenMappings;
    }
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
    value = "SMAP\nEqEditor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EqEditor.kt\ncom/multitrack/app/ui/EqEditorKt$EqCanvas$3\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,753:1\n12524#2,2:754\n288#3,2:756\n*S KotlinDebug\n*F\n+ 1 EqEditor.kt\ncom/multitrack/app/ui/EqEditorKt$EqCanvas$3\n*L\n470#1:754,2\n646#1:756,2\n*E\n"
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
.field final synthetic $bands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/audio/EqBand;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $density:F

.field final synthetic $levelDbL:F

.field final synthetic $levelDbR:F

.field final synthetic $qOffset:F

.field final synthetic $selectedId:I

.field final synthetic $spectrum:[F


# direct methods
.method constructor <init>([FLjava/util/List;IFFFF)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F",
            "Ljava/util/List<",
            "Lcom/multitrack/app/audio/EqBand;",
            ">;IFFFF)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$spectrum:[F

    iput-object p2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$bands:Ljava/util/List;

    iput p3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$selectedId:I

    iput p4, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    iput p5, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$qOffset:F

    iput p6, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$levelDbL:F

    iput p7, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$levelDbR:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 66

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

    move-result v2

    invoke-static {v1, v2}, Lcom/multitrack/app/ui/EqEditorKt;->access$plotOf(FF)Lcom/multitrack/app/ui/Plot;

    move-result-object v1

    sget-object v14, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    nop

    sget-object v2, Landroidx/compose/ui/graphics/Brush;->Companion:Landroidx/compose/ui/graphics/Brush$Companion;

    const/4 v13, 0x2

    new-array v3, v13, [Landroidx/compose/ui/graphics/Color;

    const v4, 0x1a455468

    invoke-static {v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    const/16 v17, 0x0

    aput-object v4, v3, v17

    invoke-static/range {v17 .. v17}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    const/4 v12, 0x1

    aput-object v4, v3, v12

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v6

    const v7, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v6

    const v7, 0x3f59999a    # 0.85f

    mul-float/2addr v6, v7

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/Brush$Companion;->radialGradient-P_Vx-Ks$default(Landroidx/compose/ui/graphics/Brush$Companion;Ljava/util/List;JFIILjava/lang/Object;)Landroidx/compose/ui/graphics/Brush;

    move-result-object v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v4

    invoke-static {v2, v4}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v6

    invoke-static {v2, v6}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v6

    const/16 v16, 0x78

    const/16 v18, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p1

    move/from16 v12, v16

    move-object/from16 v13, v18

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-AsUm42w$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Brush;JJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    const/4 v2, 0x0

    const/high16 v3, 0x41a00000    # 20.0f

    move/from16 v18, v2

    move v13, v3

    :goto_0
    const v2, 0x469c4200    # 20001.0f

    cmpg-float v2, v13, v2

    const v21, 0x3f8ccccd    # 1.1f

    const/high16 v12, 0x41a00000    # 20.0f

    const/high16 v11, 0x3f800000    # 1.0f

    if-gtz v2, :cond_3

    invoke-virtual {v1, v13}, Lcom/multitrack/app/ui/Plot;->x(F)F

    move-result v10

    rem-int/lit8 v2, v18, 0x3

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    move/from16 v2, v17

    :goto_1
    move/from16 v22, v2

    nop

    if-eqz v22, :cond_1

    invoke-static {}, Lcom/multitrack/app/ui/EqEditorKt;->access$getGRID_MAJOR$p()J

    move-result-wide v2

    goto :goto_2

    :cond_1
    invoke-static {}, Lcom/multitrack/app/ui/EqEditorKt;->access$getGRID_MINOR$p()J

    move-result-wide v2

    :goto_2
    move-wide v3, v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v2

    invoke-static {v10, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v7

    add-float/2addr v2, v7

    invoke-static {v10, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v7

    if-eqz v22, :cond_2

    move/from16 v9, v21

    goto :goto_3

    :cond_2
    move v9, v11

    :goto_3
    const/16 v16, 0x1f0

    const/16 v21, 0x0

    const/4 v11, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v2, p1

    move/from16 v27, v10

    move v10, v11

    move-object/from16 v11, v23

    move/from16 v12, v24

    move/from16 v23, v13

    move-object/from16 v13, v25

    move-object/from16 v29, v14

    move/from16 v14, v26

    move/from16 v15, v16

    move-object/from16 v16, v21

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    add-int/lit8 v2, v18, 0x1

    const/high16 v15, 0x41a00000    # 20.0f

    float-to-double v3, v15

    int-to-double v5, v2

    const-wide/high16 v7, 0x4008000000000000L    # 3.0

    div-double/2addr v5, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    mul-double/2addr v3, v5

    double-to-float v13, v3

    move-object/from16 v15, p1

    move/from16 v18, v2

    move-object/from16 v14, v29

    goto/16 :goto_0

    :cond_3
    move v15, v12

    move/from16 v23, v13

    move-object/from16 v29, v14

    const/16 v2, 0xa

    const/16 v14, 0xa

    const/16 v13, -0xa

    const/4 v3, -0x2

    invoke-static {v14, v13, v3}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v12

    if-gt v12, v2, :cond_9

    move v10, v2

    :goto_4
    int-to-float v2, v10

    invoke-virtual {v1, v2}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v9

    rem-int/lit8 v2, v10, 0x4

    if-nez v2, :cond_4

    const/4 v2, 0x1

    goto :goto_5

    :cond_4
    move/from16 v2, v17

    :goto_5
    move/from16 v22, v2

    nop

    if-nez v10, :cond_5

    const-wide v2, 0xff4e5866L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    :goto_6
    move-wide v3, v2

    goto :goto_7

    :cond_5
    if-eqz v22, :cond_6

    invoke-static {}, Lcom/multitrack/app/ui/EqEditorKt;->access$getGRID_MAJOR$p()J

    move-result-wide v2

    goto :goto_6

    :cond_6
    invoke-static {}, Lcom/multitrack/app/ui/EqEditorKt;->access$getGRID_MINOR$p()J

    move-result-wide v2

    goto :goto_6

    :goto_7
    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    invoke-static {v2, v9}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v7

    add-float/2addr v2, v7

    invoke-static {v2, v9}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v7

    if-nez v10, :cond_7

    const v2, 0x3fd9999a    # 1.7f

    move/from16 v16, v2

    goto :goto_8

    :cond_7
    if-eqz v22, :cond_8

    move/from16 v16, v21

    goto :goto_8

    :cond_8
    move/from16 v16, v11

    :goto_8
    const/16 v24, 0x1f0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v2, p1

    move/from16 v32, v9

    move/from16 v9, v16

    move/from16 v33, v10

    move/from16 v10, v26

    move-object/from16 v11, v27

    move/from16 v35, v12

    move/from16 v12, v28

    move-object/from16 v13, v30

    move/from16 v14, v31

    move/from16 v26, v15

    move/from16 v15, v24

    move-object/from16 v16, v25

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    move/from16 v3, v33

    move/from16 v2, v35

    if-eq v3, v2, :cond_a

    add-int/lit8 v10, v3, -0x2

    move v12, v2

    move/from16 v15, v26

    const/high16 v11, 0x3f800000    # 1.0f

    const/16 v13, -0xa

    const/16 v14, 0xa

    goto/16 :goto_4

    :cond_9
    move/from16 v26, v15

    :cond_a
    sget-object v2, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v2}, Lcom/multitrack/app/audio/ProQ;->getAnalyzerOn()Z

    move-result v2

    const/4 v15, 0x0

    if-eqz v2, :cond_10

    iget-object v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$spectrum:[F

    const/4 v3, 0x0

    array-length v4, v2

    move/from16 v5, v17

    :goto_9
    if-ge v5, v4, :cond_d

    aget v6, v2, v5

    move v7, v6

    const/4 v8, 0x0

    cmpl-float v9, v7, v15

    if-lez v9, :cond_b

    const/4 v12, 0x1

    goto :goto_a

    :cond_b
    move/from16 v12, v17

    :goto_a
    if-eqz v12, :cond_c

    const/4 v12, 0x1

    goto :goto_b

    :cond_c
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_d
    move/from16 v12, v17

    :goto_b
    if-eqz v12, :cond_10

    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v14

    const/4 v2, 0x0

    iget-object v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$spectrum:[F

    array-length v3, v3

    :goto_c
    if-ge v2, v3, :cond_f

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v5

    int-to-float v6, v2

    iget-object v7, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$spectrum:[F

    array-length v7, v7

    const/4 v13, 0x1

    sub-int/2addr v7, v13

    int-to-float v7, v7

    div-float/2addr v6, v7

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v6

    iget-object v7, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$spectrum:[F

    aget v7, v7, v2

    const v8, 0x3f70a3d7    # 0.94f

    mul-float/2addr v7, v8

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v11, v12, v7

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    if-nez v2, :cond_e

    invoke-interface {v14, v4, v5}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    goto :goto_d

    :cond_e
    invoke-interface {v14, v4, v5}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    :goto_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_f
    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v8

    move-object v9, v8

    const/4 v10, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-wide/16 v4, 0x0

    move-object v2, v9

    move-object v3, v14

    invoke-static/range {v2 .. v7}, Landroidx/compose/ui/graphics/Path;->addPath-Uv8p0NA$default(Landroidx/compose/ui/graphics/Path;Landroidx/compose/ui/graphics/Path;JILjava/lang/Object;)V

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v4

    add-float/2addr v3, v4

    invoke-interface {v9, v2, v3}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v4

    add-float/2addr v3, v4

    invoke-interface {v9, v2, v3}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    invoke-interface {v9}, Landroidx/compose/ui/graphics/Path;->close()V

    nop

    move-object v3, v8

    nop

    nop

    sget-object v38, Landroidx/compose/ui/graphics/Brush;->Companion:Landroidx/compose/ui/graphics/Brush$Companion;

    const/4 v11, 0x2

    new-array v2, v11, [Landroidx/compose/ui/graphics/Color;

    const v4, 0x447c8a9c

    invoke-static {v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    aput-object v4, v2, v17

    const v4, 0xa7c8a9c

    invoke-static {v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    aput-object v4, v2, v13

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v39

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v40

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v4

    add-float v41, v2, v4

    const/16 v43, 0x8

    const/16 v44, 0x0

    const/16 v42, 0x0

    invoke-static/range {v38 .. v44}, Landroidx/compose/ui/graphics/Brush$Companion;->verticalGradient-8A-3gB4$default(Landroidx/compose/ui/graphics/Brush$Companion;Ljava/util/List;FFIILjava/lang/Object;)Landroidx/compose/ui/graphics/Brush;

    move-result-object v4

    nop

    sget-object v2, Landroidx/compose/ui/graphics/drawscope/Fill;->INSTANCE:Landroidx/compose/ui/graphics/drawscope/Fill;

    move-object v6, v2

    check-cast v6, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v9, 0x34

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v10}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-GBMwjPU$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;Landroidx/compose/ui/graphics/Brush;FLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    const-wide v4, 0x8f9ca9b8L

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v6

    new-instance v2, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/16 v44, 0x1e

    const/16 v45, 0x0

    const v39, 0x3f8ccccd    # 1.1f

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v43, 0x0

    move-object/from16 v38, v2

    invoke-direct/range {v38 .. v45}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v9, v2

    check-cast v9, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v2, 0x34

    const/16 v16, 0x0

    const/4 v8, 0x0

    const/16 v19, 0x0

    move-object/from16 v4, p1

    move-object v5, v14

    move-object/from16 v20, v14

    move v14, v11

    move/from16 v11, v19

    move v14, v12

    move v12, v2

    move v2, v13

    move-object/from16 v13, v16

    invoke-static/range {v4 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_e

    :cond_10
    const/4 v2, 0x1

    const/high16 v14, 0x3f800000    # 1.0f

    :goto_e
    iget-object v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$bands:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_f
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/high16 v16, 0x41080000    # 8.5f

    const/high16 v21, 0x40c00000    # 6.0f

    const/high16 v22, 0x40200000    # 2.5f

    const/high16 v24, 0x40e00000    # 7.0f

    const/4 v13, 0x0

    const/high16 v25, 0x40000000    # 2.0f

    const/high16 v27, 0x40800000    # 4.0f

    if-eqz v3, :cond_20

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v28, v3

    check-cast v28, Lcom/multitrack/app/audio/EqBand;

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getColor()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v30

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v3

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$selectedId:I

    if-ne v3, v4, :cond_11

    move v12, v2

    goto :goto_10

    :cond_11
    move/from16 v12, v17

    :goto_10
    move/from16 v32, v12

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getEnabled()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v3

    float-to-int v3, v3

    const/16 v4, 0x50

    const/16 v5, 0x190

    invoke-static {v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v12

    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v11

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v12, :cond_13

    int-to-float v4, v3

    add-int/lit8 v5, v12, -0x1

    int-to-float v5, v5

    div-float v33, v4, v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v5

    mul-float v5, v5, v33

    add-float v10, v4, v5

    sget-object v4, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-static/range {v33 .. v33}, Lcom/multitrack/app/ui/EqEditorKt;->access$fracToFreq(F)F

    move-result v5

    float-to-double v6, v5

    const/4 v9, 0x4

    const/16 v34, 0x0

    const/4 v8, 0x0

    move-object/from16 v5, v28

    move v2, v10

    move-object/from16 v10, v34

    invoke-static/range {v4 .. v10}, Lcom/multitrack/app/audio/ProQ;->bandMagnitudeDb$default(Lcom/multitrack/app/audio/ProQ;Lcom/multitrack/app/audio/EqBand;DIILjava/lang/Object;)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v1, v4}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v4

    if-nez v3, :cond_12

    invoke-interface {v11, v2, v4}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    goto :goto_12

    :cond_12
    invoke-interface {v11, v2, v4}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    :goto_12
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x1

    goto :goto_11

    :cond_13
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v2

    move-object v9, v2

    const/4 v10, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const-wide/16 v5, 0x0

    move-object v3, v9

    move-object v4, v11

    invoke-static/range {v3 .. v8}, Landroidx/compose/ui/graphics/Path;->addPath-Uv8p0NA$default(Landroidx/compose/ui/graphics/Path;Landroidx/compose/ui/graphics/Path;JILjava/lang/Object;)V

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v4

    add-float/2addr v3, v4

    invoke-virtual {v1, v15}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v4

    invoke-interface {v9, v3, v4}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v3

    invoke-virtual {v1, v15}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v4

    invoke-interface {v9, v3, v4}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    invoke-interface {v9}, Landroidx/compose/ui/graphics/Path;->close()V

    nop

    move-object v3, v2

    if-eqz v32, :cond_14

    const v2, 0x3e99999a    # 0.3f

    goto :goto_13

    :cond_14
    const v2, 0x3e2e147b    # 0.17f

    :goto_13
    move v7, v2

    const/16 v2, 0xe

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide/from16 v5, v30

    move-object/from16 v33, v11

    move v11, v2

    move/from16 v34, v12

    move-object v12, v4

    invoke-static/range {v5 .. v12}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v4

    sget-object v2, Landroidx/compose/ui/graphics/drawscope/Fill;->INSTANCE:Landroidx/compose/ui/graphics/drawscope/Fill;

    move-object v7, v2

    check-cast v7, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v10, 0x34

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x1

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v11}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    if-eqz v32, :cond_15

    const v2, 0x3ee66666    # 0.45f

    goto :goto_14

    :cond_15
    const v2, 0x3e6147ae    # 0.22f

    :goto_14
    move v7, v2

    const/16 v11, 0xe

    const/4 v2, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide/from16 v5, v30

    move v4, v12

    move-object v12, v2

    invoke-static/range {v5 .. v12}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v6

    new-instance v2, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/16 v44, 0x1e

    const/16 v45, 0x0

    const/high16 v39, 0x40e00000    # 7.0f

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v38, v2

    invoke-direct/range {v38 .. v45}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v9, v2

    check-cast v9, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v12, 0x34

    const/4 v2, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move v5, v4

    move-object/from16 v4, p1

    move v15, v5

    move-object/from16 v5, v33

    move-object v13, v2

    invoke-static/range {v4 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    if-eqz v32, :cond_16

    move-wide/from16 v6, v30

    goto :goto_15

    :cond_16
    const/16 v11, 0xe

    const/4 v12, 0x0

    const v7, 0x3f666666    # 0.9f

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide/from16 v5, v30

    invoke-static/range {v5 .. v12}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v4

    move-wide v6, v4

    :goto_15
    new-instance v2, Landroidx/compose/ui/graphics/drawscope/Stroke;

    if-eqz v32, :cond_17

    const v4, 0x4019999a    # 2.4f

    goto :goto_16

    :cond_17
    const v4, 0x3ff33333    # 1.9f

    :goto_16
    move/from16 v39, v4

    const/16 v44, 0x1e

    const/16 v45, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v38, v2

    invoke-direct/range {v38 .. v45}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v9, v2

    check-cast v9, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v12, 0x34

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v4, p1

    move-object/from16 v5, v33

    invoke-static/range {v4 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_17

    :cond_18
    move v15, v2

    :goto_17
    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getFreq()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/multitrack/app/ui/Plot;->x(F)F

    move-result v13

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v2

    sget-object v3, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lcom/multitrack/app/audio/EqType;->ordinal()I

    move-result v2

    aget v2, v3, v2

    packed-switch v2, :pswitch_data_0

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v2

    goto :goto_18

    :pswitch_0
    const/4 v2, 0x0

    goto :goto_18

    :pswitch_1
    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v2

    div-float v2, v2, v25

    :goto_18
    move v3, v2

    invoke-virtual {v1, v3}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v4

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    if-eqz v32, :cond_19

    mul-float v2, v2, v16

    goto :goto_19

    :cond_19
    mul-float v2, v2, v21

    :goto_19
    move/from16 v25, v2

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getEnabled()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/16 v11, 0xe

    const/4 v12, 0x0

    const v7, 0x3e99999a    # 0.3f

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide/from16 v5, v30

    invoke-static/range {v5 .. v12}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v5

    const/high16 v2, 0x40a00000    # 5.0f

    iget v7, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v7, v2

    add-float v7, v25, v7

    invoke-static {v13, v4}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v8

    const/16 v12, 0x78

    const/16 v16, 0x0

    const/4 v11, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v2, p1

    move/from16 v38, v3

    move v14, v4

    move-wide v3, v5

    move v5, v7

    move-wide v6, v8

    move v8, v10

    move-object v9, v11

    move-object/from16 v10, v33

    move/from16 v11, v34

    move v15, v13

    move-object/from16 v13, v16

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_1a

    :cond_1a
    move/from16 v38, v3

    move v14, v4

    move v15, v13

    :goto_1a
    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getEnabled()Z

    move-result v2

    if-eqz v2, :cond_1b

    move-wide/from16 v3, v30

    goto :goto_1b

    :cond_1b
    const/16 v11, 0xe

    const/4 v12, 0x0

    const v7, 0x3e99999a    # 0.3f

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide/from16 v5, v30

    invoke-static/range {v5 .. v12}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v2

    move-wide v3, v2

    :goto_1b
    invoke-static {v15, v14}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    const/16 v12, 0x78

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p1

    move/from16 v5, v25

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    nop

    if-eqz v32, :cond_1c

    sget-object v2, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    goto :goto_1c

    :cond_1c
    const-wide v2, 0xff0e1116L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    :goto_1c
    move-wide v3, v2

    invoke-static {v15, v14}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    nop

    new-instance v2, Landroidx/compose/ui/graphics/drawscope/Stroke;

    if-eqz v32, :cond_1d

    const v5, 0x4019999a    # 2.4f

    goto :goto_1d

    :cond_1d
    const v5, 0x3f99999a    # 1.2f

    :goto_1d
    iget v8, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v8, v5

    move/from16 v47, v8

    const/16 v52, 0x1e

    const/16 v53, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    move-object/from16 v46, v2

    invoke-direct/range {v46 .. v53}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v9, v2

    check-cast v9, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v12, 0x68

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p1

    move/from16 v5, v25

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    if-eqz v32, :cond_1e

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/audio/EqType;->getUsesGain()Z

    move-result v2

    if-eqz v2, :cond_1e

    const-wide v2, 0xff0f1216L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    const v2, 0x40933333    # 4.6f

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v5, v2

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$qOffset:F

    add-float v13, v15, v2

    invoke-static {v13, v14}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    const/16 v12, 0x78

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    const-wide v2, 0xffcad3dfL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    const v2, 0x40933333    # 4.6f

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v5, v2

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$qOffset:F

    add-float v13, v15, v2

    invoke-static {v13, v14}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v6

    new-instance v2, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const v8, 0x3fa66666    # 1.3f

    iget v9, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v47, v9, v8

    const/16 v52, 0x1e

    const/16 v53, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    move-object/from16 v46, v2

    invoke-direct/range {v46 .. v53}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v9, v2

    check-cast v9, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v12, 0x68

    const/4 v13, 0x0

    const/4 v8, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    :cond_1e
    if-nez v32, :cond_1f

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getEnabled()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/audio/EqType;->getUsesGain()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v2

    invoke-static {v2}, Lcom/multitrack/app/ui/EqEditorKt;->access$fmtDb(F)Ljava/lang/String;

    move-result-object v13

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    move-object v4, v2

    const/4 v5, 0x0

    const/4 v12, 0x1

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v3, v6

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    move-object/from16 v3, v29

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    nop

    nop

    invoke-virtual/range {v28 .. v28}, Lcom/multitrack/app/audio/EqBand;->getColor()J

    move-result-wide v5

    long-to-int v2, v5

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v29

    add-float v2, v15, v25

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v5, v5, v27

    add-float/2addr v2, v5

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v5, v5, v24

    sub-float v24, v14, v5

    nop

    const/16 v11, 0xe

    const/16 v16, 0x0

    const v7, 0x3e23d70a    # 0.16f

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide/from16 v5, v30

    move/from16 v27, v12

    move-object/from16 v12, v16

    invoke-static/range {v5 .. v12}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v5

    const/high16 v7, 0x40400000    # 3.0f

    iget v8, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v8, v7

    sub-float v7, v2, v8

    iget v8, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    const/high16 v16, 0x3f800000    # 1.0f

    mul-float v8, v8, v16

    sub-float v8, v24, v8

    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v7

    iget v9, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v9, v9, v21

    add-float v9, v29, v9

    const/high16 v10, 0x41380000    # 11.5f

    iget v11, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v11, v10

    invoke-static {v9, v11}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v9

    iget v11, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v11, v11, v22

    move-object/from16 v33, v13

    move/from16 v19, v14

    const/4 v12, 0x0

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static {v11, v14, v13, v12}, Landroidx/compose/ui/geometry/CornerRadiusKt;->CornerRadius$default(FFILjava/lang/Object;)J

    move-result-wide v11

    const/16 v21, 0xf0

    const/16 v22, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    move/from16 v54, v2

    move-object/from16 v2, p1

    move-object/from16 v55, v3

    move-object/from16 v56, v4

    move-wide v3, v5

    move-wide v5, v7

    move-wide v7, v9

    move-wide v9, v11

    move-object/from16 v11, v34

    move/from16 v12, v35

    move-object/from16 v57, v33

    move/from16 v33, v13

    move-object/from16 v13, v39

    move/from16 v16, v14

    move/from16 v14, v40

    move/from16 v27, v15

    move/from16 v15, v21

    move-object/from16 v16, v22

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    const/high16 v3, 0x41000000    # 8.0f

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v4, v3

    add-float v4, v24, v4

    move/from16 v6, v54

    move-object/from16 v5, v56

    move-object/from16 v3, v57

    invoke-virtual {v2, v3, v6, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move-object/from16 v29, v55

    const/4 v2, 0x1

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    goto/16 :goto_f

    :cond_1f
    move/from16 v19, v14

    move/from16 v27, v15

    move-object/from16 v55, v29

    const/4 v2, 0x1

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    goto/16 :goto_f

    :cond_20
    move-object v12, v13

    move-object/from16 v55, v29

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    move-object v4, v2

    const/4 v5, 0x0

    const/4 v15, 0x1

    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v6, -0x365dd9

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v19, 0x41100000    # 9.0f

    mul-float v3, v3, v19

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    move-object/from16 v14, v55

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    nop

    move-object v13, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v4

    add-float/2addr v3, v4

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v4, v4, v27

    sub-float/2addr v3, v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    iget v6, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    const-string v5, "+10 dB"

    invoke-virtual {v2, v5, v3, v4, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    move-object v4, v2

    const/4 v5, 0x0

    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    mul-float v3, v3, v16

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    nop

    move-object v11, v2

    const/16 v2, 0xa

    const/4 v3, -0x4

    const/16 v4, -0xa

    const/16 v10, 0xa

    invoke-static {v10, v4, v3}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v9

    if-gt v9, v2, :cond_24

    move v7, v2

    :goto_1e
    nop

    if-lez v7, :cond_21

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1f

    :cond_21
    if-nez v7, :cond_22

    const-string v2, "0"

    goto :goto_1f

    :cond_22
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_1f
    move-object v8, v2

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v11}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    move-object v3, v2

    const/4 v4, 0x0

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-nez v7, :cond_23

    const v5, -0x493f33

    goto :goto_20

    :cond_23
    invoke-static {}, Lcom/multitrack/app/ui/EqEditorKt;->access$getAXIS_DIM$p()J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v5

    :goto_20
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    nop

    move-object v5, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v3

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v4, v4, v21

    sub-float/2addr v3, v4

    int-to-float v4, v7

    invoke-virtual {v1, v4}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v4

    const/high16 v6, 0x40400000    # 3.0f

    iget v10, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v10, v6

    add-float/2addr v4, v10

    invoke-virtual {v2, v8, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    nop

    const-wide v2, 0xff48515eL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    const/high16 v6, 0x40600000    # 3.5f

    iget v10, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v10, v6

    sub-float/2addr v2, v10

    int-to-float v6, v7

    invoke-virtual {v1, v6}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v6

    invoke-static {v2, v6}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v28

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    int-to-float v6, v7

    invoke-virtual {v1, v6}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v6

    invoke-static {v2, v6}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v30

    nop

    const/16 v16, 0x1f0

    const/16 v20, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v2, p1

    move-object/from16 v38, v5

    move-wide/from16 v5, v28

    move/from16 v58, v7

    move-object/from16 v28, v8

    move-wide/from16 v7, v30

    move/from16 v59, v9

    move v9, v10

    move/from16 v10, v32

    move-object/from16 v60, v11

    move-object/from16 v11, v33

    move/from16 v12, v34

    move-object/from16 v29, v13

    move-object/from16 v13, v35

    move-object/from16 v30, v14

    move/from16 v14, v36

    move/from16 v15, v16

    move-object/from16 v16, v20

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    move/from16 v3, v58

    move/from16 v2, v59

    if-eq v3, v2, :cond_25

    add-int/lit8 v7, v3, -0x4

    move v9, v2

    move-object/from16 v13, v29

    move-object/from16 v14, v30

    move-object/from16 v11, v60

    const/16 v10, 0xa

    const/4 v12, 0x0

    const/4 v15, 0x1

    goto/16 :goto_1e

    :cond_24
    move-object/from16 v60, v11

    move-object/from16 v29, v13

    move-object/from16 v30, v14

    :cond_25
    const/16 v2, 0xa

    new-array v2, v2, [Ljava/lang/Float;

    invoke-static/range {v26 .. v26}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v17

    const/high16 v3, 0x42480000    # 50.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v15, 0x1

    aput-object v3, v2, v15

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v14, 0x2

    aput-object v3, v2, v14

    const/high16 v3, 0x43480000    # 200.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v13, 0x3

    aput-object v3, v2, v13

    const/high16 v3, 0x43fa0000    # 500.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v2, v4

    const/4 v3, 0x5

    const/high16 v20, 0x447a0000    # 1000.0f

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    const/high16 v3, 0x44fa0000    # 2000.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x6

    aput-object v3, v2, v4

    const v3, 0x459c4000    # 5000.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x7

    aput-object v3, v2, v4

    const v3, 0x461c4000    # 10000.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/16 v4, 0x8

    aput-object v3, v2, v4

    const v3, 0x469c4000    # 20000.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/16 v4, 0x9

    aput-object v3, v2, v4

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v21

    invoke-interface/range {v21 .. v21}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v28

    :goto_21
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v12

    cmpl-float v2, v12, v20

    if-ltz v2, :cond_26

    div-float v2, v12, v20

    float-to-int v2, v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "k"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_22

    :cond_26
    float-to-int v2, v12

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_22
    move-object v11, v2

    new-instance v2, Landroid/graphics/Paint;

    move-object/from16 v10, v60

    invoke-direct {v2, v10}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    move-object v3, v2

    const/4 v4, 0x0

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-static {}, Lcom/multitrack/app/ui/EqEditorKt;->access$getAXIS_DIM$p()J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    nop

    move-object v9, v2

    invoke-virtual {v1, v12}, Lcom/multitrack/app/ui/Plot;->x(F)F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v3

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v4, v4, v19

    add-float/2addr v3, v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v5

    add-float/2addr v4, v5

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v5, v5, v19

    sub-float/2addr v4, v5

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, 0x41380000    # 11.5f

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    invoke-virtual {v2, v11, v7, v3, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    nop

    const-wide v2, 0xff48515eL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    invoke-virtual {v1, v12}, Lcom/multitrack/app/ui/Plot;->x(F)F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v6

    add-float/2addr v5, v6

    invoke-static {v2, v5}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    invoke-virtual {v1, v12}, Lcom/multitrack/app/ui/Plot;->x(F)F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v8

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v16

    add-float v8, v8, v16

    const/high16 v16, 0x40600000    # 3.5f

    iget v13, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v13, v13, v16

    add-float/2addr v8, v13

    invoke-static {v2, v8}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v32

    nop

    const/16 v16, 0x1f0

    const/16 v34, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v2, p1

    move/from16 v40, v7

    move-wide/from16 v7, v32

    move-object/from16 v32, v9

    move v9, v13

    move-object/from16 v33, v10

    move/from16 v10, v35

    move-object/from16 v35, v11

    move-object/from16 v11, v36

    move/from16 v36, v12

    move/from16 v12, v37

    move-object/from16 v13, v38

    move/from16 v14, v39

    move/from16 v15, v16

    move-object/from16 v16, v34

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    move-object/from16 v60, v33

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/4 v15, 0x1

    goto/16 :goto_21

    :cond_27
    move-object/from16 v33, v60

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v3

    add-float/2addr v2, v3

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v3, v3, v24

    add-float v19, v2, v3

    const/high16 v2, 0x40900000    # 4.5f

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v15, v3, v2

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v20, v2, v22

    const/4 v2, 0x0

    move v14, v2

    :goto_23
    const/4 v13, 0x2

    if-ge v14, v13, :cond_2a

    if-nez v14, :cond_28

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$levelDbL:F

    goto :goto_24

    :cond_28
    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$levelDbR:F

    :goto_24
    const/high16 v3, 0x42700000    # 60.0f

    add-float/2addr v2, v3

    div-float/2addr v2, v3

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v2, v11, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v16

    int-to-float v2, v14

    add-float v3, v15, v20

    mul-float/2addr v2, v3

    add-float v10, v19, v2

    const-wide v2, 0xff0c0f13L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v2

    invoke-static {v10, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v2

    invoke-static {v15, v2}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v7

    const/16 v28, 0x78

    const/16 v31, 0x0

    const/4 v9, 0x0

    const/16 v32, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v2, p1

    move/from16 v61, v10

    move-object/from16 v10, v32

    move-object/from16 v11, v34

    move/from16 v32, v12

    move/from16 v12, v35

    move/from16 v13, v28

    move/from16 v28, v14

    move-object/from16 v14, v31

    invoke-static/range {v2 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v2

    mul-float v14, v2, v16

    cmpl-float v2, v14, v32

    if-lez v2, :cond_29

    nop

    sget-object v3, Landroidx/compose/ui/graphics/Brush;->Companion:Landroidx/compose/ui/graphics/Brush$Companion;

    const/4 v13, 0x3

    new-array v2, v13, [Landroidx/compose/ui/graphics/Color;

    const-wide v4, 0xff57c46aL

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    aput-object v4, v2, v17

    const-wide v4, 0xffd6c247L

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    const/4 v12, 0x1

    aput-object v4, v2, v12

    const-wide v4, 0xffe0574aL

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    const/4 v11, 0x2

    aput-object v4, v2, v11

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v5

    add-float/2addr v5, v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v6

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v3 .. v9}, Landroidx/compose/ui/graphics/Brush$Companion;->verticalGradient-8A-3gB4$default(Landroidx/compose/ui/graphics/Brush$Companion;Ljava/util/List;FFIILjava/lang/Object;)Landroidx/compose/ui/graphics/Brush;

    move-result-object v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v2

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v4

    add-float/2addr v2, v4

    sub-float/2addr v2, v14

    move/from16 v10, v61

    invoke-static {v10, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v4

    invoke-static {v15, v14}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v6

    const/16 v31, 0x78

    const/16 v34, 0x0

    const/4 v8, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v2, p1

    move/from16 v37, v14

    move v14, v10

    move-object/from16 v10, v35

    move/from16 v11, v36

    move/from16 v12, v31

    move/from16 v31, v13

    move-object/from16 v13, v34

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-AsUm42w$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Brush;JJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_25

    :cond_29
    move/from16 v37, v14

    move/from16 v14, v61

    const/16 v31, 0x3

    :goto_25
    nop

    const v2, 0x2e323a46

    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v2

    invoke-static {v14, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v2

    invoke-static {v15, v2}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v7

    nop

    new-instance v2, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/16 v44, 0x1e

    const/16 v45, 0x0

    const/high16 v39, 0x3f800000    # 1.0f

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v38, v2

    invoke-direct/range {v38 .. v45}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v10, v2

    check-cast v10, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v13, 0x68

    const/16 v34, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v2, p1

    move/from16 v35, v14

    move/from16 v36, v37

    move-object/from16 v14, v34

    invoke-static/range {v2 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    add-int/lit8 v14, v28, 0x1

    goto/16 :goto_23

    :cond_2a
    move/from16 v28, v14

    const/high16 v32, 0x3f800000    # 1.0f

    iget-object v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$bands:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$selectedId:I

    const/4 v4, 0x0

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v6, v13

    check-cast v6, Lcom/multitrack/app/audio/EqBand;

    const/4 v7, 0x0

    invoke-virtual {v6}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v8

    if-ne v8, v3, :cond_2c

    const/4 v12, 0x1

    goto :goto_26

    :cond_2c
    move/from16 v12, v17

    :goto_26
    if-eqz v12, :cond_2b

    goto :goto_27

    :cond_2d
    const/4 v13, 0x0

    :goto_27
    move-object/from16 v17, v13

    check-cast v17, Lcom/multitrack/app/audio/EqBand;

    if-eqz v17, :cond_2e

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getFreq()F

    move-result v2

    invoke-static {v2}, Lcom/multitrack/app/ui/EqEditorKt;->access$fmtFreq(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v3

    invoke-static {v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$fmtDb(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getQ()F

    move-result v4

    invoke-static {v4}, Lcom/multitrack/app/ui/EqEditorKt;->access$fmtQ(F)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "   "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "   Q "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    move-object v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v7, -0x120e09

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x41180000    # 9.5f

    mul-float/2addr v3, v7

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v3, v6}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    nop

    move-object v13, v2

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v28

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getFreq()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/multitrack/app/ui/Plot;->x(F)F

    move-result v2

    div-float v3, v28, v25

    sub-float/2addr v2, v3

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v3

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v4, v4, v27

    add-float/2addr v3, v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getLeft()F

    move-result v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getW()F

    move-result v5

    add-float/2addr v4, v5

    sub-float v4, v4, v28

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v5, v5, v27

    sub-float/2addr v4, v5

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    move v12, v2

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v2

    sget-object v3, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lcom/multitrack/app/audio/EqType;->ordinal()I

    move-result v2

    aget v2, v3, v2

    packed-switch v2, :pswitch_data_1

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v2

    goto :goto_28

    :pswitch_2
    const/4 v2, 0x0

    goto :goto_28

    :pswitch_3
    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v2

    div-float v2, v2, v25

    :goto_28
    move v11, v2

    invoke-virtual {v1, v11}, Lcom/multitrack/app/ui/Plot;->y(F)F

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v3

    iget v4, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v4, v4, v25

    add-float/2addr v3, v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getTop()F

    move-result v4

    invoke-virtual {v1}, Lcom/multitrack/app/ui/Plot;->getH()F

    move-result v5

    add-float/2addr v4, v5

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v5, v5, v26

    sub-float/2addr v4, v5

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    move/from16 v25, v2

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v24, v24, v2

    nop

    const-wide v2, 0xf20a0c10L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    sub-float v2, v12, v24

    const/high16 v5, 0x41600000    # 14.0f

    iget v6, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v6, v5

    sub-float v5, v25, v6

    invoke-static {v2, v5}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    const/4 v9, 0x2

    int-to-float v2, v9

    mul-float v2, v2, v24

    add-float v2, v28, v2

    iget v7, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v7, v7, v26

    invoke-static {v2, v7}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v7

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v2, v2, v27

    move/from16 v16, v15

    const/4 v10, 0x0

    const/4 v15, 0x0

    invoke-static {v2, v15, v9, v10}, Landroidx/compose/ui/geometry/CornerRadiusKt;->CornerRadius$default(FFILjava/lang/Object;)J

    move-result-wide v34

    const/16 v31, 0xf0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-object/from16 v2, p1

    move-wide/from16 v9, v34

    move/from16 v34, v11

    move-object/from16 v11, v37

    move/from16 v62, v12

    move/from16 v12, v38

    move-object/from16 v63, v13

    move-object/from16 v13, v39

    move-object/from16 v64, v14

    move/from16 v14, v40

    move/from16 v35, v16

    move/from16 v15, v31

    move-object/from16 v16, v36

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    nop

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/audio/EqBand;->getColor()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    move/from16 v15, v62

    sub-float v12, v15, v24

    const/high16 v2, 0x41600000    # 14.0f

    iget v5, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float/2addr v5, v2

    sub-float v2, v25, v5

    invoke-static {v12, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v5

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v2, v2, v22

    iget v7, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v7, v7, v26

    invoke-static {v2, v7}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v7

    iget v2, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v2, v2, v27

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-static {v2, v10, v11, v9}, Landroidx/compose/ui/geometry/CornerRadiusKt;->CornerRadius$default(FFILjava/lang/Object;)J

    move-result-wide v9

    const/16 v16, 0xf0

    const/16 v22, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v2, p1

    move/from16 v65, v15

    move/from16 v15, v16

    move-object/from16 v16, v22

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    iget v3, v0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$3;->$density:F

    mul-float v3, v3, v32

    add-float v3, v25, v3

    move-object/from16 v5, v63

    move-object/from16 v4, v64

    move/from16 v6, v65

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_29

    :cond_2e
    move/from16 v35, v15

    :goto_29
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method
