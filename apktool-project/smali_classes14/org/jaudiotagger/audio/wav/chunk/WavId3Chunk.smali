.class public Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "WavId3Chunk.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private wavTag:Lorg/jaudiotagger/tag/wav/WavTag;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-string v0, "org.jaudiotagger.audio.wav.chunk"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;Lorg/jaudiotagger/tag/wav/WavTag;)V
    .locals 0
    .param p1, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p2, "chunkHeader"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p3, "tag"    # Lorg/jaudiotagger/tag/wav/WavTag;

    .line 32
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 33
    iput-object p3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->wavTag:Lorg/jaudiotagger/tag/wav/WavTag;

    .line 34
    return-void
.end method

.method private isId3v2Tag(Ljava/nio/ByteBuffer;)Z
    .locals 3
    .param p1, "headerData"    # Ljava/nio/ByteBuffer;

    .line 81
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    .line 82
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    sget-object v2, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->TAG_ID:[B

    aget-byte v2, v2, v0

    if-eq v1, v2, :cond_0

    .line 83
    const/4 v1, 0x0

    return v1

    .line 81
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 86
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public readChunk()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v0}, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->isId3v2Tag(Ljava/nio/ByteBuffer;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 39
    sget-object v0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->logger:Ljava/util/logging/Logger;

    const-string v2, "Invalid ID3 header for ID3 chunk"

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->severe(Ljava/lang/String;)V

    .line 40
    return v1

    .line 43
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 45
    .local v0, "version":I
    packed-switch v0, :pswitch_data_0

    .line 59
    return v1

    .line 55
    :pswitch_0
    new-instance v2, Lorg/jaudiotagger/tag/id3/ID3v24Tag;

    invoke-direct {v2}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;-><init>()V

    .line 56
    .local v2, "id3Tag":Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;
    sget-object v3, Lorg/jaudiotagger/audio/AudioFile;->logger:Ljava/util/logging/Logger;

    const-string v4, "Reading ID3V2.4 tag"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 57
    goto :goto_0

    .line 51
    .end local v2    # "id3Tag":Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;
    :pswitch_1
    new-instance v2, Lorg/jaudiotagger/tag/id3/ID3v23Tag;

    invoke-direct {v2}, Lorg/jaudiotagger/tag/id3/ID3v23Tag;-><init>()V

    .line 52
    .restart local v2    # "id3Tag":Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;
    sget-object v3, Lorg/jaudiotagger/audio/AudioFile;->logger:Ljava/util/logging/Logger;

    const-string v4, "Reading ID3V2.3 tag"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 53
    goto :goto_0

    .line 47
    .end local v2    # "id3Tag":Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;
    :pswitch_2
    new-instance v2, Lorg/jaudiotagger/tag/id3/ID3v22Tag;

    invoke-direct {v2}, Lorg/jaudiotagger/tag/id3/ID3v22Tag;-><init>()V

    .line 48
    .restart local v2    # "id3Tag":Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;
    sget-object v3, Lorg/jaudiotagger/audio/AudioFile;->logger:Ljava/util/logging/Logger;

    const-string v4, "Reading ID3V2.2 tag"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 49
    nop

    .line 62
    :goto_0
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->chunkHeader:Lorg/jaudiotagger/audio/iff/ChunkHeader;

    invoke-virtual {v3}, Lorg/jaudiotagger/audio/iff/ChunkHeader;->getStartLocationInFile()J

    move-result-wide v3

    const-wide/16 v5, 0x8

    add-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->setStartLocationInFile(J)V

    .line 63
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->chunkHeader:Lorg/jaudiotagger/audio/iff/ChunkHeader;

    invoke-virtual {v3}, Lorg/jaudiotagger/audio/iff/ChunkHeader;->getStartLocationInFile()J

    move-result-wide v3

    add-long/2addr v3, v5

    iget-object v5, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->chunkHeader:Lorg/jaudiotagger/audio/iff/ChunkHeader;

    invoke-virtual {v5}, Lorg/jaudiotagger/audio/iff/ChunkHeader;->getSize()J

    move-result-wide v5

    add-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->setEndLocationInFile(J)V

    .line 65
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->wavTag:Lorg/jaudiotagger/tag/wav/WavTag;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/tag/wav/WavTag;->setExistingId3Tag(Z)V

    .line 66
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->wavTag:Lorg/jaudiotagger/tag/wav/WavTag;

    invoke-virtual {v3, v2}, Lorg/jaudiotagger/tag/wav/WavTag;->setID3Tag(Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;)V

    .line 67
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 69
    :try_start_0
    iget-object v3, p0, Lorg/jaudiotagger/audio/wav/chunk/WavId3Chunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v3}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->read(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Lorg/jaudiotagger/tag/TagException; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    nop

    .line 74
    return v4

    .line 70
    :catch_0
    move-exception v3

    .line 71
    .local v3, "e":Lorg/jaudiotagger/tag/TagException;
    sget-object v4, Lorg/jaudiotagger/audio/AudioFile;->logger:Ljava/util/logging/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception reading ID3 tag: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lorg/jaudiotagger/tag/TagException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    .line 72
    return v1

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
