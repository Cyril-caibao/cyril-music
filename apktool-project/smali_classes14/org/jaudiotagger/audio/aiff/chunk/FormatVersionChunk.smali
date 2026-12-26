.class public Lorg/jaudiotagger/audio/aiff/chunk/FormatVersionChunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "FormatVersionChunk.java"


# instance fields
.field private aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/audio/iff/ChunkHeader;Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;)V
    .locals 0
    .param p1, "chunkHeader"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p2, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p3, "aiffAudioHeader"    # Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    .line 45
    invoke-direct {p0, p2, p1}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 46
    iput-object p3, p0, Lorg/jaudiotagger/audio/aiff/chunk/FormatVersionChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    .line 47
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 4

    .line 56
    iget-object v0, p0, Lorg/jaudiotagger/audio/aiff/chunk/FormatVersionChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    int-to-long v0, v0

    .line 59
    .local v0, "rawTimestamp":J
    invoke-static {v0, v1}, Lorg/jaudiotagger/audio/aiff/AiffUtil;->timestampToDate(J)Ljava/util/Date;

    move-result-object v2

    .line 60
    .local v2, "timestamp":Ljava/util/Date;
    iget-object v3, p0, Lorg/jaudiotagger/audio/aiff/chunk/FormatVersionChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v3, v2}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->setTimestamp(Ljava/util/Date;)V

    .line 61
    const/4 v3, 0x1

    return v3
.end method
