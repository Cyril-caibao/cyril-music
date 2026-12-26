.class public final Lcom/multitrack/app/player/playback/AutoEqBandMap;
.super Ljava/lang/Object;
.source "AutoEqBands.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0000\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/AutoEqBandMap;",
        "",
        "()V",
        "build",
        "Lcom/multitrack/app/player/playback/AutoEqBands;",
        "sampleRate",
        "",
        "fftSize",
        "centers",
        "",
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

.field public static final INSTANCE:Lcom/multitrack/app/player/playback/AutoEqBandMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/playback/AutoEqBandMap;

    invoke-direct {v0}, Lcom/multitrack/app/player/playback/AutoEqBandMap;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/playback/AutoEqBandMap;->INSTANCE:Lcom/multitrack/app/player/playback/AutoEqBandMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final build(II[F)Lcom/multitrack/app/player/playback/AutoEqBands;
    .locals 18
    .param p1, "sampleRate"    # I
    .param p2, "fftSize"    # I
    .param p3, "centers"    # [F

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "centers"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    div-int/lit8 v3, v1, 0x2

    .line 34
    .local v3, "bins":I
    new-array v4, v3, [I

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_0

    const/4 v7, -0x1

    aput v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 35
    .local v4, "map":[I
    :cond_0
    int-to-double v6, v0

    int-to-double v8, v1

    div-double/2addr v6, v8

    .line 36
    .local v6, "hzPerBin":D
    array-length v8, v2

    add-int/lit8 v8, v8, -0x1

    .line 38
    .local v8, "last":I
    const/4 v9, 0x0

    .local v9, "b":I
    array-length v10, v2

    :goto_1
    if-ge v9, v10, :cond_4

    .line 40
    if-nez v9, :cond_1

    const-wide/high16 v11, 0x4034000000000000L    # 20.0

    goto :goto_2

    :cond_1
    add-int/lit8 v11, v9, -0x1

    aget v11, v2, v11

    float-to-double v11, v11

    aget v13, v2, v9

    float-to-double v13, v13

    mul-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    .line 41
    .local v11, "lo":D
    :goto_2
    if-ne v9, v8, :cond_2

    int-to-double v13, v0

    const-wide/high16 v15, 0x4000000000000000L    # 2.0

    div-double/2addr v13, v15

    move-wide/from16 v16, v6

    .end local v6    # "hzPerBin":D
    .local v16, "hzPerBin":D
    const-wide v5, 0x40d3880000000000L    # 20000.0

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    goto :goto_3

    .line 42
    .end local v16    # "hzPerBin":D
    .restart local v6    # "hzPerBin":D
    :cond_2
    move-wide/from16 v16, v6

    .end local v6    # "hzPerBin":D
    .restart local v16    # "hzPerBin":D
    aget v5, v2, v9

    float-to-double v5, v5

    add-int/lit8 v7, v9, 0x1

    aget v7, v2, v7

    float-to-double v13, v7

    mul-double/2addr v5, v13

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    .line 41
    :goto_3
    nop

    .line 43
    .local v5, "hi":D
    div-double v13, v11, v16

    double-to-int v7, v13

    add-int/lit8 v13, v3, -0x1

    const/4 v14, 0x0

    invoke-static {v7, v14, v13}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    .line 44
    .local v7, "i0":I
    div-double v14, v5, v16

    double-to-int v14, v14

    add-int/lit8 v15, v3, -0x1

    const/4 v13, 0x0

    invoke-static {v14, v13, v15}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    .line 46
    .local v14, "i1":I
    move v15, v7

    .local v15, "i":I
    if-gt v15, v14, :cond_3

    :goto_4
    aput v9, v4, v15

    if-eq v15, v14, :cond_3

    add-int/lit8 v15, v15, 0x1

    goto :goto_4

    .line 38
    .end local v5    # "hi":D
    .end local v7    # "i0":I
    .end local v11    # "lo":D
    .end local v14    # "i1":I
    .end local v15    # "i":I
    :cond_3
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v6, v16

    goto :goto_1

    .end local v16    # "hzPerBin":D
    .restart local v6    # "hzPerBin":D
    :cond_4
    move-wide/from16 v16, v6

    const/4 v13, 0x0

    .line 49
    .end local v6    # "hzPerBin":D
    .end local v9    # "b":I
    .restart local v16    # "hzPerBin":D
    array-length v5, v2

    new-array v5, v5, [I

    .line 50
    .local v5, "counts":[I
    array-length v6, v4

    move v7, v13

    :goto_5
    if-ge v7, v6, :cond_6

    aget v9, v4, v7

    .local v9, "v":I
    if-ltz v9, :cond_5

    aget v10, v5, v9

    add-int/lit8 v10, v10, 0x1

    aput v10, v5, v9

    .end local v9    # "v":I
    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 52
    :cond_6
    array-length v6, v2

    new-array v7, v6, [D

    :goto_6
    if-ge v13, v6, :cond_8

    aget v9, v5, v13

    if-lez v9, :cond_7

    aget v9, v5, v13

    int-to-double v9, v9

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    div-double/2addr v11, v9

    goto :goto_7

    :cond_7
    const-wide/16 v11, 0x0

    :goto_7
    aput-wide v11, v7, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_6

    :cond_8
    move-object v6, v7

    .line 53
    .local v6, "norm":[D
    new-instance v7, Lcom/multitrack/app/player/playback/AutoEqBands;

    invoke-direct {v7, v4, v6, v5}, Lcom/multitrack/app/player/playback/AutoEqBands;-><init>([I[D[I)V

    return-object v7
.end method
