.class public Lorg/jaudiotagger/audio/aiff/chunk/SoundChunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "SoundChunk.java"


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/audio/iff/ChunkHeader;Ljava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "chunkHeader"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p2, "chunkData"    # Ljava/nio/ByteBuffer;

    .line 20
    invoke-direct {p0, p2, p1}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 21
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 1

    .line 30
    const/4 v0, 0x1

    return v0
.end method
