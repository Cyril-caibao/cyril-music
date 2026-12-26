.class public final Lcom/multitrack/app/audio/SpectrumAnalyzer;
.super Ljava/lang/Object;
.source "ProQ.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\n\n\u0002\u0010\u0007\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\n\u001a\u00020\u000bJ\u0018\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\u0008H\u0002J\u001e\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00020\u0004J,\u0010\u0013\u001a\u00020\u00082\u0006\u0010\u0014\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u00162\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u00162\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/multitrack/app/audio/SpectrumAnalyzer;",
        "",
        "()V",
        "FFT_N",
        "",
        "filled",
        "pos",
        "ring",
        "",
        "window",
        "clear",
        "",
        "fft",
        "re",
        "im",
        "push",
        "left",
        "right",
        "count",
        "spectrum",
        "bins",
        "minHz",
        "",
        "maxHz",
        "sr",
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

.field private static final FFT_N:I = 0x400

.field public static final INSTANCE:Lcom/multitrack/app/audio/SpectrumAnalyzer;

.field private static filled:I

.field private static pos:I

.field private static final ring:[F

.field private static window:[F


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/multitrack/app/audio/SpectrumAnalyzer;

    invoke-direct {v0}, Lcom/multitrack/app/audio/SpectrumAnalyzer;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/SpectrumAnalyzer;->INSTANCE:Lcom/multitrack/app/audio/SpectrumAnalyzer;

    .line 258
    const/16 v0, 0x400

    new-array v1, v0, [F

    sput-object v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->ring:[F

    .line 260
    new-array v1, v0, [F

    sput-object v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->window:[F

    .line 263
    nop

    .line 264
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 265
    sget-object v2, Lcom/multitrack/app/audio/SpectrumAnalyzer;->window:[F

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v5, v1

    mul-double/2addr v5, v3

    const/16 v3, 0x3ff

    int-to-double v3, v3

    div-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    sub-float/2addr v4, v3

    aput v4, v2, v1

    .line 264
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 267
    .end local v1    # "i":I
    :cond_0
    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/SpectrumAnalyzer;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final fft([F[F)V
    .locals 30
    .param p1, "re"    # [F
    .param p2, "im"    # [F

    .line 312
    move-object/from16 v0, p1

    array-length v1, v0

    .line 313
    .local v1, "n":I
    const/4 v2, 0x0

    .line 314
    .local v2, "j":I
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_2

    .line 315
    shr-int/lit8 v4, v1, 0x1

    .line 316
    .local v4, "bit":I
    :goto_1
    and-int v5, v2, v4

    if-eqz v5, :cond_0

    xor-int/2addr v2, v4

    shr-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 317
    :cond_0
    or-int/2addr v2, v4

    .line 318
    if-ge v3, v2, :cond_1

    .line 319
    aget v5, v0, v3

    .local v5, "tr":F
    aget v6, v0, v2

    aput v6, v0, v3

    aput v5, v0, v2

    .line 320
    aget v6, p2, v3

    .local v6, "ti":F
    aget v7, p2, v2

    aput v7, p2, v3

    aput v6, p2, v2

    .line 314
    .end local v4    # "bit":I
    .end local v5    # "tr":F
    .end local v6    # "ti":F
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 323
    .end local v3    # "i":I
    :cond_2
    const/4 v3, 0x2

    .line 324
    .local v3, "len":I
    :goto_2
    if-gt v3, v1, :cond_5

    .line 325
    const-wide v4, -0x3fe6de04abbbd2e8L    # -6.283185307179586

    int-to-double v6, v3

    div-double/2addr v4, v6

    .line 326
    .local v4, "ang":D
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    .local v6, "wr":D
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    .line 327
    .local v8, "wi":D
    const/4 v10, 0x0

    .line 328
    .local v10, "i":I
    :goto_3
    if-ge v10, v1, :cond_4

    .line 329
    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    .local v11, "cwR":D
    const-wide/16 v13, 0x0

    .line 330
    .local v13, "cwI":D
    const/4 v15, 0x0

    .local v15, "k":I
    move/from16 v16, v1

    .end local v1    # "n":I
    .local v16, "n":I
    div-int/lit8 v1, v3, 0x2

    :goto_4
    if-ge v15, v1, :cond_3

    .line 331
    add-int v17, v10, v15

    move/from16 v18, v1

    aget v1, v0, v17

    .local v1, "ur":F
    add-int v17, v10, v15

    move/from16 v19, v2

    .end local v2    # "j":I
    .local v19, "j":I
    aget v2, p2, v17

    .line 332
    .local v2, "ui":F
    add-int v17, v10, v15

    div-int/lit8 v20, v3, 0x2

    add-int v17, v17, v20

    move-wide/from16 v20, v4

    .end local v4    # "ang":D
    .local v20, "ang":D
    aget v4, v0, v17

    float-to-double v4, v4

    mul-double/2addr v4, v11

    add-int v17, v10, v15

    div-int/lit8 v22, v3, 0x2

    add-int v17, v17, v22

    move-wide/from16 v22, v8

    .end local v8    # "wi":D
    .local v22, "wi":D
    aget v8, p2, v17

    float-to-double v8, v8

    mul-double/2addr v8, v13

    sub-double/2addr v4, v8

    .line 333
    .local v4, "vr":D
    add-int v8, v10, v15

    div-int/lit8 v9, v3, 0x2

    add-int/2addr v8, v9

    aget v8, v0, v8

    float-to-double v8, v8

    mul-double/2addr v8, v13

    add-int v17, v10, v15

    div-int/lit8 v24, v3, 0x2

    add-int v17, v17, v24

    move-wide/from16 v24, v13

    .end local v13    # "cwI":D
    .local v24, "cwI":D
    aget v13, p2, v17

    float-to-double v13, v13

    mul-double/2addr v13, v11

    add-double/2addr v8, v13

    .line 334
    .local v8, "vi":D
    add-int v13, v10, v15

    move-wide/from16 v26, v6

    .end local v6    # "wr":D
    .local v26, "wr":D
    float-to-double v6, v1

    add-double/2addr v6, v4

    double-to-float v6, v6

    aput v6, v0, v13

    add-int v6, v10, v15

    float-to-double v13, v2

    add-double/2addr v13, v8

    double-to-float v7, v13

    aput v7, p2, v6

    .line 335
    add-int v6, v10, v15

    div-int/lit8 v7, v3, 0x2

    add-int/2addr v6, v7

    float-to-double v13, v1

    sub-double/2addr v13, v4

    double-to-float v7, v13

    aput v7, v0, v6

    add-int v6, v10, v15

    div-int/lit8 v7, v3, 0x2

    add-int/2addr v6, v7

    float-to-double v13, v2

    sub-double/2addr v13, v8

    double-to-float v7, v13

    aput v7, p2, v6

    .line 336
    mul-double v6, v11, v26

    mul-double v13, v24, v22

    sub-double/2addr v6, v13

    .line 337
    .local v6, "nwr":D
    mul-double v13, v11, v22

    mul-double v28, v24, v26

    add-double v13, v13, v28

    .line 338
    .end local v24    # "cwI":D
    .restart local v13    # "cwI":D
    move-wide v11, v6

    .line 330
    .end local v1    # "ur":F
    .end local v2    # "ui":F
    .end local v4    # "vr":D
    .end local v6    # "nwr":D
    .end local v8    # "vi":D
    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v18

    move/from16 v2, v19

    move-wide/from16 v4, v20

    move-wide/from16 v8, v22

    move-wide/from16 v6, v26

    goto :goto_4

    .end local v19    # "j":I
    .end local v20    # "ang":D
    .end local v22    # "wi":D
    .end local v26    # "wr":D
    .local v2, "j":I
    .local v4, "ang":D
    .local v6, "wr":D
    .local v8, "wi":D
    :cond_3
    move/from16 v19, v2

    move-wide/from16 v20, v4

    move-wide/from16 v26, v6

    move-wide/from16 v22, v8

    move-wide/from16 v24, v13

    .line 340
    .end local v2    # "j":I
    .end local v4    # "ang":D
    .end local v6    # "wr":D
    .end local v8    # "wi":D
    .end local v13    # "cwI":D
    .end local v15    # "k":I
    .restart local v19    # "j":I
    .restart local v20    # "ang":D
    .restart local v22    # "wi":D
    .restart local v24    # "cwI":D
    .restart local v26    # "wr":D
    add-int/2addr v10, v3

    move/from16 v1, v16

    .end local v11    # "cwR":D
    .end local v24    # "cwI":D
    goto/16 :goto_3

    .line 342
    .end local v16    # "n":I
    .end local v19    # "j":I
    .end local v20    # "ang":D
    .end local v22    # "wi":D
    .end local v26    # "wr":D
    .local v1, "n":I
    .restart local v2    # "j":I
    .restart local v4    # "ang":D
    .restart local v6    # "wr":D
    .restart local v8    # "wi":D
    :cond_4
    move/from16 v16, v1

    move/from16 v19, v2

    move-wide/from16 v20, v4

    move-wide/from16 v26, v6

    move-wide/from16 v22, v8

    .end local v1    # "n":I
    .end local v2    # "j":I
    .end local v4    # "ang":D
    .end local v6    # "wr":D
    .end local v8    # "wi":D
    .restart local v16    # "n":I
    .restart local v19    # "j":I
    .restart local v20    # "ang":D
    .restart local v22    # "wi":D
    .restart local v26    # "wr":D
    shl-int/lit8 v3, v3, 0x1

    .end local v10    # "i":I
    .end local v20    # "ang":D
    .end local v22    # "wi":D
    .end local v26    # "wr":D
    goto/16 :goto_2

    .line 344
    .end local v16    # "n":I
    .end local v19    # "j":I
    .restart local v1    # "n":I
    .restart local v2    # "j":I
    :cond_5
    return-void
.end method

.method public static synthetic spectrum$default(Lcom/multitrack/app/audio/SpectrumAnalyzer;IFFIILjava/lang/Object;)[F
    .locals 0

    .line 282
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/high16 p2, 0x41a00000    # 20.0f

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    const p3, 0x469c4000    # 20000.0f

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    const p4, 0xac44

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/SpectrumAnalyzer;->spectrum(IFFI)[F

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final clear()V
    .locals 6

    .line 278
    sget-object v0, Lcom/multitrack/app/audio/SpectrumAnalyzer;->ring:[F

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    const/4 v0, 0x0

    sput v0, Lcom/multitrack/app/audio/SpectrumAnalyzer;->pos:I

    sput v0, Lcom/multitrack/app/audio/SpectrumAnalyzer;->filled:I

    .line 279
    return-void
.end method

.method public final push([F[FI)V
    .locals 5
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "count"    # I

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 270
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_1

    .line 271
    sget-object v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->ring:[F

    sget v2, Lcom/multitrack/app/audio/SpectrumAnalyzer;->pos:I

    aget v3, p1, v0

    aget v4, p2, v0

    add-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    aput v3, v1, v2

    .line 272
    sget v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->pos:I

    add-int/lit8 v1, v1, 0x1

    const/16 v2, 0x400

    rem-int/2addr v1, v2

    sput v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->pos:I

    .line 273
    sget v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->filled:I

    if-ge v1, v2, :cond_0

    sget v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->filled:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/multitrack/app/audio/SpectrumAnalyzer;->filled:I

    .line 270
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 275
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method public final spectrum(IFFI)[F
    .locals 32
    .param p1, "bins"    # I
    .param p2, "minHz"    # F
    .param p3, "maxHz"    # F
    .param p4, "sr"    # I

    .line 283
    move/from16 v0, p1

    new-array v1, v0, [F

    .line 284
    .local v1, "out":[F
    sget v2, Lcom/multitrack/app/audio/SpectrumAnalyzer;->filled:I

    const/16 v3, 0x100

    if-ge v2, v3, :cond_0

    return-object v1

    .line 285
    :cond_0
    const/16 v2, 0x400

    new-array v3, v2, [F

    .line 286
    .local v3, "re":[F
    new-array v4, v2, [F

    .line 287
    .local v4, "im":[F
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-ge v5, v2, :cond_1

    .line 288
    sget v6, Lcom/multitrack/app/audio/SpectrumAnalyzer;->pos:I

    add-int/2addr v6, v5

    rem-int/2addr v6, v2

    .line 289
    .local v6, "idx":I
    sget-object v7, Lcom/multitrack/app/audio/SpectrumAnalyzer;->ring:[F

    aget v7, v7, v6

    sget-object v8, Lcom/multitrack/app/audio/SpectrumAnalyzer;->window:[F

    aget v8, v8, v5

    mul-float/2addr v7, v8

    aput v7, v3, v5

    .line 287
    .end local v6    # "idx":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 291
    .end local v5    # "i":I
    :cond_1
    move-object/from16 v5, p0

    invoke-direct {v5, v3, v4}, Lcom/multitrack/app/audio/SpectrumAnalyzer;->fft([F[F)V

    .line 292
    move/from16 v6, p2

    float-to-double v7, v6

    invoke-static {v7, v8}, Ljava/lang/Math;->log10(D)D

    move-result-wide v7

    .line 293
    .local v7, "logMin":D
    move/from16 v9, p3

    float-to-double v10, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->log10(D)D

    move-result-wide v10

    .line 294
    .local v10, "logMax":D
    move/from16 v12, p4

    int-to-double v13, v12

    int-to-double v5, v2

    div-double/2addr v13, v5

    .line 295
    .local v13, "binHz":D
    const/4 v5, 0x0

    .local v5, "b":I
    :goto_1
    if-ge v5, v0, :cond_4

    .line 296
    sub-double v15, v10, v7

    move-object/from16 v17, v3

    .end local v3    # "re":[F
    .local v17, "re":[F
    int-to-double v2, v5

    move-wide/from16 v18, v7

    .end local v7    # "logMin":D
    .local v18, "logMin":D
    int-to-double v6, v0

    div-double/2addr v2, v6

    mul-double/2addr v15, v2

    add-double v2, v18, v15

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    .line 297
    .local v2, "f0":D
    sub-double v15, v10, v18

    add-int/lit8 v8, v5, 0x1

    int-to-double v6, v8

    int-to-double v8, v0

    div-double/2addr v6, v8

    mul-double/2addr v15, v6

    add-double v7, v18, v15

    move-wide v15, v10

    const-wide/high16 v9, 0x4024000000000000L    # 10.0

    .end local v10    # "logMax":D
    .local v15, "logMax":D
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    .line 298
    .local v6, "f1":D
    div-double v8, v2, v13

    double-to-int v8, v8

    const/16 v9, 0x1ff

    const/4 v10, 0x1

    invoke-static {v8, v10, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v8

    .line 299
    .local v8, "lo":I
    div-double v9, v6, v13

    double-to-int v9, v9

    add-int/lit8 v10, v8, 0x1

    const/16 v11, 0x200

    invoke-static {v9, v10, v11}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v9

    .line 300
    .local v9, "hi":I
    const v10, 0x3089705f    # 1.0E-9f

    .line 301
    .local v10, "peak":F
    move v11, v8

    .local v11, "k":I
    :goto_2
    if-ge v11, v9, :cond_3

    .line 302
    aget v20, v17, v11

    aget v21, v17, v11

    mul-float v20, v20, v21

    aget v21, v4, v11

    aget v22, v4, v11

    mul-float v21, v21, v22

    add-float v0, v20, v21

    move-wide/from16 v20, v2

    .end local v2    # "f0":D
    .local v20, "f0":D
    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    const/16 v2, 0x400

    int-to-float v3, v2

    div-float/2addr v0, v3

    .line 303
    .local v0, "mag":F
    cmpl-float v3, v0, v10

    if-lez v3, :cond_2

    move v3, v0

    move v10, v3

    .line 301
    .end local v0    # "mag":F
    :cond_2
    add-int/lit8 v11, v11, 0x1

    move/from16 v0, p1

    move-wide/from16 v2, v20

    goto :goto_2

    .end local v20    # "f0":D
    .restart local v2    # "f0":D
    :cond_3
    move-wide/from16 v20, v2

    const/16 v2, 0x400

    .line 305
    .end local v2    # "f0":D
    .end local v11    # "k":I
    .restart local v20    # "f0":D
    float-to-double v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->log10(D)D

    move-result-wide v2

    const-wide/high16 v22, 0x4034000000000000L    # 20.0

    mul-double v2, v2, v22

    .line 306
    .local v2, "db":D
    const-wide v22, 0x4051800000000000L    # 70.0

    add-double v24, v2, v22

    div-double v26, v24, v22

    const-wide/16 v28, 0x0

    const-wide/high16 v30, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v22, v2

    .end local v2    # "db":D
    .local v22, "db":D
    invoke-static/range {v26 .. v31}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v2

    double-to-float v0, v2

    aput v0, v1, v5

    .line 295
    .end local v6    # "f1":D
    .end local v8    # "lo":I
    .end local v9    # "hi":I
    .end local v10    # "peak":F
    .end local v20    # "f0":D
    .end local v22    # "db":D
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, p1

    move/from16 v9, p3

    move-wide v10, v15

    move-object/from16 v3, v17

    move-wide/from16 v7, v18

    const/16 v2, 0x400

    goto/16 :goto_1

    .line 308
    .end local v5    # "b":I
    .end local v15    # "logMax":D
    .end local v17    # "re":[F
    .end local v18    # "logMin":D
    .restart local v3    # "re":[F
    .restart local v7    # "logMin":D
    .local v10, "logMax":D
    :cond_4
    return-object v1
.end method
