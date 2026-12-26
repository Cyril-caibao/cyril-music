.class public Lorg/jaudiotagger/audio/dsf/DsfFileWriter;
.super Lorg/jaudiotagger/audio/generic/AudioFileWriter2;
.source "DsfFileWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AudioFileWriter2;-><init>()V

    return-void
.end method


# virtual methods
.method public convert(Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;)Ljava/nio/ByteBuffer;
    .locals 5
    .param p1, "tag"    # Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 77
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 78
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {p1}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->getSize()I

    move-result v1

    int-to-long v1, v1

    .line 81
    .local v1, "existingTagSize":J
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 82
    invoke-static {v1, v2}, Lorg/jaudiotagger/audio/generic/Utils;->isOddLength(J)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 83
    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    .line 88
    :cond_0
    long-to-int v3, v1

    invoke-virtual {p1, v0, v3}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->write(Ljava/io/OutputStream;I)V

    .line 92
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    array-length v3, v3

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1

    .line 93
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    array-length v3, v3

    add-int/lit8 v3, v3, 0x1

    .line 94
    .local v3, "newSize":I
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v0, v4

    .line 95
    invoke-virtual {p1, v0, v3}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->write(Ljava/io/OutputStream;I)V

    .line 97
    .end local v3    # "newSize":I
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 98
    .local v3, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    return-object v3

    .line 100
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "existingTagSize":J
    .end local v3    # "buf":Ljava/nio/ByteBuffer;
    :catch_0
    move-exception v0

    .line 102
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method protected deleteTag(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V
    .locals 7
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "fc"    # Ljava/nio/channels/FileChannel;
    .param p3, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;
        }
    .end annotation

    .line 118
    :try_start_0
    sget v0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->DSD_HEADER_LENGTH:I

    invoke-static {p2, v0}, Lorg/jaudiotagger/audio/generic/Utils;->readFileDataIntoBufferLE(Ljava/nio/channels/FileChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->readChunk(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/dsf/DsdChunk;

    move-result-object v0

    .line 119
    .local v0, "dsd":Lorg/jaudiotagger/audio/dsf/DsdChunk;
    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->getMetadataOffset()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    .line 121
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->getMetadataOffset()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 122
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v5

    sub-long/2addr v1, v5

    long-to-int v1, v1

    invoke-static {p2, v1}, Lorg/jaudiotagger/audio/generic/Utils;->readFileDataIntoBufferLE(Ljava/nio/channels/FileChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/dsf/ID3Chunk;->readChunk(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/dsf/ID3Chunk;

    move-result-object v1

    .line 123
    .local v1, "id3Chunk":Lorg/jaudiotagger/audio/dsf/ID3Chunk;
    if-eqz v1, :cond_0

    .line 124
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->getMetadataOffset()J

    move-result-wide v5

    invoke-virtual {p2, v5, v6}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    .line 126
    invoke-virtual {v0, v3, v4}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->setMetadataOffset(J)V

    .line 127
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->setFileLength(J)V

    .line 128
    invoke-virtual {p2, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 129
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->write()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    .end local v0    # "dsd":Lorg/jaudiotagger/audio/dsf/DsdChunk;
    .end local v1    # "id3Chunk":Lorg/jaudiotagger/audio/dsf/ID3Chunk;
    :cond_0
    nop

    .line 138
    return-void

    .line 135
    :catch_0
    move-exception v0

    .line 136
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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
.end method

.method protected writeTag(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V
    .locals 7
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "fc"    # Ljava/nio/channels/FileChannel;
    .param p3, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;
        }
    .end annotation

    .line 39
    :try_start_0
    sget v0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->DSD_HEADER_LENGTH:I

    invoke-static {p2, v0}, Lorg/jaudiotagger/audio/generic/Utils;->readFileDataIntoBufferLE(Ljava/nio/channels/FileChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->readChunk(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/dsf/DsdChunk;

    move-result-object v0

    .line 40
    .local v0, "dsd":Lorg/jaudiotagger/audio/dsf/DsdChunk;
    if-eqz v0, :cond_2

    .line 41
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->getMetadataOffset()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 42
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->getMetadataOffset()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 43
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {p2, v1}, Lorg/jaudiotagger/audio/generic/Utils;->readFileDataIntoBufferLE(Ljava/nio/channels/FileChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/dsf/ID3Chunk;->readChunk(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/dsf/ID3Chunk;

    move-result-object v1

    .line 44
    .local v1, "id3Chunk":Lorg/jaudiotagger/audio/dsf/ID3Chunk;
    if-eqz v1, :cond_0

    .line 46
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->getMetadataOffset()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 47
    move-object v2, p1

    check-cast v2, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/audio/dsf/DsfFileWriter;->convert(Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 48
    .local v2, "bb":Ljava/nio/ByteBuffer;
    invoke-virtual {p2, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 49
    nop

    .line 52
    .end local v1    # "id3Chunk":Lorg/jaudiotagger/audio/dsf/ID3Chunk;
    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    goto :goto_0

    .line 50
    .restart local v1    # "id3Chunk":Lorg/jaudiotagger/audio/dsf/ID3Chunk;
    :cond_0
    new-instance v2, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "Could not find existing ID3v2 Tag"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;-><init>(Ljava/lang/String;)V

    .end local p1    # "tag":Lorg/jaudiotagger/tag/Tag;
    .end local p2    # "fc":Ljava/nio/channels/FileChannel;
    .end local p3    # "fileName":Ljava/lang/String;
    throw v2

    .line 54
    .end local v1    # "id3Chunk":Lorg/jaudiotagger/audio/dsf/ID3Chunk;
    .restart local p1    # "tag":Lorg/jaudiotagger/tag/Tag;
    .restart local p2    # "fc":Ljava/nio/channels/FileChannel;
    .restart local p3    # "fileName":Ljava/lang/String;
    :cond_1
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 55
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->setMetadataOffset(J)V

    .line 56
    move-object v1, p1

    check-cast v1, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/audio/dsf/DsfFileWriter;->convert(Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 57
    .local v1, "bb":Ljava/nio/ByteBuffer;
    invoke-virtual {p2, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 58
    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->setFileLength(J)V

    .line 59
    invoke-virtual {p2, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 60
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;->write()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    .end local v0    # "dsd":Lorg/jaudiotagger/audio/dsf/DsdChunk;
    .end local v1    # "bb":Ljava/nio/ByteBuffer;
    :cond_2
    :goto_0
    nop

    .line 66
    return-void

    .line 63
    :catch_0
    move-exception v0

    .line 64
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jaudiotagger/audio/exceptions/CannotWriteException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
