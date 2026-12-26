.class final Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;
.super Ljava/lang/Object;
.source "FxAudioProcessor.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/playback/FxAudioProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Biquad"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0005\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u001f\u001a\u00020\u00042\u0006\u0010 \u001a\u00020\u0004J\u0006\u0010!\u001a\u00020\"J(\u0010#\u001a\u00020\"2\u0006\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020\'2\u0008\u0008\u0002\u0010)\u001a\u00020\'J&\u0010*\u001a\u00020\"2\u0006\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020\'2\u0006\u0010+\u001a\u00020\'2\u0006\u0010(\u001a\u00020\'R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R\u001a\u0010\u000c\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u0006\"\u0004\u0008\u000e\u0010\u0008R\u001a\u0010\u000f\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0006\"\u0004\u0008\u0011\u0010\u0008R\u001a\u0010\u0012\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0006\"\u0004\u0008\u0014\u0010\u0008R\u001a\u0010\u0015\u001a\u00020\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u000e\u0010\u001b\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006,"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;",
        "",
        "()V",
        "a1",
        "",
        "getA1",
        "()F",
        "setA1",
        "(F)V",
        "a2",
        "getA2",
        "setA2",
        "b0",
        "getB0",
        "setB0",
        "b1",
        "getB1",
        "setB1",
        "b2",
        "getB2",
        "setB2",
        "bypass",
        "",
        "getBypass",
        "()Z",
        "setBypass",
        "(Z)V",
        "x1",
        "x2",
        "y1",
        "y2",
        "process",
        "x",
        "reset",
        "",
        "setLowShelf",
        "sr",
        "",
        "f0",
        "",
        "gainDb",
        "s",
        "setPeaking",
        "q",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private a1:F

.field private a2:F

.field private b0:F

.field private b1:F

.field private b2:F

.field private bypass:Z

.field private x1:F

.field private x2:F

.field private y1:F

.field private y2:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    .line 52
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    .line 46
    return-void
.end method

.method public static synthetic setLowShelf$default(Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;IDDDILjava/lang/Object;)V
    .locals 10

    .line 91
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    move-wide v8, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v8, p6

    :goto_0
    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-virtual/range {v2 .. v9}, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->setLowShelf(IDDD)V

    return-void
.end method


# virtual methods
.method public final getA1()F
    .locals 1

    .line 50
    iget v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a1:F

    return v0
.end method

.method public final getA2()F
    .locals 1

    .line 51
    iget v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a2:F

    return v0
.end method

.method public final getB0()F
    .locals 1

    .line 47
    iget v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    return v0
.end method

.method public final getB1()F
    .locals 1

    .line 48
    iget v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b1:F

    return v0
.end method

.method public final getB2()F
    .locals 1

    .line 49
    iget v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b2:F

    return v0
.end method

.method public final getBypass()Z
    .locals 1

    .line 52
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    return v0
.end method

.method public final process(F)F
    .locals 3
    .param p1, "x"    # F

    .line 63
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    if-eqz v0, :cond_0

    return p1

    .line 64
    :cond_0
    iget v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    mul-float/2addr v0, p1

    iget v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b1:F

    iget v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->x1:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b2:F

    iget v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->x2:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a1:F

    iget v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->y1:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a2:F

    iget v2, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->y2:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 65
    .local v0, "y":F
    iget v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->x1:F

    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->x2:F

    iput p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->x1:F

    .line 66
    iget v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->y1:F

    iput v1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->y2:F

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->y1:F

    .line 67
    return v0
.end method

.method public final reset()V
    .locals 1

    .line 59
    const/4 v0, 0x0

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->x1:F

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->x2:F

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->y1:F

    iput v0, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->y2:F

    .line 60
    return-void
.end method

