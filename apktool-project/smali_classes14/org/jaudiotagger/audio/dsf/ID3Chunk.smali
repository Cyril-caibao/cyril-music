.class public Lorg/jaudiotagger/audio/dsf/ID3Chunk;
.super Ljava/lang/Object;
.source "ID3Chunk.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private dataBuffer:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const-string v0, "org.jaudiotagger.audio.generic.ID3Chunk"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/dsf/ID3Chunk;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "dataBuffer"    # Ljava/nio/ByteBuffer;

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lorg/jaudiotagger/audio/dsf/ID3Chunk;->dataBuffer:Ljava/nio/ByteBuffer;

    .line 28
    return-void
.end method

.method public static readChunk(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/dsf/ID3Chunk;
    .locals 5
    .param p0, "dataBuffer"    # Ljava/nio/ByteBuffer;

    .line 18
    invoke-static {p0}, Lorg/jaudiotagger/audio/generic/Utils;->readThreeBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    .line 19
    .local v0, "type":Ljava/lang/String;
    sget-object v1, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->ID3:Lorg/jaudiotagger/audio/dsf/DsfChunkType;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 20
    new-instance v1, Lorg/jaudiotagger/audio/dsf/ID3Chunk;

    invoke-direct {v1, p0}, Lorg/jaudiotagger/audio/dsf/ID3Chunk;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v1

    .line 22
    :cond_0
    sget-object v1, Lorg/jaudiotagger/audio/dsf/ID3Chunk;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid type:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " where expected ID3 tag"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 23
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public getDataBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 31
    iget-object v0, p0, Lorg/jaudiotagger/audio/dsf/ID3Chunk;->dataBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method
