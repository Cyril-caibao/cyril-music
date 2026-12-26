.class public Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;
.super Lorg/jcodec/containers/mp4/boxes/Box;
.source "SegmentTypeBox.java"


# instance fields
.field private compBrands:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private majorBrand:Ljava/lang/String;

.field private minorVersion:I


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 1
    .param p1, "header"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 23
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/Box;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 24
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->compBrands:Ljava/util/Collection;

    .line 25
    return-void
.end method

.method public static createSegmentTypeBox(Ljava/lang/String;ILjava/util/Collection;)Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;
    .locals 3
    .param p0, "majorBrand"    # Ljava/lang/String;
    .param p1, "minorVersion"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;"
        }
    .end annotation

    .line 32
    .local p2, "compBrands":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 33
    .local v0, "styp":Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;
    iput-object p0, v0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->majorBrand:Ljava/lang/String;

    .line 34
    iput p1, v0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->minorVersion:I

    .line 35
    iput-object p2, v0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->compBrands:Ljava/util/Collection;

    .line 36
    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 40
    const-string v0, "styp"

    return-object v0
.end method


# virtual methods
.method public doWrite(Ljava/nio/ByteBuffer;)V
    .locals 4
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 62
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->majorBrand:Ljava/lang/String;

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 63
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->minorVersion:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 65
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->compBrands:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 66
    .local v2, "string":Ljava/lang/String;
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 67
    .end local v2    # "string":Ljava/lang/String;
    goto :goto_0

    .line 68
    :cond_0
    return-void
.end method

.method public estimateSize()I
    .locals 4

    .line 72
    const/16 v0, 0xd

    .line 74
    .local v0, "sz":I
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->compBrands:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 75
    .local v2, "string":Ljava/lang/String;
    const-string v3, "US-ASCII"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    array-length v3, v3

    add-int/2addr v0, v3

    .line 76
    .end local v2    # "string":Ljava/lang/String;
    goto :goto_0

    .line 77
    :cond_0
    return v0
.end method

.method public getCompBrands()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->compBrands:Ljava/util/Collection;

    return-object v0
.end method

.method public getMajorBrand()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->majorBrand:Ljava/lang/String;

    return-object v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 44
    invoke-static {p1}, Lorg/jaudiotagger/audio/generic/Utils;->readFourBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->majorBrand:Ljava/lang/String;

    .line 45
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->minorVersion:I

    .line 48
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lorg/jaudiotagger/audio/generic/Utils;->readFourBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .local v1, "brand":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 49
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/SegmentTypeBox;->compBrands:Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 51
    .end local v1    # "brand":Ljava/lang/String;
    :cond_0
    return-void
.end method
