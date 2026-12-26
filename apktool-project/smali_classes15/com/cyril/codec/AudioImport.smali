.class public final Lcom/cyril/codec/AudioImport;
.super Ljava/lang/Object;
.source "AudioImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/AudioImport$Result;,
        Lcom/cyril/codec/AudioImport$FloatList;,
        Lcom/cyril/codec/AudioImport$Stereo;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static append(Lcom/cyril/codec/AudioImport$FloatList;Ljava/nio/ByteBuffer;II)V
    .locals 7

    .line 334
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 335
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-ne p2, v2, :cond_2

    .line 336
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    div-int/2addr p2, v2

    div-int/2addr p2, p3

    .line 337
    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_1

    .line 338
    nop

    .line 339
    move v4, v0

    move v3, v1

    :goto_1
    if-ge v3, p3, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v5

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 340
    :cond_0
    int-to-float v3, p3

    div-float/2addr v4, v3

    invoke-virtual {p0, v4}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 337
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 342
    :cond_1
    goto :goto_6

    :cond_2
    const/4 v2, 0x3

    if-ne p2, v2, :cond_5

    .line 343
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    div-int/2addr p2, p3

    .line 344
    move v2, v1

    :goto_2
    if-ge v2, p2, :cond_4

    .line 345
    nop

    .line 346
    move v4, v0

    move v3, v1

    :goto_3
    if-ge v3, p3, :cond_3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v5, v5, -0x80

    int-to-float v5, v5

    const/high16 v6, 0x43000000    # 128.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 347
    :cond_3
    int-to-float v3, p3

    div-float/2addr v4, v3

    invoke-virtual {p0, v4}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 344
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 349
    :cond_4
    goto :goto_6

    .line 350
    :cond_5
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    div-int/2addr p2, p3

    .line 351
    move v2, v1

    :goto_4
    if-ge v2, p2, :cond_7

    .line 352
    nop

    .line 353
    move v4, v0

    move v3, v1

    :goto_5
    if-ge v3, p3, :cond_6

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x47000000    # 32768.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 354
    :cond_6
    int-to-float v3, p3

    div-float/2addr v4, v3

    invoke-virtual {p0, v4}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 351
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 357
    :cond_7
    :goto_6
    return-void
.end method

