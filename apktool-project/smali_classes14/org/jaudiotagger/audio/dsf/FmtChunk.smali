.class public Lorg/jaudiotagger/audio/dsf/FmtChunk;
.super Ljava/lang/Object;
.source "FmtChunk.java"


# static fields
.field public static final FMT_CHUNK_MIN_DATA_SIZE_:I = 0x28

.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private chunkSizeLength:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-string v0, "org.jaudiotagger.audio.dsf.FmtChunk"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/dsf/FmtChunk;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method private constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "dataBuffer"    # Ljava/nio/ByteBuffer;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jaudiotagger/audio/dsf/FmtChunk;->chunkSizeLength:J

    .line 36
    return-void
.end method

.method private readAudioInfo(Lorg/jaudiotagger/audio/dsf/DsdChunk;Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    .locals 15
    .param p1, "dsd"    # Lorg/jaudiotagger/audio/dsf/DsdChunk;
    .param p2, "audioInfoChunk"    # Ljava/nio/ByteBuffer;

    .line 52
    new-instance v0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;-><init>()V

    .line 53
    .local v0, "audioHeader":Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    const/16 v2, 0x28

    if-ge v1, v2, :cond_0

    .line 54
    sget-object v1, Lorg/jaudiotagger/audio/dsf/FmtChunk;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v3, "Not enough bytes supplied for Generic audio header. Returning an empty one."

    invoke-virtual {v1, v2, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 55
    return-object v0

    .line 58
    :cond_0
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    move-object/from16 v2, p2

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 59
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 60
    .local v1, "version":I
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 61
    .local v3, "formatId":I
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 62
    .local v4, "channelType":I
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    .line 63
    .local v5, "channelNumber":I
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    .line 64
    .local v6, "samplingFreqency":I
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    .line 65
    .local v7, "bitsPerSample":I
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v8

    .line 66
    .local v8, "sampleCount":J
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v10

    .line 68
    .local v10, "blocksPerSample":I
    const-string v11, "DSF"

    invoke-virtual {v0, v11}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 69
    mul-int v11, v7, v6

    mul-int/2addr v11, v5

    invoke-virtual {v0, v11}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitRate(I)V

    .line 70
    invoke-virtual {v0, v7}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitsPerSample(I)V

    .line 71
    invoke-virtual {v0, v5}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setChannelNumber(I)V

    .line 72
    invoke-virtual {v0, v6}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setSamplingRate(I)V

    .line 73
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v0, v11}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setNoOfSamples(Ljava/lang/Long;)V

    .line 74
    long-to-float v11, v8

    int-to-float v12, v6

    div-float/2addr v11, v12

    float-to-double v11, v11

    invoke-virtual {v0, v11, v12}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setPreciseLength(D)V

    .line 75
    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setVariableBitRate(Z)V

    .line 76
    sget-object v11, Lorg/jaudiotagger/audio/dsf/FmtChunk;->logger:Ljava/util/logging/Logger;

    sget-object v12, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Created audio header: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 77
    return-object v0
.end method

.method public static readChunkHeader(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/dsf/FmtChunk;
    .locals 2
    .param p0, "dataBuffer"    # Ljava/nio/ByteBuffer;

    .line 27
    invoke-static {p0}, Lorg/jaudiotagger/audio/generic/Utils;->readFourBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    .line 28
    .local v0, "type":Ljava/lang/String;
    sget-object v1, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->FORMAT:Lorg/jaudiotagger/audio/dsf/DsfChunkType;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 29
    new-instance v1, Lorg/jaudiotagger/audio/dsf/FmtChunk;

    invoke-direct {v1, p0}, Lorg/jaudiotagger/audio/dsf/FmtChunk;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v1

    .line 31
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public readChunkData(Lorg/jaudiotagger/audio/dsf/DsdChunk;Ljava/nio/channels/FileChannel;)Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    .locals 4
    .param p1, "dsd"    # Lorg/jaudiotagger/audio/dsf/DsdChunk;
    .param p2, "fc"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-wide v0, p0, Lorg/jaudiotagger/audio/dsf/FmtChunk;->chunkSizeLength:J

    sget v2, Lorg/jaudiotagger/audio/iff/IffHeaderChunk;->SIGNATURE_LENGTH:I

    add-int/lit8 v2, v2, 0x8

    int-to-long v2, v2

    sub-long/2addr v0, v2

    .line 40
    .local v0, "sizeExcludingChunkHeader":J
    long-to-int v2, v0

    invoke-static {p2, v2}, Lorg/jaudiotagger/audio/generic/Utils;->readFileDataIntoBufferLE(Ljava/nio/channels/FileChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 41
    .local v2, "audioData":Ljava/nio/ByteBuffer;
    invoke-direct {p0, p1, v2}, Lorg/jaudiotagger/audio/dsf/FmtChunk;->readAudioInfo(Lorg/jaudiotagger/audio/dsf/DsdChunk;Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    move-result-object v3

    return-object v3
.end method
