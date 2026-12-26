.class public final Lcom/cyril/codec/Resampler;
.super Ljava/lang/Object;
.source "Resampler.java"


# static fields
.field private static final BETA:D = 8.6

.field private static final TAPS:I = 0x20


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static besselI0(D)D
    .locals 7

    .line 63
    mul-double/2addr p0, p0

    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    div-double/2addr p0, v0

    .line 64
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x1

    move v4, v2

    move-wide v2, v0

    :goto_0
    const/16 v5, 0x19

    if-ge v4, v5, :cond_1

    .line 65
    mul-int v5, v4, v4

    int-to-double v5, v5

    div-double v5, p0, v5

    mul-double/2addr v0, v5

    .line 66
    add-double/2addr v2, v0

    .line 67
    const-wide v5, 0x3d719799812dea11L    # 1.0E-12

    mul-double/2addr v5, v2

    cmpg-double v5, v0, v5

    if-gez v5, :cond_0

    goto :goto_1

    .line 64
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 69
    :cond_1
    :goto_1
    return-wide v2
.end method

.method private static gcd(II)I
    .locals 1

    .line 73
    move v0, p1

    move p1, p0

    move p0, v0

    :goto_0
    if-eqz p0, :cond_0

    .line 74
    rem-int/2addr p1, p0

    .line 75
    nop

    .line 76
    nop

    .line 77
    move v0, p1

    move p1, p0

    move p0, v0

    goto :goto_0

    .line 78
    :cond_0
    return p1
.end method

.method private static kaiser(D)D
    .locals 6

    .line 55
    const-wide/16 v0, 0x0

    cmpg-double v2, p0, v0

    if-lez v2, :cond_2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, p0, v2

    if-ltz v4, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v4

    sub-double/2addr p0, v2

    .line 57
    mul-double/2addr p0, p0

    sub-double/2addr v2, p0

    .line 58
    cmpg-double p0, v2, v0

    if-gtz p0, :cond_1

    return-wide v0

    .line 59
    :cond_1
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    const-wide v0, 0x4021333333333333L    # 8.6

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Lcom/cyril/codec/Resampler;->besselI0(D)D

    move-result-wide p0

    invoke-static {v0, v1}, Lcom/cyril/codec/Resampler;->besselI0(D)D

    move-result-wide v0

    div-double/2addr p0, v0

    return-wide p0

    .line 55
    :cond_2
    :goto_0
    return-wide v0
.end method

