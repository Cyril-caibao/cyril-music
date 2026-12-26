.class public Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "WavFormatChunk.java"


# static fields
.field private static final EXTENSIBLE_DATA_SIZE:I = 0x16

.field private static final EXTENSIBLE_DATA_SIZE_WE_NEED:I = 0xa

.field private static final STANDARD_DATA_SIZE:I = 0x12

.field private static final WAV_RIFF_ENCODING_PREPEND:Ljava/lang/String; = "WAV-RIFF "


# instance fields
.field private blockAlign:I

.field private channelMask:I

.field private info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

.field private isValid:Z

.field private wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;Lorg/jaudiotagger/audio/generic/GenericAudioHeader;)V
    .locals 1
    .param p1, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p2, "hdr"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p3, "info"    # Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    .line 58
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 51
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->isValid:Z

    .line 59
    iput-object p3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    .line 60
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 4

    .line 63
    iget-object v0, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v0

    .line 64
    .local v0, "subFormatCode":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/wav/WavSubFormat;->getByCode(Ljava/lang/Integer;)Lorg/jaudiotagger/audio/wav/WavSubFormat;

    move-result-object v1

    iput-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 65
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setChannelNumber(I)V

    .line 66
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setSamplingRate(I)V

    .line 67
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setByteRate(I)V

    .line 68
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->getByteRate()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sget v3, Lorg/jaudiotagger/audio/generic/Utils;->BITS_IN_BYTE_MULTIPLIER:I

    mul-int/2addr v2, v3

    sget v3, Lorg/jaudiotagger/audio/generic/Utils;->KILOBYTE_MULTIPLIER:I

    div-int/2addr v2, v3

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitRate(I)V

    .line 69
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setVariableBitRate(Z)V

    .line 70
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v1

    iput v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->blockAlign:I

    .line 71
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitsPerSample(I)V

    .line 72
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    sget-object v2, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_EXTENSIBLE:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    if-ne v1, v2, :cond_0

    .line 73
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v1

    .line 74
    .local v1, "extensibleSize":I
    const/16 v2, 0x16

    if-ne v1, v2, :cond_0

    .line 75
    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    invoke-static {v3}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitsPerSample(I)V

    .line 77
    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->channelMask:I

    .line 80
    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lorg/jaudiotagger/audio/wav/WavSubFormat;->getByCode(Ljava/lang/Integer;)Lorg/jaudiotagger/audio/wav/WavSubFormat;

    move-result-object v2

    iput-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 83
    .end local v1    # "extensibleSize":I
    :cond_0
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    if-eqz v1, :cond_2

    .line 84
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->getBitsPerSample()I

    move-result v1

    if-lez v1, :cond_1

    .line 85
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    invoke-virtual {v3}, Lorg/jaudiotagger/audio/wav/WavSubFormat;->getDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    invoke-virtual {v3}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->getBitsPerSample()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bits"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setEncodingType(Ljava/lang/String;)V

    goto :goto_0

    .line 87
    :cond_1
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->wsf:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/wav/WavSubFormat;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setEncodingType(Ljava/lang/String;)V

    goto :goto_0

    .line 90
    :cond_2
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown Sub Format Code:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lorg/jaudiotagger/logging/Hex;->asHex(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 92
    :goto_0
    const/4 v1, 0x1

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 97
    const-string v0, "RIFF-WAVE Header:\n"

    .line 98
    .local v0, "out":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "Is valid?: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFormatChunk;->isValid:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 99
    return-object v0
.end method
