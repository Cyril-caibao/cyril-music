.class public final Lcom/cyril/codec/Rvq;
.super Ljava/lang/Object;
.source "Rvq.java"


# static fields
.field public static final DIM:I = 0x8


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([I[[[FI[F)V
    .locals 7

    .line 89
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    const/4 v2, 0x0

    aput v2, p3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 90
    :cond_0
    move v1, v0

    :goto_1
    if-ge v1, p2, :cond_2

    .line 91
    aget-object v3, p1, v1

    aget v4, p0, v1

    aget-object v3, v3, v4

    .line 92
    move v4, v0

    :goto_2
    if-ge v4, v2, :cond_1

    aget v5, p3, v4

    aget v6, v3, v4

    add-float/2addr v5, v6

    aput v5, p3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 90
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 94
    :cond_2
    return-void
.end method

.method public static encode([F[[[FI[I[F)V
    .locals 6

    .line 78
    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-static {p0, v0, p4, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 79
    move p0, v0

    :goto_0
    if-ge p0, p2, :cond_1

    .line 80
    aget-object v2, p1, p0

    invoke-static {p4, v2}, Lcom/cyril/codec/Rvq;->indexOfNearest([F[[F)I

    move-result v2

    .line 81
    aput v2, p3, p0

    .line 82
    aget-object v3, p1, p0

    aget-object v2, v3, v2

    .line 83
    move v3, v0

    :goto_1
    if-ge v3, v1, :cond_0

    aget v4, p4, v3

    aget v5, v2, v3

    sub-float/2addr v4, v5

    aput v4, p4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 79
    :cond_0
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 85
    :cond_1
    return-void
.end method

.method public static indexOfNearest([F[[F)I
    .locals 9

    .line 62
    nop

    .line 63
    nop

    .line 64
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    move v2, v0

    move v3, v2

    :goto_0
    array-length v4, p1

    if-ge v2, v4, :cond_2

    .line 65
    aget-object v4, p1, v2

    .line 66
    nop

    .line 67
    const/4 v5, 0x0

    move v6, v0

    :goto_1
    const/16 v7, 0x8

    if-ge v6, v7, :cond_0

    .line 68
    aget v7, p0, v6

    aget v8, v4, v6

    sub-float/2addr v7, v8

    .line 69
    mul-float/2addr v7, v7

    add-float/2addr v5, v7

    .line 67
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 71
    :cond_0
    cmpg-float v4, v5, v1

    if-gez v4, :cond_1

    move v3, v2

    move v1, v5

    .line 64
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 73
    :cond_2
    return v3
.end method

.method public static kmeans([[FIIJ)[[F
    .locals 19

    .line 30
    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Ljava/util/Random;

    move-wide/from16 v3, p3

    invoke-direct {v2, v3, v4}, Ljava/util/Random;-><init>(J)V

    .line 31
    array-length v3, v0

    .line 32
    const/4 v4, 0x2

    new-array v5, v4, [I

    const/4 v6, 0x1

    const/16 v7, 0x8

    aput v7, v5, v6

    const/4 v8, 0x0

    aput v1, v5, v8

    sget-object v9, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[F

    .line 33
    move v9, v8

    :goto_0
    if-ge v9, v1, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v10

    aget-object v10, v0, v10

    aget-object v11, v5, v9

    invoke-static {v10, v8, v11, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 35
    :cond_0
    new-array v9, v3, [I

    .line 36
    move v10, v8

    :goto_1
    move/from16 v11, p2

    if-ge v10, v11, :cond_7

    .line 37
    move v12, v8

    :goto_2
    if-ge v12, v3, :cond_1

    aget-object v13, v0, v12

    invoke-static {v13, v5}, Lcom/cyril/codec/Rvq;->indexOfNearest([F[[F)I

    move-result v13

    aput v13, v9, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 38
    :cond_1
    new-array v12, v4, [I

    aput v7, v12, v6

    aput v1, v12, v8

    sget-object v13, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v13, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[F

    .line 39
    new-array v13, v1, [I

    .line 40
    move v14, v8

    :goto_3
    if-ge v14, v3, :cond_3

    .line 41
    aget v15, v9, v14

    .line 42
    aget v16, v13, v15

    add-int/lit8 v16, v16, 0x1

    aput v16, v13, v15

    .line 43
    move v4, v8

    :goto_4
    if-ge v4, v7, :cond_2

    aget-object v16, v12, v15

    aget v17, v16, v4

    aget-object v18, v0, v14

    aget v18, v18, v4

    add-float v17, v17, v18

    aput v17, v16, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 40
    :cond_2
    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x2

    goto :goto_3

    .line 45
    :cond_3
    move v4, v8

    :goto_5
    if-ge v4, v1, :cond_6

    .line 46
    aget v14, v13, v4

    if-lez v14, :cond_5

    .line 47
    aget v14, v13, v4

    int-to-float v14, v14

    const/high16 v15, 0x3f800000    # 1.0f

    div-float/2addr v15, v14

    .line 48
    move v14, v8

    :goto_6
    if-ge v14, v7, :cond_4

    aget-object v16, v5, v4

    aget-object v17, v12, v4

    aget v17, v17, v14

    mul-float v17, v17, v15

    aput v17, v16, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    .line 49
    :cond_4
    goto :goto_7

    .line 50
    :cond_5
    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v14

    aget-object v14, v0, v14

    aget-object v15, v5, v4

    invoke-static {v14, v8, v15, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 45
    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 36
    :cond_6
    add-int/lit8 v10, v10, 0x1

    const/4 v4, 0x2

    goto :goto_1

    .line 54
    :cond_7
    return-object v5
.end method

.method public static nearest([F[[F)[F
    .locals 0

    .line 58
    invoke-static {p0, p1}, Lcom/cyril/codec/Rvq;->indexOfNearest([F[[F)I

    move-result p0

    aget-object p0, p1, p0

    return-object p0
.end method

.method public static train([[FIIIJ)[[[F
    .locals 15

    .line 16
    move-object v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x3

    new-array v3, v3, [I

    const/4 v4, 0x2

    const/16 v5, 0x8

    aput v5, v3, v4

    const/4 v6, 0x1

    aput v2, v3, v6

    const/4 v7, 0x0

    aput v1, v3, v7

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[F

    .line 17
    array-length v8, v0

    new-array v4, v4, [I

    aput v5, v4, v6

    aput v8, v4, v7

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[F

    .line 18
    move v6, v7

    :goto_0
    array-length v8, v0

    if-ge v6, v8, :cond_0

    aget-object v8, v0, v6

    aget-object v9, v4, v6

    invoke-static {v8, v7, v9, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 19
    :cond_0
    move v6, v7

    :goto_1
    if-ge v6, v1, :cond_3

    .line 20
    int-to-long v8, v6

    const-wide/16 v10, 0x1eef

    mul-long/2addr v8, v10

    add-long v8, p4, v8

    move/from16 v10, p3

    invoke-static {v4, v2, v10, v8, v9}, Lcom/cyril/codec/Rvq;->kmeans([[FIIJ)[[F

    move-result-object v8

    aput-object v8, v3, v6

    .line 21
    move v8, v7

    :goto_2
    array-length v9, v0

    if-ge v8, v9, :cond_2

    .line 22
    aget-object v9, v4, v8

    aget-object v11, v3, v6

    invoke-static {v9, v11}, Lcom/cyril/codec/Rvq;->nearest([F[[F)[F

    move-result-object v9

    .line 23
    move v11, v7

    :goto_3
    if-ge v11, v5, :cond_1

    aget-object v12, v4, v8

    aget v13, v12, v11

    aget v14, v9, v11

    sub-float/2addr v13, v14

    aput v13, v12, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 21
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 19
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 26
    :cond_3
    return-object v3
.end method
