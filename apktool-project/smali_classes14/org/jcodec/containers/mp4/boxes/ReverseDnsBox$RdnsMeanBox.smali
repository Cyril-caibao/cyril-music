.class public Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;
.super Lorg/jcodec/containers/mp4/boxes/Box;
.source "ReverseDnsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RdnsMeanBox"
.end annotation


# static fields
.field private static final FOURCC:Ljava/lang/String; = "mean"


# instance fields
.field private issuer:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 0
    .param p1, "atom"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 96
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/Box;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 97
    return-void
.end method

.method public static createRdnsMeanBox(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;
    .locals 3
    .param p0, "issuer"    # Ljava/lang/String;

    .line 100
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 101
    .local v0, "box":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;
    iput-object p0, v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->issuer:Ljava/lang/String;

    .line 102
    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 131
    const-string v0, "mean"

    return-object v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 121
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 122
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->issuer:Ljava/lang/String;

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 123
    return-void
.end method

.method public estimateSize()I
    .locals 2

    .line 127
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->issuer:Ljava/lang/String;

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0xc

    return v0
.end method

.method public getIssuer()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->issuer:Ljava/lang/String;

    return-object v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 115
    const/4 v0, 0x4

    invoke-static {p1, v0}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 116
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-static {p1, v0}, Lorg/jaudiotagger/audio/generic/Utils;->readString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->issuer:Ljava/lang/String;

    .line 117
    return-void
.end method

.method public setIssuer(Ljava/lang/String;)V
    .locals 0
    .param p1, "issuer"    # Ljava/lang/String;

    .line 110
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->issuer:Ljava/lang/String;

    .line 111
    return-void
.end method
