.class public final Lcom/cyril/app/RingView;
.super Landroid/view/View;
.source "RingView.java"


# static fields
.field private static final BARS:I = 0x40


# instance fields
.field private active:Z

.field private final bar:Landroid/graphics/Paint;

.field private final glow:Landroid/graphics/Paint;

.field private lastFrame:J

.field private volatile level:F

.field private final phase:[F

.field private shown:F

.field private final tail:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 34
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/cyril/app/RingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/cyril/app/RingView;->glow:Landroid/graphics/Paint;

    .line 25
    const/16 p1, 0x40

    new-array v0, p1, [F

    iput-object v0, p0, Lcom/cyril/app/RingView;->phase:[F

    .line 26
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/cyril/app/RingView;->tail:[F

    .line 39
    iget-object v0, p0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    iget-object v0, p0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 41
    iget-object v0, p0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 42
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 43
    iget-object v1, p0, Lcom/cyril/app/RingView;->phase:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    aput v2, v1, v0

    .line 44
    iget-object v1, p0, Lcom/cyril/app/RingView;->tail:[F

    const/4 v2, 0x0

    aput v2, v1, v0

    .line 42
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 46
    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/cyril/app/RingView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 47
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    .line 65
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lcom/cyril/app/RingView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/cyril/app/RingView;->getHeight()I

    move-result v2

    .line 66
    if-lez v1, :cond_7

    if-gtz v2, :cond_0

    goto/16 :goto_6

    .line 67
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 68
    iget-wide v5, v0, Lcom/cyril/app/RingView;->lastFrame:J

    const-wide/16 v8, 0x0

    cmp-long v5, v5, v8

    const v6, 0x3d4ccccd    # 0.05f

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    iget-wide v8, v0, Lcom/cyril/app/RingView;->lastFrame:J

    sub-long v8, v3, v8

    long-to-float v5, v8

    const/high16 v8, 0x447a0000    # 1000.0f

    div-float/2addr v5, v8

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    .line 69
    :goto_0
    iput-wide v3, v0, Lcom/cyril/app/RingView;->lastFrame:J

    .line 71
    int-to-float v5, v1

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v5, v8

    int-to-float v9, v2

    mul-float v15, v9, v8

    .line 72
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    mul-float v16, v1, v8

    .line 73
    const v1, 0x3ee147ae    # 0.44f

    mul-float v17, v16, v1

    .line 74
    const v18, 0x3ed70a3d    # 0.42f

    mul-float v19, v16, v18

    .line 77
    iget-boolean v1, v0, Lcom/cyril/app/RingView;->active:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget v1, v0, Lcom/cyril/app/RingView;->level:F

    goto :goto_1

    :cond_2
    move v1, v2

    .line 78
    :goto_1
    iget v9, v0, Lcom/cyril/app/RingView;->shown:F

    iget v10, v0, Lcom/cyril/app/RingView;->shown:F

    sub-float v10, v1, v10

    iget v11, v0, Lcom/cyril/app/RingView;->shown:F

    cmpl-float v1, v1, v11

    const v20, 0x3ee66666    # 0.45f

    if-lez v1, :cond_3

    move/from16 v1, v20

    goto :goto_2

    :cond_3
    const v1, 0x3dcccccd    # 0.1f

    :goto_2
    mul-float/2addr v10, v1

    add-float/2addr v9, v10

    iput v9, v0, Lcom/cyril/app/RingView;->shown:F

    .line 81
    long-to-double v3, v3

    const-wide v9, 0x408c200000000000L    # 900.0

    div-double v9, v3, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v1, v9

    mul-float/2addr v1, v8

    add-float/2addr v1, v8

    .line 82
    iget-object v8, v0, Lcom/cyril/app/RingView;->glow:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/RadialGradient;

    const v9, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v6

    add-float/2addr v1, v9

    mul-float v12, v16, v1

    const v1, 0x14ffffff

    const/4 v6, 0x0

    filled-new-array {v6, v1, v6}, [I

    move-result-object v13

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v9, v14

    move v10, v5

    move v11, v15

    move-object v6, v14

    move-object v14, v1

    move v1, v15

    move-object/from16 v15, v21

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 85
    const v6, 0x3f666666    # 0.9f

    mul-float v6, v6, v16

    iget-object v8, v0, Lcom/cyril/app/RingView;->glow:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v1, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 87
    iget-object v6, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const v8, 0x3c83126f    # 0.016f

    mul-float v8, v8, v16

    const/high16 v9, 0x40200000    # 2.5f

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 89
    const/4 v8, 0x0

    :goto_3
    const/16 v6, 0x40

    const/high16 v9, 0x3f800000    # 1.0f

    if-ge v8, v6, :cond_4

    .line 90
    mul-int/lit8 v6, v8, 0x2

    int-to-double v10, v6

    const-wide v12, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v10, v12

    const-wide/high16 v12, 0x4050000000000000L    # 64.0

    div-double/2addr v10, v12

    double-to-float v6, v10

    const v10, 0x3fc90fdb

    sub-float/2addr v6, v10

    .line 92
    const-wide/high16 v10, 0x406e000000000000L    # 240.0

    div-double v10, v3, v10

    iget-object v12, v0, Lcom/cyril/app/RingView;->phase:[F

    aget v12, v12, v8

    const v13, 0x40466666    # 3.1f

    mul-float/2addr v12, v13

    float-to-double v12, v12

    add-double/2addr v10, v12

    int-to-float v12, v8

    mul-float v12, v12, v18

    float-to-double v12, v12

    add-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float v10, v10, v20

    const v11, 0x3f0ccccd    # 0.55f

    add-float/2addr v10, v11

    .line 93
    iget v12, v0, Lcom/cyril/app/RingView;->shown:F

    mul-float/2addr v12, v10

    .line 95
    rsub-int/lit8 v10, v8, 0x40

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 96
    int-to-float v10, v10

    const v13, 0x3e428f5c    # 0.19f

    mul-float/2addr v10, v13

    float-to-double v13, v10

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v10, v13

    mul-float v10, v10, v20

    add-float/2addr v10, v11

    mul-float/2addr v12, v10

    .line 98
    iget-object v10, v0, Lcom/cyril/app/RingView;->tail:[F

    aget v11, v10, v8

    iget-object v13, v0, Lcom/cyril/app/RingView;->tail:[F

    aget v13, v13, v8

    sub-float/2addr v12, v13

    const/high16 v13, 0x3e800000    # 0.25f

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    aput v11, v10, v8

    .line 99
    iget-object v10, v0, Lcom/cyril/app/RingView;->tail:[F

    aget v10, v10, v8

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 100
    const v11, 0x3f70a3d7    # 0.94f

    mul-float/2addr v11, v10

    const v12, 0x3d75c28f    # 0.06f

    add-float/2addr v11, v12

    mul-float v11, v11, v19

    .line 102
    float-to-double v12, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v6, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    .line 103
    mul-float v13, v6, v17

    add-float/2addr v13, v5

    mul-float v14, v12, v17

    add-float/2addr v14, v1

    .line 104
    add-float v11, v17, v11

    mul-float/2addr v6, v11

    add-float/2addr v6, v5

    mul-float/2addr v12, v11

    add-float v11, v1, v12

    .line 106
    const v12, 0x3fcccccd    # 1.6f

    mul-float/2addr v10, v12

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const/high16 v10, 0x43160000    # 150.0f

    mul-float/2addr v9, v10

    const/high16 v10, 0x41e00000    # 28.0f

    add-float/2addr v9, v10

    float-to-int v9, v9

    .line 107
    iget-object v10, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const/16 v12, 0xff

    invoke-static {v12, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 108
    iget-object v9, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const v10, 0x3cf5c28f    # 0.03f

    mul-float v10, v10, v16

    const v12, 0x66ffffff

    invoke-virtual {v9, v10, v2, v2, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 109
    iget-object v9, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    move v10, v1

    move-object/from16 v1, p1

    move v12, v2

    move v2, v13

    move-wide/from16 v21, v3

    move v3, v14

    move v4, v6

    move v13, v5

    move v5, v11

    move-object v6, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 89
    add-int/lit8 v8, v8, 0x1

    move v1, v10

    move v2, v12

    move v5, v13

    move-wide/from16 v3, v21

    goto/16 :goto_3

    .line 111
    :cond_4
    move v10, v1

    move v13, v5

    iget-object v1, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 114
    iget-object v1, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const/16 v2, 0x26

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 115
    iget-object v1, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const v2, 0x3b83126f    # 0.004f

    mul-float v2, v2, v16

    invoke-static {v9, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 116
    const v1, 0x3f5c28f6    # 0.86f

    mul-float v1, v1, v17

    iget-object v2, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    invoke-virtual {v7, v13, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 117
    iget-object v1, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const/16 v2, 0x14

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 118
    const v1, 0x3f147ae1    # 0.58f

    mul-float v1, v1, v17

    iget-object v2, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    invoke-virtual {v7, v13, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 121
    iget-object v1, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const/16 v2, 0xaa

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 122
    iget-object v1, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    const v2, 0x3ca3d70a    # 0.02f

    iget v3, v0, Lcom/cyril/app/RingView;->shown:F

    mul-float/2addr v3, v2

    const v2, 0x3c449ba6    # 0.012f

    add-float/2addr v3, v2

    mul-float v2, v16, v3

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 123
    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, v17

    iget-object v2, v0, Lcom/cyril/app/RingView;->bar:Landroid/graphics/Paint;

    invoke-virtual {v7, v13, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 126
    iget-boolean v1, v0, Lcom/cyril/app/RingView;->active:Z

    if-nez v1, :cond_6

    iget v1, v0, Lcom/cyril/app/RingView;->shown:F

    const v2, 0x3b03126f    # 0.002f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5

    goto :goto_4

    .line 129
    :cond_5
    const-wide/16 v1, 0x50

    invoke-virtual {v0, v1, v2}, Lcom/cyril/app/RingView;->postInvalidateDelayed(J)V

    goto :goto_5

    .line 127
    :cond_6
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/cyril/app/RingView;->postInvalidateOnAnimation()V

    .line 131
    :goto_5
    return-void

    .line 66
    :cond_7
    :goto_6
    return-void

    nop

    :array_0
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public push(F)V
    .locals 2

    .line 51
    const/high16 v0, 0x40b00000    # 5.5f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 52
    iget v0, p0, Lcom/cyril/app/RingView;->level:F

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/cyril/app/RingView;->level:F

    .line 53
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cyril/app/RingView;->active:Z

    .line 54
    invoke-virtual {p0}, Lcom/cyril/app/RingView;->invalidate()V

    .line 55
    return-void
.end method

.method public setActive(Z)V
    .locals 0

    .line 58
    iput-boolean p1, p0, Lcom/cyril/app/RingView;->active:Z

    .line 59
    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lcom/cyril/app/RingView;->level:F

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/cyril/app/RingView;->invalidate()V

    .line 61
    return-void
.end method
