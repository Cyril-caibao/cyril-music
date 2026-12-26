.class public Lorg/jaudiotagger/tag/id3/framebody/FrameBodyMVIN;
.super Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;
.source "FrameBodyMVIN.java"

# interfaces
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v24FrameBody;
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v23FrameBody;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>()V

    .line 35
    return-void
.end method

.method public constructor <init>(BLjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "movementNo"    # Ljava/lang/Integer;
    .param p3, "movementTotal"    # Ljava/lang/Integer;

    .line 63
    invoke-direct {p0, p1, p2, p3}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(BLjava/lang/Integer;Ljava/lang/Integer;)V

    .line 64
    return-void
.end method

.method public constructor <init>(BLjava/lang/String;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "text"    # Ljava/lang/String;

    .line 48
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(BLjava/lang/String;)V

    .line 49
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

    .line 59
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 60
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodyMVIN;)V
    .locals 0
    .param p1, "body"    # Lorg/jaudiotagger/tag/id3/framebody/FrameBodyMVIN;

    .line 38
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;-><init>(Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyNumberTotal;)V

    .line 39
    return-void
.end method


# virtual methods
.method public getIdentifier()Ljava/lang/String;
    .locals 1

    .line 73
    const-string v0, "MVIN"

    return-object v0
.end method
