.class public Lorg/jaudiotagger/audio/mp4/ChunkReader;
.super Ljava/lang/Object;
.source "ChunkReader.java"


# instance fields
.field private chunkOffsets:[J

.field private chunkTv:J

.field private curChunk:I

.field private entries:[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

.field private input:Ljava/nio/channels/SeekableByteChannel;

.field private s2cIndex:I

.field private sampleNo:I

.field private sampleToChunk:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

.field private stsd:Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

.field private stsz:Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

.field private tts:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

.field private ttsInd:I

.field private ttsSubInd:I


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/TrakBox;Ljava/nio/channels/SeekableByteChannel;)V
    .locals 5
    .param p1, "trakBox"    # Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .param p2, "inputs"    # Ljava/nio/channels/SeekableByteChannel;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, 0x0

    iput v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    .line 32
    iput v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    .line 33
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkTv:J

    .line 43
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStts()Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object v0

    .line 44
    .local v0, "stts":Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->getEntries()[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    move-result-object v1

    iput-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->tts:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    .line 45
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v1

    .line 46
    .local v1, "stco":Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getCo64()Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object v2

    .line 47
    .local v2, "co64":Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsz()Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->stsz:Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    .line 48
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsc()Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    move-result-object v3

    .line 50
    .local v3, "stsc":Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;
    if-eqz v1, :cond_0

    .line 51
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkOffsets:[J

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->getChunkOffsets()[J

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkOffsets:[J

    .line 54
    :goto_0
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->getSampleToChunk()[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleToChunk:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    .line 55
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsd()Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->stsd:Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    .line 56
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->entries:[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    .line 57
    iput-object p2, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->input:Ljava/nio/channels/SeekableByteChannel;

    .line 58
    return-void
.end method

.method private getFrameSize()I
    .locals 4

    .line 120
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->stsz:Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v0

    .line 121
    .local v0, "size":I
    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->stsd:Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;->getBoxes()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleToChunk:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->s2cIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getEntry()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 122
    .local v1, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    instance-of v2, v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    if-eqz v2, :cond_0

    .line 123
    move-object v2, v1

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->calcFrameSize()I

    move-result v2

    return v2

    .line 125
    :cond_0
    return v0
.end method

.method private getInput(Lorg/jaudiotagger/audio/mp4/Chunk;)Ljava/nio/channels/SeekableByteChannel;
    .locals 3
    .param p1, "chunk"    # Lorg/jaudiotagger/audio/mp4/Chunk;

    .line 113
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->entries:[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getEntry()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget-object v0, v0, v1

    .line 114
    .local v0, "se":Lorg/jcodec/containers/mp4/boxes/SampleEntry;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->getDrefInd()S

    move-result v1

    if-ne v1, v2, :cond_0

    .line 116
    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->input:Ljava/nio/channels/SeekableByteChannel;

    return-object v1

    .line 115
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Multiple sample entries"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 61
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->curChunk:I

    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkOffsets:[J

    array-length v1, v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Lorg/jaudiotagger/audio/mp4/Chunk;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    move-object/from16 v0, p0

    iget v1, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->curChunk:I

    iget-object v2, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkOffsets:[J

    array-length v2, v2

    if-lt v1, v2, :cond_0

    .line 66
    const/4 v1, 0x0

    return-object v1

    .line 68
    :cond_0
    iget v1, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->s2cIndex:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleToChunk:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    iget v1, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->curChunk:I

    add-int/lit8 v1, v1, 0x1

    int-to-long v1, v1

    iget-object v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleToChunk:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v4, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->s2cIndex:I

    add-int/lit8 v4, v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getFirst()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    .line 69
    iget v1, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->s2cIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->s2cIndex:I

    .line 70
    :cond_1
    iget-object v1, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleToChunk:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v2, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->s2cIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getCount()I

    move-result v1

    .line 72
    .local v1, "sampleCount":I
    const/4 v2, 0x0

    .line 73
    .local v2, "samplesDur":[I
    const/4 v3, -0x1

    .line 74
    .local v3, "sampleDur":I
    iget v4, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    add-int/2addr v4, v1

    iget-object v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->tts:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    iget v6, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    aget-object v5, v5, v6

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleCount()I

    move-result v5

    if-gt v4, v5, :cond_2

    .line 75
    iget-object v4, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->tts:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    iget v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleDuration()I

    move-result v3

    .line 76
    iget v4, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    add-int/2addr v4, v1

    iput v4, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    move-object v13, v2

    move v14, v3

    goto :goto_1

    .line 78
    :cond_2
    new-array v2, v1, [I

    .line 79
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v1, :cond_4

    .line 80
    iget v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    iget-object v6, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->tts:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    iget v7, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    aget-object v6, v6, v7

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleCount()I

    move-result v6

    if-lt v5, v6, :cond_3

    iget v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    iget-object v6, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->tts:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    array-length v6, v6

    add-int/lit8 v6, v6, -0x1

    if-ge v5, v6, :cond_3

    .line 81
    const/4 v5, 0x0

    iput v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    .line 82
    iget v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    .line 84
    :cond_3
    iget-object v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->tts:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    iget v6, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsInd:I

    aget-object v5, v5, v6

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleDuration()I

    move-result v5

    aput v5, v2, v4

    .line 85
    iget v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->ttsSubInd:I

    .line 79
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    move-object v13, v2

    move v14, v3

    .line 89
    .end local v2    # "samplesDur":[I
    .end local v3    # "sampleDur":I
    .end local v4    # "i":I
    .local v13, "samplesDur":[I
    .local v14, "sampleDur":I
    :goto_1
    const/4 v2, -0x1

    .line 90
    .local v2, "size":I
    const/4 v3, 0x0

    .line 91
    .local v3, "sizes":[I
    iget-object v4, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->stsz:Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v4

    if-lez v4, :cond_5

    .line 92
    invoke-direct/range {p0 .. p0}, Lorg/jaudiotagger/audio/mp4/ChunkReader;->getFrameSize()I

    move-result v2

    move v15, v2

    move-object/from16 v16, v3

    goto :goto_2

    .line 94
    :cond_5
    iget-object v4, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->stsz:Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getSizes()[I

    move-result-object v4

    iget v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleNo:I

    iget v6, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleNo:I

    add-int/2addr v6, v1

    invoke-static {v4, v5, v6}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v3

    move v15, v2

    move-object/from16 v16, v3

    .line 97
    .end local v2    # "size":I
    .end local v3    # "sizes":[I
    .local v15, "size":I
    .local v16, "sizes":[I
    :goto_2
    iget-object v2, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleToChunk:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->s2cIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getEntry()I

    move-result v17

    .line 98
    .local v17, "dref":I
    new-instance v18, Lorg/jaudiotagger/audio/mp4/Chunk;

    iget-object v2, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkOffsets:[J

    iget v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->curChunk:I

    aget-wide v3, v2, v3

    iget-wide v5, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkTv:J

    move-object/from16 v2, v18

    move v7, v1

    move v8, v15

    move-object/from16 v9, v16

    move v10, v14

    move-object v11, v13

    move/from16 v12, v17

    invoke-direct/range {v2 .. v12}, Lorg/jaudiotagger/audio/mp4/Chunk;-><init>(JJII[II[II)V

    .line 100
    .local v2, "chunk":Lorg/jaudiotagger/audio/mp4/Chunk;
    iget-wide v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkTv:J

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getDuration()I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v3, v5

    iput-wide v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkTv:J

    .line 101
    iget v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleNo:I

    add-int/2addr v3, v1

    iput v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->sampleNo:I

    .line 102
    iget v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->curChunk:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->curChunk:I

    .line 104
    iget-object v3, v0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->input:Ljava/nio/channels/SeekableByteChannel;

    if-eqz v3, :cond_6

    .line 105
    invoke-direct {v0, v2}, Lorg/jaudiotagger/audio/mp4/ChunkReader;->getInput(Lorg/jaudiotagger/audio/mp4/Chunk;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v3

    .line 106
    .local v3, "input":Ljava/nio/channels/SeekableByteChannel;
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getOffset()J

    move-result-wide v4

    invoke-interface {v3, v4, v5}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 107
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSize()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v3, v4}, Lorg/jaudiotagger/audio/generic/Utils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/jaudiotagger/audio/mp4/Chunk;->setData(Ljava/nio/ByteBuffer;)V

    .line 109
    .end local v3    # "input":Ljava/nio/channels/SeekableByteChannel;
    :cond_6
    return-object v2
.end method

.method public size()I
    .locals 1

    .line 129
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkReader;->chunkOffsets:[J

    array-length v0, v0

    return v0
.end method
