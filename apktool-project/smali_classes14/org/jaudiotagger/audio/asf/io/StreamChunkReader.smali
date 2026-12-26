.class public Lorg/jaudiotagger/audio/asf/io/StreamChunkReader;
.super Ljava/lang/Object;
.source "StreamChunkReader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkReader;


# static fields
.field private static final APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 38
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    const/4 v1, 0x0

    sget-object v2, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_STREAM:Lorg/jaudiotagger/audio/asf/data/GUID;

    aput-object v2, v0, v1

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/StreamChunkReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    return-void
.end method


# virtual methods
.method public canFail()Z
    .locals 1

    .line 51
    const/4 v0, 0x1

    return v0
.end method

.method public getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 1

    .line 58
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/StreamChunkReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/asf/data/GUID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    return-object v0
.end method

.method public read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 30
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "stream"    # Ljava/io/InputStream;
    .param p3, "chunkStart"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    move-object/from16 v0, p2

    const/4 v1, 0x0

    .line 66
    .local v1, "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v2

    .line 69
    .local v2, "chunkLength":Ljava/math/BigInteger;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v3

    .line 70
    .local v3, "streamTypeGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    sget-object v4, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_AUDIOSTREAM:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v4, v3}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    sget-object v4, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_VIDEOSTREAM:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v4, v3}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move-wide/from16 v14, p3

    move-object/from16 v25, v3

    move-object v3, v2

    goto/16 :goto_3

    .line 74
    :cond_1
    :goto_0
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v4

    .line 78
    .local v4, "errorConcealment":Lorg/jaudiotagger/audio/asf/data/GUID;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v5

    .line 80
    .local v5, "timeOffset":J
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v7

    .line 81
    .local v7, "typeSpecificDataSize":J
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v9

    .line 87
    .local v9, "streamSpecificDataSize":J
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v11

    .line 88
    .local v11, "mask":I
    and-int/lit8 v12, v11, 0x7f

    .line 89
    .local v12, "streamNumber":I
    const v13, 0x8000

    and-int/2addr v13, v11

    if-eqz v13, :cond_2

    const/4 v13, 0x1

    goto :goto_1

    :cond_2
    const/4 v13, 0x0

    .line 94
    .local v13, "contentEncrypted":Z
    :goto_1
    const-wide/16 v14, 0x4

    invoke-virtual {v0, v14, v15}, Ljava/io/InputStream;->skip(J)J

    .line 103
    sget-object v14, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_AUDIOSTREAM:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v14, v3}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 107
    new-instance v14, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;

    invoke-direct {v14, v2}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;-><init>(Ljava/math/BigInteger;)V

    .line 108
    .local v14, "audioStreamChunk":Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;
    move-object v1, v14

    .line 113
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v15

    move-wide/from16 v16, v5

    .end local v5    # "timeOffset":J
    .local v16, "timeOffset":J
    int-to-long v5, v15

    .line 114
    .local v5, "compressionFormat":J
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v15

    move-wide/from16 v18, v7

    .end local v7    # "typeSpecificDataSize":J
    .local v18, "typeSpecificDataSize":J
    int-to-long v7, v15

    .line 115
    .local v7, "channelCount":J
    move-wide/from16 v20, v9

    .end local v9    # "streamSpecificDataSize":J
    .local v20, "streamSpecificDataSize":J
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v9

    .line 116
    .local v9, "samplingRate":J
    move v15, v11

    move/from16 v22, v12

    .end local v11    # "mask":I
    .end local v12    # "streamNumber":I
    .local v15, "mask":I
    .local v22, "streamNumber":I
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v11

    .line 117
    .local v11, "avgBytesPerSec":J
    move-object/from16 v23, v1

    .end local v1    # "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    .local v23, "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v1

    move-object/from16 v24, v2

    .end local v2    # "chunkLength":Ljava/math/BigInteger;
    .local v24, "chunkLength":Ljava/math/BigInteger;
    int-to-long v1, v1

    .line 118
    .local v1, "blockAlignment":J
    move-object/from16 v25, v3

    .end local v3    # "streamTypeGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .local v25, "streamTypeGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v3

    .line 119
    .local v3, "bitsPerSample":I
    move/from16 v26, v15

    .end local v15    # "mask":I
    .local v26, "mask":I
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v15

    .line 120
    .local v15, "codecSpecificDataSize":I
    move/from16 v27, v13

    .end local v13    # "contentEncrypted":Z
    .local v27, "contentEncrypted":Z
    new-array v13, v15, [B

    .line 121
    .local v13, "codecSpecificData":[B
    invoke-virtual {v0, v13}, Ljava/io/InputStream;->read([B)I

    .line 123
    invoke-virtual {v14, v5, v6}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setCompressionFormat(J)V

    .line 124
    invoke-virtual {v14, v7, v8}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setChannelCount(J)V

    .line 125
    invoke-virtual {v14, v9, v10}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setSamplingRate(J)V

    .line 126
    invoke-virtual {v14, v11, v12}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setAverageBytesPerSec(J)V

    .line 127
    invoke-virtual {v14, v4}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setErrorConcealment(Lorg/jaudiotagger/audio/asf/data/GUID;)V

    .line 128
    invoke-virtual {v14, v1, v2}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setBlockAlignment(J)V

    .line 129
    invoke-virtual {v14, v3}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setBitsPerSample(I)V

    .line 130
    invoke-virtual {v14, v13}, Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;->setCodecData([B)V

    .line 132
    move-wide/from16 v28, v1

    .end local v1    # "blockAlignment":J
    .local v28, "blockAlignment":J
    array-length v1, v13

    add-int/lit8 v1, v1, 0x12

    int-to-long v1, v1

    .line 133
    .end local v3    # "bitsPerSample":I
    .end local v5    # "compressionFormat":J
    .end local v7    # "channelCount":J
    .end local v9    # "samplingRate":J
    .end local v11    # "avgBytesPerSec":J
    .end local v13    # "codecSpecificData":[B
    .end local v14    # "audioStreamChunk":Lorg/jaudiotagger/audio/asf/data/AudioStreamChunk;
    .end local v15    # "codecSpecificDataSize":I
    .end local v28    # "blockAlignment":J
    .local v1, "streamSpecificBytes":J
    move-wide v10, v1

    move-object/from16 v1, v23

    move-object/from16 v3, v24

    goto :goto_2

    .line 137
    .end local v16    # "timeOffset":J
    .end local v18    # "typeSpecificDataSize":J
    .end local v20    # "streamSpecificDataSize":J
    .end local v22    # "streamNumber":I
    .end local v23    # "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    .end local v24    # "chunkLength":Ljava/math/BigInteger;
    .end local v25    # "streamTypeGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v26    # "mask":I
    .end local v27    # "contentEncrypted":Z
    .local v1, "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    .restart local v2    # "chunkLength":Ljava/math/BigInteger;
    .local v3, "streamTypeGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .local v5, "timeOffset":J
    .local v7, "typeSpecificDataSize":J
    .local v9, "streamSpecificDataSize":J
    .local v11, "mask":I
    .restart local v12    # "streamNumber":I
    .local v13, "contentEncrypted":Z
    :cond_3
    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-wide/from16 v16, v5

    move-wide/from16 v18, v7

    move-wide/from16 v20, v9

    move/from16 v26, v11

    move/from16 v22, v12

    move/from16 v27, v13

    .end local v2    # "chunkLength":Ljava/math/BigInteger;
    .end local v3    # "streamTypeGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v5    # "timeOffset":J
    .end local v7    # "typeSpecificDataSize":J
    .end local v9    # "streamSpecificDataSize":J
    .end local v11    # "mask":I
    .end local v12    # "streamNumber":I
    .end local v13    # "contentEncrypted":Z
    .restart local v16    # "timeOffset":J
    .restart local v18    # "typeSpecificDataSize":J
    .restart local v20    # "streamSpecificDataSize":J
    .restart local v22    # "streamNumber":I
    .restart local v24    # "chunkLength":Ljava/math/BigInteger;
    .restart local v25    # "streamTypeGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .restart local v26    # "mask":I
    .restart local v27    # "contentEncrypted":Z
    new-instance v2, Lorg/jaudiotagger/audio/asf/data/VideoStreamChunk;

    move-object/from16 v3, v24

    .end local v24    # "chunkLength":Ljava/math/BigInteger;
    .local v3, "chunkLength":Ljava/math/BigInteger;
    invoke-direct {v2, v3}, Lorg/jaudiotagger/audio/asf/data/VideoStreamChunk;-><init>(Ljava/math/BigInteger;)V

    .line 138
    .local v2, "videoStreamChunk":Lorg/jaudiotagger/audio/asf/data/VideoStreamChunk;
    move-object v1, v2

    .line 140
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v5

    .line 141
    .local v5, "pictureWidth":J
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v7

    .line 144
    .local v7, "pictureHeight":J
    const-wide/16 v9, 0x1

    invoke-virtual {v0, v9, v10}, Ljava/io/InputStream;->skip(J)J

    .line 150
    const-wide/16 v9, 0x2

    invoke-virtual {v0, v9, v10}, Ljava/io/InputStream;->skip(J)J

    .line 152
    const-wide/16 v9, 0x10

    invoke-virtual {v0, v9, v10}, Ljava/io/InputStream;->skip(J)J

    .line 153
    const/4 v9, 0x4

    new-array v9, v9, [B

    .line 154
    .local v9, "fourCC":[B
    invoke-virtual {v0, v9}, Ljava/io/InputStream;->read([B)I

    .line 156
    invoke-virtual {v2, v5, v6}, Lorg/jaudiotagger/audio/asf/data/VideoStreamChunk;->setPictureWidth(J)V

    .line 157
    invoke-virtual {v2, v7, v8}, Lorg/jaudiotagger/audio/asf/data/VideoStreamChunk;->setPictureHeight(J)V

    .line 158
    invoke-virtual {v2, v9}, Lorg/jaudiotagger/audio/asf/data/VideoStreamChunk;->setCodecId([B)V

    .line 160
    const-wide/16 v10, 0x1f

    .line 166
    .end local v2    # "videoStreamChunk":Lorg/jaudiotagger/audio/asf/data/VideoStreamChunk;
    .end local v5    # "pictureWidth":J
    .end local v7    # "pictureHeight":J
    .end local v9    # "fourCC":[B
    .local v10, "streamSpecificBytes":J
    :goto_2
    move/from16 v2, v22

    .end local v22    # "streamNumber":I
    .local v2, "streamNumber":I
    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/asf/data/StreamChunk;->setStreamNumber(I)V

    .line 167
    move-wide/from16 v5, v20

    .end local v20    # "streamSpecificDataSize":J
    .local v5, "streamSpecificDataSize":J
    invoke-virtual {v1, v5, v6}, Lorg/jaudiotagger/audio/asf/data/StreamChunk;->setStreamSpecificDataSize(J)V

    .line 168
    move-wide/from16 v7, v18

    .end local v18    # "typeSpecificDataSize":J
    .local v7, "typeSpecificDataSize":J
    invoke-virtual {v1, v7, v8}, Lorg/jaudiotagger/audio/asf/data/StreamChunk;->setTypeSpecificDataSize(J)V

    .line 169
    move-wide/from16 v12, v16

    .end local v16    # "timeOffset":J
    .local v12, "timeOffset":J
    invoke-virtual {v1, v12, v13}, Lorg/jaudiotagger/audio/asf/data/StreamChunk;->setTimeOffset(J)V

    .line 170
    move/from16 v9, v27

    .end local v27    # "contentEncrypted":Z
    .local v9, "contentEncrypted":Z
    invoke-virtual {v1, v9}, Lorg/jaudiotagger/audio/asf/data/StreamChunk;->setContentEncrypted(Z)V

    .line 171
    move-wide/from16 v14, p3

    invoke-virtual {v1, v14, v15}, Lorg/jaudiotagger/audio/asf/data/StreamChunk;->setPosition(J)V

    .line 177
    invoke-virtual {v3}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v16

    const-wide/16 v18, 0x18

    sub-long v16, v16, v18

    sub-long v16, v16, v10

    const-wide/16 v18, 0x36

    move-object/from16 v20, v1

    .end local v1    # "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    .end local v2    # "streamNumber":I
    .local v20, "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    .restart local v22    # "streamNumber":I
    sub-long v1, v16, v18

    invoke-virtual {v0, v1, v2}, Ljava/io/InputStream;->skip(J)J

    move-object/from16 v1, v20

    .line 179
    .end local v4    # "errorConcealment":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v5    # "streamSpecificDataSize":J
    .end local v7    # "typeSpecificDataSize":J
    .end local v9    # "contentEncrypted":Z
    .end local v10    # "streamSpecificBytes":J
    .end local v12    # "timeOffset":J
    .end local v20    # "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    .end local v22    # "streamNumber":I
    .end local v26    # "mask":I
    .restart local v1    # "result":Lorg/jaudiotagger/audio/asf/data/StreamChunk;
    :goto_3
    return-object v1
.end method
