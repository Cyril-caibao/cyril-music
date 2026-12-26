.class abstract Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;
.super Ljava/lang/Object;
.source "ChunkContainerReader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkReader;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ChunkType:",
        "Lorg/jaudiotagger/audio/asf/data/ChunkContainer;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/jaudiotagger/audio/asf/io/ChunkReader;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field protected static final LOGGER:Ljava/util/logging/Logger;

.field public static final READ_LIMIT:I = 0x2000


# instance fields
.field protected final eachChunkOnce:Z

.field protected hasFailingReaders:Z

.field protected final readerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jaudiotagger/audio/asf/data/GUID;",
            "Lorg/jaudiotagger/audio/asf/io/ChunkReader;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    nop

    .line 27
    const-string v0, "org.jaudiotabgger.audio"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->LOGGER:Ljava/util/logging/Logger;

    return-void
.end method

.method protected constructor <init>(Ljava/util/List;Z)V
    .locals 2
    .param p2, "readChunkOnce"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lorg/jaudiotagger/audio/asf/io/ChunkReader;",
            ">;>;Z)V"
        }
    .end annotation

    .line 61
    .local p0, "this":Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;, "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<TChunkType;>;"
    .local p1, "toRegister":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<+Lorg/jaudiotagger/audio/asf/io/ChunkReader;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->hasFailingReaders:Z

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->readerMap:Ljava/util/Map;

    .line 62
    iput-boolean p2, p0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->eachChunkOnce:Z

    .line 63
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 64
    .local v1, "curr":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/jaudiotagger/audio/asf/io/ChunkReader;>;"
    invoke-direct {p0, v1}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->register(Ljava/lang/Class;)V

    .line 65
    .end local v1    # "curr":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/jaudiotagger/audio/asf/io/ChunkReader;>;"
    goto :goto_0

    .line 66
    :cond_0
    return-void
.end method

