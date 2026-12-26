.class public Lorg/jaudiotagger/audio/real/RealFileReader;
.super Lorg/jaudiotagger/audio/generic/AudioFileReader;
.source "RealFileReader.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AudioFileReader;-><init>()V

    return-void
.end method

.method private findContChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;
    .locals 4
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;
        }
    .end annotation

    .line 52
    invoke-static {p1}, Lorg/jaudiotagger/audio/real/RealChunk;->readChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v0

    .line 53
    .local v0, "rmf":Lorg/jaudiotagger/audio/real/RealChunk;
    invoke-static {p1}, Lorg/jaudiotagger/audio/real/RealChunk;->readChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v1

    .line 54
    .local v1, "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    invoke-static {p1}, Lorg/jaudiotagger/audio/real/RealChunk;->readChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v2

    .line 55
    .local v2, "rv":Lorg/jaudiotagger/audio/real/RealChunk;
    :goto_0
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/real/RealChunk;->isCONT()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {p1}, Lorg/jaudiotagger/audio/real/RealChunk;->readChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v2

    goto :goto_0

    .line 56
    :cond_0
    return-object v2
.end method

.method private findPropChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;
    .locals 2
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;
        }
    .end annotation

    .line 46
    invoke-static {p1}, Lorg/jaudiotagger/audio/real/RealChunk;->readChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v0

    .line 47
    .local v0, "rmf":Lorg/jaudiotagger/audio/real/RealChunk;
    invoke-static {p1}, Lorg/jaudiotagger/audio/real/RealChunk;->readChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v1

    .line 48
    .local v1, "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    return-object v1
.end method


