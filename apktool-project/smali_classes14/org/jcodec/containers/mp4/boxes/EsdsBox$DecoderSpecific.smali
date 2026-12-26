.class public Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;
.super Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DecoderSpecific"
.end annotation


# instance fields
.field private data:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "data"    # Ljava/nio/ByteBuffer;

    .line 134
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;->tag()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;-><init>(II)V

    .line 135
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;->data:Ljava/nio/ByteBuffer;

    .line 136
    return-void
.end method

.method public static tag()I
    .locals 1

    .line 143
    const/4 v0, 0x5

    return v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 139
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;->data:Ljava/nio/ByteBuffer;

    invoke-static {p1, v0}, Lorg/jaudiotagger/audio/generic/Utils;->write(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    .line 140
    return-void
.end method

.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method
