.class public final Lcom/cyril/codec/HiFi;
.super Ljava/lang/Object;
.source "HiFi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/HiFi$Progress;,
        Lcom/cyril/codec/HiFi$Result;
    }
.end annotation


# static fields
.field public static final AAC_BITRATE:I = 0x2ee00

.field private static final AAC_CHUNK:I = 0x1000


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendPcm(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;I)J
    .locals 4

    .line 295
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 297
    const/4 v0, 0x0

    const/4 v1, 0x4

    if-ne p2, v1, :cond_2

    .line 298
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    div-int/2addr p2, v1

    .line 299
    nop

    :goto_0
    if-ge v0, p2, :cond_3

    .line 300
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    .line 301
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_0

    move v1, v2

    .line 302
    :cond_0
    const/high16 v2, -0x40800000    # -1.0f

    cmpg-float v3, v1, v2

    if-gez v3, :cond_1

    move v1, v2

    .line 303
    :cond_1
    const v2, 0x46fffe00    # 32767.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-short v1, v1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 299
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 306
    :cond_2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    .line 307
    nop

    :goto_1
    if-ge v0, p2, :cond_3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 309
    :cond_3
    int-to-long p0, p2

    return-wide p0
.end method

.method private static close(Ljava/io/Closeable;)V
    .locals 0

    .line 482
    if-eqz p0, :cond_0

    .line 483
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 485
    :cond_0
    :goto_0
    return-void
.end method

