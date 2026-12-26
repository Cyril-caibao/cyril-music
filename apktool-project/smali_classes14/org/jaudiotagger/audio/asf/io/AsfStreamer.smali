.class public Lorg/jaudiotagger/audio/asf/io/AsfStreamer;
.super Ljava/lang/Object;
.source "AsfStreamer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private copyChunk(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "source"    # Ljava/io/InputStream;
    .param p3, "destination"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v0

    .line 33
    .local v0, "chunkSize":J
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/asf/data/GUID;->getBytes()[B

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/OutputStream;->write([B)V

    .line 34
    invoke-static {v0, v1, p3}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT64(JLjava/io/OutputStream;)V

    .line 35
    const-wide/16 v2, 0x18

    sub-long v2, v0, v2

    invoke-static {p2, p3, v2, v3}, Lorg/jaudiotagger/audio/asf/util/Utils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;J)V

    .line 36
    return-void
.end method

.method private modifyFileHeader(Ljava/io/InputStream;Ljava/io/OutputStream;J)V
    .locals 6
    .param p1, "source"    # Ljava/io/InputStream;
    .param p2, "destination"    # Ljava/io/OutputStream;
    .param p3, "fileSizeDiff"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_FILE:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/asf/data/GUID;->getBytes()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 161
    invoke-static {p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v0

    .line 162
    .local v0, "chunkSize":J
    invoke-static {v0, v1, p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT64(JLjava/io/OutputStream;)V

    .line 163
    invoke-static {p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/asf/data/GUID;->getBytes()[B

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/OutputStream;->write([B)V

    .line 164
    invoke-static {p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v2

    .line 165
    .local v2, "fileSize":J
    add-long v4, v2, p3

    invoke-static {v4, v5, p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT64(JLjava/io/OutputStream;)V

    .line 166
    const-wide/16 v4, 0x30

    sub-long v4, v0, v4

    invoke-static {p1, p2, v4, v5}, Lorg/jaudiotagger/audio/asf/util/Utils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;J)V

    .line 167
    return-void
.end method


# virtual methods
.method public createModifiedCopy(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/util/List;)V
    .locals 27
    .param p1, "source"    # Ljava/io/InputStream;
    .param p2, "dest"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/io/OutputStream;",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/audio/asf/io/ChunkModifier;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    .local p3, "modifiers":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/io/ChunkModifier;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 52
    .local v4, "modders":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/io/ChunkModifier;>;"
    if-eqz v3, :cond_0

    .line 53
    invoke-interface {v4, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 56
    :cond_0
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v5

    .line 57
    .local v5, "readGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    sget-object v6, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_HEADER:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v6, v5}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 59
    const-wide/16 v6, 0x0

    .line 60
    .local v6, "totalDiff":J
    const-wide/16 v8, 0x0

    .line 63
    .local v8, "chunkDiff":J
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v10

    .line 64
    .local v10, "headerSize":J
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v12

    .line 65
    .local v12, "chunkCount":J
    const/4 v14, 0x2

    new-array v14, v14, [B

    .line 66
    .local v14, "reserved":[B
    invoke-virtual/range {p1 .. p1}, Ljava/io/InputStream;->read()I

    move-result v15

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    const/16 v16, 0x0

    aput-byte v15, v14, v16

    .line 67
    invoke-virtual/range {p1 .. p1}, Ljava/io/InputStream;->read()I

    move-result v15

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    const/16 v16, 0x1

    aput-byte v15, v14, v16

    .line 74
    new-instance v15, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v15}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 77
    .local v15, "bos":Ljava/io/ByteArrayOutputStream;
    const/16 v16, 0x0

    .line 80
    .local v16, "fileHeader":[B
    const-wide/16 v17, 0x0

    move-object/from16 v3, v16

    .end local v16    # "fileHeader":[B
    .local v3, "fileHeader":[B
    .local v17, "i":J
    :goto_0
    cmp-long v16, v17, v12

    if-gez v16, :cond_5

    .line 82
    move-wide/from16 v19, v6

    .end local v6    # "totalDiff":J
    .local v19, "totalDiff":J
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v6

    .line 84
    .local v6, "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    sget-object v7, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_FILE:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v7, v6}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 85
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 86
    .local v7, "tmp":Ljava/io/ByteArrayOutputStream;
    move-wide/from16 v21, v8

    .end local v8    # "chunkDiff":J
    .local v21, "chunkDiff":J
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v8

    .line 87
    .local v8, "size":J
    invoke-static {v8, v9, v7}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT64(JLjava/io/OutputStream;)V

    .line 88
    const-wide/16 v23, 0x18

    move-wide/from16 v25, v12

    .end local v12    # "chunkCount":J
    .local v25, "chunkCount":J
    sub-long v12, v8, v23

    invoke-static {v1, v7, v12, v13}, Lorg/jaudiotagger/audio/asf/util/Utils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;J)V

    .line 89
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    .line 90
    .end local v7    # "tmp":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "size":J
    move-wide/from16 v6, v19

    move-wide/from16 v8, v21

    goto :goto_2

    .line 95
    .end local v21    # "chunkDiff":J
    .end local v25    # "chunkCount":J
    .local v8, "chunkDiff":J
    .restart local v12    # "chunkCount":J
    :cond_1
    move-wide/from16 v21, v8

    move-wide/from16 v25, v12

    .end local v8    # "chunkDiff":J
    .end local v12    # "chunkCount":J
    .restart local v21    # "chunkDiff":J
    .restart local v25    # "chunkCount":J
    const/4 v7, 0x0

    .line 96
    .local v7, "handled":Z
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_1
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_3

    if-nez v7, :cond_3

    .line 97
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;

    invoke-interface {v9, v6}, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;->isApplicable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 99
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;

    invoke-interface {v9, v6, v1, v15}, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;->modify(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    move-result-object v9

    .line 101
    .local v9, "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    invoke-virtual {v9}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getChunkCountDifference()I

    move-result v12

    int-to-long v12, v12

    add-long v21, v21, v12

    .line 102
    invoke-virtual {v9}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getByteDifference()J

    move-result-wide v12

    add-long v19, v19, v12

    .line 104
    invoke-interface {v4, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 105
    const/4 v7, 0x1

    .line 96
    .end local v9    # "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 108
    .end local v8    # "j":I
    :cond_3
    if-nez v7, :cond_4

    .line 110
    invoke-direct {v0, v6, v1, v15}, Lorg/jaudiotagger/audio/asf/io/AsfStreamer;->copyChunk(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 80
    .end local v6    # "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v7    # "handled":Z
    :cond_4
    move-wide/from16 v6, v19

    move-wide/from16 v8, v21

    .end local v19    # "totalDiff":J
    .end local v21    # "chunkDiff":J
    .local v6, "totalDiff":J
    .local v8, "chunkDiff":J
    :goto_2
    const-wide/16 v12, 0x1

    add-long v17, v17, v12

    move-wide/from16 v12, v25

    goto :goto_0

    .end local v25    # "chunkCount":J
    .restart local v12    # "chunkCount":J
    :cond_5
    move-wide/from16 v19, v6

    move-wide/from16 v21, v8

    move-wide/from16 v25, v12

    .line 115
    .end local v6    # "totalDiff":J
    .end local v8    # "chunkDiff":J
    .end local v12    # "chunkCount":J
    .end local v17    # "i":J
    .restart local v19    # "totalDiff":J
    .restart local v21    # "chunkDiff":J
    .restart local v25    # "chunkCount":J
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-wide/from16 v7, v19

    .end local v19    # "totalDiff":J
    .local v7, "totalDiff":J
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;

    .line 118
    .local v9, "curr":Lorg/jaudiotagger/audio/asf/io/ChunkModifier;
    const/4 v12, 0x0

    invoke-interface {v9, v12, v12, v15}, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;->modify(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    move-result-object v12

    .line 119
    .local v12, "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    invoke-virtual {v12}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getChunkCountDifference()I

    move-result v13

    int-to-long v0, v13

    add-long v21, v21, v0

    .line 120
    invoke-virtual {v12}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getByteDifference()J

    move-result-wide v0

    add-long/2addr v7, v0

    .line 121
    .end local v9    # "curr":Lorg/jaudiotagger/audio/asf/io/ChunkModifier;
    .end local v12    # "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_3

    .line 127
    :cond_6
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/asf/data/GUID;->getBytes()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 129
    add-long v0, v10, v7

    invoke-static {v0, v1, v2}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT64(JLjava/io/OutputStream;)V

    .line 131
    add-long v12, v25, v21

    invoke-static {v12, v13, v2}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT32(JLjava/io/OutputStream;)V

    .line 133
    invoke-virtual {v2, v14}, Ljava/io/OutputStream;->write([B)V

    .line 135
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v1, p0

    invoke-direct {v1, v0, v2, v7, v8}, Lorg/jaudiotagger/audio/asf/io/AsfStreamer;->modifyFileHeader(Ljava/io/InputStream;Ljava/io/OutputStream;J)V

    .line 137
    invoke-virtual {v15}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 139
    invoke-static/range {p1 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->flush(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 140
    .end local v3    # "fileHeader":[B
    .end local v7    # "totalDiff":J
    .end local v10    # "headerSize":J
    .end local v14    # "reserved":[B
    .end local v15    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v21    # "chunkDiff":J
    .end local v25    # "chunkCount":J
    nop

    .line 143
    return-void

    .line 141
    :cond_7
    move-object v1, v0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "No ASF header object."

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
