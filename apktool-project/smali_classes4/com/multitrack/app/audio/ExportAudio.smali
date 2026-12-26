.class public final Lcom/multitrack/app/audio/ExportAudio;
.super Ljava/lang/Object;
.source "ExportAudio.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rJB\u0010\u000e\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\rH\u0002\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/multitrack/app/audio/ExportAudio;",
        "",
        "()V",
        "encode",
        "",
        "context",
        "Landroid/content/Context;",
        "left",
        "",
        "right",
        "sampleRate",
        "",
        "format",
        "",
        "encodeWithCodec",
        "frames",
        "mime",
        "muxerFormat",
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

.field public static final INSTANCE:Lcom/multitrack/app/audio/ExportAudio;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/ExportAudio;

    invoke-direct {v0}, Lcom/multitrack/app/audio/ExportAudio;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/ExportAudio;->INSTANCE:Lcom/multitrack/app/audio/ExportAudio;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final encodeWithCodec(Landroid/content/Context;[F[FIILjava/lang/String;Ljava/lang/String;)[B
    .locals 25
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "left"    # [F
    .param p3, "right"    # [F
    .param p4, "frames"    # I
    .param p5, "sampleRate"    # I
    .param p6, "mime"    # Ljava/lang/String;
    .param p7, "muxerFormat"    # Ljava/lang/String;

    .line 37
    move-object/from16 v1, p6

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "export_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v0

    .line 38
    .local v2, "tmp":Ljava/io/File;
    const/4 v3, 0x0

    .line 39
    .local v3, "muxer":Landroid/media/MediaMuxer;
    const/4 v4, 0x0

    .line 40
    .local v4, "codec":Landroid/media/MediaCodec;
    nop

    .line 41
    const/4 v5, 0x0

    :try_start_0
    invoke-static/range {p6 .. p6}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v4, v0

    .line 42
    const/4 v0, 0x2

    move/from16 v13, p5

    :try_start_1
    invoke-static {v1, v13, v0}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v6

    move-object v7, v6

    .local v7, "$this$encodeWithCodec_u24lambda_u240":Landroid/media/MediaFormat;
    const/4 v8, 0x0

    .line 43
    .local v8, "$i$a$-apply-ExportAudio$encodeWithCodec$fmt$1":I
    const-string v9, "bitrate"

    const v10, 0x3e800

    invoke-virtual {v7, v9, v10}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 44
    const-string v9, "aac-profile"

    invoke-virtual {v7, v9, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 45
    const-string v0, "audio/flac"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    const-string v0, "flac-compression-level"

    const/4 v9, 0x5

    invoke-virtual {v7, v0, v9}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 48
    :cond_0
    nop

    .line 42
    .end local v7    # "$this$encodeWithCodec_u24lambda_u240":Landroid/media/MediaFormat;
    .end local v8    # "$i$a$-apply-ExportAudio$encodeWithCodec$fmt$1":I
    const-string v0, "apply(...)"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v6

    .line 49
    .local v0, "fmt":Landroid/media/MediaFormat;
    const/4 v6, 0x1

    invoke-virtual {v4, v0, v5, v5, v6}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 50
    invoke-virtual {v4}, Landroid/media/MediaCodec;->start()V

    .line 51
    new-instance v6, Landroid/media/MediaMuxer;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    const/4 v14, 0x0

    invoke-direct {v6, v7, v14}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    move-object v3, v6

    .line 53
    new-instance v6, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v6}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    move-object v15, v6

    .line 54
    .local v15, "info":Landroid/media/MediaCodec$BufferInfo;
    const/4 v6, -0x1

    .line 55
    .local v6, "trackIndex":I
    const/4 v7, 0x0

    .line 56
    .local v7, "muxerStarted":Z
    const/4 v8, 0x0

    .line 57
    .local v8, "inPos":I
    const/4 v9, 0x0

    .line 58
    .local v9, "eosQueued":Z
    const/16 v10, 0x2000

    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v10

    move-object v12, v10

    move v10, v6

    move/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    .line 60
    .end local v6    # "trackIndex":I
    .end local v7    # "muxerStarted":Z
    .end local v8    # "inPos":I
    .end local v9    # "eosQueued":Z
    .local v10, "trackIndex":I
    .local v12, "pcm":Ljava/nio/ByteBuffer;
    .local v16, "muxerStarted":Z
    .local v17, "inPos":I
    .local v18, "eosQueued":Z
    :goto_0
    nop

    .line 61
    const-wide/16 v8, 0x2710

    if-nez v18, :cond_5

    .line 62
    invoke-virtual {v4, v8, v9}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v6

    move v11, v6

    .line 63
    .local v11, "inIdx":I
    if-ltz v11, :cond_4

    .line 64
    invoke-virtual {v4, v11}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    move-object v7, v6

    .line 65
    .local v7, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 66
    const/16 v6, 0x400

    sub-int v8, p4, v17

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    move v9, v6

    .line 67
    .local v9, "n":I
    if-gtz v9, :cond_2

    .line 68
    const-wide/16 v20, 0x0

    const/16 v22, 0x4

    const/4 v8, 0x0

    const/16 v23, 0x0

    move-object v6, v4

    move-object v5, v7

    .end local v7    # "buf":Ljava/nio/ByteBuffer;
    .local v5, "buf":Ljava/nio/ByteBuffer;
    move v7, v11

    move v14, v9

    .end local v9    # "n":I
    .local v14, "n":I
    move/from16 v9, v23

    move/from16 v24, v10

    move/from16 v19, v11

    .end local v10    # "trackIndex":I
    .end local v11    # "inIdx":I
    .local v19, "inIdx":I
    .local v24, "trackIndex":I
    move-wide/from16 v10, v20

    move-object/from16 v20, v12

    .end local v12    # "pcm":Ljava/nio/ByteBuffer;
    .local v20, "pcm":Ljava/nio/ByteBuffer;
    move/from16 v12, v22

    invoke-virtual/range {v6 .. v12}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 69
    const/4 v6, 0x1

    move/from16 v18, v6

    move-object/from16 v21, v20

    .end local v18    # "eosQueued":Z
    .local v6, "eosQueued":Z
    goto :goto_2

    .line 71
    .end local v5    # "buf":Ljava/nio/ByteBuffer;
    .end local v6    # "eosQueued":Z
    .end local v14    # "n":I
    .end local v19    # "inIdx":I
    .end local v20    # "pcm":Ljava/nio/ByteBuffer;
    .end local v24    # "trackIndex":I
    .restart local v7    # "buf":Ljava/nio/ByteBuffer;
    .restart local v9    # "n":I
    .restart local v10    # "trackIndex":I
    .restart local v11    # "inIdx":I
    .restart local v12    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v18    # "eosQueued":Z
    :cond_2
    move-object v5, v7

    move v14, v9

    move/from16 v24, v10

    move/from16 v19, v11

    move-object/from16 v20, v12

    .end local v7    # "buf":Ljava/nio/ByteBuffer;
    .end local v9    # "n":I
    .end local v10    # "trackIndex":I
    .end local v11    # "inIdx":I
    .end local v12    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v5    # "buf":Ljava/nio/ByteBuffer;
    .restart local v14    # "n":I
    .restart local v19    # "inIdx":I
    .restart local v20    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v24    # "trackIndex":I
    invoke-virtual/range {v20 .. v20}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 72
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    if-ge v6, v14, :cond_3

    .line 73
    add-int v7, v17, v6

    aget v7, p2, v7

    invoke-static {v7}, Lcom/multitrack/app/audio/DspKt;->pcm16(F)S

    move-result v7

    move-object/from16 v12, v20

    .end local v20    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v12    # "pcm":Ljava/nio/ByteBuffer;
    invoke-virtual {v12, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 74
    add-int v7, v17, v6

    aget v7, p3, v7

    invoke-static {v7}, Lcom/multitrack/app/audio/DspKt;->pcm16(F)S

    move-result v7

    invoke-virtual {v12, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 72
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v20, v12

    goto :goto_1

    .end local v12    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v20    # "pcm":Ljava/nio/ByteBuffer;
    :cond_3
    move-object/from16 v12, v20

    .line 76
    .end local v6    # "i":I
    .end local v20    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v12    # "pcm":Ljava/nio/ByteBuffer;
    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 77
    invoke-virtual {v5, v12}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 78
    mul-int/lit8 v9, v14, 0x4

    const-wide/16 v10, 0x0

    const/16 v20, 0x0

    const/4 v8, 0x0

    move-object v6, v4

    move/from16 v7, v19

    move-object/from16 v21, v12

    .end local v12    # "pcm":Ljava/nio/ByteBuffer;
    .local v21, "pcm":Ljava/nio/ByteBuffer;
    move/from16 v12, v20

    invoke-virtual/range {v6 .. v12}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 79
    add-int v17, v17, v14

    goto :goto_2

    .line 63
    .end local v5    # "buf":Ljava/nio/ByteBuffer;
    .end local v14    # "n":I
    .end local v19    # "inIdx":I
    .end local v21    # "pcm":Ljava/nio/ByteBuffer;
    .end local v24    # "trackIndex":I
    .restart local v10    # "trackIndex":I
    .restart local v11    # "inIdx":I
    .restart local v12    # "pcm":Ljava/nio/ByteBuffer;
    :cond_4
    move/from16 v24, v10

    move/from16 v19, v11

    move-object/from16 v21, v12

    .end local v10    # "trackIndex":I
    .end local v11    # "inIdx":I
    .end local v12    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v19    # "inIdx":I
    .restart local v21    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v24    # "trackIndex":I
    goto :goto_2

    .line 61
    .end local v19    # "inIdx":I
    .end local v21    # "pcm":Ljava/nio/ByteBuffer;
    .end local v24    # "trackIndex":I
    .restart local v10    # "trackIndex":I
    .restart local v12    # "pcm":Ljava/nio/ByteBuffer;
    :cond_5
    move/from16 v24, v10

    move-object/from16 v21, v12

    .line 83
    .end local v10    # "trackIndex":I
    .end local v12    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v21    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v24    # "trackIndex":I
    :goto_2
    const-wide/16 v5, 0x2710

    invoke-virtual {v4, v15, v5, v6}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v5

    .line 84
    .local v5, "outIdx":I
    nop

    .line 85
    const/4 v6, -0x2

    if-ne v5, v6, :cond_7

    .line 86
    if-nez v16, :cond_6

    .line 87
    invoke-virtual {v4}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v6

    move v10, v6

    .line 88
    .end local v24    # "trackIndex":I
    .restart local v10    # "trackIndex":I
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->start()V

    .line 89
    const/16 v16, 0x1

    move-object/from16 v12, v21

    const/4 v5, 0x0

    const/4 v14, 0x0

    goto/16 :goto_0

    .line 86
    .end local v10    # "trackIndex":I
    .restart local v24    # "trackIndex":I
    :cond_6
    move/from16 v10, v24

    const/4 v7, 0x0

    goto :goto_4

    .line 92
    :cond_7
    if-ltz v5, :cond_9

    .line 93
    invoke-virtual {v4, v5}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 94
    .local v6, "out":Ljava/nio/ByteBuffer;
    if-eqz v6, :cond_8

    iget v7, v15, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v7, :cond_8

    if-eqz v16, :cond_8

    .line 95
    iget v7, v15, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 96
    iget v7, v15, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v8, v15, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v7, v8

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 97
    move/from16 v10, v24

    .end local v24    # "trackIndex":I
    .restart local v10    # "trackIndex":I
    invoke-virtual {v3, v10, v6, v15}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_3

    .line 94
    .end local v10    # "trackIndex":I
    .restart local v24    # "trackIndex":I
    :cond_8
    move/from16 v10, v24

    .line 99
    .end local v24    # "trackIndex":I
    .restart local v10    # "trackIndex":I
    :goto_3
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 100
    iget v8, v15, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v8, v8, 0x4

    if-eqz v8, :cond_a

    .line 101
    nop

    .line 106
    .end local v5    # "outIdx":I
    .end local v6    # "out":Ljava/nio/ByteBuffer;
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V

    .line 107
    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V

    const/4 v4, 0x0

    .line 108
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->stop()V

    .line 109
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V

    const/4 v3, 0x0

    .line 110
    invoke-static {v2}, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 114
    .end local v0    # "fmt":Landroid/media/MediaFormat;
    .end local v10    # "trackIndex":I
    .end local v15    # "info":Landroid/media/MediaCodec$BufferInfo;
    .end local v16    # "muxerStarted":Z
    .end local v17    # "inPos":I
    .end local v18    # "eosQueued":Z
    .end local v21    # "pcm":Ljava/nio/ByteBuffer;
    nop

    .line 115
    nop

    .line 116
    nop

    .line 117
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move/from16 v6, v17

    .local v6, "inPos":I
    move/from16 v7, v16

    .local v7, "muxerStarted":Z
    move-object v8, v15

    .local v8, "info":Landroid/media/MediaCodec$BufferInfo;
    move v9, v10

    .restart local v0    # "fmt":Landroid/media/MediaFormat;
    .local v9, "trackIndex":I
    move/from16 v10, v18

    .local v10, "eosQueued":Z
    move-object/from16 v11, v21

    .line 110
    .local v11, "pcm":Ljava/nio/ByteBuffer;
    return-object v5

    .line 92
    .end local v6    # "inPos":I
    .end local v7    # "muxerStarted":Z
    .end local v8    # "info":Landroid/media/MediaCodec$BufferInfo;
    .end local v9    # "trackIndex":I
    .end local v10    # "eosQueued":Z
    .end local v11    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v5    # "outIdx":I
    .restart local v15    # "info":Landroid/media/MediaCodec$BufferInfo;
    .restart local v16    # "muxerStarted":Z
    .restart local v17    # "inPos":I
    .restart local v18    # "eosQueued":Z
    .restart local v21    # "pcm":Ljava/nio/ByteBuffer;
    .restart local v24    # "trackIndex":I
    :cond_9
    move/from16 v10, v24

    const/4 v7, 0x0

    .line 60
    .end local v5    # "outIdx":I
    .end local v24    # "trackIndex":I
    .local v10, "trackIndex":I
    :cond_a
    :goto_4
    move v14, v7

    move-object/from16 v12, v21

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 114
    .end local v0    # "fmt":Landroid/media/MediaFormat;
    .end local v10    # "trackIndex":I
    .end local v15    # "info":Landroid/media/MediaCodec$BufferInfo;
    .end local v16    # "muxerStarted":Z
    .end local v17    # "inPos":I
    .end local v18    # "eosQueued":Z
    .end local v21    # "pcm":Ljava/nio/ByteBuffer;
    :catchall_0
    move-exception v0

    goto :goto_5

    .line 111
    :catch_0
    move-exception v0

    goto :goto_9

    .line 114
    :catchall_1
    move-exception v0

    move/from16 v13, p5

    :goto_5
    move-object v5, v0

    if-eqz v4, :cond_b

    :try_start_2
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    .line 115
    :cond_b
    :goto_6
    if-eqz v4, :cond_c

    :try_start_3
    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_7

    :catch_2
    move-exception v0

    .line 116
    :cond_c
    :goto_7
    if-eqz v3, :cond_d

    :try_start_4
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_8

    :catch_3
    move-exception v0

    .line 117
    :cond_d
    :goto_8
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    throw v5

    .line 111
    :catch_4
    move-exception v0

    move/from16 v13, p5

    :goto_9
    move-object v5, v0

    .line 112
    .local v5, "e":Ljava/lang/Exception;
    nop

    .line 114
    .end local v5    # "e":Ljava/lang/Exception;
    if-eqz v4, :cond_e

    :try_start_5
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_a

    :catch_5
    move-exception v0

    .line 115
    :cond_e
    :goto_a
    if-eqz v4, :cond_f

    :try_start_6
    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_b

    :catch_6
    move-exception v0

    .line 116
    :cond_f
    :goto_b
    if-eqz v3, :cond_10

    :try_start_7
    invoke-virtual {v3}, Landroid/media/MediaMuxer;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_c

    :catch_7
    move-exception v0

    .line 117
    :cond_10
    :goto_c
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-object v0, v5

    .line 112
    .local v0, "e":Ljava/lang/Exception;
    const/4 v5, 0x0

    return-object v5
.end method


# virtual methods
.method public final encode(Landroid/content/Context;[F[FILjava/lang/String;)[B
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "left"    # [F
    .param p3, "right"    # [F
    .param p4, "sampleRate"    # I
    .param p5, "format"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "left"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "format"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    array-length v0, p2

    array-length v1, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 19
    .local v0, "frames":I
    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return-object v1

    .line 20
    :cond_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p5, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    :cond_1
    :goto_0
    goto :goto_1

    :sswitch_0
    const-string v3, "flac"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 23
    :cond_2
    const-string v8, "audio/flac"

    const-string v9, "audio/flac"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, v0

    move v7, p4

    invoke-direct/range {v2 .. v9}, Lcom/multitrack/app/audio/ExportAudio;->encodeWithCodec(Landroid/content/Context;[F[FIILjava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_2

    .line 20
    :sswitch_1
    const-string v3, "wav"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 21
    sget-object v1, Lcom/multitrack/app/audio/WavCodec;->INSTANCE:Lcom/multitrack/app/audio/WavCodec;

    invoke-virtual {v1, p2, p3, p4}, Lcom/multitrack/app/audio/WavCodec;->encodeWav([F[FI)[B

    move-result-object v1

    goto :goto_2

    .line 20
    :sswitch_2
    const-string v3, "m4a"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 22
    :cond_3
    const-string v8, "audio/mp4a-latm"

    const-string v9, "audio/mp4"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, v0

    move v7, p4

    invoke-direct/range {v2 .. v9}, Lcom/multitrack/app/audio/ExportAudio;->encodeWithCodec(Landroid/content/Context;[F[FIILjava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_2

    .line 24
    :goto_1
    nop

    .line 20
    :goto_2
    return-object v1

    :sswitch_data_0
    .sparse-switch
        0x19fda -> :sswitch_2
        0x1caec -> :sswitch_1
        0x2fff68 -> :sswitch_0
    .end sparse-switch
.end method
