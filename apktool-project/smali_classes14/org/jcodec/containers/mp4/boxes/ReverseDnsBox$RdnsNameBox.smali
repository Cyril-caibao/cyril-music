.class public Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;
.super Lorg/jcodec/containers/mp4/boxes/Box;
.source "ReverseDnsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RdnsNameBox"
.end annotation


# static fields
.field private static final FOURCC:Ljava/lang/String; = "name"


# instance fields
.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 0
    .param p1, "atom"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 142
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/Box;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 143
    return-void
.end method

.method public static createRdnsNameBox(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;

    .line 146
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 147
    .local v0, "box":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;
    iput-object p0, v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->name:Ljava/lang/String;

    .line 148
    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 177
    const-string v0, "name"

    return-object v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 167
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 168
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->name:Ljava/lang/String;

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 169
    return-void
.end method

.method public estimateSize()I
    .locals 2

    .line 173
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->name:Ljava/lang/String;

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0xc

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->name:Ljava/lang/String;

    return-object v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 161
    const/4 v0, 0x4

    invoke-static {p1, v0}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 162
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-static {p1, v0}, Lorg/jaudiotagger/audio/generic/Utils;->readString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->name:Ljava/lang/String;

    .line 163
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 156
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->name:Ljava/lang/String;

    .line 157
    return-void
.end method
