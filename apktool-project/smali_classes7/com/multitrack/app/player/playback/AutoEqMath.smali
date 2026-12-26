.class public final Lcom/multitrack/app/player/playback/AutoEqMath;
.super Ljava/lang/Object;
.source "AutoEqMath.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u0006\n\u0002\u0008\u0007\n\u0002\u0010\u0014\n\u0002\u0008\u0007\n\u0002\u0010\u0013\n\u0002\u0008\u0007\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J \u0010\u0018\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u001c\u001a\u00020\u0004J\u000e\u0010\u001d\u001a\u00020\u00042\u0006\u0010\u001e\u001a\u00020\u0012J\u0010\u0010\u001f\u001a\u00020\n2\u0006\u0010 \u001a\u00020\nH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0011\u001a\u00020\u0012\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/AutoEqMath;",
        "",
        "()V",
        "BOOST_BUDGET",
        "",
        "CUT_BUDGET",
        "CUT_SMOOTH",
        "CUT_STEP",
        "DEADBAND",
        "EMPTY_BAND_DB",
        "",
        "KNEE",
        "KNEE_SOFT",
        "LOW_CUT_SCALE",
        "MAX_BOOST",
        "MAX_CUT",
        "REF_UNRELIABLE_DB",
        "RULER",
        "",
        "getRULER",
        "()[F",
        "SILENCE_PEAK",
        "SMOOTH",
        "STEP_LIMIT",
        "computeTargets",
        "band",
        "",
        "prev",
        "peak",
        "makeup",
        "curve",
        "softCorrection",
        "dev",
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

.field public static final BOOST_BUDGET:F = 4.5f

.field public static final CUT_BUDGET:F = 4.0f

.field public static final CUT_SMOOTH:F = 0.3f

.field public static final CUT_STEP:F = 1.5f

.field public static final DEADBAND:F = 2.0f

.field public static final EMPTY_BAND_DB:D = 40.0

.field public static final INSTANCE:Lcom/multitrack/app/player/playback/AutoEqMath;

.field public static final KNEE:F = 0.65f

.field public static final KNEE_SOFT:F = 8.0f

.field public static final LOW_CUT_SCALE:F = 0.6f

.field public static final MAX_BOOST:F = 4.0f

.field public static final MAX_CUT:F = -3.5f

.field public static final REF_UNRELIABLE_DB:D = 35.0

