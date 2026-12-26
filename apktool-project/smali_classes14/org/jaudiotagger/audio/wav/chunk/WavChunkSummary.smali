.class public Lorg/jaudiotagger/audio/wav/chunk/WavChunkSummary;
.super Ljava/lang/Object;
.source "WavChunkSummary.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const-string v0, "org.jaudiotagger.audio.wav.chunk"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/wav/chunk/WavChunkSummary;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getChunkBeforeFirstMetadataTag(Lorg/jaudiotagger/tag/wav/WavTag;)Lorg/jaudiotagger/audio/iff/ChunkSummary;
    .locals 6
    .param p0, "tag"    # Lorg/jaudiotagger/tag/wav/WavTag;

    .line 84
    invoke-static {p0}, Lorg/jaudiotagger/audio/wav/chunk/WavChunkSummary;->getStartLocationOfFirstMetadataChunk(Lorg/jaudiotagger/tag/wav/WavTag;)J

    move-result-wide v0

    .line 86
    .local v0, "startLocationOfMetadatTag":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 87
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/audio/iff/ChunkSummary;

    .line 88
    .local v3, "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getFileStartLocation()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-nez v4, :cond_0

    .line 89
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v4

    add-int/lit8 v5, v2, -0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/audio/iff/ChunkSummary;

    return-object v4

    .line 86
    .end local v3    # "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 92
    .end local v2    # "i":I
    :cond_1
    const/4 v2, 0x0

    return-object v2
.end method

.method public static getStartLocationOfFirstMetadataChunk(Lorg/jaudiotagger/tag/wav/WavTag;)J
    .locals 4
    .param p0, "tag"    # Lorg/jaudiotagger/tag/wav/WavTag;

    .line 24
    const-wide/16 v0, -0x1

    .line 25
    .local v0, "startLocationOfMetadatTag":J
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getInfoTag()Lorg/jaudiotagger/tag/wav/WavInfoTag;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 26
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getInfoTag()Lorg/jaudiotagger/tag/wav/WavInfoTag;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/wav/WavInfoTag;->getStartLocationInFile()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 28
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getID3Tag()Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 29
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getStartLocationInFileOfId3Chunk()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_1

    .line 30
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getStartLocationInFileOfId3Chunk()J

    move-result-wide v0

    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getID3Tag()Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 34
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getStartLocationInFileOfId3Chunk()J

    move-result-wide v0

    .line 36
    :cond_1
    :goto_0
    return-wide v0
.end method

.method public static isOnlyMetadataTagsAfterStartingMetadataTag(Lorg/jaudiotagger/tag/wav/WavTag;)Z
    .locals 8
    .param p0, "tag"    # Lorg/jaudiotagger/tag/wav/WavTag;

    .line 47
    invoke-static {p0}, Lorg/jaudiotagger/audio/wav/chunk/WavChunkSummary;->getStartLocationOfFirstMetadataChunk(Lorg/jaudiotagger/tag/wav/WavTag;)J

    move-result-wide v0

    .line 48
    .local v0, "startLocationOfMetadatTag":J
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 49
    sget-object v2, Lorg/jaudiotagger/audio/wav/chunk/WavChunkSummary;->logger:Ljava/util/logging/Logger;

    const-string v4, "Unable to find any metadata tags !"

    invoke-virtual {v2, v4}, Ljava/util/logging/Logger;->severe(Ljava/lang/String;)V

    .line 50
    return v3

    .line 53
    :cond_0
    const/4 v2, 0x0

    .line 54
    .local v2, "firstMetadataTag":Z
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/wav/WavTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/audio/iff/ChunkSummary;

    .line 55
    .local v5, "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    if-eqz v2, :cond_1

    .line 56
    nop

    .line 57
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getChunkId()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lorg/jaudiotagger/audio/wav/WavChunkType;->ID3:Lorg/jaudiotagger/audio/wav/WavChunkType;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/wav/WavChunkType;->getCode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 58
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getChunkId()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lorg/jaudiotagger/audio/wav/WavChunkType;->LIST:Lorg/jaudiotagger/audio/wav/WavChunkType;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/wav/WavChunkType;->getCode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 59
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getChunkId()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lorg/jaudiotagger/audio/wav/WavChunkType;->INFO:Lorg/jaudiotagger/audio/wav/WavChunkType;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/wav/WavChunkType;->getCode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 61
    return v3

    .line 64
    :cond_1
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getFileStartLocation()J

    move-result-wide v6

    cmp-long v6, v6, v0

    if-nez v6, :cond_2

    .line 66
    const/4 v2, 0x1

    .line 69
    .end local v5    # "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    :cond_2
    goto :goto_0

    .line 72
    :cond_3
    const/4 v4, 0x1

    if-ne v2, v4, :cond_4

    move v3, v4

    :cond_4
    return v3
.end method
