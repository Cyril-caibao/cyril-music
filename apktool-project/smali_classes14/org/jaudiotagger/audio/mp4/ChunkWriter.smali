.class public Lorg/jaudiotagger/audio/mp4/ChunkWriter;
.super Ljava/lang/Object;
.source "ChunkWriter.java"


# instance fields
.field buf:[B

.field private curChunk:I

.field private entries:[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

.field private input:Ljava/nio/channels/SeekableByteChannel;

.field private offsets:[J

.field private out:Ljava/nio/channels/SeekableByteChannel;

.field private sampleCount:I

.field private sampleSize:I

.field private sampleSizes:Lorg/jaudiotagger/utils/IntArrayList;

.field private trak:Lorg/jcodec/containers/mp4/boxes/TrakBox;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/TrakBox;Ljava/nio/channels/SeekableByteChannel;Ljava/nio/channels/SeekableByteChannel;)V
    .locals 4
    .param p1, "trak"    # Lorg/jcodec/containers/mp4/boxes/TrakBox;
    .param p2, "input"    # Ljava/nio/channels/SeekableByteChannel;
    .param p3, "out"    # Ljava/nio/channels/SeekableByteChannel;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const/16 v0, 0x1f9c

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->buf:[B

    .line 41
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->entries:[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    .line 42
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v0

    .line 43
    .local v0, "stco":Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getCo64()Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object v1

    .line 45
    .local v1, "co64":Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;
    if-eqz v0, :cond_0

    .line 46
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v2

    array-length v2, v2

    .local v2, "size":I
    goto :goto_0

    .line 48
    .end local v2    # "size":I
    :cond_0
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->getChunkOffsets()[J

    move-result-object v2

    array-length v2, v2

    .line 49
    .restart local v2    # "size":I
    :goto_0
    iput-object p2, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->input:Ljava/nio/channels/SeekableByteChannel;

    .line 51
    new-array v3, v2, [J

    iput-object v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->offsets:[J

    .line 52
    iput-object p3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->out:Ljava/nio/channels/SeekableByteChannel;

    .line 53
    iput-object p1, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->trak:Lorg/jcodec/containers/mp4/boxes/TrakBox;

    .line 54
    invoke-static {}, Lorg/jaudiotagger/utils/IntArrayList;->createIntArrayList()Lorg/jaudiotagger/utils/IntArrayList;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleSizes:Lorg/jaudiotagger/utils/IntArrayList;

    .line 55
    return-void
.end method

.method private cleanDrefs(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 7
    .param p1, "trak"    # Lorg/jcodec/containers/mp4/boxes/TrakBox;

    .line 70
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->getMinf()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v0

    .line 71
    .local v0, "minf":Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->getMinf()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->getDinf()Lorg/jcodec/containers/mp4/boxes/DataInfoBox;

    move-result-object v1

    .line 72
    .local v1, "dinf":Lorg/jcodec/containers/mp4/boxes/DataInfoBox;
    if-nez v1, :cond_0

    .line 73
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/DataInfoBox;->createDataInfoBox()Lorg/jcodec/containers/mp4/boxes/DataInfoBox;

    move-result-object v1

    .line 74
    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 77
    :cond_0
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/DataInfoBox;->getDref()Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    move-result-object v2

    .line 78
    .local v2, "dref":Lorg/jcodec/containers/mp4/boxes/DataRefBox;
    if-nez v2, :cond_1

    .line 79
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->createDataRefBox()Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    move-result-object v2

    .line 80
    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mp4/boxes/DataInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 83
    :cond_1
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->getBoxes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 84
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/AliasBox;->createSelfRef()Lorg/jcodec/containers/mp4/boxes/AliasBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 86
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object v3

    .line 87
    .local v3, "sampleEntries":[Lorg/jcodec/containers/mp4/boxes/SampleEntry;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v5, v3

    if-ge v4, v5, :cond_2

    .line 88
    aget-object v5, v3, v4

    .line 89
    .local v5, "entry":Lorg/jcodec/containers/mp4/boxes/SampleEntry;
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->setDrefInd(S)V

    .line 87
    .end local v5    # "entry":Lorg/jcodec/containers/mp4/boxes/SampleEntry;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 91
    .end local v4    # "i":I
    :cond_2
    return-void
.end method

.method private getInput(Lorg/jaudiotagger/audio/mp4/Chunk;)Ljava/nio/channels/SeekableByteChannel;
    .locals 3
    .param p1, "chunk"    # Lorg/jaudiotagger/audio/mp4/Chunk;

    .line 94
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->entries:[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getEntry()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget-object v0, v0, v1

    .line 95
    .local v0, "se":Lorg/jcodec/containers/mp4/boxes/SampleEntry;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->getDrefInd()S

    move-result v1

    if-ne v1, v2, :cond_0

    .line 97
    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->input:Ljava/nio/channels/SeekableByteChannel;

    return-object v1

    .line 96
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Multiple sample entries not supported"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public apply()V
    .locals 4

    .line 58
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->trak:Lorg/jcodec/containers/mp4/boxes/TrakBox;

    const-class v1, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string v2, "mdia.minf.stbl"

    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    .line 59
    .local v0, "stbl":Lorg/jcodec/containers/mp4/boxes/NodeBox;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "stco"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "co64"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->removeChildren([Ljava/lang/String;)V

    .line 61
    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->offsets:[J

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->createChunkOffsets64Box([J)Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 62
    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->trak:Lorg/jcodec/containers/mp4/boxes/TrakBox;

    invoke-direct {p0, v1}, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->cleanDrefs(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    .line 64
    iget v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleCount:I

    if-eqz v1, :cond_0

    iget v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleSize:I

    iget v2, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleCount:I

    invoke-static {v1, v2}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->createSampleSizesBox(II)Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleSizes:Lorg/jaudiotagger/utils/IntArrayList;

    .line 65
    invoke-virtual {v1}, Lorg/jaudiotagger/utils/IntArrayList;->toArray()[I

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->createSampleSizesBox2([I)Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object v1

    :goto_0
    nop

    .line 66
    .local v1, "stsz":Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;
    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->replaceBox(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 67
    return-void
.end method

.method public write(Lorg/jaudiotagger/audio/mp4/Chunk;)V
    .locals 6
    .param p1, "chunk"    # Lorg/jaudiotagger/audio/mp4/Chunk;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->out:Ljava/nio/channels/SeekableByteChannel;

    invoke-interface {v0}, Ljava/nio/channels/SeekableByteChannel;->position()J

    move-result-wide v0

    .line 103
    .local v0, "pos":J
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 104
    .local v2, "chunkData":Ljava/nio/ByteBuffer;
    if-nez v2, :cond_0

    .line 105
    invoke-direct {p0, p1}, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->getInput(Lorg/jaudiotagger/audio/mp4/Chunk;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v3

    .line 106
    .local v3, "input":Ljava/nio/channels/SeekableByteChannel;
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getOffset()J

    move-result-wide v4

    invoke-interface {v3, v4, v5}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 107
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSize()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v3, v4}, Lorg/jaudiotagger/audio/generic/Utils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 110
    .end local v3    # "input":Ljava/nio/channels/SeekableByteChannel;
    :cond_0
    iget-object v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->out:Ljava/nio/channels/SeekableByteChannel;

    invoke-interface {v3, v2}, Ljava/nio/channels/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 111
    iget-object v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->offsets:[J

    iget v4, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->curChunk:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->curChunk:I

    aput-wide v0, v3, v4

    .line 113
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSize()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 114
    iget v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleCount:I

    if-nez v3, :cond_1

    .line 116
    iget-object v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleSizes:Lorg/jaudiotagger/utils/IntArrayList;

    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSizes()[I

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/utils/IntArrayList;->addAll([I)V

    goto :goto_1

    .line 115
    :cond_1
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Mixed chunks unsupported 1."

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 118
    :cond_2
    iget-object v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleSizes:Lorg/jaudiotagger/utils/IntArrayList;

    invoke-virtual {v3}, Lorg/jaudiotagger/utils/IntArrayList;->size()I

    move-result v3

    if-nez v3, :cond_5

    .line 120
    iget v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleCount:I

    if-nez v3, :cond_3

    .line 121
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSize()I

    move-result v3

    iput v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleSize:I

    goto :goto_0

    .line 122
    :cond_3
    iget v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleSize:I

    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSize()I

    move-result v4

    if-ne v3, v4, :cond_4

    .line 125
    :goto_0
    iget v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleCount:I

    invoke-virtual {p1}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleCount()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lorg/jaudiotagger/audio/mp4/ChunkWriter;->sampleCount:I

    .line 127
    :goto_1
    return-void

    .line 123
    :cond_4
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Mismatching default sizes"

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 119
    :cond_5
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Mixed chunks unsupported 2."

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3
.end method
