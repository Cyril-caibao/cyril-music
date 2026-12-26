.class public Lorg/jaudiotagger/audio/aiff/chunk/AiffChunkSummary;
.super Ljava/lang/Object;
.source "AiffChunkSummary.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getChunkBeforeStartingMetadataTag(Lorg/jaudiotagger/tag/aiff/AiffTag;)Lorg/jaudiotagger/audio/iff/ChunkSummary;
    .locals 6
    .param p0, "tag"    # Lorg/jaudiotagger/tag/aiff/AiffTag;

    .line 44
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/aiff/AiffTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 45
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/aiff/AiffTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/iff/ChunkSummary;

    .line 46
    .local v1, "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getFileStartLocation()J

    move-result-wide v2

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/aiff/AiffTag;->getStartLocationInFileOfId3Chunk()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 47
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/aiff/AiffTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v2

    add-int/lit8 v3, v0, -0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/iff/ChunkSummary;

    return-object v2

    .line 44
    .end local v1    # "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 50
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isOnlyMetadataTagsAfterStartingMetadataTag(Lorg/jaudiotagger/tag/aiff/AiffTag;)Z
    .locals 7
    .param p0, "tag"    # Lorg/jaudiotagger/tag/aiff/AiffTag;

    .line 18
    const/4 v0, 0x0

    .line 19
    .local v0, "firstId3Tag":Z
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/aiff/AiffTag;->getChunkSummaryList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/iff/ChunkSummary;

    .line 20
    .local v2, "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    if-eqz v0, :cond_0

    .line 21
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getChunkId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lorg/jaudiotagger/audio/aiff/chunk/AiffChunkType;->TAG:Lorg/jaudiotagger/audio/aiff/chunk/AiffChunkType;

    invoke-virtual {v5}, Lorg/jaudiotagger/audio/aiff/chunk/AiffChunkType;->getCode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 22
    return v3

    .line 25
    :cond_0
    invoke-virtual {v2}, Lorg/jaudiotagger/audio/iff/ChunkSummary;->getFileStartLocation()J

    move-result-wide v3

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/aiff/AiffTag;->getStartLocationInFileOfId3Chunk()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_1

    .line 27
    const/4 v0, 0x1

    .line 30
    .end local v2    # "cs":Lorg/jaudiotagger/audio/iff/ChunkSummary;
    :cond_1
    goto :goto_0

    .line 33
    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    move v3, v1

    :cond_3
    return v3
.end method
