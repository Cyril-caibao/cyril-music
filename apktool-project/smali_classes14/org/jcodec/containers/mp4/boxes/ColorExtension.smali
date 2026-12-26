.class public Lorg/jcodec/containers/mp4/boxes/ColorExtension;
.super Lorg/jcodec/containers/mp4/boxes/Box;
.source "ColorExtension.java"


# static fields
.field static final AVCOL_RANGE_JPEG:B = 0x2t

.field static final AVCOL_RANGE_MPEG:B = 0x1t

.field static final RANGE_UNSPECIFIED:B


# instance fields
.field private colorRange:Ljava/lang/Byte;

.field private matrixIndex:S

.field private primariesIndex:S

.field private transferFunctionIndex:S

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 1
    .param p1, "header"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 32
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/Box;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 24
    const-string v0, "nclc"

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->type:Ljava/lang/String;

    .line 29
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->colorRange:Ljava/lang/Byte;

    .line 33
    return-void
.end method

.method public static createColorExtension(SSS)Lorg/jcodec/containers/mp4/boxes/ColorExtension;
    .locals 3
    .param p0, "primariesIndex"    # S
    .param p1, "transferFunctionIndex"    # S
    .param p2, "matrixIndex"    # S

    .line 72
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ColorExtension;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 73
    .local v0, "c":Lorg/jcodec/containers/mp4/boxes/ColorExtension;
    iput-short p0, v0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->primariesIndex:S

    .line 74
    iput-short p1, v0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->transferFunctionIndex:S

    .line 75
    iput-short p2, v0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->matrixIndex:S

    .line 76
    return-object v0
.end method

.method public static createColr()Lorg/jcodec/containers/mp4/boxes/ColorExtension;
    .locals 3

    .line 80
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ColorExtension;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 67
    const-string v0, "colr"

    return-object v0
.end method


# virtual methods
.method public doWrite(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 52
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->type:Ljava/lang/String;

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 53
    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->primariesIndex:S

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 54
    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->transferFunctionIndex:S

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 55
    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->matrixIndex:S

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 56
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->colorRange:Ljava/lang/Byte;

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->colorRange:Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 59
    :cond_0
    return-void
.end method

.method public estimateSize()I
    .locals 1

    .line 63
    const/16 v0, 0x10

    return v0
.end method

.method public getMatrixIndex()S
    .locals 1

    .line 92
    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->matrixIndex:S

    return v0
.end method

.method public getPrimariesIndex()S
    .locals 1

    .line 84
    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->primariesIndex:S

    return v0
.end method

.method public getTransferFunctionIndex()S
    .locals 1

    .line 88
    iget-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->transferFunctionIndex:S

    return v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 41
    invoke-static {p1}, Lorg/jaudiotagger/audio/generic/Utils;->readFourBytesAsChars(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->type:Ljava/lang/String;

    .line 42
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->primariesIndex:S

    .line 43
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->transferFunctionIndex:S

    .line 44
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput-short v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->matrixIndex:S

    .line 45
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->colorRange:Ljava/lang/Byte;

    .line 48
    :cond_0
    return-void
.end method

.method public setColorRange(Ljava/lang/Byte;)V
    .locals 0
    .param p1, "colorRange"    # Ljava/lang/Byte;

    .line 36
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/ColorExtension;->colorRange:Ljava/lang/Byte;

    .line 37
    return-void
.end method
