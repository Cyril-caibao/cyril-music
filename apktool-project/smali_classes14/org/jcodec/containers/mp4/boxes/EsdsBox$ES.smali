.class public Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;
.super Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ES"
.end annotation


# instance fields
.field private trackId:I


# direct methods
.method public constructor <init>(ILjava/util/Collection;)V
    .locals 1
    .param p1, "trackId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;",
            ">;)V"
        }
    .end annotation

    .line 171
    .local p2, "children":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;->tag()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;-><init>(ILjava/util/Collection;)V

    .line 172
    iput p1, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;->trackId:I

    .line 173
    return-void
.end method

.method public static tag()I
    .locals 1

    .line 176
    const/4 v0, 0x3

    return v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 180
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;->trackId:I

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 181
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 182
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->doWrite(Ljava/nio/ByteBuffer;)V

    .line 183
    return-void
.end method

.method public getTrackId()I
    .locals 1

    .line 186
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;->trackId:I

    return v0
.end method
