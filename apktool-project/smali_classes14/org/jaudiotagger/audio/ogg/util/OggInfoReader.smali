.class public Lorg/jaudiotagger/audio/ogg/util/OggInfoReader;
.super Ljava/lang/Object;
.source "OggInfoReader.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-string v0, "org.jaudiotagger.audio.ogg.atom"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/ogg/util/OggInfoReader;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private computeBitrate(IJ)I
    .locals 4
    .param p1, "length"    # I
    .param p2, "size"    # J

    .line 132
    if-nez p1, :cond_0

    .line 133
    const/4 p1, 0x1

    .line 135
    :cond_0
    sget v0, Lorg/jaudiotagger/audio/generic/Utils;->KILOBYTE_MULTIPLIER:I

    int-to-long v0, v0

    div-long v0, p2, v0

    sget v2, Lorg/jaudiotagger/audio/generic/Utils;->BITS_IN_BYTE_MULTIPLIER:I

    int-to-long v2, v2

    mul-long/2addr v0, v2

    int-to-long v2, p1

    div-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    .locals 20
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    move-object/from16 v0, p1

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    .line 42
    .local v1, "start":J
    new-instance v3, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    invoke-direct {v3}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;-><init>()V

    .line 43
    .local v3, "info":Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    sget-object v4, Lorg/jaudiotagger/audio/ogg/util/OggInfoReader;->logger:Ljava/util/logging/Logger;

    const-string v5, "Started"

    invoke-virtual {v4, v5}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 47
    sget-object v4, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    array-length v4, v4

    new-array v4, v4, [B

    .line 48
    .local v4, "b":[B
    invoke-virtual {v0, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 49
    sget-object v5, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    const-wide/16 v6, 0x0

    if-nez v5, :cond_1

    .line 50
    invoke-virtual {v0, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 51
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->isId3Tag(Ljava/io/RandomAccessFile;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 52
    invoke-virtual {v0, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 53
    sget-object v5, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 54
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    goto :goto_0

    .line 57
    :cond_0
    new-instance v5, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v6, Lorg/jaudiotagger/logging/ErrorMessage;->OGG_HEADER_CANNOT_BE_FOUND:Lorg/jaudiotagger/logging/ErrorMessage;

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v4}, Ljava/lang/String;-><init>([B)V

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 64
    :cond_1
    :goto_0
    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 65
    const-wide/16 v8, -0x1

    .line 66
    .local v8, "pcmSamplesNumber":J
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v10

    const-wide/16 v12, 0x2

    sub-long/2addr v10, v12

    invoke-virtual {v0, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 67
    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v10

    const-wide/16 v14, 0x4

    cmp-long v5, v10, v14

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-ltz v5, :cond_3

    .line 68
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->read()I

    move-result v5

    sget-object v16, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    const/4 v12, 0x3

    aget-byte v13, v16, v12

    if-ne v5, v13, :cond_2

    .line 69
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v18

    sub-long v13, v18, v14

    invoke-virtual {v0, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 70
    new-array v5, v12, [B

    .line 71
    .local v5, "ogg":[B
    invoke-virtual {v0, v5}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 72
    aget-byte v12, v5, v10

    sget-object v13, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    aget-byte v13, v13, v10

    if-ne v12, v13, :cond_2

    aget-byte v12, v5, v11

    sget-object v13, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    aget-byte v13, v13, v11

    if-ne v12, v13, :cond_2

    const/4 v12, 0x2

    aget-byte v13, v5, v12

    sget-object v14, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    aget-byte v12, v14, v12

    if-ne v13, v12, :cond_2

    .line 73
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v12

    const-wide/16 v14, 0x3

    sub-long/2addr v12, v14

    invoke-virtual {v0, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 75
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v12

    .line 76
    .local v12, "oldPos":J
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v14

    const-wide/16 v16, 0x1a

    add-long v14, v14, v16

    invoke-virtual {v0, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 77
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->readByte()B

    move-result v14

    and-int/lit16 v14, v14, 0xff

    .line 78
    .local v14, "pageSegments":I
    invoke-virtual {v0, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 80
    add-int/lit8 v15, v14, 0x1b

    new-array v4, v15, [B

    .line 81
    invoke-virtual {v0, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 83
    new-instance v15, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    invoke-direct {v15, v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;-><init>([B)V

    .line 84
    .local v15, "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v0, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 85
    invoke-virtual {v15}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getAbsoluteGranulePosition()J

    move-result-wide v8

    .line 86
    goto :goto_2

    .line 89
    .end local v5    # "ogg":[B
    .end local v12    # "oldPos":J
    .end local v14    # "pageSegments":I
    .end local v15    # "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    :cond_2
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v10

    const-wide/16 v12, 0x2

    sub-long/2addr v10, v12

    invoke-virtual {v0, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    goto :goto_1

    .line 92
    :cond_3
    :goto_2
    const-wide/16 v5, -0x1

    cmp-long v5, v8, v5

    if-eqz v5, :cond_6

    .line 98
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v5

    .line 99
    .local v5, "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v6

    new-array v6, v6, [B

    .line 101
    .local v6, "vorbisData":[B
    invoke-virtual {v0, v6}, Ljava/io/RandomAccessFile;->read([B)I

    .line 102
    new-instance v7, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;

    invoke-direct {v7, v6}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;-><init>([B)V

    .line 105
    .local v7, "vorbisIdentificationHeader":Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;
    long-to-float v12, v8

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getSamplingRate()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v12, v13

    float-to-double v12, v12

    invoke-virtual {v3, v12, v13}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setPreciseLength(D)V

    .line 106
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getChannelNumber()I

    move-result v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setChannelNumber(I)V

    .line 107
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getSamplingRate()I

    move-result v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setSamplingRate(I)V

    .line 108
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getEncodingType()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 111
    const/16 v12, 0x10

    invoke-virtual {v3, v12}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitsPerSample(I)V

    .line 114
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getNominalBitrate()I

    move-result v12

    if-eqz v12, :cond_4

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getMaxBitrate()I

    move-result v12

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getNominalBitrate()I

    move-result v13

    if-ne v12, v13, :cond_4

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getMinBitrate()I

    move-result v12

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getNominalBitrate()I

    move-result v13

    if-ne v12, v13, :cond_4

    .line 116
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getNominalBitrate()I

    move-result v11

    div-int/lit16 v11, v11, 0x3e8

    invoke-virtual {v3, v11}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitRate(I)V

    .line 117
    invoke-virtual {v3, v10}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setVariableBitRate(Z)V

    move-object/from16 v14, p0

    goto :goto_3

    .line 118
    :cond_4
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getNominalBitrate()I

    move-result v10

    if-eqz v10, :cond_5

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getMaxBitrate()I

    move-result v10

    if-nez v10, :cond_5

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getMinBitrate()I

    move-result v10

    if-nez v10, :cond_5

    .line 120
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;->getNominalBitrate()I

    move-result v10

    div-int/lit16 v10, v10, 0x3e8

    invoke-virtual {v3, v10}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitRate(I)V

    .line 121
    invoke-virtual {v3, v11}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setVariableBitRate(Z)V

    move-object/from16 v14, p0

    goto :goto_3

    .line 124
    :cond_5
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->getTrackLength()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v12

    move-object/from16 v14, p0

    invoke-direct {v14, v10, v12, v13}, Lorg/jaudiotagger/audio/ogg/util/OggInfoReader;->computeBitrate(IJ)I

    move-result v10

    invoke-virtual {v3, v10}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setBitRate(I)V

    .line 125
    invoke-virtual {v3, v11}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setVariableBitRate(Z)V

    .line 127
    :goto_3
    return-object v3

    .line 94
    .end local v5    # "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    .end local v6    # "vorbisData":[B
    .end local v7    # "vorbisIdentificationHeader":Lorg/jaudiotagger/audio/ogg/util/VorbisIdentificationHeader;
    :cond_6
    move-object/from16 v14, p0

    new-instance v5, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v6, Lorg/jaudiotagger/logging/ErrorMessage;->OGG_VORBIS_NO_SETUP_BLOCK:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v6}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v5
.end method
