.class public Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;
.super Ljava/lang/Object;
.source "WriteableChunkModifer.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkModifier;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final writableChunk:Lorg/jaudiotagger/audio/asf/io/WriteableChunk;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 16
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/audio/asf/io/WriteableChunk;)V
    .locals 0
    .param p1, "chunk"    # Lorg/jaudiotagger/audio/asf/io/WriteableChunk;

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;->writableChunk:Lorg/jaudiotagger/audio/asf/io/WriteableChunk;

    .line 30
    return-void
.end method


# virtual methods
.method public isApplicable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z
    .locals 1
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 36
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;->writableChunk:Lorg/jaudiotagger/audio/asf/io/WriteableChunk;

    invoke-interface {v0}, Lorg/jaudiotagger/audio/asf/io/WriteableChunk;->getGuid()Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public modify(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    .locals 10
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "chunk"    # Ljava/io/InputStream;
    .param p3, "destination"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    const/4 v0, 0x0

    .line 44
    .local v0, "chunkDiff":I
    const-wide/16 v1, 0x0

    .line 45
    .local v1, "newSize":J
    const-wide/16 v3, 0x0

    .line 50
    .local v3, "oldSize":J
    new-instance v5, Lorg/jaudiotagger/audio/asf/io/CountingOutputstream;

    invoke-direct {v5, p3}, Lorg/jaudiotagger/audio/asf/io/CountingOutputstream;-><init>(Ljava/io/OutputStream;)V

    move-object p3, v5

    .line 51
    iget-object v5, p0, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;->writableChunk:Lorg/jaudiotagger/audio/asf/io/WriteableChunk;

    invoke-interface {v5}, Lorg/jaudiotagger/audio/asf/io/WriteableChunk;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 52
    iget-object v5, p0, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;->writableChunk:Lorg/jaudiotagger/audio/asf/io/WriteableChunk;

    invoke-interface {v5, p3}, Lorg/jaudiotagger/audio/asf/io/WriteableChunk;->writeInto(Ljava/io/OutputStream;)J

    move-result-wide v1

    .line 53
    iget-object v5, p0, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;->writableChunk:Lorg/jaudiotagger/audio/asf/io/WriteableChunk;

    invoke-interface {v5}, Lorg/jaudiotagger/audio/asf/io/WriteableChunk;->getCurrentAsfChunkSize()J

    move-result-wide v5

    cmp-long v5, v1, v5

    if-nez v5, :cond_1

    .line 59
    move-object v5, p3

    check-cast v5, Lorg/jaudiotagger/audio/asf/io/CountingOutputstream;

    invoke-virtual {v5}, Lorg/jaudiotagger/audio/asf/io/CountingOutputstream;->getCount()J

    move-result-wide v5

    cmp-long v5, v5, v1

    if-nez v5, :cond_0

    .line 60
    if-nez p1, :cond_2

    .line 61
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 59
    :cond_0
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    .line 53
    :cond_1
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    .line 65
    :cond_2
    :goto_0
    if-eqz p1, :cond_5

    .line 66
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;->isApplicable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 67
    iget-object v5, p0, Lorg/jaudiotagger/audio/asf/io/WriteableChunkModifer;->writableChunk:Lorg/jaudiotagger/audio/asf/io/WriteableChunk;

    invoke-interface {v5}, Lorg/jaudiotagger/audio/asf/io/WriteableChunk;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 68
    add-int/lit8 v0, v0, -0x1

    .line 70
    :cond_3
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v3

    .line 71
    const-wide/16 v5, 0x18

    sub-long v5, v3, v5

    invoke-virtual {p2, v5, v6}, Ljava/io/InputStream;->skip(J)J

    goto :goto_1

    .line 66
    :cond_4
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    .line 73
    :cond_5
    :goto_1
    new-instance v5, Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    sub-long v6, v1, v3

    const/4 v8, 0x1

    new-array v8, v8, [Lorg/jaudiotagger/audio/asf/data/GUID;

    const/4 v9, 0x0

    aput-object p1, v8, v9

    invoke-direct {v5, v0, v6, v7, v8}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;-><init>(IJ[Lorg/jaudiotagger/audio/asf/data/GUID;)V

    return-object v5
.end method
