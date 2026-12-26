.class public Lorg/jaudiotagger/audio/mp4/Flatten;
.super Ljava/lang/Object;
.source "Flatten.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;,
        Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;
    }
.end annotation


# instance fields
.field public listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;",
            ">;"
        }
    .end annotation
.end field

.field private sampleProcessors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/containers/mp4/boxes/TrakBox;",
            "Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/Flatten;->sampleProcessors:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/Flatten;->listeners:Ljava/util/List;

    .line 46
    return-void
.end method

.method private calcProgress(III)I
    .locals 3
    .param p1, "totalChunks"    # I
    .param p2, "writtenChunks"    # I
    .param p3, "lastProgress"    # I

    .line 235
    mul-int/lit8 v0, p2, 0x64

    div-int/2addr v0, p1

    .line 236
    .local v0, "curProgress":I
    if-ge p3, v0, :cond_0

    .line 237
    move p3, v0

    .line 238
    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/Flatten;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;

    .line 239
    .local v2, "pl":Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;
    invoke-interface {v2, p3}, Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;->trigger(I)V

    .end local v2    # "pl":Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;
    goto :goto_0

    .line 241
    :cond_0
    return p3
.end method

.method private calcSpaceReq(Lorg/jcodec/containers/mp4/boxes/MovieBox;)I
    .locals 6
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;

    .line 261
    const/4 v0, 0x0

    .line 262
    .local v0, "sum":I
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v1

    .line 263
    .local v1, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 264
    aget-object v3, v1, v2

    .line 265
    .local v3, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v4

    .line 266
    .local v4, "stco":Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;
    if-eqz v4, :cond_0

    .line 267
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v5

    array-length v5, v5

    mul-int/lit8 v5, v5, 0x4

    add-int/2addr v0, v5

    .line 263
    .end local v3    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .end local v4    # "stco":Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 269
    .end local v2    # "i":I
    :cond_1
    return v0
.end method

