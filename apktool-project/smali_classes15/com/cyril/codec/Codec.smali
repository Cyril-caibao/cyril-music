.class public final Lcom/cyril/codec/Codec;
.super Ljava/lang/Object;
.source "Codec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/Codec$Plan;,
        Lcom/cyril/codec/Codec$Progress;,
        Lcom/cyril/codec/Codec$BitWriter;,
        Lcom/cyril/codec/Codec$BitReader;,
        Lcom/cyril/codec/Codec$Decoded;
    }
.end annotation


# static fields
.field public static final DIM:I = 0x8

.field public static final FFT_SIZE:I = 0x400

.field public static final HOP:I = 0x200

.field public static final K:I = 0x40

.field public static final PRESET_COMPACT:I = 0x2

.field public static final PRESET_HQ:I = 0x1

.field public static final PRESET_STANDARD:I = 0x0

.field public static final STAGES:I = 0x5

.field public static final VERSION:I = 0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([BLcom/cyril/codec/Codec$Progress;)Lcom/cyril/codec/Codec$Decoded;
    .locals 25

    .line 220
    move-object/from16 v0, p1

    invoke-static/range {p0 .. p0}, Lcom/cyril/codec/Container;->read([B)Lcom/cyril/codec/Container$Parsed;

    move-result-object v1

    .line 221
    iget-object v2, v1, Lcom/cyril/codec/Container$Parsed;->header:Lcom/cyril/codec/Container$Header;

    .line 222
    iget v3, v2, Lcom/cyril/codec/Container$Header;->sampleRate:I

    iget v4, v2, Lcom/cyril/codec/Container$Header;->preset:I

    invoke-static {v3, v4}, Lcom/cyril/codec/Codec;->plan(II)Lcom/cyril/codec/Codec$Plan;

    move-result-object v3

    .line 224
    if-eqz v0, :cond_0

    const v4, 0x3cf5c28f    # 0.03f

    const-string v5, "\u6821\u9a8c\u5e76\u89e3\u538b\u7801\u6d41\u2026"

    invoke-interface {v0, v4, v5}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    .line 225
    :cond_0
    iget-object v1, v1, Lcom/cyril/codec/Container$Parsed;->payload:[B

    invoke-static {v1}, Lcom/cyril/codec/Codec;->inflate([B)[B

    move-result-object v1

    .line 226
    new-instance v4, Lcom/cyril/codec/Codec$BitReader;

    invoke-direct {v4, v1}, Lcom/cyril/codec/Codec$BitReader;-><init>([B)V

    .line 228
    new-instance v1, Lcom/cyril/codec/Fft;

    const/16 v5, 0x400

    invoke-direct {v1, v5}, Lcom/cyril/codec/Fft;-><init>(I)V

    .line 229
    iget v6, v2, Lcom/cyril/codec/Container$Header;->pcmSamples:I

    iget v7, v2, Lcom/cyril/codec/Container$Header;->channels:I

    div-int/2addr v6, v7

    .line 230
    add-int/lit16 v7, v6, 0x800

    .line 231
    iget v8, v2, Lcom/cyril/codec/Container$Header;->channels:I

    mul-int/2addr v8, v7

    new-array v9, v8, [F

    .line 232
    new-array v10, v5, [F

    new-array v11, v5, [F

    .line 233
    new-array v12, v5, [F

    .line 234
    iget-object v13, v2, Lcom/cyril/codec/Container$Header;->codebooks:[[[F

    .line 236
    const/4 v15, 0x0

    :goto_0
    iget v14, v2, Lcom/cyril/codec/Container$Header;->frames:I

    if-ge v15, v14, :cond_11

    .line 237
    const/4 v14, 0x0

    :goto_1
    iget v5, v2, Lcom/cyril/codec/Container$Header;->channels:I

    if-ge v14, v5, :cond_f

    .line 238
    const/4 v5, 0x0

    invoke-static {v10, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 239
    invoke-static {v11, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 240
    const/4 v5, 0x0

    :goto_2
    move/from16 v16, v6

    iget v6, v3, Lcom/cyril/codec/Codec$Plan;->bands:I

    if-ge v5, v6, :cond_a

    .line 241
    iget-object v6, v3, Lcom/cyril/codec/Codec$Plan;->stages:[I

    aget v6, v6, v5

    .line 242
    if-nez v6, :cond_1

    move-object/from16 v17, v2

    move/from16 v23, v7

    move/from16 v19, v8

    move-object/from16 v18, v9

    move/from16 v24, v14

    move/from16 v22, v15

    goto/16 :goto_a

    .line 243
    :cond_1
    move-object/from16 v17, v2

    iget-object v2, v3, Lcom/cyril/codec/Codec$Plan;->start:[I

    aget v2, v2, v5

    iget-object v0, v3, Lcom/cyril/codec/Codec$Plan;->end:[I

    aget v0, v0, v5

    .line 244
    sub-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x2

    .line 245
    move-object/from16 v18, v9

    const/4 v9, 0x0

    :goto_3
    move/from16 v19, v8

    iget-object v8, v3, Lcom/cyril/codec/Codec$Plan;->blocks:[I

    aget v8, v8, v5

    if-ge v9, v8, :cond_9

    .line 246
    const/4 v8, 0x6

    invoke-virtual {v4, v8}, Lcom/cyril/codec/Codec$BitReader;->read(I)I

    move-result v20

    .line 247
    invoke-static/range {v20 .. v20}, Lcom/cyril/codec/Codec;->dequantGain(I)F

    move-result v20

    .line 248
    const/16 v8, 0x8

    move/from16 v22, v15

    new-array v15, v8, [F

    .line 249
    if-lez v6, :cond_4

    .line 250
    const/4 v8, 0x5

    new-array v8, v8, [I

    .line 251
    move/from16 v23, v7

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v6, :cond_2

    move/from16 v24, v14

    const/4 v14, 0x6

    invoke-virtual {v4, v14}, Lcom/cyril/codec/Codec$BitReader;->read(I)I

    move-result v21

    aput v21, v8, v7

    add-int/lit8 v7, v7, 0x1

    move/from16 v14, v24

    goto :goto_4

    .line 252
    :cond_2
    move/from16 v24, v14

    invoke-static {v8, v13, v6, v15}, Lcom/cyril/codec/Rvq;->decode([I[[[FI[F)V

    .line 254
    invoke-static {v15}, Lcom/cyril/codec/Codec;->rms([F)F

    move-result v7

    .line 255
    const v8, 0x358637bd    # 1.0E-6f

    cmpl-float v8, v7, v8

    if-lez v8, :cond_3

    div-float v20, v20, v7

    goto :goto_5

    :cond_3
    const/16 v20, 0x0

    .line 256
    :goto_5
    const/4 v7, 0x0

    :goto_6
    const/16 v8, 0x8

    if-ge v7, v8, :cond_5

    aget v8, v15, v7

    mul-float v8, v8, v20

    aput v8, v15, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 249
    :cond_4
    move/from16 v23, v7

    move/from16 v24, v14

    .line 258
    :cond_5
    const/4 v7, 0x0

    :goto_7
    const/16 v8, 0x8

    if-ge v7, v8, :cond_8

    .line 259
    mul-int/lit8 v14, v9, 0x8

    add-int/2addr v14, v7

    .line 260
    if-lt v14, v0, :cond_6

    goto :goto_9

    .line 261
    :cond_6
    rem-int/lit8 v20, v14, 0x2

    if-nez v20, :cond_7

    div-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v2

    aget v20, v15, v7

    aput v20, v10, v14

    goto :goto_8

    .line 262
    :cond_7
    div-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v2

    aget v20, v15, v7

    aput v20, v11, v14

    .line 258
    :goto_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    .line 245
    :cond_8
    :goto_9
    add-int/lit8 v9, v9, 0x1

    move/from16 v8, v19

    move/from16 v15, v22

    move/from16 v7, v23

    move/from16 v14, v24

    goto/16 :goto_3

    :cond_9
    move/from16 v23, v7

    move/from16 v24, v14

    move/from16 v22, v15

    .line 240
    :goto_a
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p1

    move/from16 v6, v16

    move-object/from16 v2, v17

    move-object/from16 v9, v18

    move/from16 v8, v19

    move/from16 v15, v22

    move/from16 v7, v23

    move/from16 v14, v24

    goto/16 :goto_2

    .line 267
    :cond_a
    move-object/from16 v17, v2

    move/from16 v23, v7

    move/from16 v19, v8

    move-object/from16 v18, v9

    move/from16 v24, v14

    move/from16 v22, v15

    const/4 v0, 0x1

    :goto_b
    const/16 v2, 0x200

    if-ge v0, v2, :cond_b

    .line 268
    rsub-int v2, v0, 0x400

    aget v5, v10, v0

    aput v5, v10, v2

    .line 269
    aget v5, v11, v0

    neg-float v5, v5

    aput v5, v11, v2

    .line 267
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 271
    :cond_b
    invoke-virtual {v1, v10, v11}, Lcom/cyril/codec/Fft;->inverse([F[F)V

    .line 272
    const/4 v0, 0x0

    :goto_c
    const/16 v2, 0x400

    if-ge v0, v2, :cond_c

    aget v2, v10, v0

    iget-object v5, v3, Lcom/cyril/codec/Codec$Plan;->win:[F

    aget v5, v5, v0

    mul-float/2addr v2, v5

    iget-object v5, v3, Lcom/cyril/codec/Codec$Plan;->norm:[F

    rem-int/lit16 v6, v0, 0x200

    aget v5, v5, v6

    mul-float/2addr v2, v5

    aput v2, v12, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 273
    :cond_c
    mul-int v14, v24, v23

    move/from16 v0, v22

    mul-int/lit16 v15, v0, 0x200

    add-int/2addr v14, v15

    .line 274
    const/4 v2, 0x0

    :goto_d
    const/16 v5, 0x400

    if-ge v2, v5, :cond_e

    .line 275
    add-int v6, v14, v2

    .line 276
    move/from16 v7, v19

    if-ge v6, v7, :cond_d

    aget v8, v18, v6

    aget v9, v12, v2

    add-float/2addr v8, v9

    aput v8, v18, v6

    .line 274
    :cond_d
    add-int/lit8 v2, v2, 0x1

    move/from16 v19, v7

    goto :goto_d

    .line 237
    :cond_e
    move/from16 v7, v19

    add-int/lit8 v14, v24, 0x1

    move v15, v0

    move v8, v7

    move/from16 v6, v16

    move-object/from16 v2, v17

    move-object/from16 v9, v18

    move/from16 v7, v23

    move-object/from16 v0, p1

    goto/16 :goto_1

    .line 279
    :cond_f
    move-object/from16 v17, v2

    move/from16 v16, v6

    move/from16 v23, v7

    move v7, v8

    move-object/from16 v18, v9

    move v0, v15

    const/16 v5, 0x400

    move-object/from16 v2, p1

    if-eqz v2, :cond_10

    and-int/lit8 v6, v0, 0x3f

    if-nez v6, :cond_10

    .line 280
    int-to-float v6, v0

    const v8, 0x3f666666    # 0.9f

    mul-float/2addr v8, v6

    move-object/from16 v9, v17

    iget v14, v9, Lcom/cyril/codec/Container$Header;->frames:I

    int-to-float v14, v14

    div-float/2addr v8, v14

    const v14, 0x3d4ccccd    # 0.05f

    add-float/2addr v8, v14

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u89e3\u7801\u4e2d\u2026 "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const/high16 v15, 0x42c80000    # 100.0f

    mul-float/2addr v6, v15

    iget v15, v9, Lcom/cyril/codec/Container$Header;->frames:I

    int-to-float v15, v15

    div-float/2addr v6, v15

    float-to-int v6, v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v14, "%"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v8, v6}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    goto :goto_e

    .line 279
    :cond_10
    move-object/from16 v9, v17

    .line 236
    :goto_e
    add-int/lit8 v15, v0, 0x1

    move-object v0, v2

    move v8, v7

    move-object v2, v9

    move/from16 v6, v16

    move-object/from16 v9, v18

    move/from16 v7, v23

    goto/16 :goto_0

    .line 284
    :cond_11
    move/from16 v16, v6

    move/from16 v23, v7

    move-object/from16 v18, v9

    move-object v9, v2

    move-object v2, v0

    iget v0, v9, Lcom/cyril/codec/Container$Header;->pcmSamples:I

    new-array v0, v0, [S

    .line 285
    const/4 v1, 0x0

    :goto_f
    move/from16 v6, v16

    if-ge v1, v6, :cond_15

    .line 286
    const/4 v3, 0x0

    :goto_10
    iget v4, v9, Lcom/cyril/codec/Container$Header;->channels:I

    if-ge v3, v4, :cond_14

    .line 287
    mul-int v7, v3, v23

    add-int/2addr v7, v1

    aget v4, v18, v7

    const v5, 0x46fffe00    # 32767.0f

    mul-float/2addr v4, v5

    .line 288
    cmpl-float v7, v4, v5

    if-lez v7, :cond_12

    goto :goto_11

    :cond_12
    move v5, v4

    .line 289
    :goto_11
    const/high16 v4, -0x39000000    # -32768.0f

    cmpg-float v7, v5, v4

    if-gez v7, :cond_13

    move v5, v4

    .line 290
    :cond_13
    iget v4, v9, Lcom/cyril/codec/Container$Header;->channels:I

    mul-int/2addr v4, v1

    add-int/2addr v4, v3

    float-to-int v5, v5

    int-to-short v5, v5

    aput-short v5, v0, v4

    .line 286
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 285
    :cond_14
    add-int/lit8 v1, v1, 0x1

    move/from16 v16, v6

    goto :goto_f

    .line 293
    :cond_15
    new-instance v1, Lcom/cyril/codec/Codec$Decoded;

    invoke-direct {v1}, Lcom/cyril/codec/Codec$Decoded;-><init>()V

    .line 294
    iput-object v0, v1, Lcom/cyril/codec/Codec$Decoded;->pcm:[S

    .line 295
    iget v0, v9, Lcom/cyril/codec/Container$Header;->sampleRate:I

    iput v0, v1, Lcom/cyril/codec/Codec$Decoded;->sampleRate:I

    .line 296
    iget v0, v9, Lcom/cyril/codec/Container$Header;->channels:I

    iput v0, v1, Lcom/cyril/codec/Codec$Decoded;->channels:I

    .line 297
    move-object/from16 v0, p0

    array-length v0, v0

    int-to-long v3, v0

    iput-wide v3, v1, Lcom/cyril/codec/Codec$Decoded;->bytes:J

    .line 298
    iget v0, v9, Lcom/cyril/codec/Container$Header;->frames:I

    iput v0, v1, Lcom/cyril/codec/Codec$Decoded;->frames:I

    .line 299
    if-eqz v2, :cond_16

    const/high16 v0, 0x3f800000    # 1.0f

    const-string v3, "\u5b8c\u6210"

    invoke-interface {v2, v0, v3}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    .line 300
    :cond_16
    return-object v1
.end method

.method static deflate([B)[B
    .locals 4

    .line 344
    new-instance v0, Ljava/util/zip/Deflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    .line 345
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 346
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 347
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    div-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0x40

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 348
    const/16 p0, 0x2000

    new-array p0, p0, [B

    .line 349
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 350
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    .line 351
    if-gtz v2, :cond_0

    goto :goto_1

    .line 352
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 353
    goto :goto_0

    .line 354
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 355
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static dequantGain(I)F
    .locals 4

    .line 329
    int-to-double v0, p0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public static encode([SIIILcom/cyril/codec/Codec$Progress;)[B
    .locals 30

    .line 115
    move-object/from16 v7, p0

    move-object/from16 v8, p4

    const/4 v9, 0x1

    move/from16 v0, p1

    if-ge v0, v9, :cond_0

    move v0, v9

    .line 116
    :cond_0
    const/4 v10, 0x2

    if-le v0, v10, :cond_1

    move v11, v10

    goto :goto_0

    :cond_1
    move v11, v0

    .line 117
    :goto_0
    invoke-static/range {p2 .. p3}, Lcom/cyril/codec/Codec;->plan(II)Lcom/cyril/codec/Codec$Plan;

    move-result-object v12

    .line 118
    array-length v0, v7

    div-int/2addr v0, v11

    .line 119
    const/16 v13, 0x200

    div-int/2addr v0, v13

    add-int/lit8 v14, v0, 0x2

    .line 121
    if-eqz v8, :cond_2

    const v0, 0x3ca3d70a    # 0.02f

    const-string v1, "\u5206\u6790\u97f3\u9891\u2026"

    invoke-interface {v8, v0, v1}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    .line 123
    :cond_2
    new-instance v15, Lcom/cyril/codec/Fft;

    const/16 v6, 0x400

    invoke-direct {v15, v6}, Lcom/cyril/codec/Fft;-><init>(I)V

    .line 124
    new-array v5, v6, [F

    new-array v4, v6, [F

    .line 125
    const/16 v3, 0x8

    new-array v2, v3, [F

    .line 128
    nop

    .line 129
    const/16 v1, 0x2ee0

    new-array v0, v1, [[F

    .line 130
    nop

    .line 131
    div-int/lit16 v3, v14, 0x96

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 132
    const/4 v3, 0x0

    const/4 v9, 0x0

    :goto_1
    const v18, 0x358637bd    # 1.0E-6f

    if-ge v9, v14, :cond_9

    if-ge v3, v1, :cond_9

    .line 133
    move/from16 v19, v3

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v11, :cond_8

    .line 134
    mul-int/lit16 v6, v9, 0x200

    iget-object v13, v12, Lcom/cyril/codec/Codec$Plan;->win:[F

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    move v10, v1

    move v1, v11

    move-object/from16 v22, v2

    move v2, v3

    move/from16 v17, v3

    move v3, v6

    move-object v6, v4

    move-object v4, v5

    move-object v10, v5

    move-object v5, v6

    move-object v7, v6

    move-object v6, v13

    invoke-static/range {v0 .. v6}, Lcom/cyril/codec/Codec;->loadFrame([SIII[F[F[F)V

    .line 135
    invoke-virtual {v15, v10, v7}, Lcom/cyril/codec/Fft;->forward([F[F)V

    .line 136
    move/from16 v0, v19

    const/4 v3, 0x0

    :goto_3
    iget v1, v12, Lcom/cyril/codec/Codec$Plan;->bands:I

    if-ge v3, v1, :cond_7

    const/16 v1, 0x2ee0

    if-ge v0, v1, :cond_7

    .line 137
    iget-object v1, v12, Lcom/cyril/codec/Codec$Plan;->stages:[I

    aget v1, v1, v3

    if-nez v1, :cond_3

    move-object/from16 v20, v15

    move-object/from16 v13, v21

    const/16 v15, 0x8

    goto :goto_7

    .line 138
    :cond_3
    iget-object v1, v12, Lcom/cyril/codec/Codec$Plan;->start:[I

    aget v1, v1, v3

    iget-object v2, v12, Lcom/cyril/codec/Codec$Plan;->end:[I

    aget v2, v2, v3

    .line 139
    sub-int/2addr v2, v1

    const/4 v4, 0x2

    mul-int/2addr v2, v4

    .line 140
    const/4 v4, 0x0

    :goto_4
    mul-int/lit8 v5, v4, 0x8

    if-ge v5, v2, :cond_6

    const/16 v5, 0x2ee0

    if-ge v0, v5, :cond_6

    .line 141
    invoke-static {v10, v7, v1, v2, v4}, Lcom/cyril/codec/Codec;->readBlock([F[FIII)[F

    move-result-object v6

    .line 142
    invoke-static {v6}, Lcom/cyril/codec/Codec;->rms([F)F

    move-result v13

    .line 143
    cmpg-float v19, v13, v18

    if-gez v19, :cond_4

    move-object/from16 v20, v15

    move-object/from16 v13, v21

    const/16 v15, 0x8

    goto :goto_6

    .line 144
    :cond_4
    const/4 v5, 0x0

    :goto_5
    move-object/from16 v20, v15

    const/16 v15, 0x8

    if-ge v5, v15, :cond_5

    aget v19, v6, v5

    div-float v19, v19, v13

    aput v19, v6, v5

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v15, v20

    goto :goto_5

    .line 145
    :cond_5
    add-int/lit8 v5, v0, 0x1

    move-object/from16 v13, v21

    aput-object v6, v13, v0

    move v0, v5

    .line 140
    :goto_6
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v21, v13

    move-object/from16 v15, v20

    goto :goto_4

    :cond_6
    move-object/from16 v20, v15

    move-object/from16 v13, v21

    const/16 v15, 0x8

    .line 136
    :goto_7
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v21, v13

    move-object/from16 v15, v20

    goto :goto_3

    :cond_7
    move-object/from16 v20, v15

    move-object/from16 v13, v21

    const/16 v15, 0x8

    .line 133
    add-int/lit8 v3, v17, 0x1

    move/from16 v19, v0

    move-object v4, v7

    move-object v5, v10

    move-object v0, v13

    move-object/from16 v15, v20

    move-object/from16 v2, v22

    const/16 v1, 0x2ee0

    const/16 v6, 0x400

    const/4 v10, 0x2

    const/16 v13, 0x200

    move-object/from16 v7, p0

    goto/16 :goto_2

    .line 132
    :cond_8
    move-object v13, v0

    move-object/from16 v22, v2

    move-object v7, v4

    move-object v10, v5

    move-object/from16 v20, v15

    const/16 v15, 0x8

    add-int v9, v9, v16

    move/from16 v3, v19

    move-object/from16 v15, v20

    const/16 v1, 0x2ee0

    const/16 v6, 0x400

    const/4 v10, 0x2

    const/16 v13, 0x200

    move-object/from16 v7, p0

    goto/16 :goto_1

    :cond_9
    move-object v13, v0

    move-object/from16 v22, v2

    move-object v7, v4

    move-object v10, v5

    move-object/from16 v20, v15

    const/16 v15, 0x8

    .line 150
    const/16 v0, 0x200

    if-ge v3, v0, :cond_b

    .line 151
    const/4 v1, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 152
    nop

    :goto_8
    if-ge v3, v0, :cond_a

    rem-int v0, v3, v2

    aget-object v0, v13, v0

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    aput-object v0, v13, v3

    add-int/lit8 v3, v3, 0x1

    const/16 v0, 0x200

    goto :goto_8

    .line 153
    :cond_a
    const/16 v3, 0x200

    .line 155
    :cond_b
    new-array v0, v3, [[F

    .line 156
    const/4 v9, 0x0

    invoke-static {v13, v9, v0, v9, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 158
    if-eqz v8, :cond_c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bad\u7ec3\u7801\u672c\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5411\u91cf\uff09\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x3dcccccd    # 0.1f

    invoke-interface {v8, v2, v1}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    .line 159
    :cond_c
    const/16 v26, 0x6

    const-wide/32 v27, 0x1352956

    const/16 v24, 0x5

    const/16 v25, 0x40

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v28}, Lcom/cyril/codec/Rvq;->train([[FIIIJ)[[[F

    move-result-object v13

    .line 162
    new-instance v6, Lcom/cyril/codec/Codec$BitWriter;

    const/high16 v0, 0x100000

    invoke-direct {v6, v0}, Lcom/cyril/codec/Codec$BitWriter;-><init>(I)V

    .line 163
    move v5, v9

    :goto_9
    const/4 v4, 0x5

    if-ge v5, v14, :cond_17

    .line 164
    move v3, v9

    :goto_a
    if-ge v3, v11, :cond_14

    .line 165
    mul-int/lit16 v2, v5, 0x200

    iget-object v1, v12, Lcom/cyril/codec/Codec$Plan;->win:[F

    move-object/from16 v0, p0

    move-object/from16 v16, v1

    move v1, v11

    move/from16 v17, v2

    move v2, v3

    move/from16 v19, v3

    move/from16 v3, v17

    move v9, v4

    move-object v4, v10

    move/from16 v29, v5

    move-object v5, v7

    move-object v9, v6

    move-object/from16 v6, v16

    invoke-static/range {v0 .. v6}, Lcom/cyril/codec/Codec;->loadFrame([SIII[F[F[F)V

    .line 166
    move-object/from16 v0, v20

    invoke-virtual {v0, v10, v7}, Lcom/cyril/codec/Fft;->forward([F[F)V

    .line 167
    const/4 v3, 0x0

    :goto_b
    iget v1, v12, Lcom/cyril/codec/Codec$Plan;->bands:I

    if-ge v3, v1, :cond_13

    .line 168
    iget-object v1, v12, Lcom/cyril/codec/Codec$Plan;->stages:[I

    aget v1, v1, v3

    .line 169
    if-nez v1, :cond_d

    move-object/from16 v20, v0

    move-object/from16 v15, v22

    const/4 v5, 0x0

    goto/16 :goto_11

    .line 170
    :cond_d
    iget-object v2, v12, Lcom/cyril/codec/Codec$Plan;->start:[I

    aget v2, v2, v3

    iget-object v4, v12, Lcom/cyril/codec/Codec$Plan;->end:[I

    aget v4, v4, v3

    .line 171
    sub-int/2addr v4, v2

    const/4 v5, 0x2

    mul-int/2addr v4, v5

    .line 172
    const/4 v6, 0x0

    :goto_c
    iget-object v5, v12, Lcom/cyril/codec/Codec$Plan;->blocks:[I

    aget v5, v5, v3

    if-ge v6, v5, :cond_12

    .line 173
    invoke-static {v10, v7, v2, v4, v6}, Lcom/cyril/codec/Codec;->readBlock([F[FIII)[F

    move-result-object v5

    .line 174
    invoke-static {v5}, Lcom/cyril/codec/Codec;->rms([F)F

    move-result v16

    .line 175
    invoke-static/range {v16 .. v16}, Lcom/cyril/codec/Codec;->quantGain(F)I

    move-result v15

    move-object/from16 v20, v0

    const/4 v0, 0x6

    invoke-virtual {v9, v15, v0}, Lcom/cyril/codec/Codec$BitWriter;->write(II)V

    .line 176
    cmpl-float v15, v16, v18

    if-lez v15, :cond_10

    .line 177
    const/4 v15, 0x0

    :goto_d
    const/16 v0, 0x8

    if-ge v15, v0, :cond_e

    aget v21, v5, v15

    div-float v21, v21, v16

    aput v21, v5, v15

    add-int/lit8 v15, v15, 0x1

    const/4 v0, 0x6

    goto :goto_d

    .line 178
    :cond_e
    const/4 v15, 0x5

    new-array v0, v15, [I

    .line 179
    move-object/from16 v15, v22

    invoke-static {v5, v13, v1, v0, v15}, Lcom/cyril/codec/Rvq;->encode([F[[[FI[I[F)V

    .line 180
    const/4 v5, 0x0

    :goto_e
    if-ge v5, v1, :cond_f

    move/from16 v16, v2

    aget v2, v0, v5

    move-object/from16 v21, v0

    const/4 v0, 0x6

    invoke-virtual {v9, v2, v0}, Lcom/cyril/codec/Codec$BitWriter;->write(II)V

    add-int/lit8 v5, v5, 0x1

    move/from16 v2, v16

    move-object/from16 v0, v21

    goto :goto_e

    .line 181
    :cond_f
    move/from16 v16, v2

    const/4 v5, 0x0

    goto :goto_10

    .line 182
    :cond_10
    move/from16 v16, v2

    move-object/from16 v15, v22

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_11

    const/4 v5, 0x0

    invoke-virtual {v9, v5, v0}, Lcom/cyril/codec/Codec$BitWriter;->write(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_11
    const/4 v5, 0x0

    .line 172
    :goto_10
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v22, v15

    move/from16 v2, v16

    move-object/from16 v0, v20

    const/4 v5, 0x2

    const/16 v15, 0x8

    goto :goto_c

    :cond_12
    move-object/from16 v20, v0

    move-object/from16 v15, v22

    const/4 v5, 0x0

    .line 167
    :goto_11
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v22, v15

    move-object/from16 v0, v20

    const/16 v15, 0x8

    goto/16 :goto_b

    .line 164
    :cond_13
    move-object/from16 v20, v0

    move-object/from16 v15, v22

    const/4 v5, 0x0

    add-int/lit8 v3, v19, 0x1

    move-object v6, v9

    const/4 v4, 0x5

    const/16 v15, 0x8

    move v9, v5

    move/from16 v5, v29

    goto/16 :goto_a

    .line 187
    :cond_14
    move/from16 v29, v5

    move v5, v9

    move-object/from16 v15, v22

    move-object v9, v6

    if-eqz v8, :cond_15

    move/from16 v0, v29

    and-int/lit8 v1, v0, 0x3f

    if-nez v1, :cond_16

    .line 188
    int-to-float v1, v0

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v1

    int-to-float v3, v14

    div-float/2addr v2, v3

    const v4, 0x3e3851ec    # 0.18f

    add-float/2addr v2, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u7f16\u7801\u4e2d\u2026 "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v1, v6

    div-float/2addr v1, v3

    float-to-int v1, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "%"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v2, v1}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    goto :goto_12

    .line 187
    :cond_15
    move/from16 v0, v29

    .line 163
    :cond_16
    :goto_12
    add-int/lit8 v0, v0, 0x1

    move-object v6, v9

    move-object/from16 v22, v15

    const/16 v15, 0x8

    move v9, v5

    move v5, v0

    goto/16 :goto_9

    .line 191
    :cond_17
    move-object v9, v6

    invoke-virtual {v9}, Lcom/cyril/codec/Codec$BitWriter;->toByteArray()[B

    move-result-object v0

    .line 192
    if-eqz v8, :cond_18

    const v1, 0x3f51eb85    # 0.82f

    const-string v2, "zlib \u538b\u7f29\u2026"

    invoke-interface {v8, v1, v2}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    .line 193
    :cond_18
    invoke-static {v0}, Lcom/cyril/codec/Codec;->deflate([B)[B

    move-result-object v0

    .line 195
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    .line 196
    invoke-virtual {v1, v0}, Ljava/util/zip/CRC32;->update([B)V

    .line 197
    new-instance v2, Lcom/cyril/codec/Container$Header;

    invoke-direct {v2}, Lcom/cyril/codec/Container$Header;-><init>()V

    .line 198
    const/4 v3, 0x1

    iput v3, v2, Lcom/cyril/codec/Container$Header;->version:I

    .line 199
    move/from16 v3, p3

    iput v3, v2, Lcom/cyril/codec/Container$Header;->preset:I

    .line 200
    move/from16 v3, p2

    iput v3, v2, Lcom/cyril/codec/Container$Header;->sampleRate:I

    .line 201
    iput v11, v2, Lcom/cyril/codec/Container$Header;->channels:I

    .line 202
    iput v14, v2, Lcom/cyril/codec/Container$Header;->frames:I

    .line 203
    const/16 v3, 0x400

    iput v3, v2, Lcom/cyril/codec/Container$Header;->fftSize:I

    .line 204
    const/16 v3, 0x200

    iput v3, v2, Lcom/cyril/codec/Container$Header;->hop:I

    .line 205
    const/4 v3, 0x5

    iput v3, v2, Lcom/cyril/codec/Container$Header;->stages:I

    .line 206
    const/16 v3, 0x40

    iput v3, v2, Lcom/cyril/codec/Container$Header;->codebookSize:I

    .line 207
    array-length v3, v0

    iput v3, v2, Lcom/cyril/codec/Container$Header;->payloadLen:I

    .line 208
    move-object/from16 v3, p0

    array-length v3, v3

    iput v3, v2, Lcom/cyril/codec/Container$Header;->pcmSamples:I

    .line 209
    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    long-to-int v1, v3

    iput v1, v2, Lcom/cyril/codec/Container$Header;->crc32:I

    .line 210
    iput-object v13, v2, Lcom/cyril/codec/Container$Header;->codebooks:[[[F

    .line 212
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length v3, v0

    const v4, 0x8000

    add-int/2addr v3, v4

    invoke-direct {v1, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 213
    invoke-static {v1, v2, v0}, Lcom/cyril/codec/Container;->write(Ljava/io/ByteArrayOutputStream;Lcom/cyril/codec/Container$Header;[B)V

    .line 214
    if-eqz v8, :cond_19

    const/high16 v0, 0x3f800000    # 1.0f

    const-string v2, "\u5b8c\u6210"

    invoke-interface {v8, v0, v2}, Lcom/cyril/codec/Codec$Progress;->onProgress(FLjava/lang/String;)V

    .line 215
    :cond_19
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method static imel(D)D
    .locals 2

    .line 111
    const-wide v0, 0x40a4460000000000L    # 2595.0

    div-double/2addr p0, v0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p0, v0

    const-wide v0, 0x4085e00000000000L    # 700.0

    mul-double/2addr p0, v0

    return-wide p0
.end method

.method static inflate([B)[B
    .locals 4

    .line 359
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 360
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 361
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x3

    add-int/lit16 p0, p0, 0x400

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 362
    const/16 p0, 0x2000

    new-array p0, p0, [B

    .line 364
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 365
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 366
    if-nez v2, :cond_0

    goto :goto_1

    .line 367
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 368
    goto :goto_0

    .line 372
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 373
    nop

    .line 374
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 372
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 369
    :catch_0
    move-exception p0

    .line 370
    :try_start_1
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "zlib \u89e3\u538b\u5931\u8d25"

    invoke-direct {v1, v2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 372
    :goto_2
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 373
    throw p0
.end method

.method static loadFrame([SIII[F[F[F)V
    .locals 5

    .line 333
    array-length v0, p0

    div-int/2addr v0, p1

    .line 334
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x400

    if-ge v1, v2, :cond_1

    .line 335
    add-int v2, p3, v1

    .line 336
    nop

    .line 337
    const/4 v3, 0x0

    if-ge v2, v0, :cond_0

    mul-int/2addr v2, p1

    add-int/2addr v2, p2

    aget-short v2, p0, v2

    int-to-float v2, v2

    const/high16 v4, 0x47000000    # 32768.0f

    div-float/2addr v2, v4

    goto :goto_1

    :cond_0
    move v2, v3

    .line 338
    :goto_1
    aget v4, p6, v1

    mul-float/2addr v2, v4

    aput v2, p4, v1

    .line 339
    aput v3, p5, v1

    .line 334
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 341
    :cond_1
    return-void
.end method

.method static mel(D)D
    .locals 2

    .line 110
    const-wide v0, 0x4085e00000000000L    # 700.0

    div-double/2addr p0, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    add-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->log10(D)D

    move-result-wide p0

    const-wide v0, 0x40a4460000000000L    # 2595.0

    mul-double/2addr p0, v0

    return-wide p0
.end method

.method public static plan(II)Lcom/cyril/codec/Codec$Plan;
    .locals 22

    .line 49
    move/from16 v0, p1

    new-instance v1, Lcom/cyril/codec/Codec$Plan;

    invoke-direct {v1}, Lcom/cyril/codec/Codec$Plan;-><init>()V

    .line 50
    nop

    .line 51
    move/from16 v2, p0

    int-to-double v2, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    .line 52
    nop

    .line 53
    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Lcom/cyril/codec/Codec;->mel(D)D

    move-result-wide v6

    const-wide v8, 0x40d3880000000000L    # 20000.0

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/cyril/codec/Codec;->mel(D)D

    move-result-wide v8

    .line 54
    const/16 v10, 0x21

    new-array v10, v10, [I

    .line 55
    const/4 v11, 0x0

    move v12, v11

    :goto_0
    const/16 v13, 0x200

    const/16 v14, 0x20

    if-gt v12, v14, :cond_0

    .line 56
    sub-double v15, v8, v6

    int-to-double v4, v12

    mul-double/2addr v15, v4

    int-to-double v4, v14

    div-double/2addr v15, v4

    add-double/2addr v15, v6

    .line 57
    invoke-static/range {v15 .. v16}, Lcom/cyril/codec/Codec;->imel(D)D

    move-result-wide v4

    div-double/2addr v4, v2

    int-to-double v13, v13

    mul-double/2addr v4, v13

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    aput v4, v10, v12

    .line 55
    add-int/lit8 v12, v12, 0x1

    const-wide/16 v4, 0x0

    goto :goto_0

    .line 59
    :cond_0
    aput v11, v10, v11

    .line 60
    aput v13, v10, v14

    .line 61
    const/4 v4, 0x1

    move v5, v4

    :goto_1
    if-gt v5, v14, :cond_2

    aget v6, v10, v5

    add-int/lit8 v7, v5, -0x1

    aget v8, v10, v7

    if-gt v6, v8, :cond_1

    aget v6, v10, v7

    add-int/2addr v6, v4

    aput v6, v10, v5

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 63
    :cond_2
    nop

    .line 64
    move v5, v11

    move v6, v5

    :goto_2
    if-ge v5, v14, :cond_4

    aget v7, v10, v5

    add-int/lit8 v8, v5, 0x1

    aget v9, v10, v8

    if-ge v7, v9, :cond_3

    aget v5, v10, v5

    if-ge v5, v13, :cond_3

    add-int/lit8 v6, v6, 0x1

    :cond_3
    move v5, v8

    goto :goto_2

    .line 65
    :cond_4
    iput v6, v1, Lcom/cyril/codec/Codec$Plan;->bands:I

    .line 66
    new-array v5, v6, [I

    iput-object v5, v1, Lcom/cyril/codec/Codec$Plan;->start:[I

    .line 67
    new-array v5, v6, [I

    iput-object v5, v1, Lcom/cyril/codec/Codec$Plan;->end:[I

    .line 68
    new-array v5, v6, [I

    iput-object v5, v1, Lcom/cyril/codec/Codec$Plan;->stages:[I

    .line 69
    new-array v5, v6, [I

    iput-object v5, v1, Lcom/cyril/codec/Codec$Plan;->blocks:[I

    .line 70
    iput v11, v1, Lcom/cyril/codec/Codec$Plan;->totalBlocks:I

    .line 72
    nop

    .line 73
    move v5, v11

    move v6, v5

    :goto_3
    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    const/4 v9, 0x3

    if-ge v5, v14, :cond_11

    .line 74
    aget v12, v10, v5

    add-int/lit8 v15, v5, 0x1

    aget v11, v10, v15

    if-ge v12, v11, :cond_10

    aget v11, v10, v5

    if-lt v11, v13, :cond_5

    move/from16 v17, v15

    goto/16 :goto_5

    .line 75
    :cond_5
    aget v5, v10, v5

    aget v11, v10, v15

    invoke-static {v11, v13}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 76
    iget-object v12, v1, Lcom/cyril/codec/Codec$Plan;->start:[I

    aput v5, v12, v6

    .line 77
    iget-object v12, v1, Lcom/cyril/codec/Codec$Plan;->end:[I

    aput v11, v12, v6

    .line 78
    add-int v12, v5, v11

    move/from16 v17, v15

    int-to-double v14, v12

    mul-double/2addr v14, v7

    int-to-double v7, v13

    div-double v7, v2, v7

    mul-double/2addr v14, v7

    .line 80
    const/4 v7, 0x4

    const-wide v18, 0x40ab580000000000L    # 3500.0

    const-wide v20, 0x4085e00000000000L    # 700.0

    const/4 v8, 0x2

    if-ne v0, v4, :cond_9

    cmpg-double v12, v14, v20

    if-gez v12, :cond_6

    const/4 v9, 0x5

    goto :goto_4

    :cond_6
    cmpg-double v12, v14, v18

    if-gez v12, :cond_7

    move v9, v7

    goto :goto_4

    :cond_7
    const-wide v18, 0x40c7700000000000L    # 12000.0

    cmpg-double v7, v14, v18

    if-gez v7, :cond_8

    goto :goto_4

    :cond_8
    move v9, v8

    goto :goto_4

    .line 81
    :cond_9
    if-ne v0, v8, :cond_b

    const-wide v18, 0x40a7700000000000L    # 3000.0

    cmpg-double v7, v14, v18

    if-gez v7, :cond_a

    move v9, v8

    goto :goto_4

    :cond_a
    move v9, v4

    goto :goto_4

    .line 82
    :cond_b
    cmpg-double v12, v14, v20

    if-gez v12, :cond_c

    move v9, v7

    goto :goto_4

    :cond_c
    cmpg-double v7, v14, v18

    if-gez v7, :cond_d

    goto :goto_4

    :cond_d
    const-wide v18, 0x40c1940000000000L    # 9000.0

    cmpg-double v7, v14, v18

    if-gez v7, :cond_e

    move v9, v8

    goto :goto_4

    :cond_e
    move v9, v4

    .line 83
    :goto_4
    if-ne v0, v8, :cond_f

    const-wide v18, 0x40cd4c0000000000L    # 15000.0

    cmpl-double v7, v14, v18

    if-lez v7, :cond_f

    const/4 v9, 0x0

    .line 84
    :cond_f
    iget-object v7, v1, Lcom/cyril/codec/Codec$Plan;->stages:[I

    aput v9, v7, v6

    .line 85
    sub-int/2addr v11, v5

    mul-int/2addr v11, v8

    .line 86
    iget-object v5, v1, Lcom/cyril/codec/Codec$Plan;->blocks:[I

    add-int/lit8 v11, v11, 0x8

    sub-int/2addr v11, v4

    div-int/lit8 v11, v11, 0x8

    aput v11, v5, v6

    .line 87
    iget v5, v1, Lcom/cyril/codec/Codec$Plan;->totalBlocks:I

    iget-object v7, v1, Lcom/cyril/codec/Codec$Plan;->blocks:[I

    aget v7, v7, v6

    add-int/2addr v5, v7

    iput v5, v1, Lcom/cyril/codec/Codec$Plan;->totalBlocks:I

    .line 88
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 74
    :cond_10
    move/from16 v17, v15

    .line 73
    :goto_5
    move/from16 v5, v17

    const/4 v11, 0x0

    const/16 v14, 0x20

    goto/16 :goto_3

    .line 91
    :cond_11
    const/16 v0, 0x400

    new-array v2, v0, [F

    iput-object v2, v1, Lcom/cyril/codec/Codec$Plan;->win:[F

    .line 92
    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_12

    .line 93
    iget-object v3, v1, Lcom/cyril/codec/Codec$Plan;->win:[F

    int-to-double v4, v2

    add-double/2addr v4, v7

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v10

    const-wide/high16 v10, 0x4090000000000000L    # 1024.0

    div-double/2addr v4, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    aput v4, v3, v2

    .line 92
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 95
    :cond_12
    new-array v2, v13, [F

    iput-object v2, v1, Lcom/cyril/codec/Codec$Plan;->norm:[F

    .line 96
    const/4 v11, 0x0

    :goto_7
    if-ge v11, v13, :cond_16

    .line 97
    nop

    .line 98
    const/4 v2, -0x3

    const-wide/16 v3, 0x0

    :goto_8
    if-gt v2, v9, :cond_14

    .line 99
    mul-int/lit16 v5, v2, 0x200

    sub-int v5, v11, v5

    .line 100
    if-ltz v5, :cond_13

    if-ge v5, v0, :cond_13

    .line 101
    iget-object v6, v1, Lcom/cyril/codec/Codec$Plan;->win:[F

    aget v5, v6, v5

    float-to-double v5, v5

    .line 102
    mul-double/2addr v5, v5

    add-double/2addr v3, v5

    .line 98
    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 105
    :cond_14
    iget-object v2, v1, Lcom/cyril/codec/Codec$Plan;->norm:[F

    const-wide v5, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpl-double v5, v3, v5

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    if-lez v5, :cond_15

    div-double/2addr v6, v3

    :cond_15
    double-to-float v3, v6

    aput v3, v2, v11

    .line 96
    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    .line 107
    :cond_16
    return-object v1
.end method

.method static quantGain(F)I
    .locals 4

    .line 321
    float-to-double v0, p0

    const-wide v2, 0x3e112e0be826d695L    # 1.0E-9

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    mul-double/2addr v0, v2

    .line 322
    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    add-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p0, v0

    .line 323
    if-gez p0, :cond_0

    const/4 p0, 0x0

    .line 324
    :cond_0
    const/16 v0, 0x3f

    if-le p0, v0, :cond_1

    move p0, v0

    .line 325
    :cond_1
    return p0
.end method

.method static readBlock([F[FIII)[F
    .locals 5

    .line 305
    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 306
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 307
    mul-int/lit8 v3, p4, 0x8

    add-int/2addr v3, v2

    .line 308
    if-lt v3, p3, :cond_0

    const/4 v3, 0x0

    aput v3, v1, v2

    goto :goto_2

    .line 309
    :cond_0
    rem-int/lit8 v4, v3, 0x2

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, p2

    if-nez v4, :cond_1

    aget v3, p0, v3

    goto :goto_1

    :cond_1
    aget v3, p1, v3

    :goto_1
    aput v3, v1, v2

    .line 306
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 311
    :cond_2
    return-object v1
.end method

.method static rms([F)F
    .locals 6

    .line 315
    nop

    .line 316
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    aget v4, p0, v3

    mul-float/2addr v4, v4

    float-to-double v4, v4

    add-double/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 317
    :cond_0
    array-length p0, p0

    int-to-double v3, p0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method
