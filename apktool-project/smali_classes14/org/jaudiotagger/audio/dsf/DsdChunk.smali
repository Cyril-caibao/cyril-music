.class public Lorg/jaudiotagger/audio/dsf/DsdChunk;
.super Ljava/lang/Object;
.source "DsdChunk.java"


# static fields
.field public static final CHUNKSIZE_LENGTH:I = 0x8

.field public static final DSD_HEADER_LENGTH:I

.field public static final FILESIZE_LENGTH:I = 0x8

.field public static final FMT_CHUNK_MIN_DATA_SIZE_:I = 0x28

.field public static final METADATA_OFFSET_LENGTH:I = 0x8


# instance fields
.field private chunkSizeLength:J

.field private fileLength:J

.field private metadataOffset:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    sget v0, Lorg/jaudiotagger/audio/iff/IffHeaderChunk;->SIGNATURE_LENGTH:I

    add-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x8

    sput v0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->DSD_HEADER_LENGTH:I

    return-void
.end method

.method private constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "dataBuffer"    # Ljava/nio/ByteBuffer;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->chunkSizeLength:J

    .line 35
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->fileLength:J

    .line 36
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->metadataOffset:J

    .line 37
    return-void
.end method

.method public static readChunk(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/dsf/DsdChunk;
    .locals 2
    .param p0, "dataBuffer"    # Ljava/nio/ByteBuffer;

    .line 26
    invoke-static {p0}, Lorg/jaudiotagger/audio/generic/Utils;->readFourBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    .line 27
    .local v0, "type":Ljava/lang/String;
    sget-object v1, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->DSD:Lorg/jaudiotagger/audio/dsf/DsfChunkType;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 28
    new-instance v1, Lorg/jaudiotagger/audio/dsf/DsdChunk;

    invoke-direct {v1, p0}, Lorg/jaudiotagger/audio/dsf/DsdChunk;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v1

    .line 30
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public getChunkSizeLength()J
    .locals 2

    .line 48
    iget-wide v0, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->chunkSizeLength:J

    return-wide v0
.end method

.method public getFileLength()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->fileLength:J

    return-wide v0
.end method

.method public getMetadataOffset()J
    .locals 2

    .line 64
    iget-wide v0, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->metadataOffset:J

    return-wide v0
.end method

.method public setChunkSizeLength(J)V
    .locals 0
    .param p1, "chunkSizeLength"    # J

    .line 52
    iput-wide p1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->chunkSizeLength:J

    .line 53
    return-void
.end method

.method public setFileLength(J)V
    .locals 0
    .param p1, "fileLength"    # J

    .line 60
    iput-wide p1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->fileLength:J

    .line 61
    return-void
.end method

.method public setMetadataOffset(J)V
    .locals 0
    .param p1, "metadataOffset"    # J

    .line 68
    iput-wide p1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->metadataOffset:J

    .line 69
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ChunkSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->chunkSizeLength:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":fileLength:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->fileLength:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":metadata:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->metadataOffset:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write()Ljava/nio/ByteBuffer;
    .locals 3

    .line 77
    sget v0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->DSD_HEADER_LENGTH:I

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 78
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 79
    sget-object v1, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->DSD:Lorg/jaudiotagger/audio/dsf/DsfChunkType;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/dsf/DsfChunkType;->getCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "US-ASCII"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 80
    iget-wide v1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->chunkSizeLength:J

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 81
    iget-wide v1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->fileLength:J

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 82
    iget-wide v1, p0, Lorg/jaudiotagger/audio/dsf/DsdChunk;->metadataOffset:J

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 83
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 84
    return-object v0
.end method
