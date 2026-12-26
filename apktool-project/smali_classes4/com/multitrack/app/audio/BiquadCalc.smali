.class public final Lcom/multitrack/app/audio/BiquadCalc;
.super Ljava/lang/Object;
.source "ProQ.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/BiquadCalc$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008J\u001e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\n2\u0006\u0010\u0007\u001a\u00020\u0008\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/multitrack/app/audio/BiquadCalc;",
        "",
        "()V",
        "compute",
        "Lcom/multitrack/app/audio/Coefficients;",
        "band",
        "Lcom/multitrack/app/audio/EqBand;",
        "sr",
        "",
        "magnitudeDb",
        "",
        "c",
        "freq",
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


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/multitrack/app/audio/BiquadCalc;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/BiquadCalc;

    invoke-direct {v0}, Lcom/multitrack/app/audio/BiquadCalc;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/BiquadCalc;->INSTANCE:Lcom/multitrack/app/audio/BiquadCalc;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compute(Lcom/multitrack/app/audio/EqBand;I)Lcom/multitrack/app/audio/Coefficients;
    .locals 50
    .param p1, "band"    # Lcom/multitrack/app/audio/EqBand;
    .param p2, "sr"    # I

    move/from16 v0, p2

    const-string v1, "band"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/EqBand;->getFreq()F

    move-result v1

    int-to-float v3, v0

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    sub-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v1, v4, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    float-to-double v3, v1

    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v3, v5

    int-to-double v5, v0

    div-double/2addr v3, v5

    .line 61
    .local v3, "w0":D
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    .line 62
    .local v5, "cosw":D
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    .line 63
    .local v7, "sinw":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/EqBand;->getQ()F

    move-result v1

    const v9, 0x3d4ccccd    # 0.05f

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-static {v1, v9, v10}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    float-to-double v9, v1

    .line 64
    .local v9, "q":D
    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    mul-double/2addr v11, v9

    div-double v11, v7, v11

    .line 65
    .local v11, "alpha":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/EqBand;->getGainDb()F

    move-result v1

    const/high16 v13, -0x3e100000    # -30.0f

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-static {v1, v13, v14}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    float-to-double v13, v1

    .line 66
    .local v13, "gain":D
    const-wide/high16 v15, 0x4044000000000000L    # 40.0

    div-double v0, v13, v15

    move-wide v15, v3

    .end local v3    # "w0":D
    .local v15, "w0":D
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    .line 67
    .local v0, "a":D
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 69
    .local v2, "sqrtA":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/EqBand;->getType()Lcom/multitrack/app/audio/EqType;

    move-result-object v4

    sget-object v17, Lcom/multitrack/app/audio/BiquadCalc$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v4}, Lcom/multitrack/app/audio/EqType;->ordinal()I

    move-result v4

    aget v4, v17, v4

    move-wide/from16 v17, v7

    .end local v7    # "sinw":D
    .local v17, "sinw":D
    const/4 v7, 0x1

    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    packed-switch v4, :pswitch_data_0

    .line 113
    move-wide/from16 v24, v2

    .end local v2    # "sqrtA":D
    .local v24, "sqrtA":D
    new-instance v2, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v2}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v2

    .line 112
    .end local v24    # "sqrtA":D
    .restart local v2    # "sqrtA":D
    :pswitch_0
    move-wide/from16 v22, v9

    .end local v9    # "q":D
    .local v22, "q":D
    int-to-double v8, v7

    add-double v24, v8, v11

    .line 113
    .local v24, "a0":D
    new-instance v7, Lcom/multitrack/app/audio/Coefficients;

    div-double v27, v20, v24

    move-wide/from16 v37, v13

    const/4 v4, -0x2

    .end local v13    # "gain":D
    .local v37, "gain":D
    int-to-double v13, v4

    mul-double v29, v13, v5

    div-double v29, v29, v24

    div-double v31, v20, v24

    mul-double/2addr v13, v5

    div-double v33, v13, v24

    sub-double/2addr v8, v11

    div-double v35, v8, v24

    move-object/from16 v26, v7

    invoke-direct/range {v26 .. v36}, Lcom/multitrack/app/audio/Coefficients;-><init>(DDDDD)V

    move-wide/from16 v24, v2

    .end local v24    # "a0":D
    goto/16 :goto_0

    .line 105
    .end local v22    # "q":D
    .end local v37    # "gain":D
    .restart local v9    # "q":D
    .restart local v13    # "gain":D
    :pswitch_1
    move-wide/from16 v22, v9

    move-wide/from16 v37, v13

    .end local v9    # "q":D
    .end local v13    # "gain":D
    .restart local v22    # "q":D
    .restart local v37    # "gain":D
    int-to-double v7, v7

    sub-double v9, v7, v5

    const/4 v13, 0x2

    int-to-double v13, v13

    div-double/2addr v9, v13

    .line 106
    .local v9, "b0":D
    sub-double v19, v7, v5

    .line 107
    .local v19, "b1":D
    sub-double v24, v7, v5

    div-double v24, v24, v13

    .line 108
    .local v24, "b2":D
    add-double v13, v7, v11

    .line 109
    .local v13, "a0":D
    new-instance v21, Lcom/multitrack/app/audio/Coefficients;

    div-double v27, v9, v13

    div-double v29, v19, v13

    div-double v31, v24, v13

    move-wide/from16 v39, v9

    const/4 v4, -0x2

    .end local v9    # "b0":D
    .local v39, "b0":D
    int-to-double v9, v4

    mul-double/2addr v9, v5

    div-double v33, v9, v13

    sub-double/2addr v7, v11

    div-double v35, v7, v13

    move-object/from16 v26, v21

    invoke-direct/range {v26 .. v36}, Lcom/multitrack/app/audio/Coefficients;-><init>(DDDDD)V

    move-wide/from16 v24, v2

    move-object/from16 v7, v21

    .end local v13    # "a0":D
    .end local v19    # "b1":D
    .end local v24    # "b2":D
    .end local v39    # "b0":D
    goto/16 :goto_0

    .line 98
    .end local v22    # "q":D
    .end local v37    # "gain":D
    .local v9, "q":D
    .local v13, "gain":D
    :pswitch_2
    move-wide/from16 v22, v9

    move-wide/from16 v37, v13

    .end local v9    # "q":D
    .end local v13    # "gain":D
    .restart local v22    # "q":D
    .restart local v37    # "gain":D
    int-to-double v7, v7

    add-double v9, v7, v5

    const/4 v13, 0x2

    int-to-double v13, v13

    div-double/2addr v9, v13

    .line 99
    .local v9, "b0":D
    move-wide/from16 v24, v2

    .end local v2    # "sqrtA":D
    .local v24, "sqrtA":D
    add-double v2, v7, v5

    neg-double v2, v2

    .line 100
    .local v2, "b1":D
    add-double v19, v7, v5

    div-double v19, v19, v13

    .line 101
    .local v19, "b2":D
    add-double v13, v7, v11

    .line 102
    .local v13, "a0":D
    new-instance v21, Lcom/multitrack/app/audio/Coefficients;

    div-double v27, v9, v13

    div-double v29, v2, v13

    div-double v31, v19, v13

    move-wide/from16 v39, v2

    const/4 v4, -0x2

    .end local v2    # "b1":D
    .local v39, "b1":D
    int-to-double v2, v4

    mul-double/2addr v2, v5

    div-double v33, v2, v13

    sub-double/2addr v7, v11

    div-double v35, v7, v13

    move-object/from16 v26, v21

    invoke-direct/range {v26 .. v36}, Lcom/multitrack/app/audio/Coefficients;-><init>(DDDDD)V

    move-object/from16 v7, v21

    .end local v9    # "b0":D
    .end local v13    # "a0":D
    .end local v19    # "b2":D
    .end local v39    # "b1":D
    goto/16 :goto_0

    .line 89
    .end local v22    # "q":D
    .end local v24    # "sqrtA":D
    .end local v37    # "gain":D
    .local v2, "sqrtA":D
    .local v9, "q":D
    .local v13, "gain":D
    :pswitch_3
    move-wide/from16 v24, v2

    move-wide/from16 v22, v9

    move-wide/from16 v37, v13

    .end local v2    # "sqrtA":D
    .end local v9    # "q":D
    .end local v13    # "gain":D
    .restart local v22    # "q":D
    .restart local v24    # "sqrtA":D
    .restart local v37    # "gain":D
    int-to-double v2, v7

    add-double v7, v0, v2

    sub-double v9, v0, v2

    mul-double/2addr v9, v5

    add-double/2addr v7, v9

    const/4 v9, 0x2

    int-to-double v9, v9

    mul-double v13, v9, v24

    mul-double/2addr v13, v11

    add-double/2addr v7, v13

    mul-double/2addr v7, v0

    .line 90
    .local v7, "b0":D
    const/4 v4, -0x2

    int-to-double v13, v4

    mul-double/2addr v13, v0

    sub-double v19, v0, v2

    add-double v26, v0, v2

    mul-double v26, v26, v5

    add-double v19, v19, v26

    mul-double v13, v13, v19

    .line 91
    .local v13, "b1":D
    add-double v19, v0, v2

    sub-double v26, v0, v2

    mul-double v26, v26, v5

    add-double v19, v19, v26

    mul-double v26, v9, v24

    mul-double v26, v26, v11

    sub-double v19, v19, v26

    mul-double v19, v19, v0

    .line 92
    .restart local v19    # "b2":D
    add-double v26, v0, v2

    sub-double v28, v0, v2

    mul-double v28, v28, v5

    sub-double v26, v26, v28

    mul-double v28, v9, v24

    mul-double v28, v28, v11

    add-double v26, v26, v28

    .line 93
    .local v26, "a0":D
    sub-double v28, v0, v2

    add-double v30, v0, v2

    mul-double v30, v30, v5

    sub-double v28, v28, v30

    mul-double v28, v28, v9

    .line 94
    .local v28, "a1":D
    add-double v30, v0, v2

    sub-double v2, v0, v2

    mul-double/2addr v2, v5

    sub-double v30, v30, v2

    mul-double v9, v9, v24

    mul-double/2addr v9, v11

    sub-double v30, v30, v9

    .line 95
    .local v30, "a2":D
    new-instance v2, Lcom/multitrack/app/audio/Coefficients;

    div-double v40, v7, v26

    div-double v42, v13, v26

    div-double v44, v19, v26

    div-double v46, v28, v26

    div-double v48, v30, v26

    move-object/from16 v39, v2

    invoke-direct/range {v39 .. v49}, Lcom/multitrack/app/audio/Coefficients;-><init>(DDDDD)V

    move-object v7, v2

    .end local v7    # "b0":D
    .end local v13    # "b1":D
    .end local v19    # "b2":D
    .end local v26    # "a0":D
    .end local v28    # "a1":D
    .end local v30    # "a2":D
    goto/16 :goto_0

    .line 80
    .end local v22    # "q":D
    .end local v24    # "sqrtA":D
    .end local v37    # "gain":D
    .restart local v2    # "sqrtA":D
    .restart local v9    # "q":D
    .local v13, "gain":D
    :pswitch_4
    move-wide/from16 v24, v2

    move-wide/from16 v22, v9

    move-wide/from16 v37, v13

    .end local v2    # "sqrtA":D
    .end local v9    # "q":D
    .end local v13    # "gain":D
    .restart local v22    # "q":D
    .restart local v24    # "sqrtA":D
    .restart local v37    # "gain":D
    int-to-double v2, v7

    add-double v7, v0, v2

    sub-double v9, v0, v2

    mul-double/2addr v9, v5

    sub-double/2addr v7, v9

    const/4 v9, 0x2

    int-to-double v9, v9

    mul-double v13, v9, v24

    mul-double/2addr v13, v11

    add-double/2addr v7, v13

    mul-double/2addr v7, v0

    .line 81
    .restart local v7    # "b0":D
    mul-double v13, v9, v0

    sub-double v19, v0, v2

    add-double v26, v0, v2

    mul-double v26, v26, v5

    sub-double v19, v19, v26

    mul-double v13, v13, v19

    .line 82
    .local v13, "b1":D
    add-double v19, v0, v2

    sub-double v26, v0, v2

    mul-double v26, v26, v5

    sub-double v19, v19, v26

    mul-double v26, v9, v24

    mul-double v26, v26, v11

    sub-double v19, v19, v26

    mul-double v19, v19, v0

    .line 83
    .restart local v19    # "b2":D
    add-double v26, v0, v2

    sub-double v28, v0, v2

    mul-double v28, v28, v5

    add-double v26, v26, v28

    mul-double v28, v9, v24

    mul-double v28, v28, v11

    add-double v26, v26, v28

    .line 84
    .restart local v26    # "a0":D
    move-wide/from16 v28, v13

    const/4 v4, -0x2

    .end local v13    # "b1":D
    .local v28, "b1":D
    int-to-double v13, v4

    sub-double v30, v0, v2

    add-double v32, v0, v2

    mul-double v32, v32, v5

    add-double v30, v30, v32

    mul-double v13, v13, v30

    .line 85
    .local v13, "a1":D
    add-double v30, v0, v2

    sub-double v2, v0, v2

    mul-double/2addr v2, v5

    add-double v30, v30, v2

    mul-double v9, v9, v24

    mul-double/2addr v9, v11

    sub-double v30, v30, v9

    .line 86
    .restart local v30    # "a2":D
    new-instance v2, Lcom/multitrack/app/audio/Coefficients;

    div-double v40, v7, v26

    div-double v42, v28, v26

    div-double v44, v19, v26

    div-double v46, v13, v26

    div-double v48, v30, v26

    move-object/from16 v39, v2

    invoke-direct/range {v39 .. v49}, Lcom/multitrack/app/audio/Coefficients;-><init>(DDDDD)V

    move-object v7, v2

    .end local v7    # "b0":D
    .end local v13    # "a1":D
    .end local v19    # "b2":D
    .end local v26    # "a0":D
    .end local v28    # "b1":D
    .end local v30    # "a2":D
    goto :goto_0

    .line 71
    .end local v22    # "q":D
    .end local v24    # "sqrtA":D
    .end local v37    # "gain":D
    .restart local v2    # "sqrtA":D
    .restart local v9    # "q":D
    .local v13, "gain":D
    :pswitch_5
    move-wide/from16 v24, v2

    move-wide/from16 v22, v9

    move-wide/from16 v37, v13

    .end local v2    # "sqrtA":D
    .end local v9    # "q":D
    .end local v13    # "gain":D
    .restart local v22    # "q":D
    .restart local v24    # "sqrtA":D
    .restart local v37    # "gain":D
    mul-double v2, v11, v0

    add-double v2, v2, v20

    .line 72
    .local v2, "b0":D
    const-wide/high16 v7, -0x4000000000000000L    # -2.0

    mul-double v9, v5, v7

    .line 73
    .local v9, "b1":D
    mul-double v13, v11, v0

    sub-double v13, v20, v13

    .line 74
    .local v13, "b2":D
    div-double v26, v11, v0

    add-double v26, v26, v20

    .line 75
    .restart local v26    # "a0":D
    mul-double/2addr v7, v5

    .line 76
    .local v7, "a1":D
    div-double v28, v11, v0

    sub-double v20, v20, v28

    .line 77
    .local v20, "a2":D
    new-instance v4, Lcom/multitrack/app/audio/Coefficients;

    div-double v40, v2, v26

    div-double v42, v9, v26

    div-double v44, v13, v26

    div-double v46, v7, v26

    div-double v48, v20, v26

    move-object/from16 v39, v4

    invoke-direct/range {v39 .. v49}, Lcom/multitrack/app/audio/Coefficients;-><init>(DDDDD)V

    move-object v7, v4

    .line 69
    .end local v2    # "b0":D
    .end local v7    # "a1":D
    .end local v9    # "b1":D
    .end local v13    # "b2":D
    .end local v20    # "a2":D
    .end local v26    # "a0":D
    :goto_0
    return-object v7

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final magnitudeDb(Lcom/multitrack/app/audio/Coefficients;DI)D
    .locals 26
    .param p1, "c"    # Lcom/multitrack/app/audio/Coefficients;
    .param p2, "freq"    # D
    .param p4, "sr"    # I

    const-string v0, "c"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v2, v2, p2

    move/from16 v0, p4

    int-to-double v4, v0

    div-double/2addr v2, v4

    .line 121
    .local v2, "w":D
    neg-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    .local v4, "zr":D
    neg-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    .line 122
    .local v6, "zi":D
    const/4 v8, -0x2

    int-to-double v8, v8

    mul-double v10, v8, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    .local v10, "z2r":D
    mul-double/2addr v8, v2

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    .line 123
    .local v8, "z2i":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getB0()D

    move-result-wide v12

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getB1()D

    move-result-wide v14

    mul-double/2addr v14, v4

    add-double/2addr v12, v14

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getB2()D

    move-result-wide v14

    mul-double/2addr v14, v10

    add-double/2addr v12, v14

    .line 124
    .local v12, "nr":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getB1()D

    move-result-wide v14

    mul-double/2addr v14, v6

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getB2()D

    move-result-wide v16

    mul-double v16, v16, v8

    add-double v14, v14, v16

    .line 125
    .local v14, "ni":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getA1()D

    move-result-wide v16

    mul-double v16, v16, v4

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    add-double v16, v16, v18

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getA2()D

    move-result-wide v18

    mul-double v18, v18, v10

    add-double v16, v16, v18

    .line 126
    .local v16, "dr":D
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getA1()D

    move-result-wide v18

    mul-double v18, v18, v6

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/Coefficients;->getA2()D

    move-result-wide v20

    mul-double v20, v20, v8

    add-double v18, v18, v20

    .line 127
    .local v18, "di":D
    mul-double v20, v12, v12

    mul-double v22, v14, v14

    add-double v20, v20, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v20

    .line 128
    .local v20, "num":D
    mul-double v22, v16, v16

    mul-double v24, v18, v18

    add-double v22, v22, v24

    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v22

    .line 129
    .local v22, "den":D
    div-double v0, v20, v22

    move-wide/from16 v24, v2

    .end local v2    # "w":D
    .local v24, "w":D
    const-wide v2, 0x3e112e0be826d695L    # 1.0E-9

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    mul-double/2addr v0, v2

    return-wide v0
.end method
