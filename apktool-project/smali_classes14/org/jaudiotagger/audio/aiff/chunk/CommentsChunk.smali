.class public Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;
.super Lorg/jaudiotagger/audio/iff/Chunk;
.source "CommentsChunk.java"


# static fields
.field private static final COUNT_LENGTH:I = 0x2

.field private static final MARKERID_LENGTH:I = 0x2

.field private static final TIMESTAMP_LENGTH:I = 0x4


# instance fields
.field private aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/audio/iff/ChunkHeader;Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;)V
    .locals 0
    .param p1, "chunkHeader"    # Lorg/jaudiotagger/audio/iff/ChunkHeader;
    .param p2, "chunkData"    # Ljava/nio/ByteBuffer;
    .param p3, "aiffAudioHeader"    # Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    .line 63
    invoke-direct {p0, p2, p1}, Lorg/jaudiotagger/audio/iff/Chunk;-><init>(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/iff/ChunkHeader;)V

    .line 64
    iput-object p3, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    .line 65
    return-void
.end method


# virtual methods
.method public readChunk()Z
    .locals 11

    .line 74
    iget-object v0, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v0

    .line 77
    .local v0, "numComments":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 78
    iget-object v2, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-static {v2}, Lorg/jaudiotagger/audio/generic/Utils;->u(I)J

    move-result-wide v2

    .line 79
    .local v2, "timestamp":J
    invoke-static {v2, v3}, Lorg/jaudiotagger/audio/aiff/AiffUtil;->timestampToDate(J)Ljava/util/Date;

    move-result-object v4

    .line 80
    .local v4, "jTimestamp":Ljava/util/Date;
    iget-object v5, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    invoke-static {v5}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v5

    .line 81
    .local v5, "marker":I
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    invoke-static {v6}, Lorg/jaudiotagger/audio/generic/Utils;->u(S)I

    move-result v6

    .line 83
    .local v6, "count":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->chunkData:Ljava/nio/ByteBuffer;

    const-string v9, "ISO-8859-1"

    invoke-static {v9}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v9

    const/4 v10, 0x0

    invoke-static {v8, v10, v6, v9}, Lorg/jaudiotagger/audio/generic/Utils;->getString(Ljava/nio/ByteBuffer;IILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v4}, Lorg/jaudiotagger/audio/aiff/AiffUtil;->formatDate(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 84
    .local v7, "text":Ljava/lang/String;
    rem-int/lit8 v8, v6, 0x2

    if-eqz v8, :cond_0

    .line 86
    iget-object v8, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->chunkData:Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->get()B

    .line 88
    :cond_0
    iget-object v8, p0, Lorg/jaudiotagger/audio/aiff/chunk/CommentsChunk;->aiffHeader:Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;

    invoke-virtual {v8, v7}, Lorg/jaudiotagger/audio/aiff/AiffAudioHeader;->addComment(Ljava/lang/String;)V

    .line 77
    .end local v2    # "timestamp":J
    .end local v4    # "jTimestamp":Ljava/util/Date;
    .end local v5    # "marker":I
    .end local v6    # "count":I
    .end local v7    # "text":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 90
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x1

    return v1
.end method
