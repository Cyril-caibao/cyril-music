.class public Lorg/jaudiotagger/audio/ogg/util/OggPage;
.super Ljava/lang/Object;
.source "OggPage.java"


# instance fields
.field private final content:Ljava/nio/ByteBuffer;

.field private final header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "header"    # Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    .param p2, "content"    # Ljava/nio/ByteBuffer;

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    .line 16
    iput-object p2, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->content:Ljava/nio/ByteBuffer;

    .line 17
    invoke-direct {p0}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->fixCksum()V

    .line 18
    return-void
.end method

.method private fixCksum()V
    .locals 4

    .line 49
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->size()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 50
    .local v0, "temp":Ljava/nio/ByteBuffer;
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->write(Ljava/nio/ByteBuffer;)V

    .line 53
    const/16 v1, 0x16

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 54
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-static {v1}, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->computeCRC([B)[B

    move-result-object v1

    .line 55
    .local v1, "crc":[B
    invoke-static {v1}, Lorg/jaudiotagger/audio/generic/Utils;->getIntLE([B)I

    move-result v2

    .line 57
    .local v2, "cksum":I
    iget-object v3, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    invoke-virtual {v3, v2}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->setChecksum(I)V

    .line 58
    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/ogg/util/OggPage;
    .locals 3
    .param p0, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;
        }
    .end annotation

    .line 21
    invoke-static {p0}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v0

    .line 23
    .local v0, "header":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 24
    .local v1, "content":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 25
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v2

    invoke-static {p0, v2}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 27
    new-instance v2, Lorg/jaudiotagger/audio/ogg/util/OggPage;

    invoke-direct {v2, v0, v1}, Lorg/jaudiotagger/audio/ogg/util/OggPage;-><init>(Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;Ljava/nio/ByteBuffer;)V

    return-object v2
.end method


# virtual methods
.method public getContent()Ljava/nio/ByteBuffer;
    .locals 1

    .line 40
    iget-object v0, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->content:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getHeader()Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    .locals 1

    .line 36
    iget-object v0, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    return-object v0
.end method

.method public setSequenceNo(I)V
    .locals 1
    .param p1, "seqNo"    # I

    .line 44
    iget-object v0, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->setPageSequence(I)V

    .line 45
    invoke-direct {p0}, Lorg/jaudiotagger/audio/ogg/util/OggPage;->fixCksum()V

    .line 46
    return-void
.end method

.method public size()I
    .locals 2

    .line 61
    iget-object v0, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    .line 62
    invoke-virtual {v0}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getSegmentTable()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1b

    iget-object v1, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    .line 63
    invoke-virtual {v1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v1

    add-int/2addr v0, v1

    .line 61
    return v0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "buf"    # Ljava/nio/ByteBuffer;

    .line 31
    iget-object v0, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->header:Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->write(Ljava/nio/ByteBuffer;)V

    .line 32
    iget-object v0, p0, Lorg/jaudiotagger/audio/ogg/util/OggPage;->content:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 33
    return-void
.end method
