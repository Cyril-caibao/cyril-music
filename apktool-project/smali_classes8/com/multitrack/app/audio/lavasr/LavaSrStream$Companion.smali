.class public final Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;
.super Ljava/lang/Object;
.source "LavaSrStream.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/lavasr/LavaSrStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0008\n\u0002\u0010\u0011\n\u0002\u0010\u0014\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J9\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\u0006\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0017R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;",
        "",
        "()V",
        "BLOCK_FRAMES",
        "",
        "BLOCK_LEN",
        "FMAX",
        "",
        "HOP",
        "MEL_SR",
        "N_FFT",
        "N_MELS",
        "OUT_Q",
        "PAD",
        "RING",
        "buildMelFilterbank",
        "",
        "",
        "sr",
        "nFft",
        "nMels",
        "fmin",
        "fmax",
        "(IIIFF)[[F",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;-><init>()V

    return-void
.end method

.method private static final buildMelFilterbank$hz2mel(DDDDD)D
    .locals 2

    cmpg-double v0, p8, p0

    if-gez v0, :cond_0

    div-double v0, p8, p2

    goto :goto_0

    :cond_0
    div-double v0, p8, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    div-double/2addr v0, p6

    add-double/2addr v0, p4

    :goto_0
    return-wide v0
.end method

.method private static final buildMelFilterbank$mel2hz(DDDDD)D
    .locals 2

    cmpg-double v0, p8, p0

    if-gez v0, :cond_0

    mul-double v0, p8, p2

    goto :goto_0

    :cond_0
    sub-double v0, p8, p0

    mul-double/2addr v0, p6

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    mul-double/2addr v0, p4

    :goto_0
    return-wide v0
.end method


# virtual methods
.method public final buildMelFilterbank(IIIFF)[[F
    .locals 39

    move/from16 v0, p2

    move/from16 v1, p3

    const-wide v12, 0x4050aaaaaaaaaaabL    # 66.66666666666667

    const-wide v14, 0x408f400000000000L    # 1000.0

    div-double v16, v14, v12

    const-wide v2, 0x401999999999999aL    # 6.4

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x403b000000000000L    # 27.0

    div-double v18, v2, v4

    move/from16 v10, p4

    float-to-double v8, v10

    move-wide v2, v14

    move-wide v4, v12

    move-wide/from16 v6, v16

    move-wide/from16 v20, v8

    move-wide/from16 v8, v18

    move-wide/from16 v10, v20

    invoke-static/range {v2 .. v11}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;->buildMelFilterbank$hz2mel(DDDDD)D

    move-result-wide v20

    move/from16 v10, p5

    float-to-double v8, v10

    move-wide/from16 v22, v8

    move-wide/from16 v8, v18

    move-wide/from16 v10, v22

    invoke-static/range {v2 .. v11}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;->buildMelFilterbank$hz2mel(DDDDD)D

    move-result-wide v22

    add-int/lit8 v10, v1, 0x2

    new-array v11, v10, [D

    const/16 v24, 0x0

    move/from16 v8, v24

    :goto_0
    if-ge v8, v10, :cond_0

    sub-double v2, v22, v20

    int-to-double v4, v8

    mul-double/2addr v2, v4

    add-int/lit8 v4, v1, 0x1

    int-to-double v4, v4

    div-double/2addr v2, v4

    add-double v25, v20, v2

    move-wide/from16 v2, v16

    move-wide v4, v12

    move-wide v6, v14

    move/from16 v27, v8

    move-wide/from16 v8, v18

    move/from16 v28, v10

    move-object/from16 v29, v11

    move-wide/from16 v10, v25

    invoke-static/range {v2 .. v11}, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Companion;->buildMelFilterbank$mel2hz(DDDDD)D

    move-result-wide v2

    aput-wide v2, v29, v27

    add-int/lit8 v8, v27, 0x1

    move/from16 v10, v28

    move-object/from16 v11, v29

    goto :goto_0

    :cond_0
    move-object/from16 v29, v11

    move-object/from16 v2, v29

    div-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x1

    new-array v4, v3, [D

    move/from16 v5, v24

    :goto_1
    if-ge v5, v3, :cond_1

    int-to-double v6, v5

    move/from16 v8, p1

    int-to-double v9, v8

    mul-double/2addr v6, v9

    int-to-double v9, v0

    div-double/2addr v6, v9

    aput-wide v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    move/from16 v8, p1

    move-object v3, v4

    new-array v4, v1, [[F

    move/from16 v5, v24

    :goto_2
    if-ge v5, v1, :cond_6

    aget-wide v6, v2, v5

    add-int/lit8 v9, v5, 0x1

    aget-wide v10, v2, v9

    add-int/lit8 v25, v5, 0x2

    aget-wide v25, v2, v25

    move-object/from16 v27, v2

    sub-double v1, v25, v6

    move/from16 v28, v9

    const-wide v8, 0x3d719799812dea11L    # 1.0E-12

    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    const-wide/high16 v29, 0x4000000000000000L    # 2.0

    div-double v29, v29, v1

    div-int/lit8 v1, v0, 0x2

    add-int/lit8 v1, v1, 0x1

    new-array v2, v1, [F

    move/from16 v8, v24

    :goto_3
    if-ge v8, v1, :cond_5

    aget-wide v33, v3, v8

    nop

    cmpg-double v9, v33, v6

    if-ltz v9, :cond_4

    cmpl-double v9, v33, v25

    if-lez v9, :cond_2

    move v9, v1

    move-wide/from16 v37, v6

    move-wide/from16 v31, v12

    const-wide v6, 0x3d719799812dea11L    # 1.0E-12

    goto :goto_4

    :cond_2
    cmpg-double v9, v33, v10

    if-gtz v9, :cond_3

    sub-double v35, v33, v6

    move v9, v1

    sub-double v0, v10, v6

    move-wide/from16 v37, v6

    const-wide v6, 0x3d719799812dea11L    # 1.0E-12

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    div-double v35, v35, v0

    move-wide/from16 v31, v12

    goto :goto_5

    :cond_3
    move v9, v1

    move-wide/from16 v37, v6

    const-wide v6, 0x3d719799812dea11L    # 1.0E-12

    sub-double v0, v25, v33

    move-wide/from16 v31, v12

    sub-double v12, v25, v10

    invoke-static {v12, v13, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    div-double v35, v0, v12

    goto :goto_5

    :cond_4
    move v9, v1

    move-wide/from16 v37, v6

    move-wide/from16 v31, v12

    const-wide v6, 0x3d719799812dea11L    # 1.0E-12

    :goto_4
    const-wide/16 v35, 0x0

    :goto_5
    move-wide/from16 v0, v35

    mul-double v12, v0, v29

    double-to-float v0, v12

    aput v0, v2, v8

    add-int/lit8 v8, v8, 0x1

    move/from16 v0, p2

    move v1, v9

    move-wide/from16 v12, v31

    move-wide/from16 v6, v37

    goto :goto_3

    :cond_5
    move-wide/from16 v37, v6

    move-wide/from16 v31, v12

    aput-object v2, v4, v5

    move/from16 v8, p1

    move/from16 v0, p2

    move/from16 v1, p3

    move-object/from16 v2, v27

    move/from16 v5, v28

    goto/16 :goto_2

    :cond_6
    return-object v4
.end method
