.class public Lorg/jaudiotagger/audio/aiff/chunk/AnnotationChunk;
.super Lorg/jaudiotagger/audio/aiff/chunk/TextChunk;
.source "AnnotationChunk.java"


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/audio/iff/ChunkHeader;Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;)V
    .locals 0
    .param p1, "chunkHeader"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p2, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p3, "aiffAudioHeader"    # Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lorg/jaudiotagger/audio/aiff/chunk/TextChunk;-><init>(Lorg/jaudiotagger/audio/iff/ChunkHeader;Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;)V

    .line 24
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lorg/jaudiotagger/audio/aiff/chunk/AnnotationChunk;->aiffAudioHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/aiff/chunk/AnnotationChunk;->readChunkText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->addAnnotation(Ljava/lang/String;)V

    .line 29
    const/4 v0, 0x1

    return v0
.end method