.method private static decodeToPcmFile(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;Lcom/cyril/codec/HiFi$Progress;)[I
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    const-string v0, "pcm-encoding"

    const-string v1, "channel-count"

    const-string v2, "sample-rate"

    new-instance v3, Landroid/media/MediaExtractor;

    invoke-direct {v3}, Landroid/media/MediaExtractor;-><init>()V

    .line 206
    nop

    .line 207
    nop

    .line 209
    const/4 v4, 0x0

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    :try_start_0
    invoke-virtual {v3, v5, v6, v4}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    .line 210
    nop

    .line 211
    nop

    .line 212
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v8, "mime"

    if-ge v6, v7, :cond_1

    .line 213
    :try_start_1
    invoke-virtual {v3, v6}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v7

    .line 214
    invoke-virtual {v7, v8}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 215
    if-eqz v10, :cond_0

    const-string v11, "audio/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 216
    nop

    .line 217
    nop

    .line 218
    goto :goto_1

    .line 212
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    move-object v7, v4

    const/4 v6, -0x1

    .line 221
    :goto_1
    if-ltz v6, :cond_13

    .line 222
    invoke-virtual {v3, v6}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 223
    invoke-virtual {v7, v8}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 224
    invoke-static {v6}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 225
    :try_start_2
    invoke-virtual {v6, v7, v4, v4, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 226
    invoke-virtual {v6}, Landroid/media/MediaCodec;->start()V

    .line 228
    new-instance v8, Ljava/io/FileOutputStream;

    move-object/from16 v10, p2

    invoke-direct {v8, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 229
    const/high16 v4, 0x10000

    :try_start_3
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v10, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v10}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 230
    new-instance v14, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v14}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 231
    invoke-virtual {v7, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual {v7, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10

    goto :goto_2

    :cond_2
    move v10, v5

    .line 232
    :goto_2
    invoke-virtual {v7, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-virtual {v7, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v7

    goto :goto_3

    :cond_3
    move v7, v5

    .line 233
    :goto_3
    nop

    .line 234
    nop

    .line 235
    nop

    .line 236
    const-wide/16 v17, 0x0

    const/4 v11, 0x2

    move/from16 v19, v5

    move/from16 v20, v19

    move/from16 v23, v20

    move v15, v10

    move v13, v11

    move-wide/from16 v21, v17

    .line 238
    :goto_4
    if-nez v19, :cond_10

    .line 239
    const-wide/16 v11, 0x2710

    const/16 v24, 0x1

    if-nez v20, :cond_7

    .line 240
    invoke-virtual {v6, v11, v12}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v10

    .line 241
    if-ltz v10, :cond_6

    .line 242
    invoke-virtual {v6, v10}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 243
    if-nez v11, :cond_4

    const/16 v16, -0x1

    goto :goto_5

    :cond_4
    invoke-virtual {v3, v11, v5}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v11

    move/from16 v16, v11

    .line 244
    :goto_5
    if-gez v16, :cond_5

    .line 245
    const-wide/16 v25, 0x0

    const/16 v16, 0x4

    const/4 v12, 0x0

    const/16 v20, 0x0

    move v11, v10

    move-object v10, v6

    move v9, v13

    move/from16 v13, v20

    move-object v5, v14

    move/from16 v27, v15

    move-wide/from16 v14, v25

    invoke-virtual/range {v10 .. v16}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 246
    move/from16 v20, v24

    goto :goto_6

    .line 248
    :cond_5
    move v11, v10

    move v9, v13

    move-object v5, v14

    move/from16 v27, v15

    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v14

    const/16 v25, 0x0

    const/4 v12, 0x0

    move-object v10, v6

    move/from16 v13, v16

    move/from16 v16, v25

    invoke-virtual/range {v10 .. v16}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 249
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_6

    .line 241
    :cond_6
    move v9, v13

    move-object v5, v14

    move/from16 v27, v15

    goto :goto_6

    .line 239
    :cond_7
    move v9, v13

    move-object v5, v14

    move/from16 v27, v15

    .line 253
    :goto_6
    const-wide/16 v10, 0x2710

    invoke-virtual {v6, v5, v10, v11}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v10

    .line 254
    if-ltz v10, :cond_b

    .line 255
    nop

    .line 256
    invoke-virtual {v6, v10}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 257
    if-eqz v11, :cond_9

    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v12, :cond_9

    .line 258
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v12

    check-cast v12, Ljava/nio/ByteBuffer;

    .line 259
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v13, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v12, v13

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v12

    check-cast v12, Ljava/nio/ByteBuffer;

    .line 260
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v12

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v13

    add-int/lit8 v13, v13, 0x8

    if-ge v12, v13, :cond_8

    .line 261
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v12

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v13

    const/4 v14, 0x0

    invoke-virtual {v8, v12, v14, v13}, Ljava/io/OutputStream;->write([BII)V

    .line 262
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v12

    check-cast v12, Ljava/nio/ByteBuffer;

    .line 264
    :cond_8
    invoke-static {v4, v11, v9}, Lcom/cyril/codec/HiFi;->appendPcm(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;I)J

    move-result-wide v11

    add-long v21, v21, v11

    .line 265
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v8, v11, v13, v12}, Ljava/io/OutputStream;->write([BII)V

    .line 266
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v11

    check-cast v11, Ljava/nio/ByteBuffer;

    .line 268
    :cond_9
    const/4 v11, 0x0

    invoke-virtual {v6, v10, v11}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 269
    iget v10, v5, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v10, v10, 0x4

    if-eqz v10, :cond_a

    move/from16 v19, v24

    .line 270
    :cond_a
    move v13, v9

    move/from16 v23, v11

    move/from16 v15, v27

    const/4 v12, -0x1

    goto :goto_8

    :cond_b
    const/4 v11, 0x0

    const/4 v12, -0x2

    if-ne v10, v12, :cond_d

    .line 271
    invoke-virtual {v6}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v7

    .line 272
    invoke-virtual {v7, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10

    .line 273
    invoke-virtual {v7, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v12

    .line 274
    invoke-virtual {v7, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_c

    .line 275
    invoke-virtual {v7, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v13

    goto :goto_7

    .line 274
    :cond_c
    move v13, v9

    .line 276
    :goto_7
    move v15, v10

    move v7, v12

    const/4 v12, -0x1

    goto :goto_8

    :cond_d
    const/4 v12, -0x1

    if-ne v10, v12, :cond_f

    if-eqz v20, :cond_f

    .line 277
    add-int/lit8 v10, v23, 0x1

    const/16 v13, 0x12c

    if-le v10, v13, :cond_e

    goto :goto_9

    :cond_e
    move v13, v9

    move/from16 v23, v10

    move/from16 v15, v27

    goto :goto_8

    .line 279
    :cond_f
    move v13, v9

    move/from16 v15, v27

    :goto_8
    move-object v14, v5

    move v5, v11

    goto/16 :goto_4

    .line 238
    :cond_10
    move/from16 v27, v15

    .line 280
    :goto_9
    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V

    .line 281
    cmp-long v0, v21, v17

    if-lez v0, :cond_12

    .line 282
    move/from16 v15, v27

    filled-new-array {v15, v7}, [I

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 284
    invoke-static {v8}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 285
    if-eqz v6, :cond_11

    .line 286
    :try_start_4
    invoke-virtual {v6}, Landroid/media/MediaCodec;->stop()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    .line 287
    :goto_a
    :try_start_5
    invoke-virtual {v6}, Landroid/media/MediaCodec;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_b

    :catch_1
    move-exception v0

    .line 289
    :cond_11
    :goto_b
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    .line 282
    return-object v1

    .line 281
    :cond_12
    :try_start_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u6e90\u97f3\u8f68\u89e3\u4e0d\u51fa PCM"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 284
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v4, v8

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object v1, v0

    goto :goto_c

    .line 221
    :cond_13
    :try_start_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u6ca1\u6709\u97f3\u9891\u8f68"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 284
    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object v6, v4

    :goto_c
    invoke-static {v4}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 285
    if-eqz v6, :cond_14

    .line 286
    :try_start_8
    invoke-virtual {v6}, Landroid/media/MediaCodec;->stop()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_d

    :catch_2
    move-exception v0

    .line 287
    :goto_d
    :try_start_9
    invoke-virtual {v6}, Landroid/media/MediaCodec;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    goto :goto_e

    :catch_3
    move-exception v0

    .line 289
    :cond_14
    :goto_e
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    .line 290
    throw v1
.end method

.method public static encode(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/io/File;ILcom/cyril/codec/HiFi$Progress;)Lcom/cyril/codec/HiFi$Result;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p3

    move/from16 v3, p4

    move-object/from16 v7, p5

    new-instance v4, Landroid/media/MediaExtractor;

    invoke-direct {v4}, Landroid/media/MediaExtractor;-><init>()V

    .line 89
    nop

    .line 90
    nop

    .line 91
    nop

    .line 93
    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {v4, v1, v2, v5}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    .line 94
    const/4 v6, 0x0

    move v8, v6

    :goto_0
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v9

    if-ge v8, v9, :cond_1

    .line 95
    invoke-virtual {v4, v8}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v9

    .line 96
    const-string v10, "mime"

    invoke-virtual {v9, v10}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 97
    if-eqz v10, :cond_0

    const-string v11, "audio/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v11, :cond_0

    .line 98
    nop

    .line 99
    nop

    .line 100
    move-object v5, v9

    goto :goto_1

    .line 94
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    move-object v10, v5

    .line 104
    :goto_1
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    .line 105
    nop

    .line 106
    if-eqz v5, :cond_c

    .line 108
    const-string v4, "sample-rate"

    invoke-virtual {v5, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v5, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    move v8, v4

    goto :goto_2

    :cond_2
    move v8, v6

    .line 109
    :goto_2
    const-string v4, "channel-count"

    invoke-virtual {v5, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v5, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    move v9, v4

    goto :goto_3

    :cond_3
    move v9, v6

    .line 110
    :goto_3
    const-string v4, "bitrate"

    invoke-virtual {v5, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-virtual {v5, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 113
    :cond_4
    if-lez v3, :cond_b

    if-lez v8, :cond_b

    if-gtz v9, :cond_5

    move v5, v8

    move v15, v9

    goto/16 :goto_5

    .line 117
    :cond_5
    new-instance v11, Ljava/io/File;

    const-string v4, "hifi_dec.pcm"

    invoke-direct {v11, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 118
    new-instance v12, Ljava/io/File;

    const-string v4, "hifi_enc.m4a"

    invoke-direct {v12, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 120
    if-eqz v7, :cond_6

    :try_start_1
    const-string v0, "\u9ad8\u4fdd\u771f\uff1a\u89e3\u7801\u6e90\u97f3\u8f68\u2026"

    invoke-interface {v7, v0}, Lcom/cyril/codec/HiFi$Progress;->onProgress(Ljava/lang/String;)V

    .line 121
    :cond_6
    invoke-static {v1, v2, v11, v7}, Lcom/cyril/codec/HiFi;->decodeToPcmFile(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;Lcom/cyril/codec/HiFi$Progress;)[I

    move-result-object v0

    .line 122
    aget v4, v0, v6

    const/4 v5, 0x1

    aget v0, v0, v5

    .line 123
    if-lez v4, :cond_9

    if-lez v0, :cond_9

    .line 125
    if-eqz v7, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u9ad8\u4fdd\u771f\uff1aAAC "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    div-int/lit16 v13, v3, 0x3e8

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " kbps \u7f16\u7801\u2026"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6}, Lcom/cyril/codec/HiFi$Progress;->onProgress(Ljava/lang/String;)V

    .line 126
    :cond_7
    invoke-static {v11, v12, v4, v0, v3}, Lcom/cyril/codec/HiFi;->encodeAac(Ljava/io/File;Ljava/io/File;III)V

    .line 128
    invoke-static {v12}, Lcom/cyril/codec/HiFi;->readAll(Ljava/io/File;)[B

    move-result-object v6

    .line 129
    array-length v13, v6

    const/16 v14, 0x200

    if-lt v13, v14, :cond_8

    .line 131
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-long v1, v5

    const-wide/16 v15, 0x2

    mul-long/2addr v1, v15

    div-long/2addr v13, v1

    .line 132
    new-instance v1, Lcom/cyril/codec/HiFi$Result;

    invoke-direct {v1}, Lcom/cyril/codec/HiFi$Result;-><init>()V

    .line 133
    const-string v2, "m4a"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v5, v8

    move v15, v9

    const-wide/32 v8, 0x7fffffff

    :try_start_2
    invoke-static {v8, v9, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    invoke-static {v6, v2, v4, v0, v8}, Lcom/cyril/codec/NeuralContainer;->writeHiFi([BLjava/lang/String;III)[B

    move-result-object v2

    iput-object v2, v1, Lcom/cyril/codec/HiFi$Result;->cyr:[B

    .line 134
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AAC "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    div-int/lit16 v3, v3, 0x3e8

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " kbps"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/cyril/codec/HiFi$Result;->mode:Ljava/lang/String;

    .line 135
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Hz/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ch"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/cyril/codec/HiFi$Result;->source:Ljava/lang/String;

    .line 136
    iput v4, v1, Lcom/cyril/codec/HiFi$Result;->rate:I

    .line 137
    iput v0, v1, Lcom/cyril/codec/HiFi$Result;->channels:I

    .line 138
    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/cyril/codec/HiFi$Result;->seconds:D
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 139
    nop

    .line 146
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 148
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 139
    return-object v1

    .line 129
    :cond_8
    move v5, v8

    move v15, v9

    :try_start_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u7f16\u7801\u7ed3\u679c\u5f02\u5e38"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_9
    move v5, v8

    move v15, v9

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u89e3\u7801\u6e90\u97f3\u8f68\u5931\u8d25"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 140
    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move v5, v8

    move v15, v9

    .line 142
    :goto_4
    if-eqz v7, :cond_a

    :try_start_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9ad8\u4fdd\u771f\uff1a\u8f6c\u7801\u5931\u8d25\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u6539\u7528\u539f\u6837\u76f4\u901a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Lcom/cyril/codec/HiFi$Progress;->onProgress(Ljava/lang/String;)V

    .line 143
    :cond_a
    const-string v8, "\u539f\u6837\u76f4\u901a\uff08\u8f6c\u7801\u56de\u9000\uff09"

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v4, v10

    move v6, v15

    move-object/from16 v7, p5

    invoke-static/range {v1 .. v8}, Lcom/cyril/codec/HiFi;->passthrough(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;IILcom/cyril/codec/HiFi$Progress;Ljava/lang/String;)Lcom/cyril/codec/HiFi$Result;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 146
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 148
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 143
    return-object v0

    .line 146
    :catchall_2
    move-exception v0

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 148
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 149
    throw v0

    .line 113
    :cond_b
    move v5, v8

    move v15, v9

    .line 114
    :goto_5
    const-string v8, "\u539f\u6837\u76f4\u901a\uff08\u96f6\u635f\u5931\uff09"

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v4, v10

    move v6, v15

    move-object/from16 v7, p5

    invoke-static/range {v1 .. v8}, Lcom/cyril/codec/HiFi;->passthrough(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;IILcom/cyril/codec/HiFi$Progress;Ljava/lang/String;)Lcom/cyril/codec/HiFi$Result;

    move-result-object v0

    return-object v0

    .line 106
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u8fd9\u4e2a\u6587\u4ef6\u91cc\u6ca1\u6709\u97f3\u9891\u8f68"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :catchall_3
    move-exception v0

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    .line 105
    throw v0
.end method

.method public static encode(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/io/File;Lcom/cyril/codec/HiFi$Progress;)Lcom/cyril/codec/HiFi$Result;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/cyril/codec/HiFi;->encode(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/io/File;ILcom/cyril/codec/HiFi$Progress;)Lcom/cyril/codec/HiFi$Result;

    move-result-object p0

    return-object p0
.end method

.method private static encodeAac(Ljava/io/File;Ljava/io/File;III)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 315
    move/from16 v0, p2

    const-string v1, "audio/mp4a-latm"

    if-lez v0, :cond_f

    .line 316
    const/4 v2, 0x1

    if-gtz p3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move/from16 v3, p3

    .line 317
    :goto_0
    const/4 v4, 0x2

    if-le v3, v4, :cond_1

    move v3, v4

    .line 319
    :cond_1
    nop

    .line 320
    nop

    .line 321
    nop

    .line 323
    const/4 v5, 0x0

    :try_start_0
    invoke-static {v1, v0, v3}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v6

    .line 324
    const-string v7, "aac-profile"

    invoke-virtual {v6, v7, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 325
    const-string v7, "bitrate"

    move/from16 v8, p4

    invoke-virtual {v6, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 326
    const-string v7, "max-input-size"

    const/high16 v8, 0x20000

    invoke-virtual {v6, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 328
    invoke-static {v1}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 329
    :try_start_1
    invoke-virtual {v1, v6, v5, v5, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 330
    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    .line 332
    new-instance v6, Landroid/media/MediaMuxer;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v6, v7, v8}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 333
    :try_start_2
    new-instance v7, Ljava/io/FileInputStream;

    move-object/from16 v9, p0

    invoke-direct {v7, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 335
    :try_start_3
    new-instance v5, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v5}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 336
    mul-int/lit16 v9, v3, 0x1000

    mul-int/lit8 v15, v9, 0x2

    new-array v13, v15, [B

    .line 337
    nop

    .line 338
    nop

    .line 339
    nop

    .line 340
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const/4 v11, -0x1

    const-wide/16 v16, 0x0

    move/from16 v18, v8

    move/from16 v19, v18

    move/from16 v20, v19

    move v14, v11

    .line 342
    :goto_1
    if-nez v18, :cond_b

    .line 343
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v9

    const-wide/16 v21, 0x7530

    cmp-long v11, v11, v21

    if-gtz v11, :cond_a

    .line 346
    const-wide/16 v11, 0x2710

    if-nez v19, :cond_5

    .line 347
    invoke-virtual {v1, v11, v12}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v2

    .line 348
    if-ltz v2, :cond_4

    .line 349
    invoke-virtual {v1, v2}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 350
    if-nez v9, :cond_2

    move v10, v8

    goto :goto_2

    :cond_2
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v10

    .line 351
    :goto_2
    invoke-static {v10, v15}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 352
    invoke-virtual {v7, v13, v8, v10}, Ljava/io/FileInputStream;->read([BII)I

    move-result v10

    .line 353
    if-gtz v10, :cond_3

    .line 354
    const/16 v19, 0x0

    const/16 v22, 0x4

    const/16 v23, 0x0

    move-object v9, v1

    move v10, v2

    move/from16 v11, v23

    move/from16 v12, v19

    move-object v2, v13

    move/from16 v24, v14

    move-wide/from16 v13, v16

    move/from16 v23, v15

    move/from16 v15, v22

    invoke-virtual/range {v9 .. v15}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 355
    move-object/from16 v25, v2

    const/16 v19, 0x1

    goto :goto_3

    .line 357
    :cond_3
    move/from16 v24, v14

    move/from16 v23, v15

    move-object v15, v13

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v11

    check-cast v11, Ljava/nio/ByteBuffer;

    .line 358
    invoke-virtual {v9, v15, v8, v10}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 359
    mul-int/lit8 v9, v3, 0x2

    div-int v13, v10, v9

    .line 360
    const/4 v11, 0x0

    const/16 v22, 0x0

    move-object v9, v1

    move v12, v10

    move v10, v2

    move v2, v13

    move-wide/from16 v13, v16

    move-object/from16 v25, v15

    move/from16 v15, v22

    invoke-virtual/range {v9 .. v15}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 361
    int-to-long v9, v2

    const-wide/32 v11, 0xf4240

    mul-long/2addr v9, v11

    int-to-long v11, v0

    div-long/2addr v9, v11

    add-long v16, v16, v9

    .line 363
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    goto :goto_4

    .line 348
    :cond_4
    move-object/from16 v25, v13

    move/from16 v24, v14

    move/from16 v23, v15

    goto :goto_4

    .line 346
    :cond_5
    move-object/from16 v25, v13

    move/from16 v24, v14

    move/from16 v23, v15

    .line 367
    :goto_4
    const-wide/16 v11, 0x2710

    invoke-virtual {v1, v5, v11, v12}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v2

    .line 368
    const/4 v11, -0x2

    if-ne v2, v11, :cond_6

    .line 369
    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v2

    .line 370
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->start()V

    .line 371
    nop

    .line 372
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    move v14, v2

    const/16 v20, 0x1

    goto :goto_6

    .line 373
    :cond_6
    if-ltz v2, :cond_9

    .line 374
    invoke-virtual {v1, v2}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 375
    if-eqz v9, :cond_7

    iget v10, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v10, :cond_7

    if-eqz v20, :cond_7

    iget v10, v5, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v10, v4

    if-nez v10, :cond_7

    .line 377
    iget v10, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v10

    check-cast v10, Ljava/nio/ByteBuffer;

    .line 378
    iget v10, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v11, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v10, v11

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v10

    check-cast v10, Ljava/nio/ByteBuffer;

    .line 379
    move/from16 v11, v24

    invoke-virtual {v6, v11, v9, v5}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_5

    .line 375
    :cond_7
    move/from16 v11, v24

    .line 381
    :goto_5
    invoke-virtual {v1, v2, v8}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 382
    iget v2, v5, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_8

    const/16 v18, 0x1

    .line 383
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    move v14, v11

    goto :goto_6

    .line 373
    :cond_9
    move/from16 v11, v24

    move v14, v11

    .line 385
    :goto_6
    move/from16 v15, v23

    move-object/from16 v13, v25

    const/4 v2, 0x1

    goto/16 :goto_1

    .line 344
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "AAC \u7f16\u7801\u8d85\u65f6"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 387
    :cond_b
    invoke-static {v7}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 388
    if-eqz v1, :cond_c

    .line 389
    :try_start_4
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_7

    :catch_0
    move-exception v0

    .line 390
    :goto_7
    :try_start_5
    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_8

    :catch_1
    move-exception v0

    .line 392
    :cond_c
    :goto_8
    nop

    .line 393
    :try_start_6
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->stop()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_9

    :catch_2
    move-exception v0

    .line 394
    :goto_9
    :try_start_7
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_a

    :catch_3
    move-exception v0

    .line 397
    :goto_a
    return-void

    .line 387
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v5, v7

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v2, v0

    goto :goto_b

    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object v6, v5

    goto :goto_b

    :catchall_3
    move-exception v0

    move-object v2, v0

    move-object v1, v5

    move-object v6, v1

    :goto_b
    invoke-static {v5}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 388
    if-eqz v1, :cond_d

    .line 389
    :try_start_8
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    goto :goto_c

    :catch_4
    move-exception v0

    .line 390
    :goto_c
    :try_start_9
    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    goto :goto_d

    :catch_5
    move-exception v0

    .line 392
    :cond_d
    :goto_d
    if-eqz v6, :cond_e

    .line 393
    :try_start_a
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->stop()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    goto :goto_e

    :catch_6
    move-exception v0

    .line 394
    :goto_e
    :try_start_b
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->release()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_7

    goto :goto_f

    :catch_7
    move-exception v0

    .line 396
    :cond_e
    :goto_f
    throw v2

    .line 315
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u91c7\u6837\u7387\u672a\u77e5"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static encodePcmToAac(Landroid/content/Context;[SIII)[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 401
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "layer.pcm"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 402
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "layer.m4a"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 404
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 405
    const/high16 v2, 0x10000

    :try_start_1
    new-array v3, v2, [B

    .line 406
    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    .line 407
    :goto_0
    array-length v7, p1

    if-ge v5, v7, :cond_1

    .line 408
    add-int/lit8 v7, v5, 0x1

    aget-short v5, p1, v5

    .line 409
    add-int/lit8 v8, v6, 0x1

    int-to-byte v9, v5

    aput-byte v9, v3, v6

    .line 410
    add-int/lit8 v6, v8, 0x1

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v3, v8

    .line 411
    if-ne v6, v2, :cond_0

    .line 412
    invoke-virtual {p0, v3, v4, v6}, Ljava/io/FileOutputStream;->write([BII)V

    .line 413
    move v6, v4

    .line 415
    :cond_0
    move v5, v7

    goto :goto_0

    .line 416
    :cond_1
    if-lez v6, :cond_2

    invoke-virtual {p0, v3, v4, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 417
    :cond_2
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 418
    invoke-static {v0, v1, p2, p3, p4}, Lcom/cyril/codec/HiFi;->encodeAac(Ljava/io/File;Ljava/io/File;III)V

    .line 419
    invoke-static {v1}, Lcom/cyril/codec/HiFi;->readAll(Ljava/io/File;)[B

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 422
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 424
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 419
    return-object p0

    .line 404
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 422
    :catchall_2
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 424
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 425
    throw p0
.end method

.method private static extOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 183
    if-eqz p1, :cond_0

    .line 184
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 185
    if-lez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v2, 0x6

    if-gt v1, v2, :cond_0

    .line 186
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 189
    :cond_0
    if-eqz p0, :cond_8

    .line 190
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 191
    const-string p1, "mpeg"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p0, "mp3"

    return-object p0

    .line 192
    :cond_1
    const-string p1, "mp4a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_7

    const-string p1, "aac"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 193
    :cond_2
    const-string p1, "opus"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-object p1

    .line 194
    :cond_3
    const-string p1, "ogg"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "vorbis"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    .line 195
    :cond_4
    const-string p1, "flac"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    return-object p1

    .line 196
    :cond_5
    const-string p1, "wav"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_8

    return-object p1

    .line 194
    :cond_6
    :goto_0
    return-object p1

    .line 192
    :cond_7
    :goto_1
    const-string p0, "m4a"

    return-object p0

    .line 198
    :cond_8
    const-string p0, "bin"

    return-object p0
.end method

.method public static extract(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)Ljava/io/File;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 432
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 433
    if-eqz p0, :cond_6

    .line 436
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/high16 v0, 0x100000

    invoke-direct {p1, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 437
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 439
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 440
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 442
    invoke-static {p0}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 443
    nop

    .line 444
    invoke-static {p1}, Lcom/cyril/codec/NeuralContainer;->read([B)Lcom/cyril/codec/NeuralContainer$Parsed;

    move-result-object p0

    .line 445
    iget-object v0, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    if-eqz v0, :cond_5

    .line 446
    iget-object v0, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget-object v0, v0, Lcom/cyril/codec/NeuralContainer$Header;->mediaExt:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, "bin"

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget-object v0, v0, Lcom/cyril/codec/NeuralContainer$Header;->mediaExt:Ljava/lang/String;

    .line 447
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    iget v2, v2, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 448
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hifi_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 449
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    iget-object v0, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    array-length v0, v0

    int-to-long v6, v0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_4

    .line 450
    :cond_2
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".tmp"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 451
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 452
    :try_start_1
    iget-object p2, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    invoke-virtual {p1, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 453
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 454
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 456
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 458
    :cond_3
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 459
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 460
    :try_start_2
    iget-object p0, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 461
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 463
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_3

    .line 459
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    .line 466
    :cond_4
    :goto_3
    return-object v1

    .line 451
    :catchall_2
    move-exception p0

    :try_start_4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0

    .line 445
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u4e0d\u662f\u9ad8\u4fdd\u771f\u6863\u7684 .cyr"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 442
    :catchall_4
    move-exception p1

    invoke-static {p0}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 443
    throw p1

    .line 433
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u6253\u4e0d\u5f00 .cyr"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isHiFi(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 6

    .line 56
    nop

    .line 58
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    if-nez v1, :cond_0

    .line 74
    invoke-static {v1}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 59
    return v0

    .line 60
    :cond_0
    const/16 p0, 0x8

    :try_start_1
    new-array p1, p0, [B

    .line 61
    move v2, v0

    .line 62
    :goto_0
    if-ge v2, p0, :cond_2

    .line 63
    rsub-int/lit8 v3, v2, 0x8

    invoke-virtual {v1, p1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    if-gez v3, :cond_1

    goto :goto_1

    .line 65
    :cond_1
    add-int/2addr v2, v3

    .line 66
    goto :goto_0

    .line 67
    :cond_2
    :goto_1
    if-ge v2, p0, :cond_3

    .line 74
    invoke-static {v1}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 67
    return v0

    .line 68
    :cond_3
    :try_start_2
    aget-byte v2, p1, v0

    const/16 v3, 0x43

    if-ne v2, v3, :cond_6

    const/4 v2, 0x1

    aget-byte v3, p1, v2

    const/16 v4, 0x59

    if-ne v3, v4, :cond_6

    const/4 v3, 0x2

    aget-byte v4, p1, v3

    const/16 v5, 0x52

    if-ne v4, v5, :cond_6

    const/4 v4, 0x3

    aget-byte v4, p1, v4

    const/16 v5, 0x31

    if-eq v4, v5, :cond_4

    goto :goto_2

    .line 69
    :cond_4
    const/4 v4, 0x6

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x7

    aget-byte p1, p1, v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p0, p1, 0x8

    or-int/2addr p0, v4

    .line 70
    and-int/2addr p0, v3

    if-eqz p0, :cond_5

    move v0, v2

    .line 74
    :cond_5
    invoke-static {v1}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 70
    return v0

    .line 74
    :cond_6
    :goto_2
    invoke-static {v1}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 68
    return v0

    .line 74
    :catchall_0
    move-exception p0

    invoke-static {v1}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 75
    throw p0

    .line 71
    :catch_0
    move-exception p0

    .line 72
    nop

    .line 74
    invoke-static {v1}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 72
    return v0
.end method

.method private static isRawPcm(Ljava/lang/String;)Z
    .locals 2

    .line 177
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 178
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 179
    const-string v1, "raw"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "wav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "wave"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "pcm"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static passthrough(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;IILcom/cyril/codec/HiFi$Progress;Ljava/lang/String;)Lcom/cyril/codec/HiFi$Result;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    if-eqz p6, :cond_0

    const-string v0, "\u9ad8\u4fdd\u771f\uff1a\u539f\u6837\u5c01\u88c5\uff08\u96f6\u635f\u5931\uff09\u2026"

    invoke-interface {p6, v0}, Lcom/cyril/codec/HiFi$Progress;->onProgress(Ljava/lang/String;)V

    .line 155
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 156
    if-eqz p0, :cond_3

    .line 157
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/high16 p6, 0x100000

    invoke-direct {p1, p6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 159
    const/high16 p6, 0x10000

    :try_start_0
    new-array p6, p6, [B

    .line 161
    :goto_0
    invoke-virtual {p0, p6}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    invoke-virtual {p1, p6, v1, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 163
    :cond_1
    invoke-static {p0}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 164
    nop

    .line 165
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 166
    invoke-static {p3, p2}, Lcom/cyril/codec/HiFi;->extOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 167
    new-instance p2, Lcom/cyril/codec/HiFi$Result;

    invoke-direct {p2}, Lcom/cyril/codec/HiFi$Result;-><init>()V

    .line 168
    invoke-static {p0, p1, p4, p5, v1}, Lcom/cyril/codec/NeuralContainer;->writeHiFi([BLjava/lang/String;III)[B

    move-result-object p0

    iput-object p0, p2, Lcom/cyril/codec/HiFi$Result;->cyr:[B

    .line 169
    iput-object p7, p2, Lcom/cyril/codec/HiFi$Result;->mode:Ljava/lang/String;

    .line 170
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p3, :cond_2

    const-string p3, "?"

    :cond_2
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "Hz/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "ch"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p2, Lcom/cyril/codec/HiFi$Result;->source:Ljava/lang/String;

    .line 171
    iput p4, p2, Lcom/cyril/codec/HiFi$Result;->rate:I

    .line 172
    iput p5, p2, Lcom/cyril/codec/HiFi$Result;->channels:I

    .line 173
    return-object p2

    .line 163
    :catchall_0
    move-exception p1

    invoke-static {p0}, Lcom/cyril/codec/HiFi;->close(Ljava/io/Closeable;)V

    .line 164
    throw p1

    .line 156
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u6253\u4e0d\u5f00\u6e90\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 472
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 473
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x10

    add-long/2addr v2, v4

    const-wide/32 v4, 0x400000

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p0, v2

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 474
    const/high16 p0, 0x10000

    new-array p0, p0, [B

    .line 476
    :goto_0
    invoke-virtual {v0, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 477
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 478
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 477
    return-object p0

    .line 472
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method
