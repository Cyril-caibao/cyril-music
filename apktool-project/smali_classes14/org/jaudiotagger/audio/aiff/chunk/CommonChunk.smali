.class public Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "CommonChunk.java"


# instance fields
.field private aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/audio/iff/ChunkHeader;Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;)V
    .locals 0
    .param p1, "hdr"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p2, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p3, "aiffAudioHeader"    # Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    .line 26
    invoke-direct {p0, p2, p1}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 27
    iput-object p3, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    .line 28
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v0

    .line 35
    .local v0, "numChannels":I
    iget-object v1, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    int-to-long v1, v1

    .line 36
    .local v1, "numSamples":J
    iget-object v3, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    invoke-static {v3}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v3

    .line 37
    .local v3, "bitsPerSample":I
    iget-object v4, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lorg/jaudiotagger/audio/aiff/AiffUtil;->read80BitDouble(Ljava/nio/ByteBuffer;)D

    move-result-wide v4

    .line 41
    .local v4, "sampleRate":D
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->getFileType()Lorg/jaudiotagger/audio/aiff/AiffType;

    move-result-object v6

    sget-object v7, Lorg/jaudiotagger/audio/aiff/AiffType;->AIFC:Lorg/jaudiotagger/audio/aiff/AiffType;

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v6, v7, :cond_5

    .line 44
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    if-nez v6, :cond_0

    .line 45
    return v9

    .line 47
    :cond_0
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-static {v6}, Lorg/jaudiotagger/audio/generic/Utils;->readFourBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v6

    .line 48
    .local v6, "compressionType":Ljava/lang/String;
    sget-object v7, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->SOWT:Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->getCode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 49
    iget-object v7, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    sget-object v10, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader$Endian;->LITTLE_ENDIAN:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader$Endian;

    invoke-virtual {v7, v10}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setEndian(Lorg/jaudiotagger/audio/aiff/AiffAudioHeader$Endian;)V

    .line 51
    :cond_1
    iget-object v7, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-static {v7}, Lorg/jaudiotagger/audio/generic/Utils;->readPascalString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v7

    .line 54
    .local v7, "compressionName":Ljava/lang/String;
    if-eqz v6, :cond_6

    .line 56
    invoke-static {v6}, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->getByCode(Ljava/lang/String;)Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;

    move-result-object v10

    .line 57
    .local v10, "act":Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;
    if-eqz v10, :cond_2

    .line 58
    invoke-virtual {v10}, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->getCompression()Ljava/lang/String;

    move-result-object v7

    .line 59
    iget-object v11, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v10}, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->isLossless()Z

    move-result v12

    invoke-virtual {v11, v12}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setLossless(Z)V

    .line 61
    sget-object v11, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->NONE:Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;

    if-ne v10, v11, :cond_3

    .line 62
    iget-object v11, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v11, v9}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setVariableBitRate(Z)V

    goto :goto_0

    .line 66
    :cond_2
    iget-object v11, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v11, v9}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setLossless(Z)V

    .line 69
    :cond_3
    :goto_0
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 70
    iget-object v9, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v9, v6}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setEncodingType(Ljava/lang/String;)V

    goto :goto_1

    .line 72
    :cond_4
    iget-object v9, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v9, v7}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 74
    .end local v10    # "act":Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;
    :goto_1
    goto :goto_2

    .line 78
    .end local v6    # "compressionType":Ljava/lang/String;
    .end local v7    # "compressionName":Ljava/lang/String;
    :cond_5
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v6, v8}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setLossless(Z)V

    .line 79
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    sget-object v7, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->NONE:Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/aiff/chunk/AiffCompressionType;->getCompression()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 81
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v6, v9}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setVariableBitRate(Z)V

    .line 84
    :cond_6
    :goto_2
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v6, v3}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setBitsPerSample(I)V

    .line 85
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    double-to-int v7, v4

    invoke-virtual {v6, v7}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setSamplingRate(I)V

    .line 86
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v6, v0}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setChannelNumber(I)V

    .line 87
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    long-to-double v9, v1

    div-double/2addr v9, v4

    invoke-virtual {v6, v9, v10}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setPreciseLength(D)V

    .line 88
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommonChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setNoOfSamples(Ljava/lang/Long;)V

    .line 89
    return v8
.end method
