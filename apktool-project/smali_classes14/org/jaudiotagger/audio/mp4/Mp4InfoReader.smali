.class public Lorg/jaudiotagger/audio/mp4/Mp4InfoReader;
.super Ljava/lang/Object;
.source "Mp4InfoReader.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 57
    const-string v0, "org.jaudiotagger.audio.mp4.atom"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/mp4/Mp4InfoReader;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    .locals 16
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v0

    .line 61
    .local v0, "mp4":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    new-instance v1, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;

    invoke-direct {v1}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;-><init>()V

    .line 64
    .local v1, "info":Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getFtyp()Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 67
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getFtyp()Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/FileTypeBox;->getMajorBrand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setBrand(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v2

    .line 72
    .local v2, "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    if-eqz v2, :cond_12

    .line 78
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getMovieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v3

    .line 79
    .local v3, "mvhd":Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;
    if-eqz v3, :cond_11

    .line 82
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getDuration()J

    move-result-wide v4

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getTimescale()I

    move-result v6

    int-to-long v6, v6

    div-long/2addr v4, v6

    long-to-double v4, v4

    invoke-virtual {v1, v4, v5}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setPreciseLength(D)V

    .line 85
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getAudioTracks()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_10

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getAudioTracks()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10

    .line 90
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getAudioTracks()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/TrakBox;

    .line 91
    .local v4, "trak":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    if-eqz v4, :cond_f

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v6

    if-eqz v6, :cond_f

    .line 95
    const-class v6, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    const-string v7, "mdia.mdhd"

    invoke-static {v7}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v6, v7}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    .line 96
    .local v6, "mdhd":Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;
    if-eqz v6, :cond_e

    .line 99
    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;->getTimescale()I

    move-result v7

    invoke-virtual {v1, v7}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setSamplingRate(I)V

    .line 102
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->getMinf()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v7

    if-eqz v7, :cond_d

    .line 108
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->getMinf()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v7

    const-class v8, Lorg/jcodec/containers/mp4/boxes/SoundMediaHeaderBox;

    const-string v9, "smhd"

    invoke-static {v9}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v7

    check-cast v7, Lorg/jcodec/containers/mp4/boxes/SoundMediaHeaderBox;

    .line 109
    .local v7, "smhd":Lorg/jcodec/containers/mp4/boxes/SoundMediaHeaderBox;
    if-nez v7, :cond_1

    .line 110
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->getMinf()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v5

    const-class v8, Lorg/jcodec/containers/mp4/boxes/VideoMediaHeaderBox;

    const-string v9, "vmhd"

    invoke-static {v9}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v8, v9}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v5

    check-cast v5, Lorg/jcodec/containers/mp4/boxes/VideoMediaHeaderBox;

    .line 112
    .local v5, "vmhd":Lorg/jcodec/containers/mp4/boxes/VideoMediaHeaderBox;
    if-eqz v5, :cond_0

    .line 113
    new-instance v8, Lorg/jaudiotagger/audio/exceptions/CannotReadVideoException;

    sget-object v9, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_IS_VIDEO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v9}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Lorg/jaudiotagger/audio/exceptions/CannotReadVideoException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 115
    :cond_0
    new-instance v8, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v9, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v9}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 120
    .end local v5    # "vmhd":Lorg/jcodec/containers/mp4/boxes/VideoMediaHeaderBox;
    :cond_1
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v8

    invoke-virtual {v8}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->getMinf()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v8

    invoke-virtual {v8}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->getStbl()Lorg/jcodec/containers/mp4/boxes/NodeBox;

    move-result-object v8

    .line 121
    .local v8, "stbl":Lorg/jcodec/containers/mp4/boxes/NodeBox;
    if-eqz v8, :cond_c

    .line 127
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsd()Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    move-result-object v9

    .line 128
    .local v9, "stsd":Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;
    if-eqz v9, :cond_4

    .line 130
    const-class v10, Lorg/jcodec/containers/mp4/boxes/EsdsBox;

    const-string v11, "mp4a.esds"

    invoke-static {v11}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v10

    check-cast v10, Lorg/jcodec/containers/mp4/boxes/EsdsBox;

    .line 131
    .local v10, "esds":Lorg/jcodec/containers/mp4/boxes/EsdsBox;
    const-class v11, Lorg/jcodec/containers/mp4/boxes/EsdsBox;

    const-string v12, "drms.esds"

    invoke-static {v12}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v11, v12}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v11

    check-cast v11, Lorg/jcodec/containers/mp4/boxes/EsdsBox;

    .line 132
    .local v11, "esdsProtected":Lorg/jcodec/containers/mp4/boxes/EsdsBox;
    const-class v12, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    const-string v13, "alac"

    invoke-static {v13}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v12, v13}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v12

    check-cast v12, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    .line 133
    .local v12, "alac":Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;
    if-eqz v10, :cond_2

    .line 135
    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getAvgBitrate()I

    move-result v13

    div-int/lit16 v13, v13, 0x3e8

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setBitRate(I)V

    .line 138
    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getNumberOfChannels()Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setChannelNumber(I)V

    .line 139
    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getKind()Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setKind(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;)V

    .line 140
    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getAudioProfile()Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setProfile(Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;)V

    .line 141
    sget-object v13, Lorg/jaudiotagger/audio/mp4/EncoderType;->AAC:Lorg/jaudiotagger/audio/mp4/EncoderType;

    invoke-virtual {v13}, Lorg/jaudiotagger/audio/mp4/EncoderType;->getDescription()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setEncodingType(Ljava/lang/String;)V

    goto :goto_0

    .line 142
    :cond_2
    if-eqz v11, :cond_3

    .line 145
    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getAvgBitrate()I

    move-result v13

    div-int/lit16 v13, v13, 0x3e8

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setBitRate(I)V

    .line 148
    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getNumberOfChannels()Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setChannelNumber(I)V

    .line 150
    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getKind()Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setKind(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;)V

    .line 151
    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getAudioProfile()Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setProfile(Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;)V

    .line 153
    sget-object v13, Lorg/jaudiotagger/audio/mp4/EncoderType;->DRM_AAC:Lorg/jaudiotagger/audio/mp4/EncoderType;

    invoke-virtual {v13}, Lorg/jaudiotagger/audio/mp4/EncoderType;->getDescription()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setEncodingType(Ljava/lang/String;)V

    goto :goto_0

    .line 154
    :cond_3
    if-eqz v12, :cond_4

    .line 155
    invoke-virtual {v12}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->getSampleRate()F

    move-result v13

    invoke-virtual {v12}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->getSampleSize()S

    move-result v14

    int-to-float v14, v14

    div-float/2addr v13, v14

    const/high16 v14, 0x41000000    # 8.0f

    div-float/2addr v13, v14

    float-to-int v13, v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setBitRate(I)V

    .line 156
    invoke-virtual {v12}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->getSampleSize()S

    move-result v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setBitsPerSample(I)V

    .line 159
    invoke-virtual {v12}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->getChannelCount()S

    move-result v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setChannelNumber(I)V

    .line 160
    sget-object v13, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->MPEG4_AUDIO:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setKind(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;)V

    .line 161
    sget-object v13, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setProfile(Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;)V

    .line 162
    sget-object v13, Lorg/jaudiotagger/audio/mp4/EncoderType;->APPLE_LOSSLESS:Lorg/jaudiotagger/audio/mp4/EncoderType;

    invoke-virtual {v13}, Lorg/jaudiotagger/audio/mp4/EncoderType;->getDescription()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 168
    .end local v10    # "esds":Lorg/jcodec/containers/mp4/boxes/EsdsBox;
    .end local v11    # "esdsProtected":Lorg/jcodec/containers/mp4/boxes/EsdsBox;
    .end local v12    # "alac":Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;
    :cond_4
    :goto_0
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v10

    if-eqz v10, :cond_5

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v10

    array-length v10, v10

    if-lez v10, :cond_5

    .line 169
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v10

    .line 170
    .local v10, "offsets":[J
    aget-wide v11, v10, v5

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v1, v11}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setAudioDataStartPosition(Ljava/lang/Long;)V

    .line 171
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v1, v11}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setAudioDataEndPosition(Ljava/lang/Long;)V

    .line 172
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v11

    aget-wide v13, v10, v5

    sub-long/2addr v11, v13

    invoke-virtual {v1, v11, v12}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setAudioDataLength(J)V

    .line 176
    .end local v10    # "offsets":[J
    :cond_5
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->getChannelNumber()I

    move-result v10

    const/4 v11, -0x1

    if-ne v10, v11, :cond_6

    .line 177
    const/4 v10, 0x2

    invoke-virtual {v1, v10}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setChannelNumber(I)V

    .line 181
    :cond_6
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->getBitRateAsNumber()J

    move-result-wide v12

    const-wide/16 v14, -0x1

    cmp-long v10, v12, v14

    if-nez v10, :cond_7

    .line 182
    const/16 v10, 0x80

    invoke-virtual {v1, v10}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setBitRate(I)V

    .line 186
    :cond_7
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->getBitsPerSample()I

    move-result v10

    if-ne v10, v11, :cond_8

    .line 187
    const/16 v10, 0x10

    invoke-virtual {v1, v10}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setBitsPerSample(I)V

    .line 191
    :cond_8
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->getEncodingType()Ljava/lang/String;

    move-result-object v10

    const-string v11, ""

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 192
    sget-object v10, Lorg/jaudiotagger/audio/mp4/EncoderType;->AAC:Lorg/jaudiotagger/audio/mp4/EncoderType;

    invoke-virtual {v10}, Lorg/jaudiotagger/audio/mp4/EncoderType;->getDescription()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 195
    :cond_9
    sget-object v10, Lorg/jaudiotagger/audio/mp4/Mp4InfoReader;->logger:Ljava/util/logging/Logger;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 200
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v10

    array-length v11, v10

    :goto_1
    if-ge v5, v11, :cond_b

    aget-object v12, v10, v5

    .line 201
    .local v12, "tbox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v12}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isVideo()Z

    move-result v13

    if-nez v13, :cond_a

    .line 200
    .end local v12    # "tbox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 202
    .restart local v12    # "tbox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    :cond_a
    new-instance v5, Lorg/jaudiotagger/audio/exceptions/CannotReadVideoException;

    sget-object v10, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_IS_VIDEO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v10}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v5, v10}, Lorg/jaudiotagger/audio/exceptions/CannotReadVideoException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 207
    .end local v12    # "tbox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    :cond_b
    return-object v1

    .line 122
    .end local v9    # "stsd":Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;
    :cond_c
    new-instance v5, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v9, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v9}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v9}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 103
    .end local v7    # "smhd":Lorg/jcodec/containers/mp4/boxes/SoundMediaHeaderBox;
    .end local v8    # "stbl":Lorg/jcodec/containers/mp4/boxes/NodeBox;
    :cond_d
    new-instance v5, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v7, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v7}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 97
    :cond_e
    new-instance v5, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v7, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v7}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 92
    .end local v6    # "mdhd":Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;
    :cond_f
    new-instance v5, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v6, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v6}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 86
    .end local v4    # "trak":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    :cond_10
    new-instance v4, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v5, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v5}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 80
    :cond_11
    new-instance v4, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v5, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v5}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 73
    .end local v3    # "mvhd":Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;
    :cond_12
    new-instance v3, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v4, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_AUDIO:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v4}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 65
    .end local v2    # "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    :cond_13
    new-instance v2, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v3, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_CONTAINER:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v3}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
