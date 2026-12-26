.class public final Lcom/multitrack/app/audio/CompressedDecoder;
.super Ljava/lang/Object;
.source "CompressedDecoder.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCompressedDecoder.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CompressedDecoder.kt\ncom/multitrack/app/audio/CompressedDecoder\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,276:1\n1#2:277\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u0017B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J.\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0014\u0008\u0002\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\r0\u000cJR\u0010\u000e\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0012\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\r0\u000c2\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0002J\u001a\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/multitrack/app/audio/CompressedDecoder;",
        "",
        "()V",
        "S",
        "",
        "decode",
        "Lcom/multitrack/app/audio/PcmBuffer;",
        "context",
        "Landroid/content/Context;",
        "uri",
        "Landroid/net/Uri;",
        "onProgress",
        "Lkotlin/Function1;",
        "",
        "decodeSingle",
        "startFrame",
        "",
        "endFrame",
        "outLeft",
        "",
        "outRight",
        "probe",
        "Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;",
        "TrackInfo",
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
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/multitrack/app/audio/CompressedDecoder;

.field private static final S:F = 3.0517578E-5f


# direct methods
.method public static synthetic $r8$lambda$vGLvvaYlmvCw-DGj7DJcjYpx5kU(Landroid/content/Context;Landroid/net/Uri;II[F[FLjava/util/concurrent/CountDownLatch;IILkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/multitrack/app/audio/CompressedDecoder;->decode$lambda$0(Landroid/content/Context;Landroid/net/Uri;II[F[FLjava/util/concurrent/CountDownLatch;IILkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/CompressedDecoder;

    invoke-direct {v0}, Lcom/multitrack/app/audio/CompressedDecoder;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/CompressedDecoder;->INSTANCE:Lcom/multitrack/app/audio/CompressedDecoder;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic decode$default(Lcom/multitrack/app/audio/CompressedDecoder;Landroid/content/Context;Landroid/net/Uri;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 0

    .line 26
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    sget-object p3, Lcom/multitrack/app/audio/CompressedDecoder$decode$1;->INSTANCE:Lcom/multitrack/app/audio/CompressedDecoder$decode$1;

    check-cast p3, Lkotlin/jvm/functions/Function1;

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/multitrack/app/audio/CompressedDecoder;->decode(Landroid/content/Context;Landroid/net/Uri;Lkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object p0

    return-object p0
.end method

.method private static final decode$lambda$0(Landroid/content/Context;Landroid/net/Uri;II[F[FLjava/util/concurrent/CountDownLatch;IILkotlin/jvm/functions/Function1;)V
    .locals 16
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "$uri"    # Landroid/net/Uri;
    .param p2, "$startF"    # I
    .param p3, "$endF"    # I
    .param p4, "$left"    # [F
    .param p5, "$right"    # [F
    .param p6, "$latch"    # Ljava/util/concurrent/CountDownLatch;
    .param p7, "$i"    # I
    .param p8, "$shards"    # I
    .param p9, "$onProgress"    # Lkotlin/jvm/functions/Function1;

    move-object/from16 v1, p9

    const-string v0, "$context"

    move-object/from16 v10, p0

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$uri"

    move-object/from16 v11, p1

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$left"

    move-object/from16 v12, p4

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$right"

    move-object/from16 v13, p5

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$latch"

    move-object/from16 v14, p6

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$onProgress"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    nop

    .line 50
    :try_start_0
    sget-object v2, Lcom/multitrack/app/audio/CompressedDecoder;->INSTANCE:Lcom/multitrack/app/audio/CompressedDecoder;

    new-instance v0, Lcom/multitrack/app/audio/CompressedDecoder$decode$2$1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move/from16 v15, p7

    move/from16 v9, p8

    :try_start_1
    invoke-direct {v0, v15, v9, v1}, Lcom/multitrack/app/audio/CompressedDecoder$decode$2$1;-><init>(IILkotlin/jvm/functions/Function1;)V

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/functions/Function1;

    .line 53
    nop

    .line 50
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    invoke-direct/range {v2 .. v9}, Lcom/multitrack/app/audio/CompressedDecoder;->decodeSingle(Landroid/content/Context;Landroid/net/Uri;IILkotlin/jvm/functions/Function1;[F[F)Lcom/multitrack/app/audio/PcmBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 54
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move/from16 v15, p7

    .line 57
    :goto_0
    invoke-virtual/range {p6 .. p6}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 58
    nop

    .line 59
    return-void
.end method

.method private final decodeSingle(Landroid/content/Context;Landroid/net/Uri;IILkotlin/jvm/functions/Function1;[F[F)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 50
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "startFrame"    # I
    .param p4, "endFrame"    # I
    .param p5, "onProgress"    # Lkotlin/jvm/functions/Function1;
    .param p6, "outLeft"    # [F
    .param p7, "outRight"    # [F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "II",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;[F[F)",
            "Lcom/multitrack/app/audio/PcmBuffer;"
        }
    .end annotation

    .line 109
    move/from16 v1, p3

    move-object/from16 v2, p5

    const-string v0, "pcm-encoding"

    const-string v3, "channel-count"

    new-instance v4, Landroid/media/MediaExtractor;

    invoke-direct {v4}, Landroid/media/MediaExtractor;-><init>()V

    .line 110
    .local v4, "extractor":Landroid/media/MediaExtractor;
    const/4 v5, 0x0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    :try_start_0
    invoke-virtual {v4, v6, v7, v5}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_14

    .line 113
    const/4 v8, -0x1

    .local v8, "trackIdx":I
    const-string v9, ""

    .line 114
    .local v9, "mime":Ljava/lang/String;
    const/4 v10, 0x0

    .local v10, "i":I
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v11

    :goto_0
    const/4 v12, 0x2

    const/4 v13, 0x0

    if-ge v10, v11, :cond_2

    .line 115
    invoke-virtual {v4, v10}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v14

    const-string v15, "mime"

    invoke-virtual {v14, v15}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_0

    const-string v14, ""

    .line 116
    .local v14, "m":Ljava/lang/String;
    :cond_0
    const-string v15, "audio/"

    invoke-static {v14, v15, v13, v12, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1

    move v8, v10

    move-object v9, v14

    goto :goto_1

    .line 114
    .end local v14    # "m":Ljava/lang/String;
    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 118
    .end local v10    # "i":I
    :cond_2
    :goto_1
    if-gez v8, :cond_3

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    return-object v5

    .line 119
    :cond_3
    invoke-virtual {v4, v8}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 120
    invoke-virtual {v4, v8}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v10

    const-string v11, "getTrackFormat(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    .local v10, "inFormat":Landroid/media/MediaFormat;
    const-string v11, "sample-rate"

    invoke-virtual {v10, v11}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 122
    invoke-virtual {v10, v11}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v11

    goto :goto_2

    :cond_4
    const v11, 0xac44

    .line 121
    :goto_2
    nop

    .line 123
    .local v11, "sampleRate":I
    const-string v14, "durationUs"

    invoke-virtual {v10, v14}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v15

    const-wide/16 v16, 0x0

    if-eqz v15, :cond_5

    .line 124
    invoke-virtual {v10, v14}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v14

    goto :goto_3

    :cond_5
    move-wide/from16 v14, v16

    .line 123
    :goto_3
    nop

    .line 125
    .local v14, "durationUs":J
    const-wide v18, 0x412e848000000000L    # 1000000.0

    if-nez p6, :cond_7

    .line 126
    cmp-long v20, v14, v16

    if-lez v20, :cond_6

    long-to-double v5, v14

    div-double v5, v5, v18

    int-to-double v12, v11

    mul-double/2addr v5, v12

    double-to-int v5, v5

    add-int/lit16 v5, v5, 0x1000

    goto :goto_4

    :cond_6
    const/high16 v5, 0x10000

    goto :goto_4

    .line 127
    :cond_7
    const/4 v5, 0x0

    .line 125
    :goto_4
    nop

    .line 130
    .local v5, "estFrames":I
    if-eqz p6, :cond_8

    if-lez v1, :cond_8

    .line 131
    int-to-long v12, v1

    const-wide/32 v23, 0xf4240

    mul-long v12, v12, v23

    int-to-long v6, v11

    div-long/2addr v12, v6

    .line 132
    .local v12, "seekUs":J
    const/4 v6, 0x0

    invoke-virtual {v4, v12, v13, v6}, Landroid/media/MediaExtractor;->seekTo(JI)V

    .line 135
    .end local v12    # "seekUs":J
    :cond_8
    if-nez p6, :cond_9

    new-array v6, v5, [F

    goto :goto_5

    :cond_9
    move-object/from16 v6, p6

    .line 136
    .local v6, "left":[F
    :goto_5
    if-nez p7, :cond_a

    new-array v7, v5, [F

    goto :goto_6

    :cond_a
    move-object/from16 v7, p7

    .line 137
    .local v7, "right":[F
    :goto_6
    if-eqz p6, :cond_b

    move v12, v1

    goto :goto_7

    :cond_b
    const/4 v12, 0x0

    .line 139
    .local v12, "writePos":I
    :goto_7
    :try_start_1
    invoke-static {v9}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_13

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 142
    .local v13, "codec":Landroid/media/MediaCodec;
    move/from16 v30, v5

    const/4 v1, 0x0

    const/4 v5, 0x0

    .end local v5    # "estFrames":I
    .local v30, "estFrames":I
    :try_start_2
    invoke-virtual {v13, v10, v1, v1, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v13}, Landroid/media/MediaCodec;->start()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_12

    .line 146
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 147
    .local v1, "info":Landroid/media/MediaCodec$BufferInfo;
    move-object/from16 v23, v6

    .end local v6    # "left":[F
    .local v23, "left":[F
    const-wide/16 v5, 0x3e8

    .line 148
    .local v5, "timeoutUs":J
    const/16 v24, 0x0

    .line 149
    .local v24, "inputEos":Z
    const/16 v25, 0x0

    .line 150
    .local v25, "outputEos":Z
    const/16 v26, 0x2

    .line 151
    .local v26, "outChannels":I
    const/16 v27, 0x0

    .line 152
    .local v27, "isFloat":Z
    move-object/from16 v28, v7

    move/from16 v31, v8

    const/4 v7, 0x0

    .end local v7    # "right":[F
    .end local v8    # "trackIdx":I
    .local v28, "right":[F
    .local v31, "trackIdx":I
    new-array v8, v7, [S

    .line 154
    .local v8, "tmpShort":[S
    move-object/from16 v32, v9

    move-object/from16 v35, v10

    move v9, v12

    move-object/from16 v7, v23

    move/from16 v33, v24

    move/from16 v34, v25

    move/from16 v10, v26

    move/from16 v36, v27

    move-object v12, v8

    move-object/from16 v8, v28

    .line 155
    .end local v23    # "left":[F
    .end local v24    # "inputEos":Z
    .end local v25    # "outputEos":Z
    .end local v26    # "outChannels":I
    .end local v27    # "isFloat":Z
    .end local v28    # "right":[F
    .local v7, "left":[F
    .local v8, "right":[F
    .local v9, "writePos":I
    .local v10, "outChannels":I
    .local v12, "tmpShort":[S
    .local v32, "mime":Ljava/lang/String;
    .local v33, "inputEos":Z
    .local v34, "outputEos":Z
    .local v35, "inFormat":Landroid/media/MediaFormat;
    .local v36, "isFloat":Z
    :goto_8
    const-string v2, "copyOf(...)"

    if-nez v34, :cond_2b

    .line 156
    if-nez v33, :cond_f

    .line 157
    :try_start_3
    invoke-virtual {v13, v5, v6}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v23
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move/from16 v37, v23

    .line 158
    .local v37, "inIdx":I
    move-wide/from16 v38, v14

    move/from16 v14, v37

    .end local v37    # "inIdx":I
    .local v14, "inIdx":I
    .local v38, "durationUs":J
    if-ltz v14, :cond_e

    .line 159
    :try_start_4
    invoke-virtual {v13, v14}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v15
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 160
    .local v15, "inBuf":Ljava/nio/ByteBuffer;
    if-eqz v15, :cond_d

    .line 161
    move-object/from16 v37, v12

    const/4 v12, 0x0

    .end local v12    # "tmpShort":[S
    .local v37, "tmpShort":[S
    :try_start_5
    invoke-virtual {v4, v15, v12}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v23

    move/from16 v12, v23

    .line 162
    .local v12, "size":I
    if-gez v12, :cond_c

    .line 163
    const-wide/16 v27, 0x0

    const/16 v29, 0x4

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v23, v13

    move/from16 v24, v14

    invoke-virtual/range {v23 .. v29}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 164
    const/16 v23, 0x1

    move/from16 v33, v23

    .end local v33    # "inputEos":Z
    .local v23, "inputEos":Z
    goto/16 :goto_9

    .line 166
    .end local v23    # "inputEos":Z
    .restart local v33    # "inputEos":Z
    :cond_c
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v27

    const/16 v29, 0x0

    const/16 v25, 0x0

    move-object/from16 v23, v13

    move/from16 v24, v14

    move/from16 v26, v12

    invoke-virtual/range {v23 .. v29}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 167
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->advance()Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_9

    .line 160
    .end local v37    # "tmpShort":[S
    .local v12, "tmpShort":[S
    :cond_d
    move-object/from16 v37, v12

    .end local v12    # "tmpShort":[S
    .restart local v37    # "tmpShort":[S
    goto :goto_9

    .line 264
    .end local v14    # "inIdx":I
    .end local v15    # "inBuf":Ljava/nio/ByteBuffer;
    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    :catchall_0
    move-exception v0

    move-object/from16 v37, v12

    move-object v3, v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object v2, v13

    move/from16 v10, p4

    move-object/from16 v5, p5

    .end local v12    # "tmpShort":[S
    .restart local v37    # "tmpShort":[S
    goto/16 :goto_1c

    .line 261
    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    :catch_0
    move-exception v0

    move-object/from16 v37, v12

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v6, v2

    move-object v2, v13

    .end local v12    # "tmpShort":[S
    .restart local v37    # "tmpShort":[S
    goto/16 :goto_1e

    .line 158
    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    .restart local v14    # "inIdx":I
    :cond_e
    move-object/from16 v37, v12

    .end local v12    # "tmpShort":[S
    .restart local v37    # "tmpShort":[S
    goto :goto_9

    .line 264
    .end local v37    # "tmpShort":[S
    .end local v38    # "durationUs":J
    .restart local v12    # "tmpShort":[S
    .local v14, "durationUs":J
    :catchall_1
    move-exception v0

    move-object/from16 v37, v12

    move-wide/from16 v38, v14

    move-object v3, v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object v2, v13

    move/from16 v10, p4

    move-object/from16 v5, p5

    .end local v12    # "tmpShort":[S
    .end local v14    # "durationUs":J
    .restart local v37    # "tmpShort":[S
    .restart local v38    # "durationUs":J
    goto/16 :goto_1c

    .line 261
    .end local v37    # "tmpShort":[S
    .end local v38    # "durationUs":J
    .restart local v12    # "tmpShort":[S
    .restart local v14    # "durationUs":J
    :catch_1
    move-exception v0

    move-object/from16 v37, v12

    move-wide/from16 v38, v14

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v6, v2

    move-object v2, v13

    .end local v12    # "tmpShort":[S
    .end local v14    # "durationUs":J
    .restart local v37    # "tmpShort":[S
    .restart local v38    # "durationUs":J
    goto/16 :goto_1e

    .line 156
    .end local v37    # "tmpShort":[S
    .end local v38    # "durationUs":J
    .restart local v12    # "tmpShort":[S
    .restart local v14    # "durationUs":J
    :cond_f
    move-object/from16 v37, v12

    move-wide/from16 v38, v14

    .line 173
    .end local v12    # "tmpShort":[S
    .end local v14    # "durationUs":J
    .restart local v37    # "tmpShort":[S
    .restart local v38    # "durationUs":J
    :goto_9
    :try_start_6
    invoke-virtual {v13, v1, v5, v6}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v12
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_f
    .catchall {:try_start_6 .. :try_end_6} :catchall_e

    .line 174
    .local v12, "outIdx":I
    nop

    .line 175
    const/4 v14, -0x2

    if-ne v12, v14, :cond_13

    .line 176
    :try_start_7
    invoke-virtual {v13}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v14

    const-string v15, "getOutputFormat(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 177
    .local v14, "of":Landroid/media/MediaFormat;
    invoke-virtual {v14, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_10

    .line 178
    invoke-virtual {v14, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v15

    move v10, v15

    .line 179
    :cond_10
    invoke-virtual {v14, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_12

    .line 180
    invoke-virtual {v14, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const/4 v15, 0x4

    if-ne v2, v15, :cond_11

    const/16 v24, 0x1

    goto :goto_a

    :cond_11
    const/16 v24, 0x0

    :goto_a
    move/from16 v36, v24

    move-object/from16 v2, p5

    move-object/from16 v12, v37

    move-wide/from16 v14, v38

    .end local v14    # "of":Landroid/media/MediaFormat;
    goto/16 :goto_8

    .line 179
    .restart local v14    # "of":Landroid/media/MediaFormat;
    :cond_12
    move-object/from16 v2, p5

    move-object/from16 v12, v37

    move-wide/from16 v14, v38

    goto/16 :goto_8

    .line 264
    .end local v12    # "outIdx":I
    .end local v14    # "of":Landroid/media/MediaFormat;
    :catchall_2
    move-exception v0

    move-object v3, v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object v2, v13

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    goto/16 :goto_1c

    .line 261
    :catch_2
    move-exception v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v6, v2

    move-object v2, v13

    goto/16 :goto_1e

    .line 182
    .restart local v12    # "outIdx":I
    :cond_13
    if-ltz v12, :cond_2a

    .line 183
    :try_start_8
    invoke-virtual {v13, v12}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v14
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_f
    .catchall {:try_start_8 .. :try_end_8} :catchall_e

    .line 184
    .local v14, "outBuf":Ljava/nio/ByteBuffer;
    if-eqz v14, :cond_28

    :try_start_9
    iget v15, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v15, :cond_28

    .line 185
    iget v15, v1, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v14, v15}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 186
    iget v15, v1, Landroid/media/MediaCodec$BufferInfo;->offset:I

    move-object/from16 v25, v0

    iget v0, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v15, v0

    invoke-virtual {v14, v15}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 187
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v14, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 188
    const/4 v0, 0x1

    invoke-static {v10, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 189
    .local v0, "ch":I
    if-eqz v36, :cond_14

    const/4 v15, 0x4

    goto :goto_b

    :cond_14
    const/4 v15, 0x2

    .line 190
    .local v15, "bytesPerSample":I
    :goto_b
    move-object/from16 v24, v3

    iget v3, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    mul-int v26, v15, v0

    div-int v3, v3, v26
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_c
    .catchall {:try_start_9 .. :try_end_9} :catchall_c

    .line 192
    .local v3, "frames":I
    if-eqz p6, :cond_16

    .line 193
    move-wide/from16 v26, v5

    .end local v5    # "timeoutUs":J
    .local v26, "timeoutUs":J
    :try_start_a
    iget-wide v5, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v5, v5, v16

    if-lez v5, :cond_15

    .line 194
    iget-wide v5, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    long-to-double v5, v5

    div-double v5, v5, v18

    move/from16 v28, v12

    move-object/from16 v29, v13

    .end local v12    # "outIdx":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .local v28, "outIdx":I
    .local v29, "codec":Landroid/media/MediaCodec;
    int-to-double v12, v11

    mul-double/2addr v5, v12

    double-to-int v5, v5

    goto :goto_d

    .line 195
    .end local v28    # "outIdx":I
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .restart local v12    # "outIdx":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    :cond_15
    move/from16 v28, v12

    move-object/from16 v29, v13

    .end local v12    # "outIdx":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v28    # "outIdx":I
    .restart local v29    # "codec":Landroid/media/MediaCodec;
    goto :goto_c

    .line 264
    .end local v0    # "ch":I
    .end local v3    # "frames":I
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v15    # "bytesPerSample":I
    .end local v28    # "outIdx":I
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    :catchall_3
    move-exception v0

    move-object/from16 v29, v13

    move-object/from16 v5, p5

    move-object v3, v0

    move/from16 v46, v10

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    move/from16 v10, p4

    .end local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v29    # "codec":Landroid/media/MediaCodec;
    goto/16 :goto_1c

    .line 261
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    :catch_3
    move-exception v0

    move-object/from16 v29, v13

    move-object/from16 v5, p5

    move-object v6, v2

    move/from16 v46, v10

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    move/from16 v10, p4

    .end local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v29    # "codec":Landroid/media/MediaCodec;
    goto/16 :goto_1e

    .line 196
    .end local v26    # "timeoutUs":J
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .restart local v0    # "ch":I
    .restart local v3    # "frames":I
    .restart local v5    # "timeoutUs":J
    .restart local v12    # "outIdx":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v15    # "bytesPerSample":I
    :cond_16
    move-wide/from16 v26, v5

    move/from16 v28, v12

    move-object/from16 v29, v13

    .line 192
    .end local v5    # "timeoutUs":J
    .end local v12    # "outIdx":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v26    # "timeoutUs":J
    .restart local v28    # "outIdx":I
    .restart local v29    # "codec":Landroid/media/MediaCodec;
    :goto_c
    move v5, v9

    :goto_d
    nop

    .line 198
    .local v5, "dst":I
    if-nez p6, :cond_18

    .line 199
    add-int v6, v9, v3

    :try_start_b
    array-length v12, v7

    if-le v6, v12, :cond_17

    .line 200
    array-length v6, v7

    const/4 v12, 0x2

    mul-int/2addr v6, v12

    add-int v12, v9, v3

    add-int/lit16 v12, v12, 0x1000

    invoke-static {v6, v12}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 201
    .local v6, "ns":I
    invoke-static {v7, v6}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v12

    invoke-static {v12, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v12

    invoke-static {v8, v6}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v12

    invoke-static {v12, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_4
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    move-object v8, v12

    .line 203
    .end local v6    # "ns":I
    :cond_17
    move v5, v9

    goto :goto_e

    .line 264
    .end local v0    # "ch":I
    .end local v3    # "frames":I
    .end local v5    # "dst":I
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v15    # "bytesPerSample":I
    .end local v28    # "outIdx":I
    :catchall_4
    move-exception v0

    move-object/from16 v5, p5

    move-object v3, v0

    move/from16 v46, v10

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    move/from16 v10, p4

    goto/16 :goto_1c

    .line 261
    :catch_4
    move-exception v0

    move-object/from16 v5, p5

    move-object v6, v2

    move/from16 v46, v10

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    move/from16 v10, p4

    goto/16 :goto_1e

    .line 207
    .restart local v0    # "ch":I
    .restart local v3    # "frames":I
    .restart local v5    # "dst":I
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v15    # "bytesPerSample":I
    .restart local v28    # "outIdx":I
    :cond_18
    :goto_e
    if-eqz p6, :cond_19

    move/from16 v6, p3

    goto :goto_f

    :cond_19
    const/4 v6, 0x0

    .line 208
    .local v6, "segStartLimit":I
    :goto_f
    if-eqz p6, :cond_1a

    move/from16 v12, p4

    goto :goto_10

    :cond_1a
    const v12, 0x7fffffff

    .line 209
    .local v12, "segEndLimit":I
    :goto_10
    if-ge v5, v12, :cond_22

    add-int v13, v5, v3

    if-le v13, v6, :cond_22

    .line 210
    sub-int v13, v6, v5

    move-object/from16 v40, v2

    const/4 v2, 0x0

    :try_start_c
    invoke-static {v2, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    move v2, v13

    .line 211
    .local v2, "fromFrame":I
    sub-int v13, v12, v5

    invoke-static {v3, v13}, Ljava/lang/Math;->min(II)I

    move-result v13
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_8
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 212
    .local v13, "toFrame":I
    move/from16 v41, v6

    .end local v6    # "segStartLimit":I
    .local v41, "segStartLimit":I
    sub-int v6, v13, v2

    .line 213
    .local v6, "count":I
    if-lez v6, :cond_21

    .line 214
    if-eqz v36, :cond_1d

    .line 215
    :try_start_d
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v42
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    move-object/from16 v43, v42

    .line 216
    .local v43, "fb":Ljava/nio/FloatBuffer;
    mul-int v42, v2, v0

    .line 217
    .local v42, "i":I
    const/16 v44, 0x0

    .line 218
    .local v44, "f":I
    add-int v45, v5, v2

    move/from16 v46, v10

    move/from16 v10, v42

    move/from16 v42, v12

    move/from16 v12, v44

    .line 219
    .end local v44    # "f":I
    .local v10, "i":I
    .local v12, "f":I
    .local v42, "segEndLimit":I
    .local v45, "base":I
    .local v46, "outChannels":I
    :goto_11
    if-ge v12, v6, :cond_1c

    .line 220
    move/from16 v44, v13

    move-object/from16 v13, v43

    .end local v43    # "fb":Ljava/nio/FloatBuffer;
    .local v13, "fb":Ljava/nio/FloatBuffer;
    .local v44, "toFrame":I
    :try_start_e
    invoke-virtual {v13, v10}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v43

    .line 221
    .local v43, "l":F
    move/from16 v47, v15

    const/4 v15, 0x2

    .end local v15    # "bytesPerSample":I
    .local v47, "bytesPerSample":I
    if-lt v0, v15, :cond_1b

    add-int/lit8 v15, v10, 0x1

    invoke-virtual {v13, v15}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v15

    goto :goto_12

    :cond_1b
    move/from16 v15, v43

    .line 222
    .local v15, "r":F
    :goto_12
    add-int v48, v45, v12

    aput v43, v7, v48

    .line 223
    add-int v48, v45, v12

    aput v15, v8, v48
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_6
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 224
    add-int/2addr v10, v0

    .end local v15    # "r":F
    .end local v43    # "l":F
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v43, v13

    move/from16 v13, v44

    move/from16 v15, v47

    goto :goto_11

    .line 219
    .end local v44    # "toFrame":I
    .end local v47    # "bytesPerSample":I
    .local v13, "toFrame":I
    .local v15, "bytesPerSample":I
    .local v43, "fb":Ljava/nio/FloatBuffer;
    :cond_1c
    move/from16 v44, v13

    move/from16 v47, v15

    move-object/from16 v13, v43

    .end local v15    # "bytesPerSample":I
    .end local v43    # "fb":Ljava/nio/FloatBuffer;
    .local v13, "fb":Ljava/nio/FloatBuffer;
    .restart local v44    # "toFrame":I
    .restart local v47    # "bytesPerSample":I
    move-object/from16 v12, v37

    goto/16 :goto_15

    .line 264
    .end local v0    # "ch":I
    .end local v2    # "fromFrame":I
    .end local v3    # "frames":I
    .end local v5    # "dst":I
    .end local v6    # "count":I
    .end local v12    # "f":I
    .end local v13    # "fb":Ljava/nio/FloatBuffer;
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v28    # "outIdx":I
    .end local v41    # "segStartLimit":I
    .end local v42    # "segEndLimit":I
    .end local v44    # "toFrame":I
    .end local v45    # "base":I
    .end local v46    # "outChannels":I
    .end local v47    # "bytesPerSample":I
    .local v10, "outChannels":I
    :catchall_5
    move-exception v0

    move/from16 v46, v10

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v3, v0

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    .end local v10    # "outChannels":I
    .restart local v46    # "outChannels":I
    goto/16 :goto_1c

    .line 261
    .end local v46    # "outChannels":I
    .restart local v10    # "outChannels":I
    :catch_5
    move-exception v0

    move/from16 v46, v10

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    move-object/from16 v6, v40

    .end local v10    # "outChannels":I
    .restart local v46    # "outChannels":I
    goto/16 :goto_1e

    .line 227
    .end local v46    # "outChannels":I
    .restart local v0    # "ch":I
    .restart local v2    # "fromFrame":I
    .restart local v3    # "frames":I
    .restart local v5    # "dst":I
    .restart local v6    # "count":I
    .restart local v10    # "outChannels":I
    .local v12, "segEndLimit":I
    .local v13, "toFrame":I
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v15    # "bytesPerSample":I
    .restart local v28    # "outIdx":I
    .restart local v41    # "segStartLimit":I
    :cond_1d
    move/from16 v46, v10

    move/from16 v42, v12

    move/from16 v44, v13

    move/from16 v47, v15

    .end local v10    # "outChannels":I
    .end local v12    # "segEndLimit":I
    .end local v13    # "toFrame":I
    .end local v15    # "bytesPerSample":I
    .restart local v42    # "segEndLimit":I
    .restart local v44    # "toFrame":I
    .restart local v46    # "outChannels":I
    .restart local v47    # "bytesPerSample":I
    :try_start_f
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v10
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_7
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 228
    .local v10, "sb":Ljava/nio/ShortBuffer;
    move-object/from16 v12, v37

    .end local v37    # "tmpShort":[S
    .local v12, "tmpShort":[S
    :try_start_10
    array-length v13, v12

    mul-int v15, v3, v0

    if-ge v13, v15, :cond_1e

    mul-int v13, v3, v0

    new-array v13, v13, [S
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_9
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    move-object v12, v13

    .line 229
    :cond_1e
    move-object v13, v12

    .line 230
    .local v13, "tmp":[S
    mul-int v15, v3, v0

    move-object/from16 v37, v12

    const/4 v12, 0x0

    .end local v12    # "tmpShort":[S
    .restart local v37    # "tmpShort":[S
    :try_start_11
    invoke-virtual {v10, v13, v12, v15}, Ljava/nio/ShortBuffer;->get([SII)Ljava/nio/ShortBuffer;

    .line 231
    mul-int v12, v2, v0

    .line 232
    .local v12, "i":I
    const/4 v15, 0x0

    .line 233
    .local v15, "f":I
    add-int v43, v5, v2

    .line 234
    .local v43, "base":I
    :goto_13
    if-ge v15, v6, :cond_20

    .line 235
    move/from16 v45, v2

    .end local v2    # "fromFrame":I
    .local v45, "fromFrame":I
    aget-short v2, v13, v12

    int-to-float v2, v2

    const/high16 v48, 0x38000000

    mul-float v2, v2, v48

    .line 236
    .local v2, "l":F
    move/from16 v49, v6

    const/4 v6, 0x2

    .end local v6    # "count":I
    .local v49, "count":I
    if-lt v0, v6, :cond_1f

    add-int/lit8 v21, v12, 0x1

    aget-short v6, v13, v21

    int-to-float v6, v6

    mul-float v6, v6, v48

    goto :goto_14

    :cond_1f
    move v6, v2

    .line 237
    .local v6, "r":F
    :goto_14
    add-int v21, v43, v15

    aput v2, v7, v21

    .line 238
    add-int v21, v43, v15

    aput v6, v8, v21
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_6
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 239
    add-int/2addr v12, v0

    .end local v2    # "l":F
    .end local v6    # "r":F
    add-int/lit8 v15, v15, 0x1

    move/from16 v2, v45

    move/from16 v6, v49

    goto :goto_13

    .line 234
    .end local v45    # "fromFrame":I
    .end local v49    # "count":I
    .local v2, "fromFrame":I
    .local v6, "count":I
    :cond_20
    move/from16 v45, v2

    move/from16 v49, v6

    .end local v2    # "fromFrame":I
    .end local v6    # "count":I
    .restart local v45    # "fromFrame":I
    .restart local v49    # "count":I
    move-object/from16 v12, v37

    goto/16 :goto_15

    .line 264
    .end local v0    # "ch":I
    .end local v3    # "frames":I
    .end local v5    # "dst":I
    .end local v10    # "sb":Ljava/nio/ShortBuffer;
    .end local v12    # "i":I
    .end local v13    # "tmp":[S
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v15    # "f":I
    .end local v28    # "outIdx":I
    .end local v41    # "segStartLimit":I
    .end local v42    # "segEndLimit":I
    .end local v43    # "base":I
    .end local v44    # "toFrame":I
    .end local v45    # "fromFrame":I
    .end local v47    # "bytesPerSample":I
    .end local v49    # "count":I
    :catchall_6
    move-exception v0

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v3, v0

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    goto/16 :goto_1c

    .line 261
    :catch_6
    move-exception v0

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object/from16 v2, v29

    move-object/from16 v12, v37

    move-object/from16 v6, v40

    goto/16 :goto_1e

    .line 264
    :catchall_7
    move-exception v0

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v3, v0

    move-object/from16 v2, v29

    .end local v37    # "tmpShort":[S
    .local v12, "tmpShort":[S
    goto/16 :goto_1c

    .line 261
    .end local v12    # "tmpShort":[S
    .restart local v37    # "tmpShort":[S
    :catch_7
    move-exception v0

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object/from16 v2, v29

    move-object/from16 v6, v40

    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    goto/16 :goto_1e

    .line 213
    .end local v46    # "outChannels":I
    .restart local v0    # "ch":I
    .restart local v2    # "fromFrame":I
    .restart local v3    # "frames":I
    .restart local v5    # "dst":I
    .restart local v6    # "count":I
    .local v10, "outChannels":I
    .local v12, "segEndLimit":I
    .local v13, "toFrame":I
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .local v15, "bytesPerSample":I
    .restart local v28    # "outIdx":I
    .restart local v37    # "tmpShort":[S
    .restart local v41    # "segStartLimit":I
    :cond_21
    move/from16 v45, v2

    move/from16 v49, v6

    move/from16 v46, v10

    move/from16 v42, v12

    move/from16 v44, v13

    move/from16 v47, v15

    move-object/from16 v12, v37

    .end local v2    # "fromFrame":I
    .end local v6    # "count":I
    .end local v10    # "outChannels":I
    .end local v13    # "toFrame":I
    .end local v15    # "bytesPerSample":I
    .end local v37    # "tmpShort":[S
    .local v12, "tmpShort":[S
    .restart local v42    # "segEndLimit":I
    .restart local v44    # "toFrame":I
    .restart local v45    # "fromFrame":I
    .restart local v46    # "outChannels":I
    .restart local v47    # "bytesPerSample":I
    .restart local v49    # "count":I
    goto :goto_15

    .line 264
    .end local v0    # "ch":I
    .end local v3    # "frames":I
    .end local v5    # "dst":I
    .end local v12    # "tmpShort":[S
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v28    # "outIdx":I
    .end local v41    # "segStartLimit":I
    .end local v42    # "segEndLimit":I
    .end local v44    # "toFrame":I
    .end local v45    # "fromFrame":I
    .end local v46    # "outChannels":I
    .end local v47    # "bytesPerSample":I
    .end local v49    # "count":I
    .restart local v10    # "outChannels":I
    .restart local v37    # "tmpShort":[S
    :catchall_8
    move-exception v0

    move/from16 v46, v10

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v3, v0

    move-object/from16 v2, v29

    .end local v10    # "outChannels":I
    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    .restart local v46    # "outChannels":I
    goto/16 :goto_1c

    .line 261
    .end local v12    # "tmpShort":[S
    .end local v46    # "outChannels":I
    .restart local v10    # "outChannels":I
    .restart local v37    # "tmpShort":[S
    :catch_8
    move-exception v0

    move/from16 v46, v10

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object/from16 v2, v29

    move-object/from16 v6, v40

    .end local v10    # "outChannels":I
    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    .restart local v46    # "outChannels":I
    goto/16 :goto_1e

    .line 209
    .end local v46    # "outChannels":I
    .restart local v0    # "ch":I
    .restart local v3    # "frames":I
    .restart local v5    # "dst":I
    .local v6, "segStartLimit":I
    .restart local v10    # "outChannels":I
    .local v12, "segEndLimit":I
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v15    # "bytesPerSample":I
    .restart local v28    # "outIdx":I
    .restart local v37    # "tmpShort":[S
    :cond_22
    move-object/from16 v40, v2

    move/from16 v41, v6

    move/from16 v46, v10

    move/from16 v42, v12

    move/from16 v47, v15

    move-object/from16 v12, v37

    .line 244
    .end local v6    # "segStartLimit":I
    .end local v10    # "outChannels":I
    .end local v15    # "bytesPerSample":I
    .end local v37    # "tmpShort":[S
    .local v12, "tmpShort":[S
    .restart local v41    # "segStartLimit":I
    .restart local v42    # "segEndLimit":I
    .restart local v46    # "outChannels":I
    .restart local v47    # "bytesPerSample":I
    :goto_15
    if-eqz p6, :cond_24

    .line 245
    add-int v2, v5, v3

    :try_start_12
    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_9
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 247
    .end local v9    # "writePos":I
    .local v2, "writePos":I
    add-int v6, v5, v3

    move/from16 v10, p4

    if-lt v6, v10, :cond_23

    const/4 v6, 0x1

    move v9, v2

    move/from16 v34, v6

    .end local v34    # "outputEos":Z
    .local v6, "outputEos":Z
    goto :goto_18

    .end local v6    # "outputEos":Z
    .restart local v34    # "outputEos":Z
    :cond_23
    move v9, v2

    goto :goto_18

    .line 264
    .end local v0    # "ch":I
    .end local v2    # "writePos":I
    .end local v3    # "frames":I
    .end local v5    # "dst":I
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v28    # "outIdx":I
    .end local v41    # "segStartLimit":I
    .end local v42    # "segEndLimit":I
    .end local v47    # "bytesPerSample":I
    .restart local v9    # "writePos":I
    :catchall_9
    move-exception v0

    move/from16 v10, p4

    :goto_16
    move-object/from16 v5, p5

    :goto_17
    move-object v3, v0

    move-object/from16 v2, v29

    goto/16 :goto_1c

    .line 261
    :catch_9
    move-exception v0

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object/from16 v2, v29

    move-object/from16 v6, v40

    goto/16 :goto_1e

    .line 248
    .restart local v0    # "ch":I
    .restart local v3    # "frames":I
    .restart local v5    # "dst":I
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v28    # "outIdx":I
    .restart local v41    # "segStartLimit":I
    .restart local v42    # "segEndLimit":I
    .restart local v47    # "bytesPerSample":I
    :cond_24
    move/from16 v10, p4

    add-int v2, v5, v3

    move v9, v2

    .line 250
    :goto_18
    if-lez v3, :cond_27

    move v6, v3

    .end local v3    # "frames":I
    .local v6, "frames":I
    :try_start_13
    iget-wide v2, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v2, v2, v16

    if-lez v2, :cond_26

    .line 251
    cmp-long v2, v38, v16

    if-lez v2, :cond_25

    move-wide/from16 v2, v38

    goto :goto_19

    :cond_25
    const-wide/16 v2, 0x1

    .line 252
    .local v2, "totalUs":J
    :goto_19
    move v13, v5

    move v15, v6

    .end local v5    # "dst":I
    .end local v6    # "frames":I
    .local v13, "dst":I
    .local v15, "frames":I
    iget-wide v5, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    long-to-float v5, v5

    long-to-float v6, v2

    div-float/2addr v5, v6

    const/4 v6, 0x0

    move/from16 v21, v0

    .end local v0    # "ch":I
    .local v21, "ch":I
    const v0, 0x3f7d70a4    # 0.99f

    invoke-static {v5, v6, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_b
    .catchall {:try_start_13 .. :try_end_13} :catchall_b

    move-object/from16 v5, p5

    move-object/from16 v6, v40

    :try_start_14
    invoke-interface {v5, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_a
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    goto/16 :goto_1b

    .line 264
    .end local v2    # "totalUs":J
    .end local v13    # "dst":I
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v15    # "frames":I
    .end local v21    # "ch":I
    .end local v28    # "outIdx":I
    .end local v41    # "segStartLimit":I
    .end local v42    # "segEndLimit":I
    .end local v47    # "bytesPerSample":I
    :catchall_a
    move-exception v0

    goto :goto_17

    .line 261
    :catch_a
    move-exception v0

    goto :goto_1a

    .line 250
    .restart local v0    # "ch":I
    .restart local v5    # "dst":I
    .restart local v6    # "frames":I
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v28    # "outIdx":I
    .restart local v41    # "segStartLimit":I
    .restart local v42    # "segEndLimit":I
    .restart local v47    # "bytesPerSample":I
    :cond_26
    move/from16 v21, v0

    move v13, v5

    move v15, v6

    move-object/from16 v6, v40

    move-object/from16 v5, p5

    .end local v0    # "ch":I
    .end local v5    # "dst":I
    .end local v6    # "frames":I
    .restart local v13    # "dst":I
    .restart local v15    # "frames":I
    .restart local v21    # "ch":I
    goto :goto_1b

    .line 264
    .end local v13    # "dst":I
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v15    # "frames":I
    .end local v21    # "ch":I
    .end local v28    # "outIdx":I
    .end local v41    # "segStartLimit":I
    .end local v42    # "segEndLimit":I
    .end local v47    # "bytesPerSample":I
    :catchall_b
    move-exception v0

    goto :goto_16

    .line 261
    :catch_b
    move-exception v0

    move-object/from16 v5, p5

    move-object/from16 v6, v40

    :goto_1a
    move-object/from16 v2, v29

    goto/16 :goto_1e

    .line 250
    .restart local v0    # "ch":I
    .restart local v3    # "frames":I
    .restart local v5    # "dst":I
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v28    # "outIdx":I
    .restart local v41    # "segStartLimit":I
    .restart local v42    # "segEndLimit":I
    .restart local v47    # "bytesPerSample":I
    :cond_27
    move/from16 v21, v0

    move v15, v3

    move v13, v5

    move-object/from16 v6, v40

    move-object/from16 v5, p5

    .end local v0    # "ch":I
    .end local v3    # "frames":I
    .end local v5    # "dst":I
    .restart local v13    # "dst":I
    .restart local v15    # "frames":I
    .restart local v21    # "ch":I
    goto :goto_1b

    .line 264
    .end local v12    # "tmpShort":[S
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .end local v15    # "frames":I
    .end local v21    # "ch":I
    .end local v26    # "timeoutUs":J
    .end local v28    # "outIdx":I
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .end local v41    # "segStartLimit":I
    .end local v42    # "segEndLimit":I
    .end local v46    # "outChannels":I
    .end local v47    # "bytesPerSample":I
    .local v5, "timeoutUs":J
    .restart local v10    # "outChannels":I
    .local v13, "codec":Landroid/media/MediaCodec;
    .restart local v37    # "tmpShort":[S
    :catchall_c
    move-exception v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object/from16 v29, v13

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v3, v0

    move-object/from16 v2, v29

    .end local v5    # "timeoutUs":J
    .end local v10    # "outChannels":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    .restart local v26    # "timeoutUs":J
    .restart local v29    # "codec":Landroid/media/MediaCodec;
    .restart local v46    # "outChannels":I
    goto/16 :goto_1c

    .line 261
    .end local v12    # "tmpShort":[S
    .end local v26    # "timeoutUs":J
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .end local v46    # "outChannels":I
    .restart local v5    # "timeoutUs":J
    .restart local v10    # "outChannels":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v37    # "tmpShort":[S
    :catch_c
    move-exception v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object/from16 v29, v13

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v6, v2

    move-object/from16 v2, v29

    .end local v5    # "timeoutUs":J
    .end local v10    # "outChannels":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v37    # "tmpShort":[S
    .restart local v12    # "tmpShort":[S
    .restart local v26    # "timeoutUs":J
    .restart local v29    # "codec":Landroid/media/MediaCodec;
    .restart local v46    # "outChannels":I
    goto/16 :goto_1e

    .line 184
    .end local v26    # "timeoutUs":J
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .end local v46    # "outChannels":I
    .restart local v5    # "timeoutUs":J
    .restart local v10    # "outChannels":I
    .local v12, "outIdx":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    .restart local v37    # "tmpShort":[S
    :cond_28
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move/from16 v28, v12

    move-object/from16 v29, v13

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v6, v2

    .line 255
    .end local v5    # "timeoutUs":J
    .end local v10    # "outChannels":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v37    # "tmpShort":[S
    .local v12, "tmpShort":[S
    .restart local v26    # "timeoutUs":J
    .restart local v28    # "outIdx":I
    .restart local v29    # "codec":Landroid/media/MediaCodec;
    .restart local v46    # "outChannels":I
    :goto_1b
    move/from16 v0, v28

    move-object/from16 v2, v29

    const/4 v3, 0x0

    .end local v28    # "outIdx":I
    .end local v29    # "codec":Landroid/media/MediaCodec;
    .local v0, "outIdx":I
    .local v2, "codec":Landroid/media/MediaCodec;
    :try_start_15
    invoke-virtual {v2, v0, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 256
    iget v6, v1, Landroid/media/MediaCodec$BufferInfo;->flags:I
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_d
    .catchall {:try_start_15 .. :try_end_15} :catchall_d

    const/4 v13, 0x4

    and-int/2addr v6, v13

    if-eqz v6, :cond_29

    const/16 v34, 0x1

    move-object v13, v2

    move-object v2, v5

    move-object/from16 v3, v24

    move-object/from16 v0, v25

    move-wide/from16 v5, v26

    move-wide/from16 v14, v38

    move/from16 v10, v46

    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    goto/16 :goto_8

    .restart local v14    # "outBuf":Ljava/nio/ByteBuffer;
    :cond_29
    move-object v13, v2

    move-object v2, v5

    move-object/from16 v3, v24

    move-object/from16 v0, v25

    move-wide/from16 v5, v26

    move-wide/from16 v14, v38

    move/from16 v10, v46

    goto/16 :goto_8

    .line 264
    .end local v0    # "outIdx":I
    .end local v14    # "outBuf":Ljava/nio/ByteBuffer;
    :catchall_d
    move-exception v0

    move-object v3, v0

    goto :goto_1c

    .line 261
    :catch_d
    move-exception v0

    goto :goto_1e

    .line 258
    .end local v2    # "codec":Landroid/media/MediaCodec;
    .end local v26    # "timeoutUs":J
    .end local v46    # "outChannels":I
    .restart local v5    # "timeoutUs":J
    .restart local v10    # "outChannels":I
    .local v12, "outIdx":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v37    # "tmpShort":[S
    :cond_2a
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move v0, v12

    move-object v2, v13

    move-object/from16 v12, v37

    const/4 v3, 0x0

    move/from16 v10, p4

    move-object/from16 v5, p5

    .line 155
    .end local v5    # "timeoutUs":J
    .end local v10    # "outChannels":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v37    # "tmpShort":[S
    .restart local v2    # "codec":Landroid/media/MediaCodec;
    .local v12, "tmpShort":[S
    .restart local v26    # "timeoutUs":J
    .restart local v46    # "outChannels":I
    move-object v13, v2

    move-object v2, v5

    move-object/from16 v3, v24

    move-object/from16 v0, v25

    move-wide/from16 v5, v26

    move-wide/from16 v14, v38

    move/from16 v10, v46

    goto/16 :goto_8

    .line 264
    .end local v2    # "codec":Landroid/media/MediaCodec;
    .end local v12    # "tmpShort":[S
    .end local v26    # "timeoutUs":J
    .end local v46    # "outChannels":I
    .restart local v5    # "timeoutUs":J
    .restart local v10    # "outChannels":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v37    # "tmpShort":[S
    :catchall_e
    move-exception v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object v2, v13

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v3, v0

    .end local v5    # "timeoutUs":J
    .end local v10    # "outChannels":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v37    # "tmpShort":[S
    .restart local v2    # "codec":Landroid/media/MediaCodec;
    .restart local v12    # "tmpShort":[S
    .restart local v26    # "timeoutUs":J
    .restart local v46    # "outChannels":I
    :goto_1c
    :try_start_16
    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_e

    goto :goto_1d

    :catch_e
    move-exception v0

    .line 265
    :goto_1d
    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    throw v3

    .line 261
    .end local v2    # "codec":Landroid/media/MediaCodec;
    .end local v12    # "tmpShort":[S
    .end local v26    # "timeoutUs":J
    .end local v46    # "outChannels":I
    .restart local v5    # "timeoutUs":J
    .restart local v10    # "outChannels":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v37    # "tmpShort":[S
    :catch_f
    move-exception v0

    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-object/from16 v12, v37

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v6, v2

    move-object v2, v13

    .line 264
    .end local v5    # "timeoutUs":J
    .end local v10    # "outChannels":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v37    # "tmpShort":[S
    .restart local v2    # "codec":Landroid/media/MediaCodec;
    .restart local v12    # "tmpShort":[S
    .restart local v26    # "timeoutUs":J
    .restart local v46    # "outChannels":I
    :goto_1e
    :try_start_17
    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_10

    goto :goto_1f

    :catch_10
    move-exception v0

    goto :goto_1f

    .end local v2    # "codec":Landroid/media/MediaCodec;
    .end local v26    # "timeoutUs":J
    .end local v38    # "durationUs":J
    .end local v46    # "outChannels":I
    .restart local v5    # "timeoutUs":J
    .restart local v10    # "outChannels":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .local v14, "durationUs":J
    :cond_2b
    move-wide/from16 v26, v5

    move/from16 v46, v10

    move-wide/from16 v38, v14

    move/from16 v10, p4

    move-object/from16 v5, p5

    move-object v6, v2

    move-object v2, v13

    .end local v5    # "timeoutUs":J
    .end local v10    # "outChannels":I
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v14    # "durationUs":J
    .restart local v2    # "codec":Landroid/media/MediaCodec;
    .restart local v26    # "timeoutUs":J
    .restart local v38    # "durationUs":J
    .restart local v46    # "outChannels":I
    :try_start_18
    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_11

    goto :goto_1f

    :catch_11
    move-exception v0

    .line 265
    :goto_1f
    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    .line 266
    nop

    .line 268
    if-eqz p6, :cond_2c

    const/4 v3, 0x0

    return-object v3

    .line 269
    :cond_2c
    const/4 v3, 0x0

    if-nez v9, :cond_2d

    return-object v3

    .line 270
    :cond_2d
    array-length v0, v7

    if-ne v0, v9, :cond_2e

    move-object/from16 v17, v7

    goto :goto_20

    :cond_2e
    invoke-static {v7, v9}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v17, v0

    .line 271
    .local v17, "l":[F
    :goto_20
    array-length v0, v8

    if-ne v0, v9, :cond_2f

    move-object/from16 v18, v8

    goto :goto_21

    :cond_2f
    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v18, v0

    .line 272
    .local v18, "r":[F
    :goto_21
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v5, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    new-instance v0, Lcom/multitrack/app/audio/PcmBuffer;

    const/16 v21, 0x20

    const/16 v22, 0x0

    const/16 v16, 0x2

    const/16 v20, 0x0

    move-wide/from16 v24, v38

    .end local v38    # "durationUs":J
    .local v24, "durationUs":J
    move-object v14, v0

    move v15, v11

    move/from16 v19, v9

    invoke-direct/range {v14 .. v22}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    .line 142
    .end local v1    # "info":Landroid/media/MediaCodec$BufferInfo;
    .end local v2    # "codec":Landroid/media/MediaCodec;
    .end local v17    # "l":[F
    .end local v18    # "r":[F
    .end local v24    # "durationUs":J
    .end local v26    # "timeoutUs":J
    .end local v31    # "trackIdx":I
    .end local v32    # "mime":Ljava/lang/String;
    .end local v33    # "inputEos":Z
    .end local v34    # "outputEos":Z
    .end local v35    # "inFormat":Landroid/media/MediaFormat;
    .end local v36    # "isFloat":Z
    .end local v46    # "outChannels":I
    .local v6, "left":[F
    .local v7, "right":[F
    .local v8, "trackIdx":I
    .local v9, "mime":Ljava/lang/String;
    .local v10, "inFormat":Landroid/media/MediaFormat;
    .local v12, "writePos":I
    .restart local v13    # "codec":Landroid/media/MediaCodec;
    .restart local v14    # "durationUs":J
    :catch_12
    move-exception v0

    move-object v5, v2

    move-object/from16 v23, v6

    move-object/from16 v28, v7

    move/from16 v31, v8

    move-object/from16 v32, v9

    move-object/from16 v35, v10

    move-object v2, v13

    move-wide/from16 v24, v14

    move/from16 v10, p4

    .line 143
    .end local v6    # "left":[F
    .end local v7    # "right":[F
    .end local v8    # "trackIdx":I
    .end local v9    # "mime":Ljava/lang/String;
    .end local v10    # "inFormat":Landroid/media/MediaFormat;
    .end local v13    # "codec":Landroid/media/MediaCodec;
    .end local v14    # "durationUs":J
    .local v0, "e":Ljava/lang/Exception;
    .restart local v2    # "codec":Landroid/media/MediaCodec;
    .local v23, "left":[F
    .restart local v24    # "durationUs":J
    .local v28, "right":[F
    .restart local v31    # "trackIdx":I
    .restart local v32    # "mime":Ljava/lang/String;
    .restart local v35    # "inFormat":Landroid/media/MediaFormat;
    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    const/4 v1, 0x0

    return-object v1

    .line 139
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "codec":Landroid/media/MediaCodec;
    .end local v23    # "left":[F
    .end local v24    # "durationUs":J
    .end local v28    # "right":[F
    .end local v30    # "estFrames":I
    .end local v31    # "trackIdx":I
    .end local v32    # "mime":Ljava/lang/String;
    .end local v35    # "inFormat":Landroid/media/MediaFormat;
    .local v5, "estFrames":I
    .restart local v6    # "left":[F
    .restart local v7    # "right":[F
    .restart local v8    # "trackIdx":I
    .restart local v9    # "mime":Ljava/lang/String;
    .restart local v10    # "inFormat":Landroid/media/MediaFormat;
    .restart local v14    # "durationUs":J
    :catch_13
    move-exception v0

    move/from16 v30, v5

    move-object/from16 v23, v6

    move-object/from16 v28, v7

    move/from16 v31, v8

    move-object/from16 v32, v9

    move-object/from16 v35, v10

    move-wide/from16 v24, v14

    const/4 v1, 0x0

    move/from16 v10, p4

    move-object v5, v2

    move-object v2, v0

    .end local v5    # "estFrames":I
    .end local v6    # "left":[F
    .end local v7    # "right":[F
    .end local v8    # "trackIdx":I
    .end local v9    # "mime":Ljava/lang/String;
    .end local v10    # "inFormat":Landroid/media/MediaFormat;
    .end local v14    # "durationUs":J
    .restart local v23    # "left":[F
    .restart local v24    # "durationUs":J
    .restart local v28    # "right":[F
    .restart local v30    # "estFrames":I
    .restart local v31    # "trackIdx":I
    .restart local v32    # "mime":Ljava/lang/String;
    .restart local v35    # "inFormat":Landroid/media/MediaFormat;
    move-object v0, v2

    .line 140
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    return-object v1

    .line 110
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v11    # "sampleRate":I
    .end local v12    # "writePos":I
    .end local v23    # "left":[F
    .end local v24    # "durationUs":J
    .end local v28    # "right":[F
    .end local v30    # "estFrames":I
    .end local v31    # "trackIdx":I
    .end local v32    # "mime":Ljava/lang/String;
    .end local v35    # "inFormat":Landroid/media/MediaFormat;
    :catch_14
    move-exception v0

    move/from16 v10, p4

    move-object v1, v5

    move-object v5, v2

    move-object v2, v0

    move-object v0, v2

    .line 111
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Landroid/media/MediaExtractor;->release()V

    return-object v1
.end method

.method private final probe(Landroid/content/Context;Landroid/net/Uri;)Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;
    .locals 18
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 74
    const-string v0, "channel-count"

    const-string v1, "durationUs"

    const-string v2, "sample-rate"

    new-instance v3, Landroid/media/MediaExtractor;

    invoke-direct {v3}, Landroid/media/MediaExtractor;-><init>()V

    .line 75
    .local v3, "ex":Landroid/media/MediaExtractor;
    nop

    .line 76
    const/4 v4, 0x0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    :try_start_0
    invoke-virtual {v3, v5, v6, v4}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    .line 77
    const/4 v7, -0x1

    .line 78
    .local v7, "idx":I
    const/4 v8, 0x0

    .local v8, "i":I
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const/4 v10, 0x2

    const-string v11, "mime"

    if-ge v8, v9, :cond_2

    .line 79
    :try_start_1
    invoke-virtual {v3, v8}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v12

    invoke-virtual {v12, v11}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_0

    const-string v12, ""

    .line 80
    .local v12, "m":Ljava/lang/String;
    :cond_0
    const-string v13, "audio/"

    const/4 v14, 0x0

    invoke-static {v12, v13, v14, v10, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v13, :cond_1

    move v7, v8

    goto :goto_1

    .line 78
    .end local v12    # "m":Ljava/lang/String;
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 82
    .end local v8    # "i":I
    :cond_2
    :goto_1
    if-gez v7, :cond_3

    .line 92
    .end local v7    # "idx":I
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    move v0, v7

    .line 82
    .local v0, "idx":I
    return-object v4

    .line 83
    .end local v0    # "idx":I
    .restart local v7    # "idx":I
    :cond_3
    :try_start_2
    invoke-virtual {v3, v7}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v8

    const-string v9, "getTrackFormat(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    .local v8, "f":Landroid/media/MediaFormat;
    invoke-virtual {v8, v11}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v13, :cond_4

    .line 92
    .end local v7    # "idx":I
    .end local v8    # "f":Landroid/media/MediaFormat;
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    move v0, v7

    .restart local v0    # "idx":I
    move-object v1, v8

    .line 84
    .local v1, "f":Landroid/media/MediaFormat;
    return-object v4

    .line 85
    .end local v0    # "idx":I
    .end local v1    # "f":Landroid/media/MediaFormat;
    .restart local v7    # "idx":I
    .restart local v8    # "f":Landroid/media/MediaFormat;
    .local v13, "mime":Ljava/lang/String;
    :cond_4
    :try_start_3
    invoke-virtual {v8, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v8, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    goto :goto_2

    :cond_5
    const v2, 0xac44

    :goto_2
    move v14, v2

    .line 86
    .local v14, "sr":I
    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_3

    :cond_6
    const-wide/16 v1, 0x0

    :goto_3
    move-wide v15, v1

    .line 87
    .local v15, "dur":J
    invoke-virtual {v8, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v8, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10

    :cond_7
    move/from16 v17, v10

    .line 88
    .local v17, "ch":I
    new-instance v0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;

    move-object v12, v0

    invoke-direct/range {v12 .. v17}, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;-><init>(Ljava/lang/String;IJI)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 92
    .end local v7    # "idx":I
    .end local v8    # "f":Landroid/media/MediaFormat;
    .end local v13    # "mime":Ljava/lang/String;
    .end local v14    # "sr":I
    .end local v15    # "dur":J
    .end local v17    # "ch":I
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    .line 93
    move-object v4, v0

    goto :goto_4

    .line 92
    :catchall_0
    move-exception v0

    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    throw v0

    .line 89
    :catch_0
    move-exception v0

    .line 90
    .local v0, "e":Ljava/lang/Exception;
    nop

    .line 92
    .end local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    .line 93
    nop

    .line 75
    :goto_4
    return-object v4
.end method


# virtual methods
.method public final decode(Landroid/content/Context;Landroid/net/Uri;Lkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 31
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "onProgress"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/multitrack/app/audio/PcmBuffer;"
        }
    .end annotation

    move-object/from16 v11, p3

    const-string v0, "context"

    move-object/from16 v12, p1

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    move-object/from16 v13, p2

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onProgress"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct/range {p0 .. p2}, Lcom/multitrack/app/audio/CompressedDecoder;->probe(Landroid/content/Context;Landroid/net/Uri;)Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;

    move-result-object v0

    const/4 v14, 0x0

    if-nez v0, :cond_0

    return-object v14

    :cond_0
    move-object v15, v0

    .line 28
    .local v15, "info":Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;
    invoke-virtual {v15}, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->getSampleRate()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {v15}, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->getSampleRate()I

    move-result v0

    goto :goto_0

    :cond_1
    const v0, 0xac44

    :goto_0
    move v10, v0

    .line 29
    .local v10, "sr":I
    invoke-virtual {v15}, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->getDurationUs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/16 v16, 0x0

    if-lez v0, :cond_2

    invoke-virtual {v15}, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->getDurationUs()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v2

    int-to-double v2, v10

    mul-double/2addr v0, v2

    double-to-int v0, v0

    goto :goto_1

    :cond_2
    move/from16 v0, v16

    :goto_1
    move v8, v0

    .line 30
    .local v8, "totalFrames":I
    if-gtz v8, :cond_3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/audio/CompressedDecoder;->decodeSingle(Landroid/content/Context;Landroid/net/Uri;IILkotlin/jvm/functions/Function1;[F[F)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v0

    return-object v0

    .line 32
    :cond_3
    div-int/lit8 v0, v10, 0x2

    add-int v9, v8, v0

    .line 34
    .end local v8    # "totalFrames":I
    .local v9, "totalFrames":I
    new-array v8, v9, [F

    .line 35
    .local v8, "left":[F
    new-array v7, v9, [F

    .line 36
    .local v7, "right":[F
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v6

    .line 37
    .local v6, "cores":I
    mul-int/lit8 v0, v10, 0x14

    const/4 v5, 0x1

    if-le v9, v0, :cond_4

    if-le v6, v5, :cond_4

    const/4 v0, 0x6

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_2

    :cond_4
    move v0, v5

    :goto_2
    move v4, v0

    .line 39
    .local v4, "shards":I
    if-ne v4, v5, :cond_5

    .line 40
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v14, v4

    .end local v4    # "shards":I
    .local v14, "shards":I
    move v4, v9

    move-object/from16 v5, p3

    move/from16 v25, v6

    .end local v6    # "cores":I
    .local v25, "cores":I
    move-object v6, v8

    move-object/from16 v26, v7

    .end local v7    # "right":[F
    .local v26, "right":[F
    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/audio/CompressedDecoder;->decodeSingle(Landroid/content/Context;Landroid/net/Uri;IILkotlin/jvm/functions/Function1;[F[F)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v0

    return-object v0

    .line 43
    .end local v14    # "shards":I
    .end local v25    # "cores":I
    .end local v26    # "right":[F
    .restart local v4    # "shards":I
    .restart local v6    # "cores":I
    .restart local v7    # "right":[F
    :cond_5
    move/from16 v25, v6

    move-object/from16 v26, v7

    move v6, v4

    .end local v4    # "shards":I
    .end local v7    # "right":[F
    .local v6, "shards":I
    .restart local v25    # "cores":I
    .restart local v26    # "right":[F
    new-instance v7, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v7, v6}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 44
    .local v7, "latch":Ljava/util/concurrent/CountDownLatch;
    div-int v27, v9, v6

    .line 45
    .local v27, "segFrames":I
    const/4 v0, 0x0

    move v3, v0

    .local v3, "i":I
    :goto_3
    if-ge v3, v6, :cond_7

    .line 46
    mul-int v17, v3, v27

    .line 47
    .local v17, "startF":I
    add-int/lit8 v4, v6, -0x1

    if-ne v3, v4, :cond_6

    move v4, v9

    goto :goto_4

    :cond_6
    add-int/lit8 v0, v3, 0x1

    mul-int v0, v0, v27

    move v4, v0

    .line 48
    .local v4, "endF":I
    :goto_4
    new-instance v2, Ljava/lang/Thread;

    .line 59
    new-instance v1, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;

    move-object v0, v1

    move-object v14, v1

    move-object/from16 v1, p1

    move-object v12, v2

    move-object/from16 v2, p2

    move/from16 v19, v3

    .end local v3    # "i":I
    .local v19, "i":I
    move/from16 v3, v17

    move/from16 v20, v5

    move-object v5, v8

    move/from16 v28, v6

    .end local v6    # "shards":I
    .local v28, "shards":I
    move-object/from16 v6, v26

    move-object v13, v8

    .end local v8    # "left":[F
    .local v13, "left":[F
    move/from16 v8, v19

    move/from16 v29, v9

    .end local v9    # "totalFrames":I
    .local v29, "totalFrames":I
    move/from16 v9, v28

    move/from16 v30, v10

    .end local v10    # "sr":I
    .local v30, "sr":I
    move-object/from16 v10, p3

    invoke-direct/range {v0 .. v10}, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/net/Uri;II[F[FLjava/util/concurrent/CountDownLatch;IILkotlin/jvm/functions/Function1;)V

    .line 48
    invoke-direct {v12, v14}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 59
    move-object v0, v12

    .line 277
    .local v0, "$this$decode_u24lambda_u241":Ljava/lang/Thread;
    const/4 v1, 0x0

    .line 59
    .local v1, "$i$a$-apply-CompressedDecoder$decode$3":I
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setPriority(I)V

    .end local v0    # "$this$decode_u24lambda_u241":Ljava/lang/Thread;
    .end local v1    # "$i$a$-apply-CompressedDecoder$decode$3":I
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    .line 45
    .end local v4    # "endF":I
    .end local v17    # "startF":I
    add-int/lit8 v3, v19, 0x1

    move-object/from16 v12, p1

    move-object v8, v13

    move/from16 v5, v20

    move/from16 v6, v28

    move/from16 v9, v29

    move/from16 v10, v30

    const/4 v14, 0x0

    move-object/from16 v13, p2

    .end local v19    # "i":I
    .restart local v3    # "i":I
    goto :goto_3

    .end local v13    # "left":[F
    .end local v28    # "shards":I
    .end local v29    # "totalFrames":I
    .end local v30    # "sr":I
    .restart local v6    # "shards":I
    .restart local v8    # "left":[F
    .restart local v9    # "totalFrames":I
    .restart local v10    # "sr":I
    :cond_7
    move/from16 v19, v3

    move/from16 v20, v5

    move/from16 v28, v6

    move-object v13, v8

    move/from16 v29, v9

    move/from16 v30, v10

    .line 61
    .end local v3    # "i":I
    .end local v6    # "shards":I
    .end local v8    # "left":[F
    .end local v9    # "totalFrames":I
    .end local v10    # "sr":I
    .restart local v13    # "left":[F
    .restart local v28    # "shards":I
    .restart local v29    # "totalFrames":I
    .restart local v30    # "sr":I
    invoke-virtual {v7}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 64
    move/from16 v0, v29

    .line 65
    .local v0, "end":I
    :goto_5
    if-lez v0, :cond_a

    add-int/lit8 v1, v0, -0x1

    aget v1, v13, v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-nez v1, :cond_8

    move/from16 v5, v20

    goto :goto_6

    :cond_8
    move/from16 v5, v16

    :goto_6
    if-eqz v5, :cond_a

    add-int/lit8 v1, v0, -0x1

    move-object/from16 v3, v26

    .end local v26    # "right":[F
    .local v3, "right":[F
    aget v1, v3, v1

    cmpg-float v1, v1, v2

    if-nez v1, :cond_9

    move/from16 v5, v20

    goto :goto_7

    :cond_9
    move/from16 v5, v16

    :goto_7
    if-eqz v5, :cond_b

    add-int/lit8 v0, v0, -0x1

    move-object/from16 v26, v3

    goto :goto_5

    .end local v3    # "right":[F
    .restart local v26    # "right":[F
    :cond_a
    move-object/from16 v3, v26

    .line 66
    .end local v26    # "right":[F
    .restart local v3    # "right":[F
    :cond_b
    if-gtz v0, :cond_c

    const/4 v1, 0x0

    return-object v1

    .line 67
    :cond_c
    const-string v1, "copyOf(...)"

    move/from16 v8, v29

    .end local v29    # "totalFrames":I
    .local v8, "totalFrames":I
    if-ne v0, v8, :cond_d

    move-object/from16 v19, v13

    goto :goto_8

    :cond_d
    invoke-static {v13, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v2

    .line 68
    .local v19, "l":[F
    :goto_8
    if-ne v0, v8, :cond_e

    move-object/from16 v20, v3

    goto :goto_9

    :cond_e
    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v20, v2

    .line 69
    .local v20, "r":[F
    :goto_9
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v11, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    new-instance v1, Lcom/multitrack/app/audio/PcmBuffer;

    const/16 v23, 0x20

    const/16 v24, 0x0

    const/16 v18, 0x2

    const/16 v22, 0x0

    move-object/from16 v16, v1

    move/from16 v17, v30

    move/from16 v21, v0

    invoke-direct/range {v16 .. v24}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method
