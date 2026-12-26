.class public Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;
.super Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;
.source "OpusVorbisTagReader.java"


# instance fields
.field private tagReader:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;-><init>()V

    .line 18
    new-instance v0, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->tagReader:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;

    return-void
.end method


# virtual methods
.method protected convertToVorbisCommentPacket(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/io/RandomAccessFile;)[B
    .locals 6
    .param p1, "startPage"    # Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    .param p2, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;
        }
    .end annotation

    .line 72
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 75
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v1

    sget v3, Lorg/jaudiotagger/audio/opus/OpusHeader;->TAGS_CAPTURE_PATTERN_LENGTH:I

    sub-int/2addr v1, v3

    new-array v1, v1, [B

    .line 76
    .local v1, "packet":[B
    invoke-virtual {p2, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 77
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 79
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_3

    invoke-virtual {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 85
    :cond_0
    :goto_0
    sget-object v3, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v5, "Reading comment page"

    invoke-virtual {v3, v5}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 86
    invoke-static {p2}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v3

    .line 87
    .local v3, "nextPageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v5

    new-array v1, v5, [B

    .line 88
    invoke-virtual {p2, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 89
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 93
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v4, :cond_1

    .line 94
    sget-object v2, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Comments finish on Page because there is another packet on this page"

    invoke-virtual {v2, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 95
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 99
    :cond_1
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v5

    if-nez v5, :cond_2

    .line 100
    sget-object v2, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Comments finish on Page because this packet is complete"

    invoke-virtual {v2, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 103
    .end local v3    # "nextPageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    :cond_2
    goto :goto_0

    .line 80
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2
.end method

.method public isVorbisCommentHeader([B)Z
    .locals 4
    .param p1, "headerData"    # [B

    .line 108
    new-instance v0, Ljava/lang/String;

    sget v1, Lorg/jaudiotagger/audio/opus/OpusHeader;->TAGS_CAPTURE_PATTERN_LENGTH:I

    const-string v2, "ISO-8859-1"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v0, p1, v3, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 109
    .local v0, "opusTags":Ljava/lang/String;
    const-string v1, "OpusTags"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/tag/Tag;
    .locals 4
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    sget-object v0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v1, "Starting to read ogg vorbis tag from file:"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 32
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->readRawPacketData(Ljava/io/RandomAccessFile;)[B

    move-result-object v0

    .line 35
    .local v0, "rawVorbisCommentData":[B
    iget-object v1, p0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->tagReader:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;->read([BZ)Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v1

    .line 36
    .local v1, "tag":Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;
    sget-object v2, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v3, "CompletedReadCommentTag"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 37
    return-object v1
.end method

.method public readRawPacketData(Ljava/io/RandomAccessFile;)[B
    .locals 5
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    sget-object v0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v1, "Read 1st page"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 51
    invoke-static {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v0

    .line 53
    .local v0, "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {p1, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 55
    sget-object v1, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v2, "Read 2nd page"

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 57
    invoke-static {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v0

    .line 60
    sget v1, Lorg/jaudiotagger/audio/opus/OpusHeader;->TAGS_CAPTURE_PATTERN_LENGTH:I

    new-array v1, v1, [B

    .line 61
    .local v1, "b":[B
    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 62
    invoke-virtual {p0, v1}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->isVorbisCommentHeader([B)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 67
    invoke-virtual {p0, v0, p1}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->convertToVorbisCommentPacket(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/io/RandomAccessFile;)[B

    move-result-object v2

    return-object v2

    .line 63
    :cond_0
    new-instance v2, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    const-string v3, "Cannot find comment block (no vorbiscomment header)"

    invoke-direct {v2, v3}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
