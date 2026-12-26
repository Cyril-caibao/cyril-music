.class public Lorg/jaudiotagger/audio/asf/AsfFileWriter;
.super Lorg/jaudiotagger/audio/generic/AudioFileWriter;
.source "AsfFileWriter.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 43
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AudioFileWriter;-><init>()V

    return-void
.end method

.method private searchExistence(Lorg/jaudiotagger/audio/asf/data/ChunkContainer;[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;)[Z
    .locals 3
    .param p1, "container"    # Lorg/jaudiotagger/audio/asf/data/ChunkContainer;
    .param p2, "metaContainers"    # [Lorg/jaudiotagger/audio/asf/data/MetadataContainer;

    .line 54
    if-eqz p1, :cond_2

    .line 55
    if-eqz p2, :cond_1

    .line 56
    array-length v0, p2

    new-array v0, v0, [Z

    .line 57
    .local v0, "result":[Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 58
    aget-object v2, p2, v1

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;->getContainerType()Lorg/jaudiotagger/audio/asf/data/ContainerType;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/asf/data/ContainerType;->getContainerGUID()Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->hasChunkByGUID(Lorg/jaudiotagger/audio/asf/data/GUID;)Z

    move-result v2

    aput-boolean v2, v0, v1

    .line 57
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 60
    .end local v1    # "i":I
    :cond_0
    return-object v0

    .line 55
    .end local v0    # "result":[Z
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 54
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method


# virtual methods
.method protected deleteTag(Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 2
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "raf"    # Ljava/io/RandomAccessFile;
    .param p3, "tempRaf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    new-instance v0, Lorg/jaudiotagger/tag/asf/AsfTag;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/jaudiotagger/tag/asf/AsfTag;-><init>(Z)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p2, p3}, Lorg/jaudiotagger/audio/asf/AsfFileWriter;->writeTag(Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V

    .line 51
    return-void
.end method

.method protected writeTag(Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 11
    .param p1, "audioFile"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p2, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p3, "raf"    # Ljava/io/RandomAccessFile;
    .param p4, "rafTemp"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-static {p3}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->readTagHeader(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/asf/data/AsfHeader;

    move-result-object v0

    .line 86
    .local v0, "sourceHeader":Lorg/jaudiotagger/audio/asf/data/AsfHeader;
    const-wide/16 v1, 0x0

    invoke-virtual {p3, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 92
    new-instance v1, Lorg/jaudiotagger/tag/asf/AsfTag;

    const/4 v2, 0x1

    invoke-direct {v1, p2, v2}, Lorg/jaudiotagger/tag/asf/AsfTag;-><init>(Lorg/jaudiotagger/tag/Tag;Z)V

    .line 93
    .local v1, "copy":Lorg/jaudiotagger/tag/asf/AsfTag;
    invoke-static {v1}, Lorg/jaudiotagger/audio/asf/util/TagConverter;->distributeMetadata(Lorg/jaudiotagger/tag/asf/AsfTag;)[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;

    move-result-object v3

    .line 94
    .local v3, "distribution":[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    invoke-direct {p0, v0, v3}, Lorg/jaudiotagger/audio/asf/AsfFileWriter;->searchExistence(Lorg/jaudiotagger/audio/asf/data/ChunkContainer;[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;)[Z

    move-result-object v4

    .line 95
    .local v4, "existHeader":[Z
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/asf/data/AsfHeader;->getExtendedHeader()Lorg/jaudiotagger/audio/asf/data/AsfExtendedHeader;

    move-result-object v5

    invoke-direct {p0, v5, v3}, Lorg/jaudiotagger/audio/asf/AsfFileWriter;->searchExistence(Lorg/jaudiotagger/audio/asf/data/ChunkContainer;[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;)[Z

    move-result-object v5

    .line 97
    .local v5, "existExtHeader":[Z
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 99
    .local v6, "headerModifier":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/io/ChunkModifier;>;"
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 100
    .local v7, "extHeaderModifier":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/io/ChunkModifier;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    array-length v9, v3

    if-ge v8, v9, :cond_4

    .line 101
    new-instance v9, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;

    aget-object v10, v3, v8

    invoke-direct {v9, v10}, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;-><init>(Lorg/jaudiotagger/audio/asf/io/WriteableChunk;)V

    .line 102
    .local v9, "modifier":Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;
    aget-boolean v10, v4, v8

    if-eqz v10, :cond_0

    .line 104
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 105
    :cond_0
    aget-boolean v10, v5, v8

    if-eqz v10, :cond_1

    .line 107
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 110
    :cond_1
    if-eqz v8, :cond_3

    const/4 v10, 0x2

    if-eq v8, v10, :cond_3

    if-ne v8, v2, :cond_2

    goto :goto_1

    .line 117
    :cond_2
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 113
    :cond_3
    :goto_1
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    .end local v9    # "modifier":Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 123
    .end local v8    # "i":I
    :cond_4
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 124
    new-instance v2, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderModifier;

    invoke-direct {v2, v7}, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderModifier;-><init>(Ljava/util/List;)V

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_5
    new-instance v2, Lorg/jaudiotagger/audio/asf/io/AsfStreamer;

    invoke-direct {v2}, Lorg/jaudiotagger/audio/asf/io/AsfStreamer;-><init>()V

    new-instance v8, Lorg/jaudiotagger/audio/asf/io/RandomAccessFileInputstream;

    invoke-direct {v8, p3}, Lorg/jaudiotagger/audio/asf/io/RandomAccessFileInputstream;-><init>(Ljava/io/RandomAccessFile;)V

    new-instance v9, Lorg/jaudiotagger/audio/asf/io/RandomAccessFileOutputStream;

    invoke-direct {v9, p4}, Lorg/jaudiotagger/audio/asf/io/RandomAccessFileOutputStream;-><init>(Ljava/io/RandomAccessFile;)V

    invoke-virtual {v2, v8, v9, v6}, Lorg/jaudiotagger/audio/asf/io/AsfStreamer;->createModifiedCopy(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/util/List;)V

    .line 127
    return-void
.end method