# virtual methods
.method protected getEncodingInfo(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    .locals 25
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    new-instance v0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;-><init>()V

    .line 23
    .local v0, "rv":Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    invoke-direct/range {p0 .. p1}, Lorg/jaudiotagger/audio/real/RealFileReader;->findPropChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v1

    .line 24
    .local v1, "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/real/RealChunk;->getDataInputStream()Ljava/io/DataInputStream;

    move-result-object v2

    .line 25
    .local v2, "dis":Ljava/io/DataInputStream;
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint16(Ljava/io/DataInput;)I

    move-result v3

    .line 26
    .local v3, "objVersion":I
    if-nez v3, :cond_1

    .line 27
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    .line 28
    .local v4, "maxBitRate":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v8

    div-long/2addr v8, v6

    .line 29
    .local v8, "avgBitRate":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v6

    .line 30
    .local v6, "maxPacketSize":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v10

    .line 31
    .local v10, "avgPacketSize":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v12

    .line 32
    .local v12, "packetCnt":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v14

    long-to-int v14, v14

    div-int/lit16 v14, v14, 0x3e8

    .line 33
    .local v14, "duration":I
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v15

    .line 34
    .local v15, "preroll":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v17

    .line 35
    .local v17, "indexOffset":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint32(Ljava/io/DataInput;)J

    move-result-wide v19

    .line 36
    .local v19, "dataOffset":J
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint16(Ljava/io/DataInput;)I

    move-result v21

    .line 37
    .local v21, "numStreams":I
    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->readUint16(Ljava/io/DataInput;)I

    move-result v22

    .line 38
    .local v22, "flags":I
    move-object/from16 v23, v1

    .end local v1    # "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    .local v23, "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    long-to-int v1, v8

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitRate(I)V

    .line 39
    move-object/from16 v24, v2

    .end local v2    # "dis":Ljava/io/DataInputStream;
    .local v24, "dis":Ljava/io/DataInputStream;
    int-to-double v1, v14

    invoke-virtual {v0, v1, v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setPreciseLength(D)V

    .line 40
    cmp-long v1, v4, v8

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setVariableBitRate(Z)V

    goto :goto_1

    .line 26
    .end local v4    # "maxBitRate":J
    .end local v6    # "maxPacketSize":J
    .end local v8    # "avgBitRate":J
    .end local v10    # "avgPacketSize":J
    .end local v12    # "packetCnt":J
    .end local v14    # "duration":I
    .end local v15    # "preroll":J
    .end local v17    # "indexOffset":J
    .end local v19    # "dataOffset":J
    .end local v21    # "numStreams":I
    .end local v22    # "flags":I
    .end local v23    # "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    .end local v24    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    .restart local v2    # "dis":Ljava/io/DataInputStream;
    :cond_1
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    .line 42
    .end local v1    # "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    .end local v2    # "dis":Ljava/io/DataInputStream;
    .restart local v23    # "prop":Lorg/jaudiotagger/audio/real/RealChunk;
    .restart local v24    # "dis":Ljava/io/DataInputStream;
    :goto_1
    return-object v0
.end method

.method protected getTag(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/tag/Tag;
    .locals 12
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-direct {p0, p1}, Lorg/jaudiotagger/audio/real/RealFileReader;->findContChunk(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/real/RealChunk;

    move-result-object v0

    .line 62
    .local v0, "cont":Lorg/jaudiotagger/audio/real/RealChunk;
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/real/RealChunk;->getDataInputStream()Ljava/io/DataInputStream;

    move-result-object v1

    .line 63
    .local v1, "dis":Ljava/io/DataInputStream;
    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->readUint16(Ljava/io/DataInput;)I

    move-result v2

    invoke-static {v1, v2}, Lorg/jaudiotagger/audio/generic/Utils;->readString(Ljava/io/DataInput;I)Ljava/lang/String;

    move-result-object v2

    .line 64
    .local v2, "title":Ljava/lang/String;
    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->readUint16(Ljava/io/DataInput;)I

    move-result v3

    invoke-static {v1, v3}, Lorg/jaudiotagger/audio/generic/Utils;->readString(Ljava/io/DataInput;I)Ljava/lang/String;

    move-result-object v3

    .line 65
    .local v3, "author":Ljava/lang/String;
    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->readUint16(Ljava/io/DataInput;)I

    move-result v4

    invoke-static {v1, v4}, Lorg/jaudiotagger/audio/generic/Utils;->readString(Ljava/io/DataInput;I)Ljava/lang/String;

    move-result-object v4

    .line 66
    .local v4, "copyright":Ljava/lang/String;
    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->readUint16(Ljava/io/DataInput;)I

    move-result v5

    invoke-static {v1, v5}, Lorg/jaudiotagger/audio/generic/Utils;->readString(Ljava/io/DataInput;I)Ljava/lang/String;

    move-result-object v5

    .line 67
    .local v5, "comment":Ljava/lang/String;
    new-instance v6, Lorg/jaudiotagger/audio/real/RealTag;

    invoke-direct {v6}, Lorg/jaudiotagger/audio/real/RealTag;-><init>()V

    .line 71
    .local v6, "rv":Lorg/jaudiotagger/audio/real/RealTag;
    :try_start_0
    sget-object v7, Lorg/jaudiotagger/tag/FieldKey;->TITLE:Lorg/jaudiotagger/tag/FieldKey;

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_0

    move-object v10, v3

    goto :goto_0

    :cond_0
    move-object v10, v2

    :goto_0
    const/4 v11, 0x0

    aput-object v10, v9, v11

    invoke-virtual {v6, v7, v9}, Lorg/jaudiotagger/audio/real/RealTag;->addField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .line 72
    sget-object v7, Lorg/jaudiotagger/tag/FieldKey;->ARTIST:Lorg/jaudiotagger/tag/FieldKey;

    new-array v9, v8, [Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_1

    move-object v10, v4

    goto :goto_1

    :cond_1
    move-object v10, v3

    :goto_1
    aput-object v10, v9, v11

    invoke-virtual {v6, v7, v9}, Lorg/jaudiotagger/audio/real/RealTag;->addField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V

    .line 73
    sget-object v7, Lorg/jaudiotagger/tag/FieldKey;->COMMENT:Lorg/jaudiotagger/tag/FieldKey;

    new-array v8, v8, [Ljava/lang/String;

    aput-object v5, v8, v11

    invoke-virtual {v6, v7, v8}, Lorg/jaudiotagger/audio/real/RealTag;->addField(Lorg/jaudiotagger/tag/FieldKey;[Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/jaudiotagger/tag/FieldDataInvalidException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    nop

    .line 77
    return-object v6

    .line 74
    :catch_0
    move-exception v7

    .line 75
    .local v7, "fdie":Lorg/jaudiotagger/tag/FieldDataInvalidException;
    new-instance v8, Ljava/lang/RuntimeException;

    invoke-direct {v8, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v8
.end method
