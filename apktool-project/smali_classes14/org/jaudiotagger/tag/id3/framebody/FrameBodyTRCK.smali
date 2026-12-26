.class public Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;
.super Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;
.source "FrameBodyTRCK.java"

# interfaces
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v23FrameBody;
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v24FrameBody;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>()V

    .line 51
    return-void
.end method

.method public constructor <init>(BLjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "trackNo"    # Ljava/lang/Integer;
    .param p3, "trackTotal"    # Ljava/lang/Integer;

    .line 68
    invoke-direct {p0, p1, p2, p3}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(BLjava/lang/Integer;Ljava/lang/Integer;)V

    .line 69
    return-void
.end method

.method public constructor <init>(BLjava/lang/String;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "text"    # Ljava/lang/String;

    .line 64
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(BLjava/lang/String;)V

    .line 65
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

    .line 80
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 81
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;)V
    .locals 0
    .param p1, "body"    # Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;

    .line 54
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;)V

    .line 55
    return-void
.end method


# virtual methods
.method public getIdentifier()Ljava/lang/String;
    .locals 1

    .line 89
    const-string v0, "TRCK"

    return-object v0
.end method

.method public getTrackNo()Ljava/lang/Integer;
    .locals 1

    .line 93
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->getNumber()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getTrackNoAsText()Ljava/lang/String;
    .locals 1

    .line 97
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->getNumberAsText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTrackTotal()Ljava/lang/Integer;
    .locals 1

    .line 109
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->getTotal()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getTrackTotalAsText()Ljava/lang/String;
    .locals 1

    .line 113
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->getTotalAsText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setText(Ljava/lang/String;)V
    .locals 2
    .param p1, "text"    # Ljava/lang/String;

    .line 126
    new-instance v0, Lorg/jaudiotagger/tag/datatype/PartOfSet$PartOfSetValue;

    invoke-direct {v0, p1}, Lorg/jaudiotagger/tag/datatype/PartOfSet$PartOfSetValue;-><init>(Ljava/lang/String;)V

    const-string v1, "Text"

    invoke-virtual {p0, v1, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 127
    return-void
.end method

.method public setTrackNo(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "trackNo"    # Ljava/lang/Integer;

    .line 101
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->setNumber(Ljava/lang/Integer;)V

    .line 102
    return-void
.end method

.method public setTrackNo(Ljava/lang/String;)V
    .locals 0
    .param p1, "trackNo"    # Ljava/lang/String;

    .line 105
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->setNumber(Ljava/lang/String;)V

    .line 106
    return-void
.end method

.method public setTrackTotal(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "trackTotal"    # Ljava/lang/Integer;

    .line 118
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->setTotal(Ljava/lang/Integer;)V

    .line 119
    return-void
.end method

.method public setTrackTotal(Ljava/lang/String;)V
    .locals 0
    .param p1, "trackTotal"    # Ljava/lang/String;

    .line 122
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->setTotal(Ljava/lang/String;)V

    .line 123
    return-void
.end method
