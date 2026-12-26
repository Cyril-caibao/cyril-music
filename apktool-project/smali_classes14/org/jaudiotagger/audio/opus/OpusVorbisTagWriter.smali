.class public Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;
.super Ljava/lang/Object;
.source "OpusVorbisTagWriter.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private reader:Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;

.field private tc:Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-string v0, "org.jaudiotagger.audio.opus"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;

    const/4 v1, 0x0

    new-array v2, v1, [B

    sget-object v3, Lorg/jaudiotagger/audio/opus/OpusHeader;->TAGS_CAPTURE_PATTERN_AS_BYTES:[B

    invoke-direct {v0, v2, v3, v1}, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;-><init>([B[BZ)V

    iput-object v0, p0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->tc:Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;

    .line 30
    new-instance v0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->reader:Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;

    return-void
.end method

.method private readPages(Ljava/nio/channels/FileChannel;)Ljava/util/List;
    .locals 3
    .param p1, "fi"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/channels/FileChannel;",
            ")",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/audio/ogg/util/OggPage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;
        }
    .end annotation

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 105
    .local v0, "output":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPage;>;"
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {p1, v1}, Lorg/jaudiotagger/audio/generic/Utils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 106
    .local v1, "buf":Ljava/nio/ByteBuffer;
    :goto_0
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-lez v2, :cond_0

    .line 107
    invoke-static {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->parse(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/ogg/util/OggPage;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 109
    :cond_0
    return-object v0
.end method

.method private writePage(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/ogg/util/OggPage;)V
    .locals 1
    .param p1, "fo"    # Ljava/nio/channels/FileChannel;
    .param p2, "oggPage"    # Lorg/jaudiotagger/audio/ogg/util/OggPage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-virtual {p2}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->size()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 97
    .local v0, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {p2, v0}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->write(Ljava/nio/ByteBuffer;)V

    .line 99
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 100
    invoke-virtual {p1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 101
    return-void
.end method


# virtual methods
.method public delete(Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 3
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .param p2, "tempRaf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;
        }
    .end annotation

    .line 34
    :try_start_0
    iget-object v0, p0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->reader:Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagReader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/tag/Tag;
    :try_end_0
    .catch Lorg/jaudiotagger/audio/exceptions/CannotReadException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    nop

    .line 40
    invoke-static {}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;->createNewTag()Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v0

    .line 43
    .local v0, "emptyTag":Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;
    const-wide/16 v1, 0x0

    invoke-virtual {p1, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 44
    invoke-virtual {p0, v0, p1, p2}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->write(Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V

    .line 45
    return-void

    .line 35
    .end local v0    # "emptyTag":Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;
    :catch_0
    move-exception v0

    .line 36
    .local v0, "e":Lorg/jaudiotagger/audio/exceptions/CannotReadException;
    invoke-static {}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;->createNewTag()Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v1

    invoke-virtual {p0, v1, p1, p2}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->write(Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V

    .line 37
    return-void
.end method

.method public write(Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 17
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "raf"    # Ljava/io/RandomAccessFile;
    .param p3, "rafTemp"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    move-object/from16 v0, p0

    sget-object v1, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->logger:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Starting to write file: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 50
    invoke-virtual/range {p2 .. p2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 51
    .local v1, "fi":Ljava/nio/channels/FileChannel;
    invoke-virtual/range {p3 .. p3}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    .line 54
    .local v2, "fo":Ljava/nio/channels/FileChannel;
    sget-object v4, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->logger:Ljava/util/logging/Logger;

    const-string v5, "Read 1st Page: identificationHeader"

    invoke-virtual {v4, v5}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 55
    invoke-direct {v0, v1}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->readPages(Ljava/nio/channels/FileChannel;)Ljava/util/List;

    move-result-object v4

    .line 58
    .local v4, "originalHeaders":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/audio/ogg/util/OggPage;>;"
    iget-object v5, v0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->tc:Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;

    move-object/from16 v6, p1

    invoke-virtual {v5, v6}, Lorg/jaudiotagger/audio/ogg/OggVorbisCommentTagCreator;->convert(Lorg/jaudiotagger/tag/Tag;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 61
    .local v5, "newComment":Ljava/nio/ByteBuffer;
    const/4 v7, 0x0

    invoke-interface {v4, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jaudiotagger/audio/ogg/util/OggPage;

    .line 62
    .local v8, "identPage":Lorg/jaudiotagger/audio/ogg/util/OggPage;
    invoke-direct {v0, v2, v8}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->writePage(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/ogg/util/OggPage;)V

    .line 65
    invoke-interface {v4, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 66
    :goto_0
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jaudiotagger/audio/ogg/util/OggPage;

    invoke-virtual {v9}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->getHeader()Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v9

    invoke-virtual {v9}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->isContinuedPage()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 67
    invoke-interface {v4, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v9

    const v10, 0xfe01

    div-int/2addr v9, v10

    .line 71
    .local v9, "fullPagesNeeded":I
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v11

    rem-int/2addr v11, v10

    .line 72
    .local v11, "pagesRemainder":I
    invoke-virtual {v8}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->getHeader()Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v12

    invoke-virtual {v12}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getSerialNumber()I

    move-result v12

    .line 73
    .local v12, "streamNo":I
    const/4 v13, 0x1

    .line 74
    .local v13, "sequenceNo":I
    const/4 v14, 0x0

    .local v14, "page":I
    :goto_1
    const/4 v15, 0x1

    if-ge v14, v9, :cond_2

    .line 75
    if-eqz v14, :cond_1

    goto :goto_2

    :cond_1
    move v15, v7

    :goto_2
    add-int/lit8 v16, v13, 0x1

    .end local v13    # "sequenceNo":I
    .local v16, "sequenceNo":I
    invoke-static {v10, v15, v12, v13}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->createCommentHeader(IZII)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v13

    .line 76
    .local v13, "header":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v15

    .line 77
    .local v15, "content":Ljava/nio/ByteBuffer;
    invoke-virtual {v15, v10}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 79
    new-instance v7, Lorg/jaudiotagger/audio/ogg/util/OggPage;

    invoke-direct {v7, v13, v15}, Lorg/jaudiotagger/audio/ogg/util/OggPage;-><init>(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/nio/ByteBuffer;)V

    invoke-direct {v0, v2, v7}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->writePage(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/ogg/util/OggPage;)V

    .line 80
    invoke-static {v5, v10}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 74
    .end local v13    # "header":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    .end local v15    # "content":Ljava/nio/ByteBuffer;
    add-int/lit8 v14, v14, 0x1

    move/from16 v13, v16

    const/4 v7, 0x0

    goto :goto_1

    .line 83
    .end local v14    # "page":I
    .end local v16    # "sequenceNo":I
    .local v13, "sequenceNo":I
    :cond_2
    if-lez v11, :cond_4

    .line 84
    if-lez v9, :cond_3

    move v7, v15

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    :goto_3
    add-int/lit8 v10, v13, 0x1

    .end local v13    # "sequenceNo":I
    .local v10, "sequenceNo":I
    invoke-static {v11, v7, v12, v13}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->createCommentHeader(IZII)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v7

    .line 85
    .local v7, "header":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 86
    .local v13, "content":Ljava/nio/ByteBuffer;
    new-instance v14, Lorg/jaudiotagger/audio/ogg/util/OggPage;

    invoke-direct {v14, v7, v13}, Lorg/jaudiotagger/audio/ogg/util/OggPage;-><init>(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/nio/ByteBuffer;)V

    invoke-direct {v0, v2, v14}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->writePage(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/ogg/util/OggPage;)V

    move v13, v10

    .line 89
    .end local v7    # "header":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    .end local v10    # "sequenceNo":I
    .local v13, "sequenceNo":I
    :cond_4
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jaudiotagger/audio/ogg/util/OggPage;

    .line 90
    .local v10, "page":Lorg/jaudiotagger/audio/ogg/util/OggPage;
    add-int/lit8 v14, v13, 0x1

    .end local v13    # "sequenceNo":I
    .local v14, "sequenceNo":I
    invoke-virtual {v10, v13}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->setSequenceNo(I)V

    .line 91
    invoke-direct {v0, v2, v10}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->writePage(Ljava/nio/channels/FileChannel;Lorg/jaudiotagger/audio/ogg/util/OggPage;)V

    .line 92
    .end local v10    # "page":Lorg/jaudiotagger/audio/ogg/util/OggPage;
    move v13, v14

    goto :goto_4

    .line 93
    .end local v14    # "sequenceNo":I
    .restart local v13    # "sequenceNo":I
    :cond_5
    return-void
.end method