.method private flattenInt(Ljava/nio/channels/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;[Ljava/nio/channels/SeekableByteChannel;)V
    .locals 18
    .param p1, "out"    # Ljava/nio/channels/SeekableByteChannel;
    .param p2, "moov"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .param p3, "inputs"    # [Ljava/nio/channels/SeekableByteChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "mdat"

    const-wide v4, 0x100000001L

    invoke-static {v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v3

    invoke-direct {v0, v3, v1}, Lorg/jaudiotagger/audio/mp4/Flatten;->writeHeader(Lorg/jcodec/containers/mp4/boxes/Header;Ljava/nio/channels/SeekableByteChannel;)V

    .line 133
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v3

    .line 134
    .local v3, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    array-length v4, v3

    new-array v4, v4, [Lorg/jaudiotagger/audio/mp4/ChunkReader;

    .line 135
    .local v4, "readers":[Lorg/jaudiotagger/audio/mp4/ChunkReader;
    array-length v5, v3

    new-array v5, v5, [Lorg/jaudiotagger/audio/mp4/ChunkWriter;

    .line 136
    .local v5, "writers":[Lorg/jaudiotagger/audio/mp4/ChunkWriter;
    array-length v6, v3

    new-array v6, v6, [Lorg/jaudiotagger/audio/mp4/Chunk;

    .line 137
    .local v6, "head":[Lorg/jaudiotagger/audio/mp4/Chunk;
    const/4 v7, 0x0

    .local v7, "totalChunks":I
    const/4 v8, 0x0

    .local v8, "writtenChunks":I
    const/4 v9, 0x0

    .line 138
    .local v9, "lastProgress":I
    array-length v10, v3

    new-array v10, v10, [J

    .line 139
    .local v10, "off":[J
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    array-length v12, v3

    if-ge v11, v12, :cond_2

    .line 140
    aget-object v12, p3, v11

    if-nez v12, :cond_0

    .line 141
    goto :goto_1

    .line 143
    :cond_0
    new-instance v12, Lorg/jaudiotagger/audio/mp4/ChunkReader;

    aget-object v13, v3, v11

    aget-object v14, p3, v11

    invoke-direct {v12, v13, v14}, Lorg/jaudiotagger/audio/mp4/ChunkReader;-><init>(Lorg/jcodec/containers/mp4/boxes/TrakBox;Ljava/nio/channels/SeekableByteChannel;)V

    aput-object v12, v4, v11

    .line 144
    aget-object v12, v4, v11

    invoke-virtual {v12}, Lorg/jaudiotagger/audio/mp4/ChunkReader;->size()I

    move-result v12

    add-int/2addr v7, v12

    .line 146
    new-instance v12, Lorg/jaudiotagger/audio/mp4/ChunkWriter;

    aget-object v13, v3, v11

    aget-object v14, p3, v11

    invoke-direct {v12, v13, v14, v1}, Lorg/jaudiotagger/audio/mp4/ChunkWriter;-><init>(Lorg/jcodec/containers/mp4/boxes/TrakBox;Ljava/nio/channels/SeekableByteChannel;Ljava/nio/channels/SeekableByteChannel;)V

    aput-object v12, v5, v11

    .line 147
    aget-object v12, v4, v11

    invoke-virtual {v12}, Lorg/jaudiotagger/audio/mp4/ChunkReader;->next()Lorg/jaudiotagger/audio/mp4/Chunk;

    move-result-object v12

    aput-object v12, v6, v11

    .line 148
    aget-object v12, v3, v11

    invoke-virtual {v12}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isVideo()Z

    move-result v12

    if-eqz v12, :cond_1

    .line 149
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTimescale()I

    move-result v12

    mul-int/lit8 v12, v12, 0x2

    int-to-long v12, v12

    aput-wide v12, v10, v11

    .line 139
    :cond_1
    :goto_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 153
    .end local v11    # "i":I
    :cond_2
    :goto_2
    const/4 v11, -0x1

    .line 154
    .local v11, "min":I
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_3
    array-length v13, v4

    const/4 v14, -0x1

    if-ge v12, v13, :cond_6

    .line 155
    aget-object v13, v6, v12

    if-nez v13, :cond_3

    .line 156
    move/from16 v16, v7

    move/from16 v17, v8

    goto :goto_4

    .line 158
    :cond_3
    if-ne v11, v14, :cond_4

    .line 159
    move v11, v12

    move/from16 v16, v7

    move/from16 v17, v8

    goto :goto_4

    .line 161
    :cond_4
    aget-object v13, v6, v12

    invoke-virtual {v13}, Lorg/jaudiotagger/audio/mp4/Chunk;->getStartTv()J

    move-result-wide v13

    aget-object v15, v3, v12

    invoke-virtual {v15}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v15

    move/from16 v16, v7

    move/from16 v17, v8

    .end local v7    # "totalChunks":I
    .end local v8    # "writtenChunks":I
    .local v16, "totalChunks":I
    .local v17, "writtenChunks":I
    int-to-long v7, v15

    invoke-virtual {v2, v13, v14, v7, v8}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->rescale(JJ)J

    move-result-wide v7

    aget-wide v13, v10, v12

    add-long/2addr v7, v13

    .line 162
    .local v7, "iTv":J
    aget-object v13, v6, v11

    invoke-virtual {v13}, Lorg/jaudiotagger/audio/mp4/Chunk;->getStartTv()J

    move-result-wide v13

    aget-object v15, v3, v11

    invoke-virtual {v15}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v15

    int-to-long v0, v15

    invoke-virtual {v2, v13, v14, v0, v1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->rescale(JJ)J

    move-result-wide v0

    aget-wide v13, v10, v11

    add-long/2addr v0, v13

    .line 163
    .local v0, "minTv":J
    cmp-long v13, v7, v0

    if-gez v13, :cond_5

    .line 164
    move v11, v12

    .line 154
    .end local v0    # "minTv":J
    .end local v7    # "iTv":J
    :cond_5
    :goto_4
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v7, v16

    move/from16 v8, v17

    goto :goto_3

    .end local v16    # "totalChunks":I
    .end local v17    # "writtenChunks":I
    .local v7, "totalChunks":I
    .restart local v8    # "writtenChunks":I
    :cond_6
    move/from16 v16, v7

    move/from16 v17, v8

    .line 167
    .end local v7    # "totalChunks":I
    .end local v8    # "writtenChunks":I
    .end local v12    # "i":I
    .restart local v16    # "totalChunks":I
    .restart local v17    # "writtenChunks":I
    if-ne v11, v14, :cond_9

    .line 168
    nop

    .line 185
    .end local v11    # "min":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    array-length v1, v3

    if-ge v0, v1, :cond_8

    .line 186
    aget-object v1, v5, v0

    if-nez v1, :cond_7

    .line 187
    goto :goto_6

    .line 188
    :cond_7
    aget-object v1, v5, v0

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->apply()V

    .line 185
    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 190
    .end local v0    # "i":I
    :cond_8
    return-void

    .line 169
    .restart local v11    # "min":I
    :cond_9
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/jaudiotagger/audio/mp4/Flatten;->sampleProcessors:Ljava/util/Map;

    aget-object v7, v3, v11

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;

    .line 170
    .local v1, "processor":Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;
    if-eqz v1, :cond_b

    .line 171
    aget-object v7, v6, v11

    .line 172
    .local v7, "orig":Lorg/jaudiotagger/audio/mp4/Chunk;
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSize()I

    move-result v8

    if-ne v8, v14, :cond_a

    .line 173
    aget-object v8, v5, v11

    aget-object v12, v3, v11

    invoke-direct {v0, v1, v7, v12, v2}, Lorg/jaudiotagger/audio/mp4/Flatten;->processChunk(Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;Lorg/jaudiotagger/audio/mp4/Chunk;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/MovieBox;)Lorg/jaudiotagger/audio/mp4/Chunk;

    move-result-object v12

    invoke-virtual {v8, v12}, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->write(Lorg/jaudiotagger/audio/mp4/Chunk;)V

    .line 174
    add-int/lit8 v8, v17, 0x1

    .end local v17    # "writtenChunks":I
    .restart local v8    # "writtenChunks":I
    goto :goto_7

    .line 172
    .end local v8    # "writtenChunks":I
    .restart local v17    # "writtenChunks":I
    :cond_a
    move/from16 v8, v17

    .line 176
    .end local v7    # "orig":Lorg/jaudiotagger/audio/mp4/Chunk;
    .end local v17    # "writtenChunks":I
    .restart local v8    # "writtenChunks":I
    :goto_7
    goto :goto_8

    .line 177
    .end local v8    # "writtenChunks":I
    .restart local v17    # "writtenChunks":I
    :cond_b
    aget-object v7, v5, v11

    aget-object v8, v6, v11

    invoke-virtual {v7, v8}, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->write(Lorg/jaudiotagger/audio/mp4/Chunk;)V

    .line 178
    add-int/lit8 v8, v17, 0x1

    .line 180
    .end local v17    # "writtenChunks":I
    .restart local v8    # "writtenChunks":I
    :goto_8
    aget-object v7, v4, v11

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/mp4/ChunkReader;->next()Lorg/jaudiotagger/audio/mp4/Chunk;

    move-result-object v7

    aput-object v7, v6, v11

    .line 182
    move/from16 v7, v16

    .end local v16    # "totalChunks":I
    .local v7, "totalChunks":I
    invoke-direct {v0, v7, v8, v9}, Lorg/jaudiotagger/audio/mp4/Flatten;->calcProgress(III)I

    move-result v9

    .line 183
    .end local v1    # "processor":Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;
    .end local v11    # "min":I
    move-object/from16 v1, p1

    goto/16 :goto_2
.end method

.method private processChunk(Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;Lorg/jaudiotagger/audio/mp4/Chunk;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/MovieBox;)Lorg/jaudiotagger/audio/mp4/Chunk;
    .locals 16
    .param p1, "processor"    # Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;
    .param p2, "orig"    # Lorg/jaudiotagger/audio/mp4/Chunk;
    .param p3, "track"    # Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .param p4, "moov"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    invoke-virtual/range {p2 .. p2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->duplicate(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 194
    .local v0, "src":Ljava/nio/ByteBuffer;
    invoke-virtual/range {p2 .. p2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSizes()[I

    move-result-object v1

    .line 195
    .local v1, "sampleSizes":[I
    invoke-virtual/range {p2 .. p2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleDurs()[I

    move-result-object v2

    .line 196
    .local v2, "sampleDurs":[I
    invoke-virtual/range {p2 .. p2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleDur()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 197
    .local v3, "uneqDur":Z
    :goto_0
    new-instance v4, Ljava/util/LinkedList;

    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    .line 198
    .local v4, "modSamples":Ljava/util/List;, "Ljava/util/List<Ljava/nio/ByteBuffer;>;"
    const/4 v5, 0x0

    .line 199
    .local v5, "totalSize":I
    const/4 v6, 0x0

    .line 200
    .local v6, "totalDur":I
    const/4 v7, 0x0

    .local v7, "ss":I
    :goto_1
    array-length v8, v1

    if-ge v7, v8, :cond_2

    .line 201
    aget v8, v1, v7

    invoke-static {v0, v8}, Lorg/jaudiotagger/audio/generic/Utils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 202
    .local v8, "sample":Ljava/nio/ByteBuffer;
    if-eqz v3, :cond_1

    aget v9, v2, v7

    goto :goto_2

    :cond_1
    invoke-virtual/range {p2 .. p2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleDur()I

    move-result v9

    :goto_2
    move v15, v9

    .line 204
    .local v15, "sampleDur":I
    int-to-long v9, v6

    .line 205
    invoke-virtual/range {p2 .. p2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getStartTv()J

    move-result-wide v11

    add-long/2addr v9, v11

    long-to-double v9, v9

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v11

    int-to-double v11, v11

    div-double v11, v9, v11

    int-to-double v9, v15

    .line 206
    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v13

    int-to-double v13, v13

    div-double v13, v9, v13

    .line 204
    move-object/from16 v9, p1

    move-object v10, v8

    invoke-interface/range {v9 .. v14}, Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;->processSample(Ljava/nio/ByteBuffer;DD)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 207
    .local v9, "modSample":Ljava/nio/ByteBuffer;
    add-int/2addr v6, v15

    .line 208
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 209
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v10

    add-int/2addr v5, v10

    .line 200
    .end local v8    # "sample":Ljava/nio/ByteBuffer;
    .end local v9    # "modSample":Ljava/nio/ByteBuffer;
    .end local v15    # "sampleDur":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 211
    .end local v7    # "ss":I
    :cond_2
    new-array v7, v5, [B

    .line 212
    .local v7, "result":[B
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "total size: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 213
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    new-array v8, v8, [I

    .line 214
    .local v8, "modSizes":[I
    const/4 v9, 0x0

    .line 215
    .local v9, "ss":I
    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 216
    .local v10, "tmp":Ljava/nio/ByteBuffer;
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/nio/ByteBuffer;

    .line 217
    .local v12, "byteBuffer":Ljava/nio/ByteBuffer;
    add-int/lit8 v13, v9, 0x1

    .end local v9    # "ss":I
    .local v13, "ss":I
    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v14

    aput v14, v8, v9

    .line 218
    invoke-virtual {v10, v12}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 219
    .end local v12    # "byteBuffer":Ljava/nio/ByteBuffer;
    move v9, v13

    goto :goto_3

    .line 221
    .end local v13    # "ss":I
    .restart local v9    # "ss":I
    :cond_3
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/mp4/Chunk;->createFrom(Lorg/jaudiotagger/audio/mp4/Chunk;)Lorg/jaudiotagger/audio/mp4/Chunk;

    move-result-object v11

    .line 222
    .local v11, "mod":Lorg/jaudiotagger/audio/mp4/Chunk;
    invoke-virtual {v11, v8}, Lorg/jaudiotagger/audio/mp4/Chunk;->setSampleSizes([I)V

    .line 223
    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v12

    invoke-virtual {v11, v12}, Lorg/jaudiotagger/audio/mp4/Chunk;->setData(Ljava/nio/ByteBuffer;)V

    .line 224
    return-object v11
.end method

.method private writeHeader(Lorg/jcodec/containers/mp4/boxes/Header;Ljava/nio/channels/SeekableByteChannel;)V
    .locals 1
    .param p1, "header"    # Lorg/jcodec/containers/mp4/boxes/Header;
    .param p2, "out"    # Ljava/nio/channels/SeekableByteChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    const/16 v0, 0x10

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 229
    .local v0, "bb":Ljava/nio/ByteBuffer;
    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/Header;->write(Ljava/nio/ByteBuffer;)V

    .line 230
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 231
    invoke-interface {p2, v0}, Ljava/nio/channels/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 232
    return-void
.end method


# virtual methods
.method public addProgressListener(Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/jaudiotagger/audio/mp4/Flatten$ProgressListener;

    .line 53
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Flatten;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    return-void
.end method

.method public flatten(Lorg/jcodec/containers/mp4/MP4Util$Movie;Ljava/io/File;)V
    .locals 4
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .param p2, "video"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 290
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 291
    .local v0, "out":Ljava/nio/channels/FileChannel;
    :try_start_0
    invoke-virtual {p0, p1, v0}, Lorg/jaudiotagger/audio/mp4/Flatten;->flattenChannel(Lorg/jcodec/containers/mp4/MP4Util$Movie;Ljava/nio/channels/FileChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 292
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 293
    .end local v0    # "out":Ljava/nio/channels/FileChannel;
    :cond_0
    return-void

    .line 290
    .restart local v0    # "out":Ljava/nio/channels/FileChannel;
    :catchall_0
    move-exception v1

    .end local v0    # "out":Ljava/nio/channels/FileChannel;
    .end local p1    # "movie":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .end local p2    # "video":Ljava/io/File;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 292
    .restart local v0    # "out":Ljava/nio/channels/FileChannel;
    .restart local p1    # "movie":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .restart local p2    # "video":Ljava/io/File;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v3

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2
.end method

.method public flattenChannel(Lorg/jcodec/containers/mp4/MP4Util$Movie;Ljava/nio/channels/FileChannel;)V
    .locals 13
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .param p2, "out"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    .line 67
    .local v0, "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->isPureRefMovie()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 69
    const-wide/16 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 70
    invoke-static {p2, p1}, Lorg/jcodec/containers/mp4/MP4Util;->writeFullMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Movie;)V

    .line 72
    invoke-direct {p0, v0}, Lorg/jaudiotagger/audio/mp4/Flatten;->calcSpaceReq(Lorg/jcodec/containers/mp4/boxes/MovieBox;)I

    move-result v3

    .line 73
    .local v3, "extraSpace":I
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 74
    .local v4, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {p2, v4}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 76
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v5

    .line 77
    .local v5, "mdatOff":J
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/audio/mp4/Flatten;->getInputs(Lorg/jcodec/containers/mp4/boxes/MovieBox;)[Ljava/io/File;

    move-result-object v7

    .line 78
    .local v7, "inputFiles":[Ljava/io/File;
    array-length v8, v7

    new-array v8, v8, [Ljava/nio/channels/SeekableByteChannel;

    .line 79
    .local v8, "inputs":[Ljava/nio/channels/SeekableByteChannel;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    array-length v10, v7

    if-ge v9, v10, :cond_0

    .line 80
    new-instance v10, Ljava/io/FileInputStream;

    aget-object v11, v7, v9

    invoke-direct {v10, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v10}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v10

    aput-object v10, v8, v9

    .line 79
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 82
    .end local v9    # "i":I
    :cond_0
    invoke-direct {p0, p2, v0, v8}, Lorg/jaudiotagger/audio/mp4/Flatten;->flattenInt(Ljava/nio/channels/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;[Ljava/nio/channels/SeekableByteChannel;)V

    .line 83
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v9

    sub-long/2addr v9, v5

    .line 84
    .local v9, "mdatSize":J
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v11

    invoke-virtual {p2, v11, v12}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    .line 86
    invoke-virtual {p2, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 87
    invoke-static {p2, p1}, Lorg/jcodec/containers/mp4/MP4Util;->writeFullMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Movie;)V

    .line 89
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v11

    sub-long v11, v5, v11

    .line 90
    .local v11, "extra":J
    cmp-long v1, v11, v1

    if-ltz v1, :cond_1

    .line 92
    const-string v1, "free"

    invoke-static {v1, v11, v12}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lorg/jaudiotagger/audio/mp4/Flatten;->writeHeader(Lorg/jcodec/containers/mp4/boxes/Header;Ljava/nio/channels/SeekableByteChannel;)V

    .line 94
    invoke-virtual {p2, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 95
    const-string v1, "mdat"

    invoke-static {v1, v9, v10}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lorg/jaudiotagger/audio/mp4/Flatten;->writeHeader(Lorg/jcodec/containers/mp4/boxes/Header;Ljava/nio/channels/SeekableByteChannel;)V

    .line 96
    return-void

    .line 91
    :cond_1
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Not enough space to write the header"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 68
    .end local v3    # "extraSpace":I
    .end local v4    # "buf":Ljava/nio/ByteBuffer;
    .end local v5    # "mdatOff":J
    .end local v7    # "inputFiles":[Ljava/io/File;
    .end local v8    # "inputs":[Ljava/nio/channels/SeekableByteChannel;
    .end local v9    # "mdatSize":J
    .end local v11    # "extra":J
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "movie should be reference"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public flattenOnTop(Lorg/jcodec/containers/mp4/MP4Util$Movie;Ljava/io/File;)V
    .locals 12
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .param p2, "outF"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    .line 100
    .local v0, "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->isPureRefMovie()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 103
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 104
    .local v1, "out":Ljava/nio/channels/FileChannel;
    const-wide/16 v2, 0x0

    :try_start_0
    invoke-virtual {v1, v2, v3}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 105
    invoke-static {v1}, Lorg/jcodec/containers/mp4/MP4Util;->getRootAtoms(Ljava/nio/channels/FileChannel;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/containers/mp4/MP4Util;->getMoov(Ljava/util/List;)Lorg/jcodec/containers/mp4/MP4Util$Atom;

    move-result-object v2

    .line 106
    .local v2, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getOffset()J

    move-result-wide v3

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/Header;->headerSize()J

    move-result-wide v5

    add-long/2addr v3, v5

    const-wide/16 v5, 0x4

    sub-long/2addr v3, v5

    .line 107
    .local v3, "pos":J
    invoke-virtual {v1, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 108
    const/4 v5, 0x4

    new-array v5, v5, [B

    fill-array-data v5, :array_0

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 111
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 112
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v5

    .line 113
    .local v5, "mdatOff":J
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/audio/mp4/Flatten;->getInputs(Lorg/jcodec/containers/mp4/boxes/MovieBox;)[Ljava/io/File;

    move-result-object v7

    .line 114
    .local v7, "inputFiles":[Ljava/io/File;
    array-length v8, v7

    new-array v8, v8, [Ljava/nio/channels/SeekableByteChannel;

    .line 115
    .local v8, "inputs":[Ljava/nio/channels/SeekableByteChannel;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    array-length v10, v7

    if-ge v9, v10, :cond_1

    .line 116
    aget-object v10, v7, v9

    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 117
    new-instance v10, Ljava/io/FileInputStream;

    aget-object v11, v7, v9

    invoke-direct {v10, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v10}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v10

    aput-object v10, v8, v9

    .line 115
    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 120
    .end local v9    # "i":I
    :cond_1
    invoke-direct {p0, v1, v0, v8}, Lorg/jaudiotagger/audio/mp4/Flatten;->flattenInt(Ljava/nio/channels/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;[Ljava/nio/channels/SeekableByteChannel;)V

    .line 121
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v9

    sub-long/2addr v9, v5

    .line 123
    .local v9, "mdatSize":J
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v11

    invoke-static {v1, v11}, Lorg/jcodec/containers/mp4/MP4Util;->writeMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    .line 125
    invoke-virtual {v1, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 126
    const-string v11, "mdat"

    invoke-static {v11, v9, v10}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v11

    invoke-direct {p0, v11, v1}, Lorg/jaudiotagger/audio/mp4/Flatten;->writeHeader(Lorg/jcodec/containers/mp4/boxes/Header;Ljava/nio/channels/SeekableByteChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    .end local v2    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .end local v3    # "pos":J
    .end local v5    # "mdatOff":J
    .end local v7    # "inputFiles":[Ljava/io/File;
    .end local v8    # "inputs":[Ljava/nio/channels/SeekableByteChannel;
    .end local v9    # "mdatSize":J
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V

    .line 128
    .end local v1    # "out":Ljava/nio/channels/FileChannel;
    :cond_2
    return-void

    .line 103
    .restart local v1    # "out":Ljava/nio/channels/FileChannel;
    :catchall_0
    move-exception v2

    .end local v0    # "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .end local v1    # "out":Ljava/nio/channels/FileChannel;
    .end local p1    # "movie":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .end local p2    # "outF":Ljava/io/File;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 127
    .restart local v0    # "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .restart local v1    # "out":Ljava/nio/channels/FileChannel;
    .restart local p1    # "movie":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .restart local p2    # "outF":Ljava/io/File;
    :catchall_1
    move-exception v3

    if-eqz v1, :cond_3

    :try_start_2
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v4

    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v3

    .line 101
    .end local v1    # "out":Ljava/nio/channels/FileChannel;
    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "movie should be reference"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :array_0
    .array-data 1
        0x66t
        0x72t
        0x65t
        0x65t
    .end array-data
.end method

.method protected getInputs(Lorg/jcodec/containers/mp4/boxes/MovieBox;)[Ljava/io/File;
    .locals 7
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v0

    .line 246
    .local v0, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    array-length v1, v0

    new-array v1, v1, [Ljava/io/File;

    .line 247
    .local v1, "result":[Ljava/io/File;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    .line 248
    aget-object v3, v0, v2

    const-class v4, Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    const-string v5, "mdia.minf.dinf.dref"

    invoke-static {v5}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    .line 249
    .local v3, "drefs":Lorg/jcodec/containers/mp4/boxes/DataRefBox;
    if-eqz v3, :cond_1

    .line 252
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->getBoxes()Ljava/util/List;

    move-result-object v4

    .line 253
    .local v4, "entries":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    .line 255
    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jcodec/containers/mp4/boxes/Box;

    invoke-virtual {p0, v5}, Lorg/jaudiotagger/audio/mp4/Flatten;->resolveDataRef(Lorg/jcodec/containers/mp4/boxes/Box;)Ljava/io/File;

    move-result-object v5

    aput-object v5, v1, v2

    .line 247
    .end local v3    # "drefs":Lorg/jcodec/containers/mp4/boxes/DataRefBox;
    .end local v4    # "entries":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 254
    .restart local v3    # "drefs":Lorg/jcodec/containers/mp4/boxes/DataRefBox;
    .restart local v4    # "entries":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    :cond_0
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v6, "Concat tracks not supported"

    invoke-direct {v5, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 250
    .end local v4    # "entries":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    :cond_1
    new-instance v4, Ljava/lang/RuntimeException;

    const-string v5, "No data references"

    invoke-direct {v4, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 257
    .end local v2    # "i":I
    .end local v3    # "drefs":Lorg/jcodec/containers/mp4/boxes/DataRefBox;
    :cond_2
    return-object v1
.end method

.method public resolveDataRef(Lorg/jcodec/containers/mp4/boxes/Box;)Ljava/io/File;
    .locals 3
    .param p1, "box"    # Lorg/jcodec/containers/mp4/boxes/Box;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 273
    instance-of v0, p1, Lorg/jcodec/containers/mp4/boxes/UrlBox;

    if-eqz v0, :cond_1

    .line 274
    move-object v0, p1

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/UrlBox;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/UrlBox;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 275
    .local v0, "url":Ljava/lang/String;
    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 277
    new-instance v1, Ljava/io/File;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 276
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Only file:// urls are supported in data reference"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 278
    .end local v0    # "url":Ljava/lang/String;
    :cond_1
    instance-of v0, p1, Lorg/jcodec/containers/mp4/boxes/AliasBox;

    if-eqz v0, :cond_3

    .line 279
    move-object v0, p1

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/AliasBox;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/AliasBox;->getUnixPath()Ljava/lang/String;

    move-result-object v0

    .line 280
    .local v0, "uxPath":Ljava/lang/String;
    if-eqz v0, :cond_2

    .line 282
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 281
    :cond_2
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Could not resolve alias"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 284
    .end local v0    # "uxPath":Ljava/lang/String;
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/Box;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dataref type is not supported"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setSampleProcessor(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;)Z
    .locals 1
    .param p1, "trak"    # Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .param p2, "processor"    # Lorg/jaudiotagger/audio/mp4/Flatten$SampleProcessor;

    .line 58
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsz()Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v0

    if-eqz v0, :cond_0

    .line 59
    const/4 v0, 0x0

    return v0

    .line 60
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Flatten;->sampleProcessors:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    const/4 v0, 0x1

    return v0
.end method
