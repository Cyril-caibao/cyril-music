.class public Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;
.super Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;
.source "FrameBodyTPOS.java"

# interfaces
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v23FrameBody;
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v24FrameBody;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>()V

    .line 46
    return-void
.end method

.method public constructor <init>(BLjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "discNo"    # Ljava/lang/Integer;
    .param p3, "discTotal"    # Ljava/lang/Integer;

    .line 63
    invoke-direct {p0, p1, p2, p3}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(BLjava/lang/Integer;Ljava/lang/Integer;)V

    .line 64
    return-void
.end method

.method public constructor <init>(BLjava/lang/String;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "text"    # Ljava/lang/String;

    .line 59
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(BLjava/lang/String;)V

    .line 60
    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;I)V
    .locals 0
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p2, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidTagException;
        }
    .end annotation

    .line 75
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 76
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;)V
    .locals 0
    .param p1, "body"    # Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;

    .line 49
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;)V

    .line 50
    return-void
.end method


# virtual methods
.method public getDiscNo()Ljava/lang/Integer;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->getNumber()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getDiscNoAsText()Ljava/lang/String;
    .locals 1

    .line 92
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->getNumberAsText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDiscTotal()Ljava/lang/Integer;
    .locals 1

    .line 105
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->getTotal()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getDiscTotalAsText()Ljava/lang/String;
    .locals 1

    .line 109
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->getTotalAsText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    .line 84
    const-string v0, "TPOS"

    return-object v0
.end method

.method public setDiscNo(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "discNo"    # Ljava/lang/Integer;

    .line 96
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->setNumber(Ljava/lang/Integer;)V

    .line 97
    return-void
.end method

.method public setDiscNo(Ljava/lang/String;)V
    .locals 0
    .param p1, "discNo"    # Ljava/lang/String;

    .line 100
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->setNumber(Ljava/lang/String;)V

    .line 101
    return-void
.end method

.method public setDiscTotal(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "discTotal"    # Ljava/lang/Integer;

    .line 113
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->setTotal(Ljava/lang/Integer;)V

    .line 114
    return-void
.end method

.method public setDiscTotal(Ljava/lang/String;)V
    .locals 0
    .param p1, "discTotal"    # Ljava/lang/String;

    .line 117
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPOS;->setTotal(Ljava/lang/String;)V

    .line 118
    return-void
.end method