.method private register(Ljava/lang/Class;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/jaudiotagger/audio/asf/io/ChunkReader;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 195
    .local p0, "this":Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;, "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<TChunkType;>;"
    .local p1, "toRegister":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/audio/asf/io/ChunkReader;

    .line 196
    .local v0, "reader":Lorg/jaudiotagger/audio/asf/io/ChunkReader;, "TT;"
    invoke-interface {v0}, Lorg/jaudiotagger/audio/asf/io/ChunkReader;->getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 197
    .local v4, "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    iget-object v5, p0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->readerMap:Ljava/util/Map;

    invoke-interface {v5, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    nop

    .end local v4    # "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .end local v0    # "reader":Lorg/jaudiotagger/audio/asf/io/ChunkReader;, "TT;"
    :cond_0
    goto :goto_1

    .line 201
    :catch_0
    move-exception v0

    .line 202
    .local v0, "e":Ljava/lang/IllegalAccessException;
    sget-object v1, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->LOGGER:Ljava/util/logging/Logger;

    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->severe(Ljava/lang/String;)V

    goto :goto_2

    .line 199
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :catch_1
    move-exception v0

    .line 200
    .local v0, "e":Ljava/lang/InstantiationException;
    sget-object v1, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->LOGGER:Ljava/util/logging/Logger;

    invoke-virtual {v0}, Ljava/lang/InstantiationException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->severe(Ljava/lang/String;)V

    .line 203
    .end local v0    # "e":Ljava/lang/InstantiationException;
    :goto_1
    nop

    .line 204
    :goto_2
    return-void
.end method


# virtual methods
.method protected checkStream(Ljava/io/InputStream;)V
    .locals 2
    .param p1, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 75
    .local p0, "this":Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;, "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<TChunkType;>;"
    iget-boolean v0, p0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->hasFailingReaders:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Stream has to support mark/reset."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_1
    :goto_0
    return-void
.end method

.method protected abstract createContainer(JLjava/math/BigInteger;Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/math/BigInteger;",
            "Ljava/io/InputStream;",
            ")TChunkType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected getReader(Lorg/jaudiotagger/audio/asf/data/GUID;)Lorg/jaudiotagger/audio/asf/io/ChunkReader;
    .locals 1
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 104
    .local p0, "this":Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;, "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<TChunkType;>;"
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->readerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/audio/asf/io/ChunkReader;

    return-object v0
.end method

.method protected isReaderAvailable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z
    .locals 1
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 114
    .local p0, "this":Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;, "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<TChunkType;>;"
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->readerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    .local p0, "this":Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;, "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<TChunkType;>;"
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;

    move-result-object p1

    return-object p1
.end method

.method public read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;
    .locals 19
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "stream"    # Ljava/io/InputStream;
    .param p3, "chunkStart"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jaudiotagger/audio/asf/data/GUID;",
            "Ljava/io/InputStream;",
            "J)TChunkType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 132
    .local p0, "this":Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;, "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<TChunkType;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v2, p3

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->checkStream(Ljava/io/InputStream;)V

    .line 133
    new-instance v4, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;

    invoke-direct {v4, v1}, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;-><init>(Ljava/io/InputStream;)V

    .line 134
    .local v4, "cis":Lorg/jaudiotagger/audio/asf/io/CountingInputStream;
    invoke-virtual/range {p0 .. p0}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    move-object/from16 v6, p1

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 138
    invoke-static {v4}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v5

    .line 143
    .local v5, "chunkLen":Ljava/math/BigInteger;
    invoke-virtual {v0, v2, v3, v5, v4}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->createContainer(JLjava/math/BigInteger;Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;

    move-result-object v7

    .line 145
    .local v7, "result":Lorg/jaudiotagger/audio/asf/data/ChunkContainer;, "TChunkType;"
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;->getReadCount()J

    move-result-wide v8

    add-long/2addr v8, v2

    const-wide/16 v10, 0x10

    add-long/2addr v8, v10

    .line 147
    .local v8, "currentPosition":J
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    .line 151
    .local v12, "alreadyRead":Ljava/util/HashSet;, "Ljava/util/HashSet<Lorg/jaudiotagger/audio/asf/data/GUID;>;"
    :goto_0
    invoke-virtual {v7}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->getChunkEnd()J

    move-result-wide v13

    cmp-long v13, v8, v13

    if-gez v13, :cond_7

    .line 152
    invoke-static {v4}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v13

    .line 153
    .local v13, "currentGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    iget-boolean v14, v0, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->eachChunkOnce:Z

    if-eqz v14, :cond_1

    invoke-virtual {v0, v13}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->isReaderAvailable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z

    move-result v14

    if-eqz v14, :cond_0

    invoke-virtual {v12, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1

    :cond_0
    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    .line 159
    .local v14, "skip":Z
    :goto_1
    if-nez v14, :cond_3

    invoke-virtual {v0, v13}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->isReaderAvailable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z

    move-result v15

    if-eqz v15, :cond_3

    .line 160
    invoke-virtual {v0, v13}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->getReader(Lorg/jaudiotagger/audio/asf/data/GUID;)Lorg/jaudiotagger/audio/asf/io/ChunkReader;

    move-result-object v15

    .line 161
    .local v15, "reader":Lorg/jaudiotagger/audio/asf/io/ChunkReader;
    invoke-interface {v15}, Lorg/jaudiotagger/audio/asf/io/ChunkReader;->canFail()Z

    move-result v16

    if-eqz v16, :cond_2

    .line 162
    const/16 v10, 0x2000

    invoke-virtual {v4, v10}, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;->mark(I)V

    .line 164
    :cond_2
    invoke-virtual {v0, v13}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;->getReader(Lorg/jaudiotagger/audio/asf/data/GUID;)Lorg/jaudiotagger/audio/asf/io/ChunkReader;

    move-result-object v10

    invoke-interface {v10, v13, v4, v8, v9}, Lorg/jaudiotagger/audio/asf/io/ChunkReader;->read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;

    move-result-object v10

    .line 165
    .end local v15    # "reader":Lorg/jaudiotagger/audio/asf/io/ChunkReader;
    .local v10, "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    goto :goto_2

    .line 166
    .end local v10    # "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    :cond_3
    invoke-static {}, Lorg/jaudiotagger/audio/asf/io/ChunkHeaderReader;->getInstance()Lorg/jaudiotagger/audio/asf/io/ChunkHeaderReader;

    move-result-object v10

    invoke-virtual {v10, v13, v4, v8, v9}, Lorg/jaudiotagger/audio/asf/io/ChunkHeaderReader;->read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;

    move-result-object v10

    .line 168
    .restart local v10    # "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    :goto_2
    if-nez v10, :cond_4

    .line 172
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;->reset()V

    const-wide/16 v15, 0x10

    goto :goto_3

    .line 174
    :cond_4
    if-nez v14, :cond_5

    .line 175
    invoke-virtual {v7, v10}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->addChunk(Lorg/jaudiotagger/audio/asf/data/Chunk;)V

    .line 177
    :cond_5
    invoke-virtual {v10}, Lorg/jaudiotagger/audio/asf/data/Chunk;->getChunkEnd()J

    move-result-wide v8

    .line 180
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;->getReadCount()J

    move-result-wide v17

    add-long v17, v17, v2

    const-wide/16 v15, 0x10

    add-long v17, v17, v15

    cmp-long v11, v17, v8

    if-nez v11, :cond_6

    .line 182
    .end local v10    # "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    .end local v13    # "currentGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v14    # "skip":Z
    :goto_3
    move-wide v10, v15

    goto :goto_0

    .line 180
    .restart local v10    # "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    .restart local v13    # "currentGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .restart local v14    # "skip":Z
    :cond_6
    new-instance v11, Ljava/lang/AssertionError;

    invoke-direct {v11}, Ljava/lang/AssertionError;-><init>()V

    throw v11

    .line 184
    .end local v10    # "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    .end local v13    # "currentGUID":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v14    # "skip":Z
    :cond_7
    return-object v7

    .line 135
    .end local v5    # "chunkLen":Ljava/math/BigInteger;
    .end local v7    # "result":Lorg/jaudiotagger/audio/asf/data/ChunkContainer;, "TChunkType;"
    .end local v8    # "currentPosition":J
    .end local v12    # "alreadyRead":Ljava/util/HashSet;, "Ljava/util/HashSet<Lorg/jaudiotagger/audio/asf/data/GUID;>;"
    :cond_8
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v7, "provided GUID is not supported by this reader."

    invoke-direct {v5, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5
.end method
