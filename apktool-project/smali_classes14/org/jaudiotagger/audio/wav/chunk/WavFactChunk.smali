.class public Lorg/jaudiotagger/audio/wav/chunk/WavFactChunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "WavFactChunk.java"


# instance fields
.field private info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

.field private isValid:Z


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;Lorg/jaudiotagger/audio/generic/GenericAudioHeader;)V
    .locals 1
    .param p1, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p2, "hdr"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p3, "info"    # Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    .line 40
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 35
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFactChunk;->isValid:Z

    .line 41
    iput-object p3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFactChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    .line 42
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 3

    .line 45
    iget-object v0, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFactChunk;->info:Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    iget-object v1, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFactChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->u(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setNoOfSamples(Ljava/lang/Long;)V

    .line 46
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 51
    const-string v0, "Fact Chunk:\n"

    .line 52
    .local v0, "out":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "Is valid?: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lorg/jaudiotagger/audio/wav/chunk/WavFactChunk;->isValid:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 53
    return-object v0
.end method
