.class public Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;
.super Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DecoderConfig"
.end annotation


# instance fields
.field private avgBitrate:I

.field private bufSize:I

.field private maxBitrate:I

.field private objectType:I


# direct methods
.method public constructor <init>(IIIILjava/util/Collection;)V
    .locals 1
    .param p1, "objectType"    # I
    .param p2, "bufSize"    # I
    .param p3, "maxBitrate"    # I
    .param p4, "avgBitrate"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/Collection<",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;",
            ">;)V"
        }
    .end annotation

    .line 89
    .local p5, "children":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->tag()I

    move-result v0

    invoke-direct {p0, v0, p5}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;-><init>(ILjava/util/Collection;)V

    .line 90
    iput p1, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->objectType:I

    .line 91
    iput p2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->bufSize:I

    .line 92
    iput p3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->maxBitrate:I

    .line 93
    iput p4, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->avgBitrate:I

    .line 94
    return-void
.end method

.method public static tag()I
    .locals 1

    .line 109
    const/4 v0, 0x4

    return v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 97
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->objectType:I

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 99
    const/16 v0, 0x15

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 100
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->bufSize:I

    shr-int/lit8 v0, v0, 0x10

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 101
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->bufSize:I

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 102
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->maxBitrate:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 103
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->avgBitrate:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 105
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->doWrite(Ljava/nio/ByteBuffer;)V

    .line 106
    return-void
.end method

.method public getAvgBitrate()I
    .locals 1

    .line 125
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->avgBitrate:I

    return v0
.end method

.method public getBufSize()I
    .locals 1

    .line 117
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->bufSize:I

    return v0
.end method

.method public getMaxBitrate()I
    .locals 1

    .line 121
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->maxBitrate:I

    return v0
.end method

.method public getObjectType()I
    .locals 1

    .line 113
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->objectType:I

    return v0
.end method