.method public static resample([FII)[F
    .locals 26

    .line 14
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    if-eq v1, v2, :cond_9

    array-length v3, v0

    if-nez v3, :cond_0

    goto/16 :goto_7

    .line 16
    :cond_0
    invoke-static/range {p1 .. p2}, Lcom/cyril/codec/Resampler;->gcd(II)I

    move-result v3

    .line 17
    div-int v4, v2, v3

    .line 18
    div-int v3, v1, v3

    .line 21
    int-to-double v5, v2

    int-to-double v1, v1

    div-double/2addr v5, v1

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, v7

    const-wide v7, 0x3fed70a3d70a3d71L    # 0.92

    mul-double/2addr v5, v7

    .line 23
    const/4 v7, 0x2

    new-array v7, v7, [I

    const/4 v8, 0x1

    const/16 v9, 0x20

    aput v9, v7, v8

    const/4 v10, 0x0

    aput v4, v7, v10

    sget-object v11, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v11, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[F

    .line 24
    move v11, v10

    :goto_0
    if-ge v11, v4, :cond_4

    .line 25
    nop

    .line 26
    move v14, v10

    const-wide/16 v12, 0x0

    :goto_1
    if-ge v14, v9, :cond_2

    .line 27
    add-int/lit8 v15, v14, -0x10

    add-int/2addr v15, v8

    int-to-double v8, v15

    int-to-double v1, v11

    move/from16 v19, v11

    int-to-double v10, v4

    div-double/2addr v1, v10

    sub-double/2addr v8, v1

    .line 28
    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    mul-double v10, v5, v1

    mul-double v20, v10, v8

    .line 29
    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->abs(D)D

    move-result-wide v22

    const-wide v24, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v22, v22, v24

    if-gez v22, :cond_1

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    goto :goto_2

    :cond_1
    const-wide v22, 0x400921fb54442d18L    # Math.PI

    mul-double v20, v20, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v22

    div-double v22, v22, v20

    .line 30
    :goto_2
    const-wide/high16 v20, 0x4030000000000000L    # 16.0

    div-double v8, v8, v20

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    add-double v8, v8, v17

    div-double/2addr v8, v1

    invoke-static {v8, v9}, Lcom/cyril/codec/Resampler;->kaiser(D)D

    move-result-wide v1

    .line 31
    aget-object v8, v7, v19

    mul-double v10, v10, v22

    mul-double/2addr v10, v1

    double-to-float v1, v10

    aput v1, v8, v14

    .line 32
    aget-object v1, v7, v19

    aget v1, v1, v14

    float-to-double v1, v1

    add-double/2addr v12, v1

    .line 26
    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v1, v17

    move/from16 v11, v19

    const/4 v8, 0x1

    const/16 v9, 0x20

    const/4 v10, 0x0

    goto :goto_1

    .line 34
    :cond_2
    move-wide/from16 v17, v1

    move/from16 v19, v11

    const-wide/16 v1, 0x0

    cmpl-double v1, v12, v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    :goto_3
    const/16 v2, 0x20

    if-ge v1, v2, :cond_3

    aget-object v2, v7, v19

    aget v8, v2, v1

    double-to-float v9, v12

    div-float/2addr v8, v9

    aput v8, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 24
    :cond_3
    add-int/lit8 v11, v19, 0x1

    move-wide/from16 v1, v17

    const/4 v8, 0x1

    const/16 v9, 0x20

    const/4 v10, 0x0

    goto :goto_0

    .line 37
    :cond_4
    const-wide/16 v1, 0x0

    array-length v5, v0

    int-to-long v5, v5

    int-to-long v8, v4

    mul-long/2addr v5, v8

    int-to-long v10, v3

    div-long/2addr v5, v10

    .line 38
    long-to-int v3, v5

    new-array v3, v3, [F

    .line 39
    const/4 v12, 0x0

    :goto_4
    int-to-long v13, v12

    cmp-long v17, v13, v5

    if-gez v17, :cond_8

    .line 40
    mul-long/2addr v13, v10

    .line 41
    invoke-static {v13, v14, v4}, Lcom/cyril/codec/Resampler$$ExternalSyntheticBackport0;->m(JI)J

    move-result-wide v1

    .line 42
    mul-long v17, v1, v8

    sub-long v13, v13, v17

    long-to-int v13, v13

    .line 43
    nop

    .line 44
    long-to-int v1, v1

    add-int/lit8 v1, v1, -0x10

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 45
    move-object/from16 v16, v3

    const-wide/16 v2, 0x0

    const/4 v14, 0x0

    :goto_5
    const/16 v15, 0x20

    if-ge v14, v15, :cond_7

    .line 46
    add-int v15, v1, v14

    .line 47
    if-ltz v15, :cond_5

    move/from16 v19, v1

    array-length v1, v0

    if-ge v15, v1, :cond_6

    aget v1, v0, v15

    aget-object v15, v7, v13

    aget v15, v15, v14

    mul-float/2addr v1, v15

    float-to-double v0, v1

    add-double/2addr v2, v0

    goto :goto_6

    :cond_5
    move/from16 v19, v1

    .line 45
    :cond_6
    :goto_6
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v19

    goto :goto_5

    .line 49
    :cond_7
    double-to-float v0, v2

    aput v0, v16, v12

    .line 39
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v3, v16

    const-wide/16 v1, 0x0

    goto :goto_4

    .line 51
    :cond_8
    move-object/from16 v16, v3

    return-object v16

    .line 14
    :cond_9
    :goto_7
    invoke-virtual/range {p0 .. p0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method
