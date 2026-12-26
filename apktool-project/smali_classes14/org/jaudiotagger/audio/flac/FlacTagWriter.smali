.class public Lorg/jaudiotagger/audio/flac/FlacTagWriter;
.super Ljava/lang/Object;
.source "FlacTagWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    }
.end annotation


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private tc:Lorg/jaudiotagger/audio/flac/FlacTagCreator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    const-string v0, "org.jaudiotagger.audio.flac"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lorg/jaudiotagger/audio/flac/FlacTagCreator;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/flac/FlacTagCreator;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->tc:Lorg/jaudiotagger/audio/flac/FlacTagCreator;

    return-void
.end method

.method private computeAvailableRoom(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)I
    .locals 4
    .param p1, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;

    .line 438
    const/4 v0, 0x0

    .line 440
    .local v0, "length":I
    invoke-static {p1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$300(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 441
    .local v2, "aMetadataBlockApplication":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getLength()I

    move-result v3

    add-int/2addr v0, v3

    .line 442
    .end local v2    # "aMetadataBlockApplication":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_0

    .line 444
    :cond_0
    invoke-static {p1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$400(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 445
    .local v2, "aMetadataBlockSeekTable":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getLength()I

    move-result v3

    add-int/2addr v0, v3

    .line 446
    .end local v2    # "aMetadataBlockSeekTable":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_1

    .line 448
    :cond_1
    invoke-static {p1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$500(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 449
    .local v2, "aMetadataBlockCueSheet":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getLength()I

    move-result v3

    add-int/2addr v0, v3

    .line 450
    .end local v2    # "aMetadataBlockCueSheet":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_2

    .line 453
    :cond_2
    invoke-static {p1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$200(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 454
    .local v2, "aMetadataBlockPadding":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getLength()I

    move-result v3

    add-int/2addr v0, v3

    .line 455
    .end local v2    # "aMetadataBlockPadding":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_3

    .line 457
    :cond_3
    return v0
.end method

.method private computeNeededRoom(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)I
    .locals 4
    .param p1, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;

    .line 466
    const/4 v0, 0x0

    .line 468
    .local v0, "length":I
    invoke-static {p1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$300(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 469
    .local v2, "aMetadataBlockApplication":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getLength()I

    move-result v3

    add-int/2addr v0, v3

    .line 470
    .end local v2    # "aMetadataBlockApplication":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_0

    .line 472
    :cond_0
    invoke-static {p1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$400(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 473
    .local v2, "aMetadataBlockSeekTable":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getLength()I

    move-result v3

    add-int/2addr v0, v3

    .line 474
    .end local v2    # "aMetadataBlockSeekTable":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_1

    .line 476
    :cond_1
    invoke-static {p1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$500(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 477
    .local v2, "aMetadataBlockCueSheet":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getLength()I

    move-result v3

    add-int/2addr v0, v3

    .line 478
    .end local v2    # "aMetadataBlockCueSheet":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_2

    .line 480
    :cond_2
    return v0
.end method

.method private insertTagAndShift(Ljava/lang/String;Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;II)V
    .locals 21
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p3, "fc"    # Ljava/nio/channels/FileChannel;
    .param p4, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .param p5, "flacStream"    # Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .param p6, "neededRoom"    # I
    .param p7, "availableRoom"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 316
    move/from16 v13, p6

    invoke-virtual/range {p5 .. p5}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 v14, v0, 0x22

    .line 318
    .local v14, "headerLength":I
    add-int v0, v14, v13

    add-int/lit16 v0, v0, 0xfa0

    int-to-long v11, v0

    .line 319
    .local v11, "targetSizeBeforeAudioData":J
    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v0

    add-int v2, v14, p7

    int-to-long v2, v2

    sub-long v15, v0, v2

    .line 320
    .local v15, "remainderTargetSize":J
    add-long v17, v11, v15

    .line 322
    .local v17, "totalTargetSize":J
    const/4 v6, 0x0

    .line 325
    .local v6, "mappedFile":Ljava/nio/MappedByteBuffer;
    :try_start_0
    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    move-object/from16 v0, p3

    move-wide/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 326
    .end local v6    # "mappedFile":Ljava/nio/MappedByteBuffer;
    .local v3, "mappedFile":Ljava/nio/MappedByteBuffer;
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v4, p3

    move-wide v5, v11

    move-wide/from16 v7, v17

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-wide/from16 v19, v11

    .end local v11    # "targetSizeBeforeAudioData":J
    .local v19, "targetSizeBeforeAudioData":J
    move/from16 v11, p6

    move/from16 v12, p7

    :try_start_1
    invoke-direct/range {v1 .. v12}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->insertTagAndShiftViaMappedByteBuffer(Lorg/jaudiotagger/tag/Tag;Ljava/nio/MappedByteBuffer;Ljava/nio/channels/FileChannel;JJLorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;II)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 335
    move-object v0, v3

    goto :goto_1

    .line 327
    :catch_0
    move-exception v0

    move-object v1, v0

    move-object v0, v3

    goto :goto_0

    .end local v3    # "mappedFile":Ljava/nio/MappedByteBuffer;
    .end local v19    # "targetSizeBeforeAudioData":J
    .restart local v6    # "mappedFile":Ljava/nio/MappedByteBuffer;
    .restart local v11    # "targetSizeBeforeAudioData":J
    :catch_1
    move-exception v0

    move-wide/from16 v19, v11

    move-object v1, v0

    move-object v0, v6

    .line 329
    .end local v6    # "mappedFile":Ljava/nio/MappedByteBuffer;
    .end local v11    # "targetSizeBeforeAudioData":J
    .local v0, "mappedFile":Ljava/nio/MappedByteBuffer;
    .local v1, "ioe":Ljava/io/IOException;
    .restart local v19    # "targetSizeBeforeAudioData":J
    :goto_0
    if-nez v0, :cond_0

    .line 330
    add-int/lit16 v8, v13, 0xfa0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v9, p7

    invoke-direct/range {v2 .. v9}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->insertUsingChunks(Ljava/lang/String;Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;II)V

    .line 336
    .end local v1    # "ioe":Ljava/io/IOException;
    :goto_1
    return-void

    .line 332
    .restart local v1    # "ioe":Ljava/io/IOException;
    :cond_0
    sget-object v2, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 333
    throw v1
.end method

.method private insertTagAndShiftViaMappedByteBuffer(Lorg/jaudiotagger/tag/Tag;Ljava/nio/MappedByteBuffer;Ljava/nio/channels/FileChannel;JJLorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;II)V
    .locals 15
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "mappedFile"    # Ljava/nio/MappedByteBuffer;
    .param p3, "fc"    # Ljava/nio/channels/FileChannel;
    .param p4, "targetSizeBeforeAudioData"    # J
    .param p6, "totalTargetSize"    # J
    .param p8, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .param p9, "flacStream"    # Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .param p10, "neededRoom"    # I
    .param p11, "availableRoom"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 358
    move-object/from16 v0, p2

    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/jaudiotagger/utils/PrimitiveUtils;->safeLongToInt(J)I

    move-result v1

    .line 362
    .local v1, "currentEndOfFilePosition":I
    const-wide/16 v2, 0xfa0

    sub-long v2, p4, v2

    move/from16 v4, p10

    int-to-long v5, v4

    sub-long/2addr v2, v5

    move/from16 v5, p11

    int-to-long v6, v5

    add-long/2addr v2, v6

    invoke-static {v2, v3}, Lorg/jaudiotagger/utils/PrimitiveUtils;->safeLongToInt(J)I

    move-result v2

    .line 363
    .local v2, "currentEndOfTagsPosition":I
    int-to-long v6, v1

    sub-long v6, p6, v6

    invoke-static {v6, v7}, Lorg/jaudiotagger/utils/PrimitiveUtils;->safeLongToInt(J)I

    move-result v3

    .line 364
    .local v3, "lengthDiff":I
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getWriteChunkSize()J

    move-result-wide v6

    invoke-static {v6, v7}, Lorg/jaudiotagger/utils/PrimitiveUtils;->safeLongToInt(J)I

    move-result v6

    .line 365
    .local v6, "BLOCK_SIZE":I
    sub-int v7, v1, v6

    .line 366
    .local v7, "currentPos":I
    new-array v8, v6, [B

    .line 367
    .local v8, "buffer":[B
    :goto_0
    const/4 v9, 0x0

    if-lt v7, v2, :cond_0

    .line 368
    invoke-virtual {v0, v7}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 369
    invoke-virtual {v0, v8, v9, v6}, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 370
    add-int v10, v7, v3

    invoke-virtual {v0, v10}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 371
    invoke-virtual {v0, v8, v9, v6}, Ljava/nio/MappedByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 367
    sub-int/2addr v7, v6

    goto :goto_0

    .line 377
    :cond_0
    add-int v10, v7, v6

    sub-int/2addr v10, v2

    .line 378
    .local v10, "remainder":I
    if-lez v10, :cond_1

    .line 379
    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 380
    invoke-virtual {v0, v8, v9, v10}, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 381
    add-int v11, v2, v3

    invoke-virtual {v0, v11}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 382
    invoke-virtual {v0, v8, v9, v10}, Ljava/nio/MappedByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 385
    :cond_1
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/utils/DirectByteBufferUtils;->release(Ljava/nio/Buffer;)V

    .line 388
    move-object v9, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p3

    move-object/from16 v13, p8

    move-object/from16 v14, p9

    invoke-direct {p0, v11, v12, v13, v14}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->writeTags(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;)V

    .line 389
    return-void
.end method

.method private insertUsingChunks(Ljava/lang/String;Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;II)V
    .locals 18
    .param p1, "file"    # Ljava/lang/String;
    .param p2, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p3, "fc"    # Ljava/nio/channels/FileChannel;
    .param p4, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .param p5, "flacStream"    # Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .param p6, "neededRoom"    # I
    .param p7, "availableRoom"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 241
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v2

    .line 245
    .local v2, "originalFileSize":J
    invoke-virtual/range {p5 .. p5}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v4

    add-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x22

    add-int v4, v4, p7

    int-to-long v4, v4

    .line 252
    .local v4, "audioStart":J
    sub-int v6, p6, p7

    .line 253
    .local v6, "extraSpaceRequired":I
    sget-object v7, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, p1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " Audio needs shifting:"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 256
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getWriteChunkSize()J

    move-result-wide v7

    long-to-int v7, v7

    .line 257
    .local v7, "chunkSize":I
    if-ge v7, v6, :cond_0

    .line 258
    move v7, v6

    .line 261
    :cond_0
    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 264
    .local v8, "queue":Ljava/util/Queue;, "Ljava/util/Queue<Ljava/nio/ByteBuffer;>;"
    invoke-virtual {v1, v4, v5}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 266
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 267
    .local v10, "audioBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v1, v10}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    .line 268
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 269
    invoke-interface {v8, v10}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 271
    .end local v10    # "audioBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v10

    .line 274
    .local v10, "readPosition":J
    invoke-virtual/range {p5 .. p5}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v12

    add-int/lit8 v12, v12, 0x4

    int-to-long v12, v12

    invoke-virtual {v1, v12, v13}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 275
    move-object/from16 v12, p4

    invoke-direct {v0, v1, v12}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->writeOtherMetadataBlocks(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)V

    .line 276
    iget-object v13, v0, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->tc:Lorg/jaudiotagger/audio/flac/FlacTagCreator;

    const/16 v14, 0xfa0

    move-object/from16 v15, p2

    invoke-virtual {v13, v15, v14}, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/nio/ByteBuffer;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 277
    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v13

    .line 280
    .local v13, "writePosition":J
    invoke-virtual {v1, v10, v11}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 281
    :goto_0
    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v16

    cmp-long v16, v16, v2

    if-gez v16, :cond_1

    .line 283
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 284
    .local v0, "audioBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v1, v0}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    .line 285
    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v10

    .line 286
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 287
    invoke-interface {v8, v0}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 290
    invoke-virtual {v1, v13, v14}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 291
    invoke-interface {v8}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v0

    .end local v0    # "audioBuffer":Ljava/nio/ByteBuffer;
    .local v17, "audioBuffer":Ljava/nio/ByteBuffer;
    move-object/from16 v0, v16

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 292
    invoke-virtual/range {p3 .. p3}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v13

    .line 294
    invoke-virtual {v1, v10, v11}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 295
    .end local v17    # "audioBuffer":Ljava/nio/ByteBuffer;
    move-object/from16 v0, p0

    goto :goto_0

    .line 296
    :cond_1
    invoke-virtual {v1, v13, v14}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 297
    invoke-interface {v8}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 298
    return-void
.end method

.method private insertUsingDirectBuffer(Ljava/lang/String;Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;I)V
    .locals 4
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p3, "fc"    # Ljava/nio/channels/FileChannel;
    .param p4, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .param p5, "flacStream"    # Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .param p6, "availableRoom"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    invoke-virtual {p5}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x22

    add-int/2addr v0, p6

    int-to-long v0, v0

    invoke-virtual {p3, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 208
    invoke-virtual {p3}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v0

    invoke-virtual {p3}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 209
    .local v0, "audioData":Ljava/nio/ByteBuffer;
    invoke-virtual {p3, v0}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    .line 210
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 213
    invoke-virtual {p5}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    int-to-long v1, v1

    invoke-virtual {p3, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 214
    invoke-direct {p0, p3, p4}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->writeOtherMetadataBlocks(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)V

    .line 217
    iget-object v1, p0, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->tc:Lorg/jaudiotagger/audio/flac/FlacTagCreator;

    const/16 v2, 0xfa0

    invoke-virtual {v1, p2, v2}, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 220
    invoke-virtual {p3, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 221
    return-void
.end method

.method private writeOtherMetadataBlocks(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)V
    .locals 3
    .param p1, "fc"    # Ljava/nio/channels/FileChannel;
    .param p2, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    invoke-static {p2}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$100(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getHeader()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBytesWithoutIsLastBlockFlag()[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 412
    invoke-static {p2}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$100(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getData()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;

    move-result-object v0

    invoke-interface {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 415
    invoke-static {p2}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$300(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 416
    .local v1, "aMetadataBlockApplication":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getHeader()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBytesWithoutIsLastBlockFlag()[B

    move-result-object v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 417
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getData()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;

    move-result-object v2

    invoke-interface {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 418
    .end local v1    # "aMetadataBlockApplication":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_0

    .line 421
    :cond_0
    invoke-static {p2}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$400(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 422
    .local v1, "aMetadataBlockSeekTable":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getHeader()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBytesWithoutIsLastBlockFlag()[B

    move-result-object v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 423
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getData()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;

    move-result-object v2

    invoke-interface {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 424
    .end local v1    # "aMetadataBlockSeekTable":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_1

    .line 427
    :cond_1
    invoke-static {p2}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$500(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 428
    .local v1, "aMetadataBlockCueSheet":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getHeader()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBytesWithoutIsLastBlockFlag()[B

    move-result-object v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 429
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;->getData()Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;

    move-result-object v2

    invoke-interface {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 430
    .end local v1    # "aMetadataBlockCueSheet":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;
    goto :goto_2

    .line 431
    :cond_2
    return-void
.end method

.method private writeTags(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;)V
    .locals 2
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "fc"    # Ljava/nio/channels/FileChannel;
    .param p3, "blockInfo"    # Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .param p4, "flacStream"    # Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 393
    invoke-virtual {p4}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    int-to-long v0, v0

    invoke-virtual {p2, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 394
    invoke-direct {p0, p2, p3}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->writeOtherMetadataBlocks(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)V

    .line 397
    iget-object v0, p0, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->tc:Lorg/jaudiotagger/audio/flac/FlacTagCreator;

    const/16 v1, 0xfa0

    invoke-virtual {v0, p1, v1}, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 398
    return-void
.end method


# virtual methods
.method public delete(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V
    .locals 3
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "channel"    # Ljava/nio/channels/FileChannel;
    .param p3, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;
        }
    .end annotation

    .line 61
    new-instance v0, Lorg/jaudiotagger/tag/flac/FlacTag;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lorg/jaudiotagger/tag/flac/FlacTag;-><init>(Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;Ljava/util/List;)V

    .line 62
    .local v0, "emptyTag":Lorg/jaudiotagger/tag/flac/FlacTag;
    invoke-virtual {p0, v0, p2, p3}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->write(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V

    .line 63
    return-void
.end method

.method public write(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V
    .locals 18
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "fc"    # Ljava/nio/channels/FileChannel;
    .param p3, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;
        }
    .end annotation

    .line 80
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    sget-object v0, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Writing tag"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 82
    :try_start_0
    new-instance v0, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;-><init>(Lorg/jaudiotagger/audio/flac/FlacTagWriter$1;)V

    move-object v13, v0

    .line 85
    .local v13, "blockInfo":Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    new-instance v6, Lorg/jaudiotagger/audio/flac/FlacStreamReader;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v11, v0}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;-><init>(Ljava/nio/channels/FileChannel;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 87
    .local v6, "flacStream":Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    :try_start_1
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->findStream()V
    :try_end_1
    .catch Lorg/jaudiotagger/audio/exceptions/CannotReadException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    .line 90
    nop

    .line 92
    const/4 v0, 0x0

    move v14, v0

    .line 93
    .local v14, "isLastBlock":Z
    :goto_0
    if-nez v14, :cond_1

    .line 95
    :try_start_2
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->readHeader(Ljava/nio/channels/FileChannel;)Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;

    move-result-object v0

    .line 96
    .local v0, "mbh":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBlockType()Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 97
    sget-object v1, Lorg/jaudiotagger/audio/flac/FlacTagWriter$1;->$SwitchMap$org$jaudiotagger$audio$flac$metadatablock$BlockType:[I

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getBlockType()Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/flac/metadatablock/BlockType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 130
    invoke-virtual/range {p2 .. p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v1

    goto :goto_1

    .line 124
    :pswitch_0
    new-instance v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataCueSheet;

    invoke-direct {v1, v0, v11}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataCueSheet;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Ljava/nio/channels/FileChannel;)V

    .line 125
    .local v1, "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    invoke-static {v13}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$500(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    invoke-direct {v3, v0, v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    goto :goto_2

    .line 119
    .end local v1    # "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    :pswitch_1
    new-instance v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataSeekTable;

    invoke-direct {v1, v0, v11}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataSeekTable;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Ljava/nio/channels/FileChannel;)V

    .line 120
    .restart local v1    # "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    invoke-static {v13}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$400(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    invoke-direct {v3, v0, v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    goto :goto_2

    .line 114
    .end local v1    # "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    :pswitch_2
    new-instance v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataApplication;

    invoke-direct {v1, v0, v11}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataApplication;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Ljava/nio/channels/FileChannel;)V

    .line 115
    .restart local v1    # "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    invoke-static {v13}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$300(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    invoke-direct {v3, v0, v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    goto :goto_2

    .line 108
    .end local v1    # "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    :pswitch_3
    invoke-virtual/range {p2 .. p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v1

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getDataLength()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v11, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 109
    new-instance v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPadding;

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getDataLength()I

    move-result v2

    invoke-direct {v1, v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPadding;-><init>(I)V

    .line 110
    .restart local v1    # "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    invoke-static {v13}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$200(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    invoke-direct {v3, v0, v1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    goto :goto_2

    .line 99
    .end local v1    # "mbd":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;
    :pswitch_4
    new-instance v1, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    new-instance v2, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataStreamInfo;

    invoke-direct {v2, v0, v11}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataStreamInfo;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Ljava/nio/channels/FileChannel;)V

    invoke-direct {v1, v0, v2}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;-><init>(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockData;)V

    invoke-static {v13, v1}, Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;->access$102(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;)Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlock;

    .line 100
    goto :goto_2

    .line 130
    :goto_1
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->getDataLength()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v11, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 135
    :cond_0
    :goto_2
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;->isLastBlock()Z

    move-result v1
    :try_end_2
    .catch Lorg/jaudiotagger/audio/exceptions/CannotReadException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    move v14, v1

    .line 138
    .end local v0    # "mbh":Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockHeader;
    goto/16 :goto_0

    .line 136
    :catch_0
    move-exception v0

    .line 137
    .local v0, "cre":Lorg/jaudiotagger/audio/exceptions/CannotReadException;
    :try_start_3
    new-instance v1, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;-><init>(Ljava/lang/String;)V

    .end local p1    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local p2    # "fc":Ljava/nio/channels/FileChannel;
    .end local p3    # "fileName":Ljava/lang/String;
    throw v1

    .line 142
    .end local v0    # "cre":Lorg/jaudiotagger/audio/exceptions/CannotReadException;
    .restart local p1    # "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local p2    # "fc":Ljava/nio/channels/FileChannel;
    .restart local p3    # "fileName":Ljava/lang/String;
    :cond_1
    invoke-direct {v9, v13}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->computeAvailableRoom(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)I

    move-result v0

    .line 145
    .local v0, "availableRoom":I
    iget-object v1, v9, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->tc:Lorg/jaudiotagger/audio/flac/FlacTagCreator;

    invoke-virtual {v1, v10}, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->convert(Lorg/jaudiotagger/tag/Tag;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    move v15, v1

    .line 148
    .local v15, "newTagSize":I
    invoke-direct {v9, v13}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->computeNeededRoom(Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)I

    move-result v1

    move/from16 v16, v1

    .line 151
    .local v16, "otherBlocksRequiredSize":I
    add-int v8, v15, v16

    .line 154
    .local v8, "neededRoom":I
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v11, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 156
    sget-object v1, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":Writing tag available bytes:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":needed bytes:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 160
    if-eq v0, v8, :cond_3

    add-int/lit8 v1, v8, 0x4

    if-le v0, v1, :cond_2

    move/from16 v17, v8

    goto :goto_3

    .line 173
    :cond_2
    sget-object v1, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":Audio must be shifted NewTagSize:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":AvailableRoom:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":MinimumAdditionalRoomRequired:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-int v3, v8, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 175
    add-int/lit16 v7, v8, 0xfa0

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v5, v13

    move/from16 v17, v8

    .end local v8    # "neededRoom":I
    .local v17, "neededRoom":I
    move v8, v0

    invoke-direct/range {v1 .. v8}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->insertUsingChunks(Ljava/lang/String;Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;Lorg/jaudiotagger/audio/flac/FlacStreamReader;II)V

    goto :goto_4

    .line 160
    .end local v17    # "neededRoom":I
    .restart local v8    # "neededRoom":I
    :cond_3
    move/from16 v17, v8

    .line 161
    .end local v8    # "neededRoom":I
    .restart local v17    # "neededRoom":I
    :goto_3
    sget-object v1, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Room to Rewrite"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 163
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/flac/FlacStreamReader;->getStartOfFlacInFile()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    int-to-long v1, v1

    invoke-virtual {v11, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 166
    invoke-direct {v9, v11, v13}, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->writeOtherMetadataBlocks(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;)V

    .line 169
    iget-object v1, v9, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->tc:Lorg/jaudiotagger/audio/flac/FlacTagCreator;

    sub-int v2, v0, v17

    invoke-virtual {v1, v10, v2}, Lorg/jaudiotagger/audio/flac/FlacTagCreator;->convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 180
    .end local v0    # "availableRoom":I
    .end local v6    # "flacStream":Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .end local v13    # "blockInfo":Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .end local v14    # "isLastBlock":Z
    .end local v15    # "newTagSize":I
    .end local v16    # "otherBlocksRequiredSize":I
    .end local v17    # "neededRoom":I
    :goto_4
    nop

    .line 181
    return-void

    .line 88
    .restart local v6    # "flacStream":Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .restart local v13    # "blockInfo":Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    :catch_1
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .line 89
    .local v0, "cre":Lorg/jaudiotagger/audio/exceptions/CannotReadException;
    new-instance v1, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;-><init>(Ljava/lang/String;)V

    .end local p1    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local p2    # "fc":Ljava/nio/channels/FileChannel;
    .end local p3    # "fileName":Ljava/lang/String;
    throw v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 177
    .end local v0    # "cre":Lorg/jaudiotagger/audio/exceptions/CannotReadException;
    .end local v6    # "flacStream":Lorg/jaudiotagger/audio/flac/FlacStreamReader;
    .end local v13    # "blockInfo":Lorg/jaudiotagger/audio/flac/FlacTagWriter$MetadataBlockInfo;
    .restart local p1    # "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local p2    # "fc":Ljava/nio/channels/FileChannel;
    .restart local p3    # "fileName":Ljava/lang/String;
    :catch_2
    move-exception v0

    .line 178
    .local v0, "ioe":Ljava/io/IOException;
    sget-object v1, Lorg/jaudiotagger/audio/flac/FlacTagWriter;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 179
    new-instance v1, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