.method public final setA1(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 50
    iput p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a1:F

    return-void
.end method

.method public final setA2(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 51
    iput p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a2:F

    return-void
.end method

.method public final setB0(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 47
    iput p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    return-void
.end method

.method public final setB1(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 48
    iput p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b1:F

    return-void
.end method

.method public final setB2(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 49
    iput p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b2:F

    return-void
.end method

.method public final setBypass(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 52
    iput-boolean p1, p0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    return-void
.end method

.method public final setLowShelf(IDDD)V
    .locals 30
    .param p1, "sr"    # I
    .param p2, "f0"    # D
    .param p4, "gainDb"    # D
    .param p6, "s"    # D

    .line 92
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v2, v2, v4

    const/4 v3, 0x1

    if-ltz v2, :cond_1

    int-to-double v4, v1

    const-wide v6, 0x3fdf5c28f5c28f5cL    # 0.49

    mul-double/2addr v4, v6

    cmpl-double v2, p2, v4

    if-ltz v2, :cond_0

    goto/16 :goto_0

    .line 96
    :cond_0
    const-wide/high16 v4, 0x4044000000000000L    # 40.0

    div-double v4, p4, v4

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    .line 97
    .local v4, "a":D
    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v6, v6, p2

    int-to-double v8, v1

    div-double/2addr v6, v8

    .line 98
    .local v6, "w0":D
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    .line 99
    .local v8, "cw":D
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    .line 100
    .local v10, "sw":D
    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    div-double v14, v10, v12

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    div-double v18, v16, v4

    add-double v18, v4, v18

    div-double v20, v16, p6

    sub-double v20, v20, v16

    mul-double v18, v18, v20

    add-double v18, v18, v12

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v16

    mul-double v14, v14, v16

    .line 101
    .local v14, "alpha":D
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v16

    mul-double v16, v16, v12

    mul-double v16, v16, v14

    .line 102
    .local v16, "beta":D
    int-to-double v2, v3

    add-double v12, v4, v2

    sub-double v18, v4, v2

    mul-double v18, v18, v8

    sub-double v12, v12, v18

    add-double v12, v12, v16

    mul-double/2addr v12, v4

    .line 103
    .local v12, "nb0":D
    const/4 v1, 0x2

    move-wide/from16 v18, v6

    .end local v6    # "w0":D
    .local v18, "w0":D
    int-to-double v6, v1

    mul-double/2addr v6, v4

    sub-double v20, v4, v2

    add-double v22, v4, v2

    mul-double v22, v22, v8

    sub-double v20, v20, v22

    mul-double v6, v6, v20

    .line 104
    .local v6, "nb1":D
    add-double v20, v4, v2

    sub-double v22, v4, v2

    mul-double v22, v22, v8

    sub-double v20, v20, v22

    sub-double v20, v20, v16

    mul-double v20, v20, v4

    .line 105
    .local v20, "nb2":D
    add-double v22, v4, v2

    sub-double v24, v4, v2

    mul-double v24, v24, v8

    add-double v22, v22, v24

    add-double v22, v22, v16

    .line 106
    .local v22, "na0":D
    const/4 v1, -0x2

    move-wide/from16 v24, v10

    .end local v10    # "sw":D
    .local v24, "sw":D
    int-to-double v10, v1

    sub-double v26, v4, v2

    add-double v28, v4, v2

    mul-double v28, v28, v8

    add-double v26, v26, v28

    mul-double v10, v10, v26

    .line 107
    .local v10, "na1":D
    add-double v26, v4, v2

    sub-double v1, v4, v2

    mul-double/2addr v1, v8

    add-double v26, v26, v1

    sub-double v26, v26, v16

    .line 108
    .local v26, "na2":D
    div-double v1, v12, v22

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    div-double v1, v6, v22

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b1:F

    div-double v1, v20, v22

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b2:F

    .line 109
    div-double v1, v10, v22

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a1:F

    div-double v1, v26, v22

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a2:F

    .line 110
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    .line 111
    return-void

    .line 93
    .end local v4    # "a":D
    .end local v6    # "nb1":D
    .end local v8    # "cw":D
    .end local v10    # "na1":D
    .end local v12    # "nb0":D
    .end local v14    # "alpha":D
    .end local v16    # "beta":D
    .end local v18    # "w0":D
    .end local v20    # "nb2":D
    .end local v22    # "na0":D
    .end local v24    # "sw":D
    .end local v26    # "na2":D
    :cond_1
    :goto_0
    iput-boolean v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    const/4 v1, 0x0

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b1:F

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b2:F

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a1:F

    iput v1, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a2:F

    .line 94
    return-void
.end method

.method public final setPeaking(IDDD)V
    .locals 24
    .param p1, "sr"    # I
    .param p2, "f0"    # D
    .param p4, "q"    # D
    .param p6, "gainDb"    # D

    .line 71
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v2, v2, v4

    const/4 v3, 0x1

    if-ltz v2, :cond_1

    int-to-double v4, v1

    const-wide v6, 0x3fdf5c28f5c28f5cL    # 0.49

    mul-double/2addr v4, v6

    cmpl-double v2, p2, v4

    if-ltz v2, :cond_0

    goto :goto_0

    .line 75
    :cond_0
    const-wide/high16 v4, 0x4044000000000000L    # 40.0

    div-double v4, p6, v4

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    .line 76
    .local v4, "a":D
    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v6, v6, p2

    int-to-double v8, v1

    div-double/2addr v6, v8

    .line 77
    .local v6, "w0":D
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double v10, v10, p4

    div-double/2addr v8, v10

    .line 78
    .local v8, "alpha":D
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    .line 79
    .local v10, "cw":D
    int-to-double v2, v3

    mul-double v12, v8, v4

    add-double/2addr v12, v2

    .line 80
    .local v12, "nb0":D
    const/4 v14, -0x2

    int-to-double v14, v14

    mul-double v16, v14, v10

    .line 81
    .local v16, "nb1":D
    mul-double v18, v8, v4

    sub-double v18, v2, v18

    .line 82
    .local v18, "nb2":D
    div-double v20, v8, v4

    add-double v20, v2, v20

    .line 83
    .local v20, "na0":D
    mul-double/2addr v14, v10

    .line 84
    .local v14, "na1":D
    div-double v22, v8, v4

    sub-double v2, v2, v22

    .line 85
    .local v2, "na2":D
    move-wide/from16 v22, v4

    .end local v4    # "a":D
    .local v22, "a":D
    div-double v4, v12, v20

    double-to-float v4, v4

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    div-double v4, v16, v20

    double-to-float v4, v4

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b1:F

    div-double v4, v18, v20

    double-to-float v4, v4

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b2:F

    .line 86
    div-double v4, v14, v20

    double-to-float v4, v4

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a1:F

    div-double v4, v2, v20

    double-to-float v4, v4

    iput v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a2:F

    .line 87
    const/4 v4, 0x0

    iput-boolean v4, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    .line 88
    return-void

    .line 72
    .end local v2    # "na2":D
    .end local v6    # "w0":D
    .end local v8    # "alpha":D
    .end local v10    # "cw":D
    .end local v12    # "nb0":D
    .end local v14    # "na1":D
    .end local v16    # "nb1":D
    .end local v18    # "nb2":D
    .end local v20    # "na0":D
    .end local v22    # "a":D
    :cond_1
    :goto_0
    iput-boolean v3, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->bypass:Z

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b0:F

    const/4 v2, 0x0

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b1:F

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->b2:F

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a1:F

    iput v2, v0, Lcom/multitrack/app/player/playback/FxAudioProcessor$Biquad;->a2:F

    .line 73
    return-void
.end method
