.class public Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTDAT;
.super Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyTextInfo;
.source "FrameBodyTDAT.java"

# interfaces
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v23FrameBody;


# static fields
.field public static final DATA_SIZE:I = 0x4

.field public static final DAY_END:I = 0x2

.field public static final DAY_START:I = 0x0

.field public static final MONTH_END:I = 0x4

.field public static final MONTH_START:I = 0x2


# instance fields
.field private monthOnly:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyTextInfo;-><init>()V

    .line 51
    return-void
.end method

.method public constructor <init>(BLjava/lang/String;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "text"    # Ljava/lang/String;

    .line 64
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyTextInfo;-><init>(BLjava/lang/String;)V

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

    .line 75
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyTextInfo;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 76
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTDAT;)V
    .locals 0
    .param p1, "body"    # Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTDAT;

    .line 54
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyTextInfo;-><init>(Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyTextInfo;)V

    .line 55
    return-void
.end method


# virtual methods
.method public getIdentifier()Ljava/lang/String;
    .locals 1

    .line 84
    const-string v0, "TDAT"

    return-object v0
.end method

.method public isMonthOnly()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTDAT;->monthOnly:Z

    return v0
.end method

.method public setMonthOnly(Z)V
    .locals 0
    .param p1, "monthOnly"    # Z

    .line 92
    iput-boolean p1, p0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTDAT;->monthOnly:Z

    .line 93
    return-void
.end method