.method private static clamp16(F)S
    .locals 2

    .line 210
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_0

    move p0, v0

    .line 211
    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_1

    move p0, v0

    .line 212
    :cond_1
    const v0, 0x46fffe00    # 32767.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method public static decode(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lcom/cyril/codec/AudioImport$Result;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    if-nez p3, :cond_0

    const-string p3, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p3

    .line 36
    :goto_0
    const-string v0, "cyr"
    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_cyr_ffmpeg_1
    goto :cond_cyr_ffmpeg_orig
    :cond_cyr_ffmpeg_1
    const-string v0, "cyl"
    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_cyr_ffmpeg_2
    goto :cond_cyr_ffmpeg_orig
    :cond_cyr_ffmpeg_2
    invoke-static {p0, p1, p3}, Lcom/cyril/app/CyrFfmpeg;->decodeLegacy(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/cyril/codec/AudioImport$Result;
    move-result-object v0
    if-nez v0, :cond_cyr_ffmpeg_orig
    return-object v0
    :cond_cyr_ffmpeg_orig
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/cyril/codec/AudioImport;->viaMediaCodec(Landroid/content/Context;Landroid/net/Uri;I)Lcom/cyril/codec/AudioImport$Result;

    move-result-object v0

    .line 37
    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/cyril/codec/AudioImport$Result;->pcm:[F

    array-length p3, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p3, :cond_1

    return-object v0

    .line 40
    :cond_1
    goto :goto_1

    .line 38
    :catch_0
    move-exception v0

    .line 39
    const-string v1, ".wav"

    invoke-virtual {p3, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, ".wave"

    invoke-virtual {p3, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_1

    :cond_2
    throw v0

    .line 42
    :cond_3
    :goto_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 43
    :try_start_1
    invoke-static {p0}, Lcom/cyril/codec/AudioImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object p1

    .line 44
    invoke-static {p1}, Lcom/cyril/codec/WavIo;->read([B)Lcom/cyril/codec/WavIo$Wav;

    move-result-object p1

    .line 45
    iget-object p3, p1, Lcom/cyril/codec/WavIo$Wav;->pcm:[S

    iget v0, p1, Lcom/cyril/codec/WavIo$Wav;->channels:I

    invoke-static {p3, v0}, Lcom/cyril/codec/AudioImport;->toMono([SI)[F

    move-result-object p3

    .line 46
    new-instance v0, Lcom/cyril/codec/AudioImport$Result;

    invoke-direct {v0}, Lcom/cyril/codec/AudioImport$Result;-><init>()V

    .line 47
    iput p2, v0, Lcom/cyril/codec/AudioImport$Result;->sampleRate:I

    .line 48
    iget v1, p1, Lcom/cyril/codec/WavIo$Wav;->sampleRate:I

    invoke-static {p3, v1, p2}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object p2

    iput-object p2, v0, Lcom/cyril/codec/AudioImport$Result;->pcm:[F

    .line 49
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "WAV "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/cyril/codec/WavIo$Wav;->sampleRate:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "Hz/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/cyril/codec/WavIo$Wav;->channels:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "ch/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p1, p1, Lcom/cyril/codec/WavIo$Wav;->bits:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "bit"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/cyril/codec/AudioImport$Result;->source:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    nop

    .line 51
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 50
    :cond_4
    return-object v0

    .line 42
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_5

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw p1
.end method

.method public static decodeStereo(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lcom/cyril/codec/AudioImport$Stereo;
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    move/from16 v0, p2

    const-string v1, "pcm-encoding"

    const-string v2, "channel-count"

    const-string v3, "sample-rate"

    new-instance v4, Landroid/media/MediaExtractor;

    invoke-direct {v4}, Landroid/media/MediaExtractor;-><init>()V

    .line 71
    nop

    .line 73
    const/4 v5, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    :try_start_0
    invoke-virtual {v4, v6, v7, v5}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    .line 74
    nop

    .line 75
    nop

    .line 76
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v9, "mime"

    if-ge v7, v8, :cond_1

    .line 77
    :try_start_1
    invoke-virtual {v4, v7}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v8

    .line 78
    invoke-virtual {v8, v9}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 79
    if-eqz v11, :cond_0

    const-string v12, "audio/"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 80
    nop

    .line 81
    nop

    .line 82
    goto :goto_1

    .line 76
    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    move-object v8, v5

    const/4 v7, -0x1

    .line 85
    :goto_1
    if-ltz v7, :cond_11

    .line 86
    invoke-virtual {v4, v7}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 87
    invoke-virtual {v8, v9}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 89
    invoke-static {v7}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 90
    :try_start_2
    invoke-virtual {v9, v8, v5, v5, v6}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 91
    invoke-virtual {v9}, Landroid/media/MediaCodec;->start()V

    .line 93
    new-instance v5, Lcom/cyril/codec/AudioImport$FloatList;

    const/high16 v11, 0x100000

    invoke-direct {v5, v11}, Lcom/cyril/codec/AudioImport$FloatList;-><init>(I)V

    .line 94
    new-instance v15, Lcom/cyril/codec/AudioImport$FloatList;

    invoke-direct {v15, v11}, Lcom/cyril/codec/AudioImport$FloatList;-><init>(I)V

    .line 95
    new-instance v14, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v14}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 96
    nop

    .line 97
    nop

    .line 98
    invoke-virtual {v8, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v11

    .line 99
    invoke-virtual {v8, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    .line 100
    move/from16 v18, v6

    move/from16 v19, v18

    move/from16 v20, v19

    move v12, v11

    const/4 v11, 0x2

    .line 102
    :goto_2
    if-nez v18, :cond_d

    .line 103
    move-object/from16 p1, v14

    move-object/from16 p0, v15

    const-wide/16 v14, 0x2710

    const/16 v21, 0x1

    if-nez v19, :cond_5

    .line 104
    invoke-virtual {v9, v14, v15}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v13

    .line 105
    if-ltz v13, :cond_4

    .line 106
    invoke-virtual {v9, v13}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v14

    .line 107
    if-nez v14, :cond_2

    const/4 v14, -0x1

    goto :goto_3

    :cond_2
    invoke-virtual {v4, v14, v6}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v14

    .line 108
    :goto_3
    if-gez v14, :cond_3

    .line 109
    const-wide/16 v22, 0x0

    const/16 v19, 0x4

    const/4 v14, 0x0

    const/4 v15, 0x0

    move v10, v11

    move-object v11, v9

    move/from16 v24, v12

    move v12, v13

    move v13, v14

    move-object/from16 v6, p1

    move-object/from16 v25, v1

    const-wide/16 v0, 0x2710

    move v14, v15

    move-object/from16 v26, p0

    move-wide/from16 v15, v22

    move/from16 v17, v19

    invoke-virtual/range {v11 .. v17}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 110
    move/from16 v19, v21

    goto :goto_4

    .line 112
    :cond_3
    move-object/from16 v26, p0

    move-object/from16 v6, p1

    move-object/from16 v25, v1

    move v10, v11

    move/from16 v24, v12

    const-wide/16 v0, 0x2710

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v15

    const/16 v17, 0x0

    const/16 v22, 0x0

    move-object v11, v9

    move v12, v13

    move/from16 v13, v22

    invoke-virtual/range {v11 .. v17}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 113
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_4

    .line 105
    :cond_4
    move-object/from16 v26, p0

    move-object/from16 v6, p1

    move-object/from16 v25, v1

    move v10, v11

    move/from16 v24, v12

    move-wide v0, v14

    goto :goto_4

    .line 103
    :cond_5
    move-object/from16 v26, p0

    move-object/from16 v6, p1

    move-object/from16 v25, v1

    move v10, v11

    move/from16 v24, v12

    move-wide v0, v14

    .line 117
    :goto_4
    invoke-virtual {v9, v6, v0, v1}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    .line 118
    if-ltz v0, :cond_8

    .line 119
    nop

    .line 120
    invoke-virtual {v9, v0}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 121
    if-eqz v1, :cond_6

    iget v11, v6, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v11, :cond_6

    .line 122
    iget v11, v6, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v1, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v11

    check-cast v11, Ljava/nio/ByteBuffer;

    .line 123
    iget v11, v6, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v12, v6, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v11, v12

    invoke-virtual {v1, v11}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v11

    check-cast v11, Ljava/nio/ByteBuffer;

    .line 124
    move-object/from16 v11, v26

    invoke-static {v5, v11, v1, v10, v8}, Lcom/cyril/codec/AudioImport;->splitStereo(Lcom/cyril/codec/AudioImport$FloatList;Lcom/cyril/codec/AudioImport$FloatList;Ljava/nio/ByteBuffer;II)V

    goto :goto_5

    .line 121
    :cond_6
    move-object/from16 v11, v26

    .line 126
    :goto_5
    const/4 v1, 0x0

    invoke-virtual {v9, v0, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 127
    iget v0, v6, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_7

    move/from16 v18, v21

    .line 128
    :cond_7
    move/from16 v20, v1

    move-object/from16 v13, v25

    const/4 v12, -0x1

    goto :goto_7

    :cond_8
    move-object/from16 v11, v26

    const/4 v1, 0x0

    const/4 v12, -0x2

    if-ne v0, v12, :cond_a

    .line 129
    invoke-virtual {v9}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    .line 130
    invoke-virtual {v0, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    .line 131
    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v12

    .line 132
    move-object/from16 v13, v25

    invoke-virtual {v0, v13}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_9

    .line 133
    invoke-virtual {v0, v13}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    goto :goto_6

    .line 132
    :cond_9
    move v0, v10

    .line 134
    :goto_6
    move v10, v0

    move/from16 v24, v8

    move v8, v12

    const/4 v12, -0x1

    goto :goto_7

    :cond_a
    move-object/from16 v13, v25

    const/4 v12, -0x1

    if-ne v0, v12, :cond_c

    if-eqz v19, :cond_c

    .line 135
    add-int/lit8 v0, v20, 0x1

    const/16 v14, 0x12c

    if-le v0, v14, :cond_b

    goto :goto_8

    :cond_b
    move/from16 v20, v0

    .line 137
    :cond_c
    :goto_7
    move/from16 v0, p2

    move-object v14, v6

    move-object v15, v11

    move/from16 v12, v24

    move v6, v1

    move v11, v10

    move-object v1, v13

    goto/16 :goto_2

    .line 102
    :cond_d
    move/from16 v24, v12

    move-object v11, v15

    .line 139
    :goto_8
    new-instance v1, Lcom/cyril/codec/AudioImport$Stereo;

    invoke-direct {v1}, Lcom/cyril/codec/AudioImport$Stereo;-><init>()V

    .line 140
    move/from16 v0, p2

    iput v0, v1, Lcom/cyril/codec/AudioImport$Stereo;->sampleRate:I

    .line 141
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, v24

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "Hz/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "ch"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/cyril/codec/AudioImport$Stereo;->source:Ljava/lang/String;

    .line 142
    invoke-virtual {v5}, Lcom/cyril/codec/AudioImport$FloatList;->toArray()[F

    move-result-object v2

    .line 143
    invoke-static {v2, v3, v0}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object v5

    iput-object v5, v1, Lcom/cyril/codec/AudioImport$Stereo;->left:[F

    .line 144
    const/4 v5, 0x2

    if-lt v8, v5, :cond_f

    .line 145
    invoke-virtual {v11}, Lcom/cyril/codec/AudioImport$FloatList;->toArray()[F

    move-result-object v5

    .line 147
    array-length v6, v5

    array-length v7, v2

    if-eq v6, v7, :cond_e

    array-length v2, v2

    invoke-static {v5, v2}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v5

    .line 148
    :cond_e
    invoke-static {v5, v3, v0}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object v0

    iput-object v0, v1, Lcom/cyril/codec/AudioImport$Stereo;->right:[F
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 150
    :cond_f
    nop

    .line 152
    if-eqz v9, :cond_10

    .line 153
    :try_start_3
    invoke-virtual {v9}, Landroid/media/MediaCodec;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_9

    :catch_0
    move-exception v0

    .line 154
    :goto_9
    :try_start_4
    invoke-virtual {v9}, Landroid/media/MediaCodec;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_a

    :catch_1
    move-exception v0

    .line 156
    :cond_10
    :goto_a
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    .line 150
    return-object v1

    .line 152
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v5, v9

    goto :goto_b

    .line 85
    :cond_11
    :try_start_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u6587\u4ef6\u91cc\u6ca1\u6709\u97f3\u9891\u8f68\u9053"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 152
    :catchall_1
    move-exception v0

    move-object v1, v0

    :goto_b
    if-eqz v5, :cond_12

    .line 153
    :try_start_6
    invoke-virtual {v5}, Landroid/media/MediaCodec;->stop()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_c

    :catch_2
    move-exception v0

    .line 154
    :goto_c
    :try_start_7
    invoke-virtual {v5}, Landroid/media/MediaCodec;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_d

    :catch_3
    move-exception v0

    .line 156
    :cond_12
    :goto_d
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    .line 157
    throw v1
.end method

.method public static decodeStereoToWav(Landroid/content/Context;Landroid/net/Uri;ILjava/io/File;Ljava/lang/String;)[I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 167
    const-string v0, "US-ASCII"

    invoke-static {p0, p1, p2, p4}, Lcom/cyril/codec/AudioImport;->decodeStereo(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lcom/cyril/codec/AudioImport$Stereo;

    move-result-object p0

    .line 168
    iget-object p1, p0, Lcom/cyril/codec/AudioImport$Stereo;->left:[F

    .line 169
    iget-object p0, p0, Lcom/cyril/codec/AudioImport$Stereo;->right:[F

    .line 170
    const/4 p4, 0x2

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    move v2, p4

    goto :goto_0

    :cond_0
    move v2, v1

    .line 171
    :goto_0
    array-length v3, p1

    .line 173
    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 174
    int-to-long v4, v3

    int-to-long v6, v2

    mul-long/2addr v4, v6

    const-wide/16 v6, 0x2

    mul-long/2addr v4, v6

    .line 175
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 176
    const/16 p3, 0x2c

    :try_start_0
    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p3, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p3

    .line 177
    const-string v7, "RIFF"

    invoke-virtual {v7, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    invoke-virtual {p3, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 178
    long-to-int v4, v4

    add-int/lit8 v5, v4, 0x24

    invoke-virtual {p3, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 179
    const-string v5, "WAVEfmt "

    invoke-virtual {v5, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {p3, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 180
    const/16 v5, 0x10

    invoke-virtual {p3, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 181
    invoke-virtual {p3, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 182
    int-to-short v1, v2

    invoke-virtual {p3, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 183
    invoke-virtual {p3, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 184
    mul-int/2addr p2, v2

    mul-int/2addr p2, p4

    invoke-virtual {p3, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 185
    mul-int/lit8 p2, v2, 0x2

    int-to-short p2, p2

    invoke-virtual {p3, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 186
    invoke-virtual {p3, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 187
    const-string p2, "data"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 188
    invoke-virtual {p3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 189
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {v6, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 191
    const/16 p2, 0x2000

    new-array p3, p2, [B

    .line 192
    nop

    .line 193
    const/4 v0, 0x0

    move v1, v0

    move v4, v1

    :goto_1
    if-ge v1, v3, :cond_4

    .line 194
    aget v5, p1, v1

    invoke-static {v5}, Lcom/cyril/codec/AudioImport;->clamp16(F)S

    move-result v5

    .line 195
    if-ne v2, p4, :cond_1

    aget v7, p0, v1

    invoke-static {v7}, Lcom/cyril/codec/AudioImport;->clamp16(F)S

    move-result v7

    goto :goto_2

    :cond_1
    move v7, v5

    .line 196
    :goto_2
    add-int/lit8 v8, v4, 0x1

    and-int/lit16 v9, v5, 0xff

    int-to-byte v9, v9

    aput-byte v9, p3, v4

    .line 197
    add-int/lit8 v4, v8, 0x1

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, p3, v8

    .line 198
    if-ne v2, p4, :cond_2

    .line 199
    add-int/lit8 v5, v4, 0x1

    and-int/lit16 v8, v7, 0xff

    int-to-byte v8, v8

    aput-byte v8, p3, v4

    .line 200
    add-int/lit8 v4, v5, 0x1

    shr-int/lit8 v7, v7, 0x8

    int-to-byte v7, v7

    aput-byte v7, p3, v5

    .line 202
    :cond_2
    if-lt v4, p2, :cond_3

    invoke-virtual {v6, p3, v0, v4}, Ljava/io/FileOutputStream;->write([BII)V

    move v4, v0

    .line 193
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 204
    :cond_4
    if-lez v4, :cond_5

    invoke-virtual {v6, p3, v0, v4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    :cond_5
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 206
    filled-new-array {v3, v2}, [I

    move-result-object p0

    return-object p0

    .line 175
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 376
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 377
    const/high16 v1, 0x10000

    new-array v1, v1, [B

    .line 379
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 380
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static splitStereo(Lcom/cyril/codec/AudioImport$FloatList;Lcom/cyril/codec/AudioImport$FloatList;Ljava/nio/ByteBuffer;II)V
    .locals 4

    .line 216
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 217
    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-ne p3, v3, :cond_3

    .line 218
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p3

    div-int/2addr p3, v3

    invoke-static {v2, p4}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr p3, v2

    .line 219
    nop

    :goto_0
    if-ge v0, p3, :cond_2

    .line 220
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v2

    .line 221
    invoke-virtual {p0, v2}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 222
    if-lt p4, v1, :cond_0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v2

    invoke-virtual {p1, v2}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 223
    :cond_0
    move v2, v1

    :goto_1
    if-ge v2, p4, :cond_1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getFloat()F

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 219
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 225
    :cond_2
    goto/16 :goto_6

    :cond_3
    const/4 v3, 0x3

    if-ne p3, v3, :cond_7

    .line 226
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p3

    invoke-static {v2, p4}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr p3, v2

    .line 227
    nop

    :goto_2
    if-ge v0, p3, :cond_6

    .line 228
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, -0x80

    int-to-float v2, v2

    const/high16 v3, 0x43000000    # 128.0f

    div-float/2addr v2, v3

    invoke-virtual {p0, v2}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 229
    if-lt p4, v1, :cond_4

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, -0x80

    int-to-float v2, v2

    div-float/2addr v2, v3

    invoke-virtual {p1, v2}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 230
    :cond_4
    move v2, v1

    :goto_3
    if-ge v2, p4, :cond_5

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 227
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 232
    :cond_6
    goto :goto_6

    .line 233
    :cond_7
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p3

    div-int/2addr p3, v1

    invoke-static {v2, p4}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr p3, v2

    .line 234
    nop

    :goto_4
    if-ge v0, p3, :cond_a

    .line 235
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x47000000    # 32768.0f

    div-float/2addr v2, v3

    invoke-virtual {p0, v2}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 236
    if-lt p4, v1, :cond_8

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    invoke-virtual {p1, v2}, Lcom/cyril/codec/AudioImport$FloatList;->add(F)V

    .line 237
    :cond_8
    move v2, v1

    :goto_5
    if-ge v2, p4, :cond_9

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 234
    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 240
    :cond_a
    :goto_6
    return-void
.end method

.method private static toMono([SI)[F
    .locals 8

    .line 360
    const/4 v0, 0x1

    const/high16 v1, 0x47000000    # 32768.0f

    const/4 v2, 0x0

    if-gt p1, v0, :cond_1

    .line 361
    array-length p1, p0

    new-array p1, p1, [F

    .line 362
    nop

    :goto_0
    array-length v0, p0

    if-ge v2, v0, :cond_0

    aget-short v0, p0, v2

    int-to-float v0, v0

    div-float/2addr v0, v1

    aput v0, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 363
    :cond_0
    return-object p1

    .line 365
    :cond_1
    array-length v0, p0

    div-int/2addr v0, p1

    .line 366
    new-array v3, v0, [F

    .line 367
    move v4, v2

    :goto_1
    if-ge v4, v0, :cond_3

    .line 368
    nop

    .line 369
    const/4 v5, 0x0

    move v6, v2

    :goto_2
    if-ge v6, p1, :cond_2

    mul-int v7, v4, p1

    add-int/2addr v7, v6

    aget-short v7, p0, v7

    int-to-float v7, v7

    div-float/2addr v7, v1

    add-float/2addr v5, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 370
    :cond_2
    int-to-float v6, p1

    div-float/2addr v5, v6

    aput v5, v3, v4

    .line 367
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 372
    :cond_3
    return-object v3
.end method

.method private static viaMediaCodec(Landroid/content/Context;Landroid/net/Uri;I)Lcom/cyril/codec/AudioImport$Result;
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 243
    move/from16 v0, p2

    const-string v1, "pcm-encoding"

    const-string v2, "durationUs"

    const-string v3, "channel-count"

    const-string v4, "sample-rate"

    new-instance v5, Landroid/media/MediaExtractor;

    invoke-direct {v5}, Landroid/media/MediaExtractor;-><init>()V

    .line 244
    nop

    .line 246
    const/4 v6, 0x0

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    :try_start_0
    invoke-virtual {v5, v7, v8, v6}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    .line 247
    nop

    .line 248
    nop

    .line 249
    const/4 v7, 0x0

    move v8, v7

    :goto_0
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v10, "mime"

    if-ge v8, v9, :cond_1

    .line 250
    :try_start_1
    invoke-virtual {v5, v8}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v9

    .line 251
    invoke-virtual {v9, v10}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 252
    if-eqz v12, :cond_0

    const-string v13, "audio/"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 253
    nop

    .line 254
    nop

    .line 255
    goto :goto_1

    .line 249
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    move-object v9, v6

    const/4 v8, -0x1

    .line 258
    :goto_1
    if-ltz v8, :cond_11

    .line 259
    invoke-virtual {v5, v8}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 261
    invoke-virtual {v9, v10}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 262
    invoke-virtual {v9, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10

    .line 263
    invoke-virtual {v9, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v12

    .line 264
    invoke-virtual {v9, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 265
    invoke-virtual {v9, v2}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    .line 266
    const-wide/32 v15, 0x6b49d200

    cmp-long v2, v13, v15

    if-gtz v2, :cond_2

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u97f3\u9891\u8d85\u8fc7 30 \u5206\u949f\uff0c\u8bf7\u5148\u88c1\u526a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 269
    :cond_3
    :goto_2
    invoke-static {v8}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 270
    :try_start_2
    invoke-virtual {v2, v9, v6, v6, v7}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 271
    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    .line 273
    new-instance v6, Lcom/cyril/codec/AudioImport$FloatList;

    const/high16 v9, 0x100000

    invoke-direct {v6, v9}, Lcom/cyril/codec/AudioImport$FloatList;-><init>(I)V

    .line 274
    new-instance v9, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v9}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 275
    nop

    .line 276
    nop

    .line 277
    const/4 v13, 0x2

    move/from16 v19, v7

    move/from16 v20, v19

    move/from16 v21, v20

    move v15, v12

    move v14, v13

    .line 279
    :goto_3
    if-nez v19, :cond_f

    .line 280
    const-wide/16 v12, 0x2710

    const/16 v22, 0x1

    if-nez v20, :cond_7

    .line 281
    invoke-virtual {v2, v12, v13}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v11

    .line 282
    if-ltz v11, :cond_6

    .line 283
    invoke-virtual {v2, v11}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v12

    .line 284
    if-nez v12, :cond_4

    const/16 v18, -0x1

    goto :goto_4

    :cond_4
    invoke-virtual {v5, v12, v7}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v12

    move/from16 v18, v12

    .line 285
    :goto_4
    if-gez v18, :cond_5

    .line 286
    const-wide/16 v23, 0x0

    const/16 v18, 0x4

    const/16 v20, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v8

    const-wide/16 v7, 0x2710

    move-object v12, v2

    move v13, v11

    move v11, v14

    move/from16 v14, v20

    move/from16 v27, v15

    move/from16 v15, v25

    move-wide/from16 v16, v23

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 287
    move/from16 v20, v22

    goto :goto_5

    .line 289
    :cond_5
    move-object/from16 v26, v8

    move/from16 v27, v15

    const-wide/16 v7, 0x2710

    move v15, v14

    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v16

    const/16 v23, 0x0

    const/4 v14, 0x0

    move-object v12, v2

    move v13, v11

    move v11, v15

    move/from16 v15, v18

    move/from16 v18, v23

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 290
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_5

    .line 282
    :cond_6
    move-object/from16 v26, v8

    move-wide v7, v12

    move v11, v14

    move/from16 v27, v15

    goto :goto_5

    .line 280
    :cond_7
    move-object/from16 v26, v8

    move-wide v7, v12

    move v11, v14

    move/from16 v27, v15

    .line 295
    :goto_5
    invoke-virtual {v2, v9, v7, v8}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v7

    .line 296
    if-ltz v7, :cond_a

    .line 297
    invoke-virtual {v2, v7}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 298
    if-eqz v8, :cond_8

    iget v12, v9, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v12, :cond_8

    .line 299
    iget v12, v9, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v8, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v12

    check-cast v12, Ljava/nio/ByteBuffer;

    .line 300
    iget v12, v9, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v13, v9, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v12, v13

    invoke-virtual {v8, v12}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v12

    check-cast v12, Ljava/nio/ByteBuffer;

    .line 301
    move/from16 v12, v27

    invoke-static {v6, v8, v11, v12}, Lcom/cyril/codec/AudioImport;->append(Lcom/cyril/codec/AudioImport$FloatList;Ljava/nio/ByteBuffer;II)V

    goto :goto_6

    .line 298
    :cond_8
    move/from16 v12, v27

    .line 303
    :goto_6
    const/4 v8, 0x0

    invoke-virtual {v2, v7, v8}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 304
    iget v7, v9, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v7, v7, 0x4

    if-eqz v7, :cond_9

    move/from16 v19, v22

    .line 305
    :cond_9
    move v14, v11

    move v15, v12

    const/4 v13, -0x1

    goto :goto_8

    :cond_a
    move/from16 v12, v27

    const/4 v8, 0x0

    const/4 v13, -0x2

    if-ne v7, v13, :cond_c

    .line 306
    invoke-virtual {v2}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v7

    .line 307
    invoke-virtual {v7, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10

    .line 308
    invoke-virtual {v7, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v12

    .line 309
    invoke-virtual {v7, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_b

    .line 310
    invoke-virtual {v7, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v14

    goto :goto_7

    .line 309
    :cond_b
    move v14, v11

    .line 311
    :goto_7
    move v15, v12

    const/4 v13, -0x1

    goto :goto_8

    :cond_c
    const/4 v13, -0x1

    if-ne v7, v13, :cond_e

    if-eqz v20, :cond_e

    .line 312
    add-int/lit8 v7, v21, 0x1

    const/16 v14, 0x12c

    if-le v7, v14, :cond_d

    goto :goto_9

    :cond_d
    move/from16 v21, v7

    move v14, v11

    move v15, v12

    goto :goto_8

    .line 314
    :cond_e
    move/from16 v21, v8

    move v14, v11

    move v15, v12

    .line 316
    :goto_8
    move v7, v8

    move-object/from16 v8, v26

    goto/16 :goto_3

    .line 279
    :cond_f
    move-object/from16 v26, v8

    move v12, v15

    .line 318
    :goto_9
    invoke-virtual {v6}, Lcom/cyril/codec/AudioImport$FloatList;->toArray()[F

    move-result-object v1

    .line 319
    new-instance v3, Lcom/cyril/codec/AudioImport$Result;

    invoke-direct {v3}, Lcom/cyril/codec/AudioImport$Result;-><init>()V

    .line 320
    iput v0, v3, Lcom/cyril/codec/AudioImport$Result;->sampleRate:I

    .line 321
    invoke-static {v1, v10, v0}, Lcom/cyril/codec/Resampler;->resample([FII)[F

    move-result-object v0

    iput-object v0, v3, Lcom/cyril/codec/AudioImport$Result;->pcm:[F

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Hz/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ch"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/cyril/codec/AudioImport$Result;->source:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 323
    nop

    .line 325
    if-eqz v2, :cond_10

    .line 326
    :try_start_3
    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    .line 327
    :goto_a
    :try_start_4
    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_b

    :catch_1
    move-exception v0

    .line 329
    :cond_10
    :goto_b
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V

    .line 323
    return-object v3

    .line 325
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v6, v2

    goto :goto_c

    .line 258
    :cond_11
    :try_start_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u6587\u4ef6\u91cc\u6ca1\u6709\u97f3\u9891\u8f68\u9053"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 325
    :catchall_1
    move-exception v0

    move-object v1, v0

    :goto_c
    if-eqz v6, :cond_12

    .line 326
    :try_start_6
    invoke-virtual {v6}, Landroid/media/MediaCodec;->stop()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_d

    :catch_2
    move-exception v0

    .line 327
    :goto_d
    :try_start_7
    invoke-virtual {v6}, Landroid/media/MediaCodec;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_e

    :catch_3
    move-exception v0

    .line 329
    :cond_12
    :goto_e
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V

    .line 330
    throw v1
.end method
