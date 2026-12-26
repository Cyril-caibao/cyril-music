.class public Lorg/jaudiotagger/audio/asf/data/ChunkContainer;
.super Lorg/jaudiotagger/audio/asf/data/Chunk;
.source "ChunkContainer.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final MULTI_CHUNKS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jaudiotagger/audio/asf/data/GUID;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final chunkTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jaudiotagger/audio/asf/data/GUID;",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/audio/asf/data/Chunk;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    nop

    .line 28
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->MULTI_CHUNKS:Ljava/util/Set;

    .line 29
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->MULTI_CHUNKS:Ljava/util/Set;

    sget-object v1, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_STREAM:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 30
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/audio/asf/data/GUID;JLjava/math/BigInteger;)V
    .locals 1
    .param p1, "chunkGUID"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "pos"    # J
    .param p4, "length"    # Ljava/math/BigInteger;

    .line 63
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/jaudiotagger/audio/asf/data/Chunk;-><init>(Lorg/jaudiotagger/audio/asf/data/GUID;JLjava/math/BigInteger;)V

    .line 64
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->chunkTable:Ljava/util/Map;

    .line 65
    return-void
.end method

.method protected static chunkstartsUnique(Lorg/jaudiotagger/audio/asf/data/ChunkContainer;)Z
    .locals 7
    .param p0, "container"    # Lorg/jaudiotagger/audio/asf/data/ChunkContainer;

    .line 41
    const/4 v0, 0x1

    .line 42
    .local v0, "result":Z
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 43
    .local v1, "chunkStarts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->getChunks()Ljava/util/Collection;

    move-result-object v2

    .line 44
    .local v2, "chunks":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/audio/asf/data/Chunk;

    .line 45
    .local v4, "curr":Lorg/jaudiotagger/audio/asf/data/Chunk;
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/asf/data/Chunk;->getPosition()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    and-int/2addr v0, v5

    .line 46
    .end local v4    # "curr":Lorg/jaudiotagger/audio/asf/data/Chunk;
    goto :goto_0

    .line 47
    :cond_0
    return v0
.end method


# virtual methods
.method public addChunk(Lorg/jaudiotagger/audio/asf/data/Chunk;)V
    .locals 3
    .param p1, "toAdd"    # Lorg/jaudiotagger/audio/asf/data/Chunk;

    .line 75
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/asf/data/Chunk;->getGuid()Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->assertChunkList(Lorg/jaudiotagger/audio/asf/data/GUID;)Ljava/util/List;

    move-result-object v0

    .line 76
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->MULTI_CHUNKS:Ljava/util/Set;

    invoke-virtual {p1}, Lorg/jaudiotagger/audio/asf/data/Chunk;->getGuid()Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 77
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "The GUID of the given chunk indicates, that there is no more instance allowed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 79
    :cond_1
    :goto_0
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    invoke-static {p0}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->chunkstartsUnique(Lorg/jaudiotagger/audio/asf/data/ChunkContainer;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 81
    return-void

    .line 80
    :cond_2
    new-instance v1, Ljava/lang/AssertionError;

    const-string v2, "Chunk has equal start position like an already inserted one."

    invoke-direct {v1, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method protected assertChunkList(Lorg/jaudiotagger/audio/asf/data/GUID;)Ljava/util/List;
    .locals 2
    .param p1, "lookFor"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jaudiotagger/audio/asf/data/GUID;",
            ")",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/audio/asf/data/Chunk;",
            ">;"
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->chunkTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 92
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    if-nez v0, :cond_0

    .line 93
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v1

    .line 94
    iget-object v1, p0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->chunkTable:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    :cond_0
    return-object v0
.end method

.method public getChunks()Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/jaudiotagger/audio/asf/data/Chunk;",
            ">;"
        }
    .end annotation

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    iget-object v1, p0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->chunkTable:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 107
    .local v2, "curr":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 108
    .end local v2    # "curr":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    goto :goto_0

    .line 109
    :cond_0
    return-object v0
.end method

.method protected getFirst(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/lang/Class;)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 4
    .param p1, "lookFor"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jaudiotagger/audio/asf/data/GUID;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/jaudiotagger/audio/asf/data/Chunk;",
            ">;)",
            "Lorg/jaudiotagger/audio/asf/data/Chunk;"
        }
    .end annotation

    .line 121
    .local p2, "instanceOf":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    const/4 v0, 0x0

    .line 122
    .local v0, "result":Lorg/jaudiotagger/audio/asf/data/Chunk;
    iget-object v1, p0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->chunkTable:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 123
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 124
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/asf/data/Chunk;

    .line 125
    .local v2, "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 126
    move-object v0, v2

    .line 129
    .end local v2    # "chunk":Lorg/jaudiotagger/audio/asf/data/Chunk;
    :cond_0
    return-object v0
.end method

.method public hasChunkByGUID(Lorg/jaudiotagger/audio/asf/data/GUID;)Z
    .locals 1
    .param p1, "lookFor"    # Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 140
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->chunkTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public prettyPrint(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "prefix"    # Ljava/lang/String;

    .line 148
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->prettyPrint(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public prettyPrint(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "containerInfo"    # Ljava/lang/String;

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0, p1}, Lorg/jaudiotagger/audio/asf/data/Chunk;->prettyPrint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 162
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lorg/jaudiotagger/audio/asf/util/Utils;->LINE_SEPARATOR:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/asf/data/ChunkContainer;->getChunks()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 165
    .local v1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jaudiotagger/audio/asf/data/Chunk;>;"
    new-instance v3, Lorg/jaudiotagger/audio/asf/util/ChunkPositionComparator;

    invoke-direct {v3}, Lorg/jaudiotagger/audio/asf/util/ChunkPositionComparator;-><init>()V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 167
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/audio/asf/data/Chunk;

    .line 168
    .local v4, "curr":Lorg/jaudiotagger/audio/asf/data/Chunk;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/jaudiotagger/audio/asf/data/Chunk;->prettyPrint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lorg/jaudiotagger/audio/asf/util/Utils;->LINE_SEPARATOR:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .end local v4    # "curr":Lorg/jaudiotagger/audio/asf/data/Chunk;
    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
