.class public final Lcom/multitrack/app/audio/Restore;
.super Ljava/lang/Object;
.source "SpectralDenoise.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000e\n\u0002\u0010\u0006\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J(\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000bJ(\u0010\u000c\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\r\u001a\u00020\u000bJ(\u0010\u000e\u001a\u00020\t2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000bJ \u0010\u0010\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\u000bH\u0002J2\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u0014\u001a\u00020\tJ(\u0010\u0015\u001a\u00020\u000b2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u000bJ \u0010\u0017\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u000bH\u0002J\u001e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0011\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u000b\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/multitrack/app/audio/Restore;",
        "",
        "()V",
        "deReverb",
        "",
        "left",
        "",
        "right",
        "sr",
        "",
        "amount",
        "",
        "deSibilance",
        "amountDb",
        "declick",
        "sensitivity",
        "declickChannel",
        "buf",
        "dehum",
        "baseHz",
        "harmonics",
        "detectHumBase",
        "fallback",
        "notch",
        "f",
        "toneAmplitude",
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

.field public static final INSTANCE:Lcom/multitrack/app/audio/Restore;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/Restore;

    invoke-direct {v0}, Lcom/multitrack/app/audio/Restore;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/Restore;->INSTANCE:Lcom/multitrack/app/audio/Restore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic deReverb$default(Lcom/multitrack/app/audio/Restore;[F[FIFILjava/lang/Object;)V
    .locals 0

    .line 419
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/high16 p4, 0x3f000000    # 0.5f

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/Restore;->deReverb([F[FIF)V

    return-void
.end method

.method public static synthetic deSibilance$default(Lcom/multitrack/app/audio/Restore;[F[FIFILjava/lang/Object;)V
    .locals 0

    .line 377
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/high16 p4, 0x41400000    # 12.0f

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/Restore;->deSibilance([F[FIF)V

    return-void
.end method

.method public static synthetic declick$default(Lcom/multitrack/app/audio/Restore;[F[FIFILjava/lang/Object;)I
    .locals 0

    .line 322
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/high16 p4, 0x3f000000    # 0.5f

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/Restore;->declick([F[FIF)I

    move-result p0

    return p0
.end method

.method private final declickChannel([FIF)I
    .locals 26
    .param p1, "buf"    # [F
    .param p2, "sr"    # I
    .param p3, "sensitivity"    # F

    .line 332
    move-object/from16 v0, p1

    array-length v1, v0

    .line 333
    .local v1, "n":I
    const/16 v2, 0x8

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    return v3

    .line 334
    :cond_0
    div-int/lit8 v2, p2, 0x28

    const/16 v4, 0x40

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 336
    .local v2, "win":I
    const/4 v4, 0x0

    .line 337
    .local v4, "count":I
    const/4 v5, 0x2

    .line 338
    .local v5, "i":I
    :goto_0
    add-int/lit8 v6, v1, -0x2

    if-ge v5, v6, :cond_6

    .line 339
    const-wide/16 v6, 0x0

    .line 340
    .local v6, "acc":D
    const/4 v8, 0x0

    .line 341
    .local v8, "cnt":I
    sub-int v9, v5, v2

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 342
    .local v9, "a":I
    add-int/lit8 v10, v1, -0x1

    add-int v11, v5, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 343
    .local v10, "b":I
    move v11, v9

    .line 344
    .local v11, "j":I
    :goto_1
    if-gt v11, v10, :cond_1

    aget v12, v0, v11

    float-to-double v12, v12

    aget v14, v0, v11

    float-to-double v14, v14

    mul-double/2addr v12, v14

    add-double/2addr v6, v12

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v11, v11, 0x8

    goto :goto_1

    .line 345
    :cond_1
    const/4 v12, 0x1

    invoke-static {v12, v8}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-double v12, v12

    div-double v12, v6, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    .line 346
    .local v12, "rms":D
    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    move/from16 v3, p3

    invoke-static {v3, v14, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v14

    float-to-double v14, v14

    .line 347
    .local v14, "sens":D
    const-wide v16, 0x4003333333333333L    # 2.4

    mul-double v16, v16, v14

    const-wide v18, 0x400999999999999aL    # 3.2

    sub-double v18, v18, v16

    move/from16 v16, v2

    .end local v2    # "win":I
    .local v16, "win":I
    mul-double v2, v12, v18

    double-to-float v2, v2

    const v3, 0x3c449ba6    # 0.012f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 348
    .local v2, "thresh":F
    add-int/lit8 v3, v5, -0x1

    aget v3, v0, v3

    add-int/lit8 v17, v5, 0x1

    aget v17, v0, v17

    add-float v3, v3, v17

    const/high16 v17, 0x3f000000    # 0.5f

    mul-float v3, v3, v17

    .line 349
    .local v3, "pred":F
    aget v18, v0, v5

    sub-float v18, v18, v3

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(F)F

    move-result v18

    .line 350
    .local v18, "err":F
    cmpl-float v19, v18, v2

    if-lez v19, :cond_5

    .line 352
    move/from16 v19, v5

    move/from16 v20, v3

    move/from16 v3, v19

    .line 353
    .local v3, "e":I
    .local v20, "pred":F
    :goto_2
    move-wide/from16 v21, v6

    .end local v6    # "acc":D
    .local v21, "acc":D
    add-int/lit8 v6, v1, -0x1

    if-ge v3, v6, :cond_2

    aget v6, v0, v3

    add-int/lit8 v7, v3, -0x1

    aget v7, v0, v7

    add-int/lit8 v19, v3, 0x1

    aget v19, v0, v19

    add-float v7, v7, v19

    mul-float v7, v7, v17

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v2

    cmpl-float v6, v6, v7

    if-lez v6, :cond_2

    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v6, v21

    goto :goto_2

    .line 354
    :cond_2
    add-int/lit8 v6, v1, -0x1

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 355
    .local v6, "endLen":I
    add-int/lit8 v7, v5, -0x1

    aget v7, v0, v7

    .line 356
    .local v7, "x0":F
    aget v17, v0, v6

    .line 357
    .local v17, "x1":F
    add-int/lit8 v19, v5, -0x1

    move/from16 v23, v1

    .end local v1    # "n":I
    .local v23, "n":I
    sub-int v1, v6, v19

    .line 358
    .local v1, "span":I
    if-lez v1, :cond_4

    .line 359
    move/from16 v19, v5

    move/from16 v24, v2

    move/from16 v2, v19

    .local v2, "k":I
    .local v24, "thresh":F
    :goto_3
    if-ge v2, v6, :cond_3

    .line 360
    add-int/lit8 v19, v5, -0x1

    move/from16 v25, v3

    .end local v3    # "e":I
    .local v25, "e":I
    sub-int v3, v2, v19

    int-to-float v3, v3

    move/from16 v19, v8

    .end local v8    # "cnt":I
    .local v19, "cnt":I
    int-to-float v8, v1

    div-float/2addr v3, v8

    .line 361
    .local v3, "t":F
    sub-float v8, v17, v7

    mul-float/2addr v8, v3

    add-float/2addr v8, v7

    aput v8, v0, v2

    .line 359
    .end local v3    # "t":F
    add-int/lit8 v2, v2, 0x1

    move/from16 v8, v19

    move/from16 v3, v25

    goto :goto_3

    .end local v19    # "cnt":I
    .end local v25    # "e":I
    .local v3, "e":I
    .restart local v8    # "cnt":I
    :cond_3
    move/from16 v25, v3

    move/from16 v19, v8

    .line 363
    .end local v2    # "k":I
    .end local v3    # "e":I
    .end local v8    # "cnt":I
    .restart local v19    # "cnt":I
    .restart local v25    # "e":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 358
    .end local v19    # "cnt":I
    .end local v24    # "thresh":F
    .end local v25    # "e":I
    .local v2, "thresh":F
    .restart local v3    # "e":I
    .restart local v8    # "cnt":I
    :cond_4
    move/from16 v24, v2

    move/from16 v25, v3

    move/from16 v19, v8

    .line 365
    .end local v2    # "thresh":F
    .end local v3    # "e":I
    .end local v8    # "cnt":I
    .restart local v19    # "cnt":I
    .restart local v24    # "thresh":F
    .restart local v25    # "e":I
    :goto_4
    add-int/lit8 v5, v6, 0x1

    move/from16 v2, v16

    move/from16 v1, v23

    const/4 v3, 0x0

    .end local v1    # "span":I
    .end local v6    # "endLen":I
    .end local v7    # "x0":F
    .end local v17    # "x1":F
    .end local v25    # "e":I
    goto/16 :goto_0

    .line 367
    .end local v19    # "cnt":I
    .end local v20    # "pred":F
    .end local v21    # "acc":D
    .end local v23    # "n":I
    .end local v24    # "thresh":F
    .local v1, "n":I
    .restart local v2    # "thresh":F
    .local v3, "pred":F
    .local v6, "acc":D
    .restart local v8    # "cnt":I
    :cond_5
    move/from16 v23, v1

    move/from16 v24, v2

    move/from16 v20, v3

    move-wide/from16 v21, v6

    move/from16 v19, v8

    .end local v1    # "n":I
    .end local v2    # "thresh":F
    .end local v3    # "pred":F
    .end local v6    # "acc":D
    .end local v8    # "cnt":I
    .end local v9    # "a":I
    .end local v10    # "b":I
    .end local v11    # "j":I
    .end local v12    # "rms":D
    .end local v14    # "sens":D
    .end local v18    # "err":F
    .restart local v23    # "n":I
    add-int/lit8 v5, v5, 0x1

    move/from16 v2, v16

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 370
    .end local v16    # "win":I
    .end local v23    # "n":I
    .restart local v1    # "n":I
    .local v2, "win":I
    :cond_6
    return v4
.end method

.method public static synthetic dehum$default(Lcom/multitrack/app/audio/Restore;[F[FIFIILjava/lang/Object;)V
    .locals 6

    .line 260
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    const/high16 p4, 0x42480000    # 50.0f

    :cond_0
    move v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    const/16 p5, 0x8

    :cond_1
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Restore;->dehum([F[FIFI)V

    return-void
.end method

.method private static final detectHumBase$band(II[F[FF)D
    .locals 11
    .param p0, "$sr"    # I
    .param p1, "n"    # I
    .param p2, "$left"    # [F
    .param p3, "$right"    # [F
    .param p4, "f"    # F

    .line 280
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p4

    mul-double/2addr v2, v0

    int-to-double v0, p0

    div-double/2addr v2, v0

    .line 281
    .local v2, "w":D
    const-wide/16 v0, 0x0

    .line 282
    .local v0, "re":D
    const-wide/16 v4, 0x0

    .line 283
    .local v4, "im":D
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, p1, :cond_0

    .line 284
    aget v7, p2, v6

    aget v8, p3, v6

    add-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v7, v9

    .line 285
    .local v7, "x":D
    int-to-double v9, v6

    mul-double/2addr v9, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double/2addr v9, v7

    add-double/2addr v0, v9

    .line 286
    int-to-double v9, v6

    mul-double/2addr v9, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double/2addr v9, v7

    add-double/2addr v4, v9

    .line 283
    .end local v7    # "x":D
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 288
    .end local v6    # "i":I
    :cond_0
    mul-double v6, v0, v0

    mul-double v8, v4, v4

    add-double/2addr v6, v8

    return-wide v6
.end method

.method public static synthetic detectHumBase$default(Lcom/multitrack/app/audio/Restore;[F[FIFILjava/lang/Object;)F
    .locals 0

    .line 275
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/high16 p4, 0x42480000    # 50.0f

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/Restore;->detectHumBase([F[FIF)F

    move-result p0

    return p0
.end method

.method private final notch([FIF)V
    .locals 36
    .param p1, "buf"    # [F
    .param p2, "sr"    # I
    .param p3, "f"    # F

    .line 296
    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-lez v3, :cond_2

    int-to-float v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_0

    goto :goto_1

    .line 297
    :cond_0
    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v5, v2

    mul-double/2addr v5, v3

    int-to-double v3, v1

    div-double/2addr v5, v3

    .line 298
    .local v5, "w0":D
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    const-wide/high16 v7, 0x404e000000000000L    # 60.0

    div-double/2addr v3, v7

    .line 299
    .local v3, "alpha":D
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    add-double v9, v3, v7

    .line 300
    .local v9, "a0":D
    div-double v11, v7, v9

    .line 301
    .local v11, "b0":D
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    const-wide/high16 v15, -0x4000000000000000L    # -2.0

    mul-double/2addr v13, v15

    div-double/2addr v13, v9

    .line 302
    .local v13, "b1":D
    div-double v17, v7, v9

    .line 303
    .local v17, "b2":D
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v19

    mul-double v19, v19, v15

    div-double v19, v19, v9

    .line 304
    .local v19, "a1":D
    sub-double/2addr v7, v3

    div-double/2addr v7, v9

    .line 305
    .local v7, "a2":D
    const-wide/16 v15, 0x0

    .local v15, "x1":D
    const-wide/16 v21, 0x0

    .local v21, "x2":D
    const-wide/16 v23, 0x0

    .local v23, "y1":D
    const-wide/16 v25, 0x0

    .line 306
    .local v25, "y2":D
    const/16 v27, 0x0

    .local v27, "i":I
    array-length v1, v0

    move/from16 v2, v27

    .end local v27    # "i":I
    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 307
    move/from16 v27, v1

    aget v1, v0, v2

    move-wide/from16 v28, v3

    .end local v3    # "alpha":D
    .local v28, "alpha":D
    float-to-double v3, v1

    .line 308
    .local v3, "x":D
    mul-double v30, v11, v3

    mul-double v32, v13, v15

    add-double v30, v30, v32

    mul-double v32, v17, v21

    add-double v30, v30, v32

    mul-double v32, v19, v23

    sub-double v30, v30, v32

    mul-double v32, v7, v25

    move-wide/from16 v34, v5

    .end local v5    # "w0":D
    .local v34, "w0":D
    sub-double v5, v30, v32

    .line 309
    .local v5, "y":D
    move-wide/from16 v21, v15

    move-wide v15, v3

    .line 310
    move-wide/from16 v25, v23

    move-wide/from16 v23, v5

    .line 311
    double-to-float v1, v5

    aput v1, v0, v2

    .line 306
    .end local v3    # "x":D
    .end local v5    # "y":D
    add-int/lit8 v2, v2, 0x1

    move/from16 v1, v27

    move-wide/from16 v3, v28

    move-wide/from16 v5, v34

    goto :goto_0

    .line 313
    .end local v2    # "i":I
    .end local v28    # "alpha":D
    .end local v34    # "w0":D
    .local v3, "alpha":D
    .local v5, "w0":D
    :cond_1
    return-void

    .line 296
    .end local v3    # "alpha":D
    .end local v5    # "w0":D
    .end local v7    # "a2":D
    .end local v9    # "a0":D
    .end local v11    # "b0":D
    .end local v13    # "b1":D
    .end local v15    # "x1":D
    .end local v17    # "b2":D
    .end local v19    # "a1":D
    .end local v21    # "x2":D
    .end local v23    # "y1":D
    .end local v25    # "y2":D
    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public final deReverb([F[FIF)V
    .locals 26
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "amount"    # F

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p4

    const-string v0, "left"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 420
    new-instance v0, Lcom/multitrack/app/audio/Stft;

    const/16 v1, 0x800

    const/16 v2, 0x200

    invoke-direct {v0, v1, v2}, Lcom/multitrack/app/audio/Stft;-><init>(II)V

    move-object v9, v0

    .line 421
    .local v9, "stft":Lcom/multitrack/app/audio/Stft;
    invoke-virtual {v9}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v10

    .line 422
    .local v10, "bins":I
    new-array v11, v10, [F

    .line 423
    .local v11, "magL":[F
    new-array v12, v10, [F

    .line 424
    .local v12, "magR":[F
    new-array v13, v10, [F

    .line 425
    .local v13, "reL":[F
    new-array v14, v10, [F

    .line 426
    .local v14, "imL":[F
    new-array v15, v10, [F

    .line 427
    .local v15, "reR":[F
    new-array v5, v10, [F

    .line 428
    .local v5, "imR":[F
    new-array v4, v10, [F

    .line 429
    .local v4, "envL":[F
    new-array v3, v10, [F

    .line 430
    .local v3, "envR":[F
    const/4 v2, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v8, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    const/high16 v16, -0x3e700000    # -18.0f

    mul-float v0, v0, v16

    const/high16 v16, 0x40800000    # 4.0f

    sub-float v0, v0, v16

    float-to-double v1, v0

    const-wide/high16 v18, 0x4034000000000000L    # 20.0

    div-double v1, v1, v18

    move-object/from16 v19, v3

    move-object/from16 v18, v4

    .end local v3    # "envR":[F
    .end local v4    # "envL":[F
    .local v18, "envL":[F
    .local v19, "envR":[F
    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v4, v0

    .line 431
    .local v4, "floorGain":F
    array-length v0, v6

    array-length v1, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 432
    .local v3, "n":I
    new-array v2, v3, [F

    .line 433
    .local v2, "outL":[F
    new-array v1, v3, [F

    .line 434
    .local v1, "outR":[F
    invoke-virtual {v9, v3}, Lcom/multitrack/app/audio/Stft;->frameCount(I)I

    move-result v0

    .line 435
    .local v0, "frames":I
    const/16 v20, 0x0

    move/from16 v7, v20

    .local v7, "f":I
    :goto_0
    const v20, 0x358637bd    # 1.0E-6f

    if-ge v7, v0, :cond_3

    .line 436
    move/from16 v21, v0

    .end local v0    # "frames":I
    .local v21, "frames":I
    move-object v0, v9

    move-object/from16 v22, v1

    const/high16 v6, 0x3f800000    # 1.0f

    .end local v1    # "outR":[F
    .local v22, "outR":[F
    move-object/from16 v1, p1

    move-object/from16 v23, v2

    const/4 v8, 0x0

    .end local v2    # "outL":[F
    .local v23, "outL":[F
    move v2, v7

    move/from16 v24, v3

    move-object/from16 v16, v19

    .end local v3    # "n":I
    .end local v19    # "envR":[F
    .local v16, "envR":[F
    .local v24, "n":I
    move-object v3, v13

    move/from16 v25, v4

    move-object/from16 v17, v18

    .end local v4    # "floorGain":F
    .end local v18    # "envL":[F
    .local v17, "envL":[F
    .local v25, "floorGain":F
    move-object v4, v14

    move-object/from16 v18, v5

    .end local v5    # "imR":[F
    .local v18, "imR":[F
    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Stft;->analyseSpectrum([FI[F[F[F)V

    .line 437
    move-object/from16 v1, p2

    move-object v3, v15

    move-object/from16 v4, v18

    move-object v5, v12

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/Stft;->analyseSpectrum([FI[F[F[F)V

    .line 438
    const/4 v0, 0x0

    .local v0, "b":I
    :goto_1
    if-ge v0, v10, :cond_2

    .line 439
    aget v1, v11, v0

    aget v2, v17, v0

    const v3, 0x3f5c28f6    # 0.86f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v17, v0

    .line 440
    aget v1, v12, v0

    aget v2, v16, v0

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v16, v0

    .line 441
    aget v1, v17, v0

    cmpl-float v1, v1, v20

    const/high16 v2, 0x40200000    # 2.5f

    if-lez v1, :cond_0

    .line 442
    aget v1, v11, v0

    aget v3, v17, v0

    div-float/2addr v1, v3

    invoke-static {v1, v8, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 443
    .local v1, "r":F
    float-to-double v3, v1

    move v5, v8

    mul-float v8, p4, v2

    add-float/2addr v8, v6

    float-to-double v5, v8

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-float v3, v3

    move/from16 v4, v25

    const/high16 v5, 0x3f800000    # 1.0f

    .end local v25    # "floorGain":F
    .restart local v4    # "floorGain":F
    invoke-static {v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    .line 444
    .local v3, "g":F
    aget v5, v13, v0

    mul-float/2addr v5, v3

    aput v5, v13, v0

    .line 445
    aget v5, v14, v0

    mul-float/2addr v5, v3

    aput v5, v14, v0

    goto :goto_2

    .line 441
    .end local v1    # "r":F
    .end local v3    # "g":F
    .end local v4    # "floorGain":F
    .restart local v25    # "floorGain":F
    :cond_0
    move/from16 v4, v25

    .line 447
    .end local v25    # "floorGain":F
    .restart local v4    # "floorGain":F
    :goto_2
    aget v1, v16, v0

    cmpl-float v1, v1, v20

    if-lez v1, :cond_1

    .line 448
    aget v1, v12, v0

    aget v3, v16, v0

    div-float/2addr v1, v3

    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v1, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 449
    .restart local v1    # "r":F
    move/from16 v25, v4

    .end local v4    # "floorGain":F
    .restart local v25    # "floorGain":F
    float-to-double v3, v1

    mul-float v2, v2, p4

    add-float/2addr v2, v5

    move-object v6, v9

    .end local v9    # "stft":Lcom/multitrack/app/audio/Stft;
    .local v6, "stft":Lcom/multitrack/app/audio/Stft;
    float-to-double v8, v2

    invoke-static {v3, v4, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v2, v2

    move/from16 v3, v25

    .end local v25    # "floorGain":F
    .local v3, "floorGain":F
    invoke-static {v2, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    .line 450
    .local v2, "g":F
    aget v4, v15, v0

    mul-float/2addr v4, v2

    aput v4, v15, v0

    .line 451
    move-object/from16 v4, v18

    .end local v18    # "imR":[F
    .local v4, "imR":[F
    aget v8, v4, v0

    mul-float/2addr v8, v2

    aput v8, v4, v0

    goto :goto_3

    .line 447
    .end local v1    # "r":F
    .end local v2    # "g":F
    .end local v3    # "floorGain":F
    .end local v6    # "stft":Lcom/multitrack/app/audio/Stft;
    .local v4, "floorGain":F
    .restart local v9    # "stft":Lcom/multitrack/app/audio/Stft;
    .restart local v18    # "imR":[F
    :cond_1
    move v3, v4

    move-object v6, v9

    move-object/from16 v4, v18

    const/high16 v5, 0x3f800000    # 1.0f

    .line 438
    .end local v9    # "stft":Lcom/multitrack/app/audio/Stft;
    .end local v18    # "imR":[F
    .restart local v3    # "floorGain":F
    .local v4, "imR":[F
    .restart local v6    # "stft":Lcom/multitrack/app/audio/Stft;
    :goto_3
    add-int/lit8 v0, v0, 0x1

    move/from16 v25, v3

    move-object/from16 v18, v4

    move-object v9, v6

    const/4 v8, 0x0

    move v6, v5

    goto/16 :goto_1

    .end local v3    # "floorGain":F
    .end local v4    # "imR":[F
    .end local v6    # "stft":Lcom/multitrack/app/audio/Stft;
    .restart local v9    # "stft":Lcom/multitrack/app/audio/Stft;
    .restart local v18    # "imR":[F
    .restart local v25    # "floorGain":F
    :cond_2
    move v5, v6

    move-object v6, v9

    move-object/from16 v4, v18

    move/from16 v3, v25

    .line 454
    .end local v0    # "b":I
    .end local v9    # "stft":Lcom/multitrack/app/audio/Stft;
    .end local v18    # "imR":[F
    .end local v25    # "floorGain":F
    .restart local v3    # "floorGain":F
    .restart local v4    # "imR":[F
    .restart local v6    # "stft":Lcom/multitrack/app/audio/Stft;
    move-object/from16 v0, v23

    .end local v23    # "outL":[F
    .local v0, "outL":[F
    invoke-virtual {v6, v7, v13, v14, v0}, Lcom/multitrack/app/audio/Stft;->synthesiseSpectrum(I[F[F[F)V

    .line 455
    move-object/from16 v1, v22

    .end local v22    # "outR":[F
    .local v1, "outR":[F
    invoke-virtual {v6, v7, v15, v4, v1}, Lcom/multitrack/app/audio/Stft;->synthesiseSpectrum(I[F[F[F)V

    .line 435
    add-int/lit8 v7, v7, 0x1

    move/from16 v8, p4

    move-object v2, v0

    move-object v5, v4

    move-object/from16 v19, v16

    move-object/from16 v18, v17

    move/from16 v0, v21

    move-object/from16 v6, p1

    move v4, v3

    move/from16 v3, v24

    goto/16 :goto_0

    .end local v6    # "stft":Lcom/multitrack/app/audio/Stft;
    .end local v16    # "envR":[F
    .end local v17    # "envL":[F
    .end local v21    # "frames":I
    .end local v24    # "n":I
    .local v0, "frames":I
    .local v2, "outL":[F
    .local v3, "n":I
    .local v4, "floorGain":F
    .restart local v5    # "imR":[F
    .restart local v9    # "stft":Lcom/multitrack/app/audio/Stft;
    .local v18, "envL":[F
    .restart local v19    # "envR":[F
    :cond_3
    move/from16 v21, v0

    move-object v0, v2

    move/from16 v24, v3

    move v3, v4

    move-object v4, v5

    move-object v6, v9

    move-object/from16 v17, v18

    move-object/from16 v16, v19

    const/high16 v5, 0x3f800000    # 1.0f

    .line 457
    .end local v2    # "outL":[F
    .end local v5    # "imR":[F
    .end local v7    # "f":I
    .end local v9    # "stft":Lcom/multitrack/app/audio/Stft;
    .end local v18    # "envL":[F
    .end local v19    # "envR":[F
    .local v0, "outL":[F
    .local v3, "floorGain":F
    .local v4, "imR":[F
    .restart local v6    # "stft":Lcom/multitrack/app/audio/Stft;
    .restart local v16    # "envR":[F
    .restart local v17    # "envL":[F
    .restart local v21    # "frames":I
    .restart local v24    # "n":I
    move/from16 v2, v24

    .end local v24    # "n":I
    .local v2, "n":I
    invoke-virtual {v6, v2}, Lcom/multitrack/app/audio/Stft;->windowSum(I)[F

    move-result-object v7

    .line 458
    .local v7, "wsum":[F
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_4
    if-ge v8, v2, :cond_5

    .line 459
    aget v9, v7, v8

    cmpl-float v9, v9, v20

    if-lez v9, :cond_4

    aget v9, v7, v8

    goto :goto_5

    :cond_4
    move v9, v5

    .line 460
    .local v9, "w":F
    :goto_5
    aget v18, v0, v8

    div-float v18, v18, v9

    aput v18, p1, v8

    .line 461
    aget v18, v1, v8

    div-float v18, v18, v9

    aput v18, p2, v8

    .line 458
    .end local v9    # "w":F
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 463
    .end local v8    # "i":I
    :cond_5
    return-void
.end method

.method public final deSibilance([F[FIF)V
    .locals 21
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "amountDb"    # F

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "left"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "right"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 378
    sget-object v3, Lcom/multitrack/app/audio/SpectralDenoise;->INSTANCE:Lcom/multitrack/app/audio/SpectralDenoise;

    const-string v4, "\u5636\u58f0\u4f30\u8ba1"

    invoke-virtual {v3, v0, v1, v2, v4}, Lcom/multitrack/app/audio/SpectralDenoise;->adaptiveProfile([F[FILjava/lang/String;)Lcom/multitrack/app/audio/NoiseProfile;

    move-result-object v3

    if-nez v3, :cond_0

    return-void

    .line 379
    .local v3, "profile":Lcom/multitrack/app/audio/NoiseProfile;
    :cond_0
    new-instance v4, Lcom/multitrack/app/audio/Stft;

    const/16 v5, 0x200

    const/16 v6, 0x800

    invoke-direct {v4, v6, v5}, Lcom/multitrack/app/audio/Stft;-><init>(II)V

    .line 380
    .local v4, "stft":Lcom/multitrack/app/audio/Stft;
    invoke-virtual {v4}, Lcom/multitrack/app/audio/Stft;->getBins()I

    move-result v5

    .line 381
    .local v5, "bins":I
    const/high16 v7, 0x45480000    # 3200.0f

    int-to-float v8, v2

    div-float/2addr v7, v8

    int-to-float v6, v6

    mul-float/2addr v7, v6

    float-to-int v6, v7

    const/4 v7, 0x0

    invoke-static {v6, v7, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    .line 382
    .local v6, "fromBin":I
    move/from16 v13, p4

    neg-float v7, v13

    float-to-double v7, v7

    const-wide/high16 v9, 0x4034000000000000L    # 20.0

    div-double/2addr v7, v9

    const-wide/high16 v9, 0x4024000000000000L    # 10.0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v14, v7

    .line 383
    .local v14, "floorGain":F
    new-array v15, v5, [F

    .line 384
    .local v15, "mag":[F
    new-array v12, v5, [F

    .line 385
    .local v12, "re":[F
    new-array v11, v5, [F

    .line 387
    .local v11, "im":[F
    const/4 v7, 0x0

    move v10, v7

    .local v10, "ch":I
    :goto_0
    const/4 v7, 0x2

    if-ge v10, v7, :cond_8

    .line 388
    if-nez v10, :cond_1

    move-object v7, v0

    goto :goto_1

    :cond_1
    move-object v7, v1

    :goto_1
    move-object v9, v7

    .line 389
    .local v9, "src":[F
    array-length v8, v9

    .line 390
    .local v8, "n":I
    new-array v7, v8, [F

    .line 391
    .local v7, "out":[F
    invoke-virtual {v4, v8}, Lcom/multitrack/app/audio/Stft;->frameCount(I)I

    move-result v0

    .line 392
    .local v0, "frames":I
    const/16 v16, 0x0

    move/from16 v1, v16

    .local v1, "f":I
    :goto_2
    const/high16 v16, 0x3f800000    # 1.0f

    if-ge v1, v0, :cond_5

    .line 393
    move/from16 v17, v0

    move-object v0, v7

    .end local v7    # "out":[F
    .local v0, "out":[F
    .local v17, "frames":I
    move-object v7, v4

    move v2, v8

    .end local v8    # "n":I
    .local v2, "n":I
    move-object v8, v9

    move-object/from16 v18, v9

    .end local v9    # "src":[F
    .local v18, "src":[F
    move v9, v1

    move/from16 v19, v10

    .end local v10    # "ch":I
    .local v19, "ch":I
    move-object v10, v12

    move-object/from16 v20, v11

    .end local v11    # "im":[F
    .local v20, "im":[F
    move-object v13, v12

    .end local v12    # "re":[F
    .local v13, "re":[F
    move-object v12, v15

    invoke-virtual/range {v7 .. v12}, Lcom/multitrack/app/audio/Stft;->analyseSpectrum([FI[F[F[F)V

    .line 394
    move v7, v6

    .local v7, "b":I
    :goto_3
    if-ge v7, v5, :cond_4

    .line 395
    aget v8, v15, v7

    aget v9, v15, v7

    mul-float/2addr v8, v9

    .line 396
    .local v8, "px":F
    invoke-virtual {v3}, Lcom/multitrack/app/audio/NoiseProfile;->getMagnitude()[F

    move-result-object v9

    aget v9, v9, v7

    invoke-virtual {v3}, Lcom/multitrack/app/audio/NoiseProfile;->getMagnitude()[F

    move-result-object v10

    aget v10, v10, v7

    mul-float/2addr v9, v10

    const/high16 v10, 0x40100000    # 2.25f

    mul-float/2addr v9, v10

    .line 397
    .local v9, "n2":F
    sub-float v10, v8, v9

    div-float/2addr v10, v8

    .line 398
    .local v10, "g":F
    cmpg-float v11, v10, v14

    if-gez v11, :cond_2

    move v10, v14

    .line 399
    :cond_2
    cmpl-float v11, v10, v16

    if-lez v11, :cond_3

    const/high16 v10, 0x3f800000    # 1.0f

    .line 400
    :cond_3
    aget v11, v13, v7

    mul-float/2addr v11, v10

    aput v11, v13, v7

    .line 401
    move-object/from16 v11, v20

    .end local v20    # "im":[F
    .restart local v11    # "im":[F
    aget v12, v11, v7

    mul-float/2addr v12, v10

    aput v12, v11, v7

    .line 394
    .end local v8    # "px":F
    .end local v9    # "n2":F
    .end local v10    # "g":F
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .end local v11    # "im":[F
    .restart local v20    # "im":[F
    :cond_4
    move-object/from16 v11, v20

    .line 403
    .end local v7    # "b":I
    .end local v20    # "im":[F
    .restart local v11    # "im":[F
    invoke-virtual {v4, v1, v13, v11, v0}, Lcom/multitrack/app/audio/Stft;->synthesiseSpectrum(I[F[F[F)V

    .line 392
    add-int/lit8 v1, v1, 0x1

    move-object v7, v0

    move v8, v2

    move-object v12, v13

    move/from16 v0, v17

    move-object/from16 v9, v18

    move/from16 v10, v19

    move/from16 v2, p3

    move/from16 v13, p4

    goto :goto_2

    .end local v2    # "n":I
    .end local v13    # "re":[F
    .end local v17    # "frames":I
    .end local v18    # "src":[F
    .end local v19    # "ch":I
    .local v0, "frames":I
    .local v7, "out":[F
    .local v8, "n":I
    .local v9, "src":[F
    .local v10, "ch":I
    .restart local v12    # "re":[F
    :cond_5
    move/from16 v17, v0

    move-object v0, v7

    move v2, v8

    move-object/from16 v18, v9

    move/from16 v19, v10

    move-object v13, v12

    .line 405
    .end local v1    # "f":I
    .end local v7    # "out":[F
    .end local v8    # "n":I
    .end local v9    # "src":[F
    .end local v10    # "ch":I
    .end local v12    # "re":[F
    .local v0, "out":[F
    .restart local v2    # "n":I
    .restart local v13    # "re":[F
    .restart local v17    # "frames":I
    .restart local v18    # "src":[F
    .restart local v19    # "ch":I
    invoke-virtual {v4, v2}, Lcom/multitrack/app/audio/Stft;->windowSum(I)[F

    move-result-object v1

    .line 406
    .local v1, "wsum":[F
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_4
    if-ge v7, v2, :cond_7

    .line 407
    aget v8, v1, v7

    const v9, 0x358637bd    # 1.0E-6f

    cmpl-float v8, v8, v9

    if-lez v8, :cond_6

    aget v8, v1, v7

    goto :goto_5

    :cond_6
    move/from16 v8, v16

    .line 408
    .local v8, "w":F
    :goto_5
    aget v9, v0, v7

    div-float/2addr v9, v8

    aput v9, v18, v7

    .line 406
    .end local v8    # "w":F
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 387
    .end local v0    # "out":[F
    .end local v1    # "wsum":[F
    .end local v2    # "n":I
    .end local v7    # "i":I
    .end local v17    # "frames":I
    .end local v18    # "src":[F
    :cond_7
    add-int/lit8 v10, v19, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object v12, v13

    move/from16 v13, p4

    .end local v19    # "ch":I
    .restart local v10    # "ch":I
    goto/16 :goto_0

    .line 411
    .end local v10    # "ch":I
    .end local v13    # "re":[F
    .restart local v12    # "re":[F
    :cond_8
    return-void
.end method

.method public final declick([F[FIF)I
    .locals 3
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "sensitivity"    # F

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 323
    const/4 v0, 0x0

    .line 324
    .local v0, "total":I
    const/4 v1, 0x0

    .local v1, "pass":I
    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    .line 325
    invoke-direct {p0, p1, p3, p4}, Lcom/multitrack/app/audio/Restore;->declickChannel([FIF)I

    move-result v2

    add-int/2addr v0, v2

    .line 326
    invoke-direct {p0, p2, p3, p4}, Lcom/multitrack/app/audio/Restore;->declickChannel([FIF)I

    move-result v2

    add-int/2addr v0, v2

    .line 324
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 328
    .end local v1    # "pass":I
    :cond_0
    return v0
.end method

.method public final dehum([F[FIFI)V
    .locals 5
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "baseHz"    # F
    .param p5, "harmonics"    # I

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 261
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/Restore;->detectHumBase([F[FIF)F

    move-result v0

    .line 262
    .local v0, "f0":F
    const/4 v1, 0x1

    .line 263
    .local v1, "h":I
    :goto_0
    if-gt v1, p5, :cond_0

    .line 264
    int-to-float v2, v1

    mul-float/2addr v2, v0

    .line 265
    .local v2, "f":F
    int-to-float v3, p3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    sub-float/2addr v3, v4

    cmpl-float v3, v2, v3

    if-gtz v3, :cond_0

    .line 266
    invoke-direct {p0, p1, p3, v2}, Lcom/multitrack/app/audio/Restore;->notch([FIF)V

    .line 267
    invoke-direct {p0, p2, p3, v2}, Lcom/multitrack/app/audio/Restore;->notch([FIF)V

    .line 268
    invoke-direct {p0, p1, p3, v2}, Lcom/multitrack/app/audio/Restore;->notch([FIF)V

    .line 269
    invoke-direct {p0, p2, p3, v2}, Lcom/multitrack/app/audio/Restore;->notch([FIF)V

    .line 270
    nop

    .end local v2    # "f":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 272
    :cond_0
    return-void
.end method

.method public final detectHumBase([F[FIF)F
    .locals 9
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I
    .param p4, "fallback"    # F

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    array-length v0, p1

    const/high16 v1, 0x10000

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 277
    .local v0, "n":I
    div-int/lit8 v1, p3, 0x4

    if-ge v0, v1, :cond_0

    return p4

    .line 290
    :cond_0
    const/high16 v1, 0x42480000    # 50.0f

    invoke-static {p3, v0, p1, p2, v1}, Lcom/multitrack/app/audio/Restore;->detectHumBase$band(II[F[FF)D

    move-result-wide v2

    .line 291
    .local v2, "e50":D
    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {p3, v0, p1, p2, v4}, Lcom/multitrack/app/audio/Restore;->detectHumBase$band(II[F[FF)D

    move-result-wide v5

    .line 292
    .local v5, "e60":D
    const-wide v7, 0x3ff2666666666666L    # 1.15

    mul-double/2addr v7, v2

    cmpl-double v7, v5, v7

    if-lez v7, :cond_1

    move v1, v4

    :cond_1
    return v1
.end method

.method public final toneAmplitude([FIF)D
    .locals 12
    .param p1, "buf"    # [F
    .param p2, "sr"    # I
    .param p3, "f"    # F

    const-string v0, "buf"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 467
    array-length v0, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 468
    .local v0, "n":I
    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v3, p3

    mul-double/2addr v3, v1

    int-to-double v1, p2

    div-double/2addr v3, v1

    .line 469
    .local v3, "w":D
    const-wide/16 v1, 0x0

    .line 470
    .local v1, "re":D
    const-wide/16 v5, 0x0

    .line 471
    .local v5, "im":D
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v0, :cond_0

    .line 472
    aget v8, p1, v7

    float-to-double v8, v8

    int-to-double v10, v7

    mul-double/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v1, v8

    .line 473
    aget v8, p1, v7

    float-to-double v8, v8

    int-to-double v10, v7

    mul-double/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v5, v8

    .line 471
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 475
    .end local v7    # "i":I
    :cond_0
    mul-double v7, v1, v1

    mul-double v9, v5, v5

    add-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    mul-double/2addr v7, v9

    int-to-double v9, v0

    div-double/2addr v7, v9

    return-wide v7
.end method
