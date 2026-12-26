.class public abstract Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
.super Ljava/lang/Object;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Descriptor"
.end annotation


# instance fields
.field private _tag:I

.field private size:I


# direct methods
.method public constructor <init>(II)V
    .locals 0
    .param p1, "tag"    # I
    .param p2, "size"    # I

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;->_tag:I

    .line 28
    iput p2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;->size:I

    .line 29
    return-void
.end method


# virtual methods
.method protected abstract doWrite(Ljava/nio/ByteBuffer;)V
.end method

.method getTag()I
    .locals 1

    .line 44
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;->_tag:I

    return v0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 4
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 32
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 33
    .local v0, "fork":Ljava/nio/ByteBuffer;
    const/4 v1, 0x5

    invoke-static {p1, v1}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 34
    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;->doWrite(Ljava/nio/ByteBuffer;)V

    .line 36
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, v1

    .line 37
    .local v2, "length":I
    iget v1, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;->_tag:I

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 38
    invoke-static {v0, v2}, Lorg/jaudiotagger/audio/generic/Utils;->writeBER32(Ljava/nio/ByteBuffer;I)V

    .line 39
    return-void
.end method
