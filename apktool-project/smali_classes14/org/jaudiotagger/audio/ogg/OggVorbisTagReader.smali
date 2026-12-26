.class public Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;
.super Ljava/lang/Object;
.source "OggVorbisTagReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader$OggVorbisHeaderSizes;
    }
.end annotation


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private vorbisCommentReader:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-string v0, "org.jaudiotagger.audio.ogg"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->vorbisCommentReader:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;

    .line 52
    return-void
.end method


# virtual methods
.method protected convertToVorbisCommentPacket(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/io/RandomAccessFile;)[B
    .locals 6
    .param p1, "startVorbisCommentPage"    # Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    .param p2, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v1

    sget v3, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    sub-int/2addr v1, v3

    new-array v1, v1, [B

    .line 143
    .local v1, "b":[B
    invoke-virtual {p2, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 144
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 148
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v4, :cond_0

    .line 149
    sget-object v2, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v3, "Comments finish on 2nd Page because there is another packet on this page"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 154
    :cond_0
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPage()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 155
    sget-object v2, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v3, "Comments finish on 2nd Page because this packet is complete"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 156
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 162
    :cond_1
    :goto_0
    sget-object v3, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v5, "Reading next page"

    invoke-virtual {v3, v5}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 163
    invoke-static {p2}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v3

    .line 164
    .local v3, "currentHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v5

    new-array v1, v5, [B

    .line 165
    invoke-virtual {p2, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 166
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 170
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v4, :cond_2

    .line 171
    sget-object v2, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Comments finish on Page because there is another packet on this page"

    invoke-virtual {v2, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 172
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 176
    :cond_2
    invoke-virtual {v3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v5

    if-nez v5, :cond_3

    .line 177
    sget-object v2, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Comments finish on Page because this packet is complete"

    invoke-virtual {v2, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 180
    .end local v3    # "currentHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    :cond_3
    goto :goto_0
.end method

.method public convertToVorbisSetupHeaderPacketAndAdditionalPackets(JLjava/io/RandomAccessFile;)[B
    .locals 9
    .param p1, "fileOffsetOfStartingOggPage"    # J
    .param p3, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 198
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {p3, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 201
    invoke-static {p3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v1

    .line 205
    .local v1, "setupPageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-le v2, v4, :cond_0

    .line 206
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v2

    invoke-virtual {p3, v2}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    .line 210
    :cond_0
    sget v2, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    add-int/2addr v2, v4

    new-array v2, v2, [B

    .line 211
    .local v2, "b":[B
    invoke-virtual {p3, v2}, Ljava/io/RandomAccessFile;->read([B)I

    .line 212
    invoke-virtual {p0, v2}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->isVorbisSetupHeader([B)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 217
    invoke-virtual {p3}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v5

    sget v7, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    add-int/2addr v7, v4

    int-to-long v7, v7

    sub-long/2addr v5, v7

    invoke-virtual {p3, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 220
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v4, :cond_1

    .line 221
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v5

    new-array v2, v5, [B

    .line 222
    invoke-virtual {p3, v2}, Ljava/io/RandomAccessFile;->read([B)I

    .line 223
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_0

    .line 225
    :cond_1
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v5

    new-array v2, v5, [B

    .line 226
    invoke-virtual {p3, v2}, Ljava/io/RandomAccessFile;->read([B)I

    .line 227
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 231
    :goto_0
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_5

    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v6, :cond_2

    goto :goto_2

    .line 246
    :cond_2
    :goto_1
    sget-object v5, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v6, "Reading another page"

    invoke-virtual {v5, v6}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 247
    invoke-static {p3}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v5

    .line 248
    .local v5, "currentHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v6

    new-array v2, v6, [B

    .line 249
    invoke-virtual {p3, v2}, Ljava/io/RandomAccessFile;->read([B)I

    .line 250
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 254
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v4, :cond_3

    .line 255
    sget-object v3, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Setup header finishes on this page"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 256
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    return-object v3

    .line 260
    :cond_3
    invoke-virtual {v5}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v6

    if-nez v6, :cond_4

    .line 261
    sget-object v3, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Setup header finish on Page because this packet is complete"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 262
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    return-object v3

    .line 264
    .end local v5    # "currentHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    :cond_4
    goto :goto_1

    .line 232
    :cond_5
    :goto_2
    sget-object v3, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Setupheader finishes on this page"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 233
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v6, :cond_6

    .line 234
    const/4 v3, 0x2

    .local v3, "i":I
    :goto_3
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 235
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v4

    new-array v2, v4, [B

    .line 236
    invoke-virtual {p3, v2}, Ljava/io/RandomAccessFile;->read([B)I

    .line 237
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 234
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 240
    .end local v3    # "i":I
    :cond_6
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    return-object v3

    .line 213
    :cond_7
    new-instance v3, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    const-string v4, "Unable to find setup header(2), unable to write ogg file"

    invoke-direct {v3, v4}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public isVorbisCommentHeader([B)Z
    .locals 5
    .param p1, "headerData"    # [B

    .line 115
    new-instance v0, Ljava/lang/String;

    sget v1, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    const-string v2, "ISO-8859-1"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v0, p1, v3, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 116
    .local v0, "vorbis":Ljava/lang/String;
    const/4 v1, 0x0

    aget-byte v2, p1, v1

    sget-object v4, Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;->COMMENT_HEADER:Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;->getType()I

    move-result v4

    if-ne v2, v4, :cond_0

    const-string v2, "vorbis"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    return v3
.end method

.method public isVorbisSetupHeader([B)Z
    .locals 5
    .param p1, "headerData"    # [B

    .line 126
    new-instance v0, Ljava/lang/String;

    sget v1, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    const-string v2, "ISO-8859-1"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v0, p1, v3, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 127
    .local v0, "vorbis":Ljava/lang/String;
    const/4 v1, 0x0

    aget-byte v2, p1, v1

    sget-object v4, Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;->SETUP_HEADER:Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/VorbisPacketType;->getType()I

    move-result v4

    if-ne v2, v4, :cond_0

    const-string v2, "vorbis"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    return v3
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

    .line 66
    sget-object v0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v1, "Starting to read ogg vorbis tag from file:"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->readRawPacketData(Ljava/io/RandomAccessFile;)[B

    move-result-object v0

    .line 70
    .local v0, "rawVorbisCommentData":[B
    iget-object v1, p0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->vorbisCommentReader:Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentReader;->read([BZ)Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v1

    .line 71
    .local v1, "tag":Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;
    sget-object v2, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v3, "CompletedReadCommentTag"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 72
    return-object v1
.end method

.method public readOggVorbisHeaderSizes(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader$OggVorbisHeaderSizes;
    .locals 26
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 277
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v3, "Started to read comment and setup header sizes:"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 280
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v2

    .line 283
    .local v2, "filepointer":J
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 287
    .local v4, "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    const/4 v5, 0x0

    .line 290
    .local v5, "commentHeaderSize":I
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    .line 292
    .local v6, "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v7

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v9

    int-to-long v9, v9

    add-long/2addr v7, v9

    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 295
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    .line 296
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v7

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getSegmentTable()[B

    move-result-object v9

    array-length v9, v9

    add-int/lit8 v9, v9, 0x1b

    int-to-long v9, v9

    sub-long/2addr v7, v9

    .line 299
    .local v7, "commentHeaderStartPosition":J
    sget v9, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    const/4 v10, 0x1

    add-int/2addr v9, v10

    new-array v9, v9, [B

    .line 300
    .local v9, "b":[B
    invoke-virtual {v1, v9}, Ljava/io/RandomAccessFile;->read([B)I

    .line 301
    invoke-virtual {v0, v9}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->isVorbisCommentHeader([B)Z

    move-result v11

    if-eqz v11, :cond_10

    .line 304
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v11

    sget v13, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    add-int/2addr v13, v10

    int-to-long v13, v13

    sub-long/2addr v11, v13

    invoke-virtual {v1, v11, v12}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 305
    sget-object v11, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Found start of comment header at:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 309
    :goto_0
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v11

    .line 310
    .local v11, "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    const/4 v12, 0x0

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v13}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v13

    add-int/2addr v5, v13

    .line 311
    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v13}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v13

    invoke-virtual {v1, v13}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    .line 315
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    if-gt v13, v10, :cond_1

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v13

    if-nez v13, :cond_0

    goto :goto_1

    .line 320
    :cond_0
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    .line 321
    .end local v11    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    goto :goto_0

    .line 317
    .restart local v11    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_1
    :goto_1
    sget-object v13, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Found end of comment:size:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "finishes at file position:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    move-object/from16 v16, v11

    .end local v11    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v16, "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v10

    invoke-virtual {v14, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v10}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 318
    nop

    .line 325
    .end local v16    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    const-string v11, "Found start of vorbis setup header at file position:"

    const-string v13, "finishes at:"

    const-string v14, "Found end of setupheader:size:"

    const-string v15, " to setup header size"

    const-string v12, "Adding:"

    move-object/from16 v18, v4

    const/4 v4, 0x1

    .end local v4    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v18, "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    if-ne v10, v4, :cond_8

    .line 326
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    .line 327
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v10

    .line 328
    .local v10, "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v4

    move-object/from16 v19, v9

    const/4 v9, 0x0

    .end local v9    # "b":[B
    .local v19, "b":[B
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    .line 331
    .local v4, "packet":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;
    sget v9, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    const/16 v16, 0x1

    add-int/lit8 v9, v9, 0x1

    new-array v9, v9, [B

    .line 332
    .end local v19    # "b":[B
    .restart local v9    # "b":[B
    invoke-virtual {v1, v9}, Ljava/io/RandomAccessFile;->read([B)I

    .line 333
    invoke-virtual {v0, v9}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->isVorbisSetupHeader([B)Z

    move-result v19

    if-eqz v19, :cond_7

    .line 336
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v19

    sget v21, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    move-object/from16 v22, v9

    .end local v9    # "b":[B
    .local v22, "b":[B
    add-int/lit8 v9, v21, 0x1

    move-wide/from16 v23, v7

    .end local v7    # "commentHeaderStartPosition":J
    .local v23, "commentHeaderStartPosition":J
    int-to-long v7, v9

    sub-long v7, v19, v7

    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 337
    sget-object v7, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-wide/from16 v20, v2

    .end local v2    # "filepointer":J
    .local v20, "filepointer":J
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v2

    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 340
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v2

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getSegmentTable()[B

    move-result-object v7

    array-length v7, v7

    add-int/lit8 v7, v7, 0x1b

    int-to-long v7, v7

    sub-long/2addr v2, v7

    .line 343
    .local v2, "setupHeaderStartPosition":J
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v7

    .line 344
    .local v7, "setupHeaderSize":I
    sget-object v8, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 347
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    .line 351
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x1

    if-gt v8, v9, :cond_5

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v9

    if-nez v9, :cond_2

    goto/16 :goto_4

    .line 359
    :cond_2
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    .line 360
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v9

    .line 362
    .end local v10    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v9, "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :goto_2
    const/4 v10, 0x0

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v11}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v11

    add-int/2addr v7, v11

    .line 363
    sget-object v11, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual/range {v17 .. v17}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 364
    const/4 v8, 0x0

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v10}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    .line 365
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v8

    const/4 v10, 0x1

    if-gt v8, v10, :cond_4

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v10

    if-nez v10, :cond_3

    goto :goto_3

    .line 374
    :cond_3
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    goto :goto_2

    .line 367
    :cond_4
    :goto_3
    sget-object v10, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 368
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    const/4 v8, 0x1

    if-le v10, v8, :cond_6

    .line 369
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    invoke-interface {v9, v8, v10}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v8

    move-object/from16 v18, v8

    .end local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v8, "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    goto :goto_5

    .line 352
    .end local v8    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .end local v9    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v10    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_5
    :goto_4
    sget-object v8, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v11

    invoke-virtual {v9, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 353
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x1

    if-le v8, v9, :cond_6

    .line 354
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v8

    invoke-interface {v10, v9, v8}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v8

    move-object/from16 v18, v8

    .line 377
    .end local v10    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_6
    :goto_5
    move-object v0, v4

    move-object/from16 v4, v18

    move-object/from16 v9, v22

    goto/16 :goto_9

    .line 334
    .end local v20    # "filepointer":J
    .end local v22    # "b":[B
    .end local v23    # "commentHeaderStartPosition":J
    .local v2, "filepointer":J
    .local v7, "commentHeaderStartPosition":J
    .local v9, "b":[B
    .restart local v10    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_7
    move-wide/from16 v20, v2

    .end local v2    # "filepointer":J
    .restart local v20    # "filepointer":J
    new-instance v2, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v3, Lorg/jaudiotagger/logging/ErrorMessage;->OGG_VORBIS_NO_VORBIS_HEADER_FOUND:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v3}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 380
    .end local v4    # "packet":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;
    .end local v10    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .end local v20    # "filepointer":J
    .restart local v2    # "filepointer":J
    :cond_8
    move-wide/from16 v20, v2

    move-wide/from16 v23, v7

    move-object/from16 v19, v9

    .end local v2    # "filepointer":J
    .end local v7    # "commentHeaderStartPosition":J
    .end local v9    # "b":[B
    .restart local v19    # "b":[B
    .restart local v20    # "filepointer":J
    .restart local v23    # "commentHeaderStartPosition":J
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v3

    const/4 v2, 0x1

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    .line 381
    .restart local v4    # "packet":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v3

    .line 384
    .local v3, "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    sget v7, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    add-int/2addr v7, v2

    new-array v9, v7, [B

    .line 385
    .end local v19    # "b":[B
    .restart local v9    # "b":[B
    invoke-virtual {v1, v9}, Ljava/io/RandomAccessFile;->read([B)I

    .line 386
    invoke-virtual {v0, v9}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->isVorbisSetupHeader([B)Z

    move-result v7

    if-eqz v7, :cond_f

    .line 390
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v7

    sget v10, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    add-int/2addr v10, v2

    move-object/from16 v16, v3

    .end local v3    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v16    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    int-to-long v2, v10

    sub-long/2addr v7, v2

    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 391
    sget-object v2, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 394
    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v2

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getSegmentTable()[B

    move-result-object v7

    array-length v7, v7

    add-int/lit8 v7, v7, 0x1b

    int-to-long v7, v7

    sub-long/2addr v2, v7

    .line 395
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v7

    const/4 v8, 0x0

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v7}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v7

    int-to-long v7, v7

    sub-long/2addr v2, v7

    .line 398
    .local v2, "setupHeaderStartPosition":J
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v7

    .line 399
    .local v7, "setupHeaderSize":I
    sget-object v8, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 402
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    .line 406
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v8

    const/4 v10, 0x2

    if-gt v8, v10, :cond_d

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v8

    if-nez v8, :cond_9

    goto/16 :goto_8

    .line 414
    :cond_9
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    .line 415
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPacketList()Ljava/util/List;

    move-result-object v8

    .line 417
    .end local v16    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v8, "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :goto_6
    const/4 v10, 0x0

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v11}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v11

    add-int/2addr v7, v11

    .line 418
    sget-object v11, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v0, 0x0

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual/range {v16 .. v16}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 419
    const/4 v0, 0x0

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;

    invoke-virtual {v10}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;->getLength()I

    move-result v10

    invoke-virtual {v1, v10}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    .line 420
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    const/4 v11, 0x1

    if-gt v10, v11, :cond_b

    invoke-virtual {v6}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isLastPacketIncomplete()Z

    move-result v11

    if-nez v11, :cond_a

    goto :goto_7

    .line 429
    :cond_a
    invoke-static/range {p1 .. p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v6

    move-object/from16 v0, p0

    goto :goto_6

    .line 422
    :cond_b
    :goto_7
    sget-object v0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 423
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    const/4 v10, 0x1

    if-le v0, v10, :cond_c

    .line 424
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v8, v10, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    move-object/from16 v25, v4

    move-object v4, v0

    move-object/from16 v0, v25

    .end local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v0, "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    goto :goto_9

    .line 423
    .end local v0    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_c
    move-object v0, v4

    move-object/from16 v4, v18

    goto :goto_9

    .line 407
    .end local v8    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v16    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_d
    :goto_8
    sget-object v0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v11

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 408
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v10, :cond_e

    .line 409
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v0

    move-object/from16 v8, v16

    .end local v16    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v8    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    invoke-interface {v8, v10, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    move-object/from16 v25, v4

    move-object v4, v0

    move-object/from16 v0, v25

    .end local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v0    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    goto :goto_9

    .line 408
    .end local v0    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .end local v8    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v16    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_e
    move-object/from16 v8, v16

    .end local v16    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v8    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    move-object v0, v4

    move-object/from16 v4, v18

    .line 435
    .end local v8    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .end local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v0, "packet":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;
    .local v4, "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :goto_9
    move-wide/from16 v14, v20

    .end local v20    # "filepointer":J
    .local v14, "filepointer":J
    invoke-virtual {v1, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 436
    new-instance v8, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader$OggVorbisHeaderSizes;

    move-object v11, v8

    move-wide/from16 v12, v23

    .end local v14    # "filepointer":J
    .restart local v20    # "filepointer":J
    move-wide v14, v2

    move/from16 v16, v5

    move/from16 v17, v7

    move-object/from16 v18, v4

    invoke-direct/range {v11 .. v18}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader$OggVorbisHeaderSizes;-><init>(JJIILjava/util/List;)V

    return-object v8

    .line 387
    .end local v0    # "packet":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;
    .end local v2    # "setupHeaderStartPosition":J
    .end local v7    # "setupHeaderSize":I
    .restart local v3    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v4, "packet":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;
    .restart local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    :cond_f
    move-object v8, v3

    .end local v3    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .restart local v8    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    sget-object v0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expecting but got:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v9}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v10

    array-length v3, v9

    int-to-long v12, v3

    sub-long/2addr v10, v12

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 388
    new-instance v0, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v2, Lorg/jaudiotagger/logging/ErrorMessage;->OGG_VORBIS_NO_VORBIS_HEADER_FOUND:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v2}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 302
    .end local v8    # "packetList":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .end local v18    # "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .end local v20    # "filepointer":J
    .end local v23    # "commentHeaderStartPosition":J
    .local v2, "filepointer":J
    .local v4, "extraPackets":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPageHeader$PacketStartAndLength;>;"
    .local v7, "commentHeaderStartPosition":J
    :cond_10
    move-wide/from16 v20, v2

    .end local v2    # "filepointer":J
    .restart local v20    # "filepointer":J
    new-instance v0, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    const-string v2, "Cannot find comment block (no vorbiscomment header)"

    invoke-direct {v0, v2}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v0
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

    .line 84
    sget-object v0, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v1, "Read 1st page"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 86
    invoke-static {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v0

    .line 88
    .local v0, "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    invoke-virtual {v0}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {p1, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 90
    sget-object v1, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->logger:Ljava/util/logging/Logger;

    const-string v2, "Read 2nd page"

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 92
    invoke-static {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v0

    .line 95
    sget v1, Lorg/jaudiotagger/audio/ogg/util/VorbisHeader;->FIELD_CAPTURE_PATTERN_LENGTH:I

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [B

    .line 96
    .local v1, "b":[B
    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 97
    invoke-virtual {p0, v1}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->isVorbisCommentHeader([B)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 102
    invoke-virtual {p0, v0, p1}, Lorg/jaudiotagger/audio/ogg/OggVorbisTagReader;->convertToVorbisCommentPacket(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/io/RandomAccessFile;)[B

    move-result-object v2

    return-object v2

    .line 98
    :cond_0
    new-instance v2, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    const-string v3, "Cannot find comment block (no vorbiscomment header)"

    invoke-direct {v2, v3}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
