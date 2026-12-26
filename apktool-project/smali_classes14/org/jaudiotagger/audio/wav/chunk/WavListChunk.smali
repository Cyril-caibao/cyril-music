.class public Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "WavListChunk.java"


# instance fields
.field private isValid:Z

.field private loggingName:Ljava/lang/String;

.field private tag:Lorg/jaudiotagger/tag/wav/WavTag;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;Lorg/jaudiotagger/tag/wav/WavTag;)V
    .locals 1
    .param p1, "loggingName"    # Ljava/lang/String;
    .param p2, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p3, "chunkHeader"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p4, "tag"    # Lorg/jaudiotagger/tag/wav/WavTag;

    .line 41
    invoke-direct {p0, p2, p3}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 35
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->isValid:Z

    .line 42
    iput-object p4, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->tag:Lorg/jaudiotagger/tag/wav/WavTag;

    .line 43
    iput-object p1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->loggingName:Ljava/lang/String;

    .line 44
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 8

    .line 50
    const/4 v0, 0x0

    .line 51
    .local v0, "result":Z
    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->readFourBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v1

    .line 52
    .local v1, "subIdentifier":Ljava/lang/String;
    sget-object v2, Lorg/jaudiotagger/audio/wav/WavChunkType;->INFO:Lorg/jaudiotagger/audio/wav/WavChunkType;

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/wav/WavChunkType;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 53
    new-instance v2, Lorg/jaudiotagger/audio/wav/chunk/WavInfoChunk;

    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->tag:Lorg/jaudiotagger/tag/wav/WavTag;

    iget-object v4, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->loggingName:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Lorg/jaudiotagger/audio/wav/chunk/WavInfoChunk;-><init>(Lorg/jaudiotagger/tag/wav/WavTag;Ljava/lang/String;)V

    .line 54
    .local v2, "chunk":Lorg/jaudiotagger/audio/wav/chunk/WavInfoChunk;
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v3}, Lorg/jaudiotagger/audio/wav/chunk/WavInfoChunk;->readChunks(Ljava/nio/ByteBuffer;)Z

    move-result v0

    .line 56
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->tag:Lorg/jaudiotagger/tag/wav/WavTag;

    invoke-virtual {v3}, Lorg/jaudiotagger/tag/wav/WavTag;->getInfoTag()Lorg/jaudiotagger/tag/wav/WavInfoTag;

    move-result-object v3

    iget-object v4, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->chunkHeader:Lorg/jaudiotagger/audio/iff/ChunkHeader;

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/iff/ChunkHeader;->getStartLocationInFile()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lorg/jaudiotagger/tag/wav/WavInfoTag;->setStartLocationInFile(J)V

    .line 57
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->tag:Lorg/jaudiotagger/tag/wav/WavTag;

    invoke-virtual {v3}, Lorg/jaudiotagger/tag/wav/WavTag;->getInfoTag()Lorg/jaudiotagger/tag/wav/WavInfoTag;

    move-result-object v3

    iget-object v4, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->chunkHeader:Lorg/jaudiotagger/audio/iff/ChunkHeader;

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/iff/ChunkHeader;->getStartLocationInFile()J

    move-result-wide v4

    const-wide/16 v6, 0x8

    add-long/2addr v4, v6

    iget-object v6, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->chunkHeader:Lorg/jaudiotagger/audio/iff/ChunkHeader;

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/iff/ChunkHeader;->getSize()J

    move-result-wide v6

    add-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Lorg/jaudiotagger/tag/wav/WavInfoTag;->setEndLocationInFile(J)V

    .line 58
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->tag:Lorg/jaudiotagger/tag/wav/WavTag;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/tag/wav/WavTag;->setExistingInfoTag(Z)V

    .line 60
    .end local v2    # "chunk":Lorg/jaudiotagger/audio/wav/chunk/WavInfoChunk;
    :cond_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 65
    const-string v0, "RIFF-WAVE Header:\n"

    .line 66
    .local v0, "out":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "Is valid?: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavListChunk;->isValid:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 67
    return-object v0
.end method
