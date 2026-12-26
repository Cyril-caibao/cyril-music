.class public Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderModifier;
.super Ljava/lang/Object;
.source "AsfExtHeaderModifier.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkModifier;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final modifierList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jaudiotagger/audio/asf/io/ChunkModifier;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 21
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/audio/asf/io/ChunkModifier;",
            ">;)V"
        }
    .end annotation

    .line 33
    .local p1, "modifiers":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/io/ChunkModifier;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    if-eqz p1, :cond_0

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderModifier;->modifierList:Ljava/util/List;

    .line 36
    return-void

    .line 34
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private copyChunk(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "source"    # Ljava/io/InputStream;
    .param p3, "destination"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v0

    .line 54
    .local v0, "chunkSize":J
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/asf/data/GUID;->getBytes()[B

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/OutputStream;->write([B)V

    .line 55
    invoke-static {v0, v1, p3}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT64(JLjava/io/OutputStream;)V

    .line 56
    const-wide/16 v2, 0x18

    sub-long v2, v0, v2

    invoke-static {p2, p3, v2, v3}, Lorg/jaudiotagger/audio/asf/util/Utils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;J)V

    .line 57
    return-void
.end method


# virtual methods
.method public isApplicable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z
    .locals 1
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 63
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_HEADER_EXTENSION:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public modify(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    .locals 19
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "source"    # Ljava/io/InputStream;
    .param p3, "destination"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    sget-object v3, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_HEADER_EXTENSION:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v3, v1}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 72
    const-wide/16 v3, 0x0

    .line 73
    .local v3, "difference":J
    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, v0, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderModifier;->modifierList:Ljava/util/List;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 74
    .local v5, "modders":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/io/ChunkModifier;>;"
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 75
    .local v6, "occuredGuids":Ljava/util/Set;, "Ljava/util/Set<Lorg/jaudiotagger/audio/asf/data/GUID;>;"
    invoke-interface {v6, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 77
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v7

    .line 78
    .local v7, "chunkLen":Ljava/math/BigInteger;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v8

    .line 79
    .local v8, "reserved1":Lorg/jaudiotagger/audio/asf/data/GUID;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v9

    .line 80
    .local v9, "reserved2":I
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v10

    .line 82
    .local v10, "dataSize":J
    const-wide/16 v12, 0x0

    cmp-long v12, v10, v12

    if-eqz v12, :cond_1

    const-wide/16 v12, 0x18

    cmp-long v12, v10, v12

    if-ltz v12, :cond_0

    goto :goto_0

    :cond_0
    new-instance v12, Ljava/lang/AssertionError;

    invoke-direct {v12}, Ljava/lang/AssertionError;-><init>()V

    throw v12

    .line 83
    :cond_1
    :goto_0
    const-wide/16 v12, 0x2e

    invoke-static {v12, v13}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v12}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v12

    cmp-long v12, v12, v10

    if-nez v12, :cond_7

    .line 88
    new-instance v12, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v12}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 93
    .local v12, "bos":Ljava/io/ByteArrayOutputStream;
    new-instance v13, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;

    move-object/from16 v14, p2

    invoke-direct {v13, v14}, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;-><init>(Ljava/io/InputStream;)V

    .line 95
    .local v13, "cis":Lorg/jaudiotagger/audio/asf/io/CountingInputStream;
    :goto_1
    invoke-virtual {v13}, Lorg/jaudiotagger/audio/asf/io/CountingInputStream;->getReadCount()J

    move-result-wide v15

    cmp-long v15, v15, v10

    if-gez v15, :cond_5

    .line 97
    invoke-static {v13}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v15

    .line 98
    .local v15, "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    const/16 v16, 0x0

    .line 99
    .local v16, "handled":Z
    const/16 v17, 0x0

    move/from16 v1, v17

    .local v1, "i":I
    :goto_2
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v14

    if-ge v1, v14, :cond_3

    if-nez v16, :cond_3

    .line 100
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;

    invoke-interface {v14, v15}, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;->isApplicable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z

    move-result v14

    if-eqz v14, :cond_2

    .line 101
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;

    invoke-interface {v14, v15, v13, v12}, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;->modify(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    move-result-object v14

    .line 102
    .local v14, "modRes":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    invoke-virtual {v14}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getByteDifference()J

    move-result-wide v17

    add-long v3, v3, v17

    .line 103
    move-wide/from16 v17, v3

    .end local v3    # "difference":J
    .local v17, "difference":J
    invoke-virtual {v14}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getOccuredGUIDs()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 104
    invoke-interface {v5, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 105
    const/4 v3, 0x1

    move/from16 v16, v3

    move-wide/from16 v3, v17

    .line 99
    .end local v14    # "modRes":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    .end local v17    # "difference":J
    .restart local v3    # "difference":J
    :cond_2
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v14, p2

    goto :goto_2

    .line 108
    .end local v1    # "i":I
    :cond_3
    if-nez v16, :cond_4

    .line 109
    invoke-interface {v6, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 110
    invoke-direct {v0, v15, v13, v12}, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderModifier;->copyChunk(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 112
    .end local v15    # "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v16    # "handled":Z
    :cond_4
    move-object/from16 v1, p1

    move-object/from16 v14, p2

    goto :goto_1

    .line 114
    :cond_5
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;

    .line 117
    .local v14, "curr":Lorg/jaudiotagger/audio/asf/io/ChunkModifier;
    const/4 v15, 0x0

    invoke-interface {v14, v15, v15, v12}, Lorg/jaudiotagger/audio/asf/io/ChunkModifier;->modify(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    move-result-object v15

    .line 118
    .local v15, "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    invoke-virtual {v15}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getByteDifference()J

    move-result-wide v16

    add-long v3, v3, v16

    .line 119
    invoke-virtual {v15}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;->getOccuredGUIDs()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 120
    .end local v14    # "curr":Lorg/jaudiotagger/audio/asf/io/ChunkModifier;
    .end local v15    # "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    move-object/from16 v0, p0

    goto :goto_3

    .line 121
    :cond_6
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_HEADER_EXTENSION:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/asf/data/GUID;->getBytes()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 122
    invoke-static {v3, v4}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1, v2}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT64(JLjava/io/OutputStream;)V

    .line 123
    invoke-virtual {v8}, Lorg/jaudiotagger/audio/asf/data/GUID;->getBytes()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 124
    invoke-static {v9, v2}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT16(ILjava/io/OutputStream;)V

    .line 125
    add-long v0, v10, v3

    invoke-static {v0, v1, v2}, Lorg/jaudiotagger/audio/asf/util/Utils;->writeUINT32(JLjava/io/OutputStream;)V

    .line 126
    invoke-virtual {v12}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 127
    new-instance v0, Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v3, v4, v6}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;-><init>(IJLjava/util/Set;)V

    return-object v0

    .line 83
    .end local v12    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v13    # "cis":Lorg/jaudiotagger/audio/asf/io/CountingInputStream;
    :cond_7
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 70
    .end local v3    # "difference":J
    .end local v5    # "modders":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/asf/io/ChunkModifier;>;"
    .end local v6    # "occuredGuids":Ljava/util/Set;, "Ljava/util/Set<Lorg/jaudiotagger/audio/asf/data/GUID;>;"
    .end local v7    # "chunkLen":Ljava/math/BigInteger;
    .end local v8    # "reserved1":Lorg/jaudiotagger/audio/asf/data/GUID;
    .end local v9    # "reserved2":I
    .end local v10    # "dataSize":J
    :cond_8
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