.field private static final RULER:[F

.field public static final SILENCE_PEAK:F = 0.002f

.field public static final SMOOTH:F = 0.35f

.field public static final STEP_LIMIT:F = 1.5f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/playback/AutoEqMath;

    invoke-direct {v0}, Lcom/multitrack/app/player/playback/AutoEqMath;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/playback/AutoEqMath;->INSTANCE:Lcom/multitrack/app/player/playback/AutoEqMath;

    .line 57
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/multitrack/app/player/playback/AutoEqMath;->RULER:[F

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/AutoEqMath;->$stable:I

    return-void

    nop

    :array_0
    .array-data 4
        0x41700000    # 15.0f
        0x41400000    # 12.0f
        0x41100000    # 9.0f
        0x40c00000    # 6.0f
        0x40400000    # 3.0f
        0x0
        -0x3fc00000    # -3.0f
        -0x3f400000    # -6.0f
        -0x3ef00000    # -9.0f
        -0x3ec00000    # -12.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final softCorrection(D)D
    .locals 10
    .param p1, "dev"    # D

    .line 209
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    .line 210
    .local v0, "a":D
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    cmpg-double v2, v0, v2

    if-gtz v2, :cond_0

    const-wide/16 v2, 0x0

    return-wide v2

    .line 211
    :cond_0
    const/high16 v2, 0x40000000    # 2.0f

    float-to-double v2, v2

    sub-double v2, v0, v2

    .line 212
    .local v2, "over":D
    const v4, 0x3f266666    # 0.65f

    float-to-double v4, v4

    mul-double/2addr v4, v2

    const/high16 v6, 0x41000000    # 8.0f

    float-to-double v6, v6

    div-double v6, v2, v6

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    add-double/2addr v6, v8

    div-double/2addr v4, v6

    .line 213
    .local v4, "corr":D
    invoke-static {p1, p2}, Ljava/lang/Math;->signum(D)D

    move-result-wide v6

    neg-double v6, v6

    mul-double/2addr v6, v4

    return-wide v6
.end method


# virtual methods
.method public final computeTargets([D[FF)[F
    .locals 22
    .param p1, "band"    # [D
    .param p2, "prev"    # [F
    .param p3, "peak"    # F

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "band"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "prev"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    const v2, 0x3b03126f    # 0.002f

    cmpg-float v2, p3, v2

    const/4 v3, 0x0

    if-gez v2, :cond_0

    return-object v3

    .line 139
    :cond_0
    const-wide/16 v4, 0x0

    .line 140
    .local v4, "sum":D
    array-length v2, v0

    const/4 v7, 0x0

    :goto_0
    const-wide/16 v8, 0x0

    if-ge v7, v2, :cond_3

    aget-wide v11, v0, v7

    .local v11, "v":D
    invoke-static {v11, v12}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v13

    if-nez v13, :cond_1

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    move-result v13

    if-nez v13, :cond_1

    const/4 v10, 0x1

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    :goto_1
    if-eqz v10, :cond_2

    cmpl-double v8, v11, v8

    if-lez v8, :cond_2

    add-double/2addr v4, v11

    .end local v11    # "v":D
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 141
    :cond_3
    const-wide v11, 0x3d719799812dea11L    # 1.0E-12

    cmpg-double v2, v4, v11

    if-gtz v2, :cond_4

    return-object v3

    .line 143
    :cond_4
    const/16 v2, 0xa

    new-array v3, v2, [D

    .line 144
    .local v3, "db":[D
    const-wide/high16 v13, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    .line 145
    .local v13, "maxDb":D
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2
    if-ge v7, v2, :cond_8

    .line 146
    aget-wide v15, v0, v7

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v17

    if-nez v17, :cond_5

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isNaN(D)Z

    move-result v15

    if-nez v15, :cond_5

    const/4 v15, 0x1

    goto :goto_3

    :cond_5
    const/4 v15, 0x0

    :goto_3
    if-eqz v15, :cond_6

    aget-wide v15, v0, v7

    cmpl-double v15, v15, v8

    if-lez v15, :cond_6

    aget-wide v15, v0, v7

    goto :goto_4

    :cond_6
    move-wide v15, v8

    .line 147
    .local v15, "e":D
    :goto_4
    add-double v17, v15, v11

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->log10(D)D

    move-result-wide v17

    const-wide/high16 v19, 0x4024000000000000L    # 10.0

    mul-double v17, v17, v19

    aput-wide v17, v3, v7

    .line 148
    aget-wide v17, v3, v7

    cmpl-double v17, v17, v13

    if-lez v17, :cond_7

    aget-wide v13, v3, v7

    .line 145
    .end local v15    # "e":D
    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 153
    .end local v7    # "i":I
    :cond_8
    const/4 v7, 0x4

    aget-wide v7, v3, v7

    const/4 v9, 0x5

    aget-wide v11, v3, v9

    add-double/2addr v7, v11

    const/4 v9, 0x6

    aget-wide v11, v3, v9

    add-double/2addr v7, v11

    const-wide/high16 v11, 0x4008000000000000L    # 3.0

    div-double/2addr v7, v11

    .line 154
    .local v7, "ref":D
    const-wide v15, 0x4041800000000000L    # 35.0

    sub-double v15, v13, v15

    cmpg-double v9, v7, v15

    if-gez v9, :cond_9

    sub-double v7, v13, v11

    .line 156
    :cond_9
    new-array v9, v2, [F

    .line 157
    .local v9, "raw":[F
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_5
    const/4 v15, 0x0

    if-ge v11, v2, :cond_c

    .line 160
    aget-wide v16, v3, v11

    const-wide/high16 v18, 0x4044000000000000L    # 40.0

    sub-double v18, v13, v18

    cmpg-double v16, v16, v18

    if-gez v16, :cond_a

    .line 161
    aput v15, v9, v11

    .line 162
    move-object/from16 v6, p0

    move-object/from16 v20, v3

    move-wide/from16 v16, v13

    goto :goto_6

    .line 164
    :cond_a
    aget-wide v16, v3, v11

    sub-double v16, v16, v7

    sget-object v18, Lcom/multitrack/app/player/playback/AutoEqMath;->RULER:[F

    aget v6, v18, v11

    move-object/from16 v20, v3

    .end local v3    # "db":[D
    .local v20, "db":[D
    float-to-double v2, v6

    sub-double v2, v16, v2

    .line 165
    .local v2, "dev":D
    move-object/from16 v6, p0

    move-wide/from16 v16, v13

    .end local v13    # "maxDb":D
    .local v16, "maxDb":D
    invoke-direct {v6, v2, v3}, Lcom/multitrack/app/player/playback/AutoEqMath;->softCorrection(D)D

    move-result-wide v12

    double-to-float v12, v12

    .line 168
    .local v12, "t":F
    cmpg-float v13, v12, v15

    if-gez v13, :cond_b

    const/4 v13, 0x2

    if-gt v11, v13, :cond_b

    const v13, 0x3f19999a    # 0.6f

    mul-float/2addr v12, v13

    .line 169
    :cond_b
    const/high16 v13, -0x3fa00000    # -3.5f

    const/high16 v14, 0x40800000    # 4.0f

    invoke-static {v12, v13, v14}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v13

    aput v13, v9, v11

    .line 157
    .end local v2    # "dev":D
    .end local v12    # "t":F
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v13, v16

    move-object/from16 v3, v20

    const/16 v2, 0xa

    goto :goto_5

    .end local v16    # "maxDb":D
    .end local v20    # "db":[D
    .restart local v3    # "db":[D
    .restart local v13    # "maxDb":D
    :cond_c
    move-object/from16 v6, p0

    move-object/from16 v20, v3

    move-wide/from16 v16, v13

    .line 173
    .end local v3    # "db":[D
    .end local v11    # "i":I
    .end local v13    # "maxDb":D
    .restart local v16    # "maxDb":D
    .restart local v20    # "db":[D
    const/4 v2, 0x0

    .line 174
    .local v2, "pos":F
    array-length v3, v9

    const/4 v11, 0x0

    :goto_7
    if-ge v11, v3, :cond_e

    aget v12, v9, v11

    .local v12, "v":F
    cmpl-float v13, v12, v15

    if-lez v13, :cond_d

    add-float/2addr v2, v12

    .end local v12    # "v":F
    :cond_d
    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    .line 175
    :cond_e
    const/high16 v3, 0x40900000    # 4.5f

    cmpl-float v11, v2, v3

    if-lez v11, :cond_10

    .line 176
    div-float/2addr v3, v2

    .line 177
    .local v3, "k":F
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_8
    const/16 v12, 0xa

    if-ge v11, v12, :cond_10

    aget v12, v9, v11

    cmpl-float v12, v12, v15

    if-lez v12, :cond_f

    aget v12, v9, v11

    mul-float/2addr v12, v3

    aput v12, v9, v11

    :cond_f
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    .line 181
    .end local v3    # "k":F
    .end local v11    # "i":I
    :cond_10
    const/4 v3, 0x0

    .line 182
    .local v3, "neg":F
    array-length v11, v9

    const/4 v12, 0x0

    :goto_9
    if-ge v12, v11, :cond_12

    aget v13, v9, v12

    .local v13, "v":F
    cmpg-float v21, v13, v15

    if-gez v21, :cond_11

    sub-float/2addr v3, v13

    .end local v13    # "v":F
    :cond_11
    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 183
    :cond_12
    const/high16 v11, 0x40800000    # 4.0f

    cmpl-float v12, v3, v11

    if-lez v12, :cond_14

    .line 184
    div-float v12, v11, v3

    .line 185
    .local v12, "k":F
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_a
    const/16 v13, 0xa

    if-ge v11, v13, :cond_14

    aget v13, v9, v11

    cmpg-float v13, v13, v15

    if-gez v13, :cond_13

    aget v13, v9, v11

    mul-float/2addr v13, v12

    aput v13, v9, v11

    :cond_13
    add-int/lit8 v11, v11, 0x1

    goto :goto_a

    .line 189
    .end local v11    # "i":I
    .end local v12    # "k":F
    :cond_14
    const/16 v11, 0xa

    new-array v12, v11, [F

    .line 190
    .local v12, "out":[F
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_b
    if-ge v13, v11, :cond_17

    .line 192
    aget v14, v9, v13

    aget v15, v1, v13

    cmpg-float v14, v14, v15

    if-gez v14, :cond_15

    const/4 v14, 0x1

    goto :goto_c

    :cond_15
    const/4 v14, 0x0

    .line 193
    .local v14, "down":Z
    :goto_c
    if-eqz v14, :cond_16

    const v15, 0x3e99999a    # 0.3f

    goto :goto_d

    :cond_16
    const v15, 0x3eb33333    # 0.35f

    .line 194
    .local v15, "sm":F
    :goto_d
    aget v18, v1, v13

    const/high16 v21, 0x3f800000    # 1.0f

    sub-float v21, v21, v15

    mul-float v18, v18, v21

    aget v21, v9, v13

    mul-float v21, v21, v15

    add-float v10, v18, v21

    .line 195
    .local v10, "want":F
    const/high16 v18, 0x3fc00000    # 1.5f

    .line 196
    .local v18, "step":F
    aget v21, v1, v13

    sub-float v11, v21, v18

    aget v21, v1, v13

    add-float v0, v21, v18

    invoke-static {v10, v11, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    aput v0, v12, v13

    .line 190
    .end local v10    # "want":F
    .end local v14    # "down":Z
    .end local v15    # "sm":F
    .end local v18    # "step":F
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p1

    const/16 v11, 0xa

    goto :goto_b

    .line 198
    .end local v13    # "i":I
    :cond_17
    return-object v12
.end method

.method public final getRULER()[F
    .locals 1

    .line 57
    sget-object v0, Lcom/multitrack/app/player/playback/AutoEqMath;->RULER:[F

    return-object v0
.end method

.method public final makeup([F)F
    .locals 5
    .param p1, "curve"    # [F

    const-string v0, "curve"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    const/4 v0, 0x0

    .line 226
    .local v0, "peak":F
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, p1, v2

    .local v3, "v":F
    cmpl-float v4, v3, v0

    if-lez v4, :cond_0

    move v0, v3

    .end local v3    # "v":F
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 227
    :cond_1
    const/high16 v1, 0x3fc00000    # 1.5f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    return v1

    .line 228
    :cond_2
    float-to-double v1, v0

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    sub-double/2addr v1, v3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    neg-double v1, v1

    const-wide/high16 v3, 0x4034000000000000L    # 20.0

    div-double/2addr v1, v3

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    return v1
.end method
