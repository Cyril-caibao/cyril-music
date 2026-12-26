.class public Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
.super Lorg/jcodec/containers/mp4/boxes/NodeBox;
.source "ReverseDnsBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;,
        Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;,
        Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$LocalBoxes;
    }
.end annotation


# static fields
.field private static final FOURCC:Ljava/lang/String; = "----"


# instance fields
.field private factory:Lorg/jcodec/containers/mp4/IBoxFactory;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 2
    .param p1, "header"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 18
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 19
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/SimpleBoxFactory;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$LocalBoxes;

    invoke-direct {v1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$LocalBoxes;-><init>()V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/SimpleBoxFactory;-><init>(Lorg/jcodec/containers/mp4/Boxes;)V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->factory:Lorg/jcodec/containers/mp4/IBoxFactory;

    .line 20
    return-void
.end method

.method public static createReverseDnsBox(Ljava/lang/String;Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/DataBox;)Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    .locals 3
    .param p0, "issuer"    # Ljava/lang/String;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "data"    # Lorg/jcodec/containers/mp4/boxes/DataBox;

    .line 23
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 24
    .local v0, "box":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->createRdnsMeanBox(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 25
    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->createRdnsNameBox(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 26
    invoke-virtual {v0, p2}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 27
    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 76
    const-string v0, "----"

    return-object v0
.end method


# virtual methods
.method public getData()[B
    .locals 2

    .line 68
    const-class v0, Lorg/jcodec/containers/mp4/boxes/DataBox;

    const-string v1, "data"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/DataBox;

    .line 69
    .local v0, "data":Lorg/jcodec/containers/mp4/boxes/DataBox;
    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/DataBox;->getData()[B

    move-result-object v1

    return-object v1

    .line 72
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getDataBox()Lorg/jcodec/containers/mp4/boxes/DataBox;
    .locals 2

    .line 64
    const-class v0, Lorg/jcodec/containers/mp4/boxes/DataBox;

    const-string v1, "data"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/DataBox;

    return-object v0
.end method

.method public getIssuer()Ljava/lang/String;
    .locals 2

    .line 56
    const-class v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;

    const-string v1, "mean"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;

    .line 57
    .local v0, "mean":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;
    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;->getIssuer()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 60
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getMeanBox()Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;
    .locals 2

    .line 52
    const-class v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;

    const-string v1, "mean"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsMeanBox;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 44
    const-class v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;

    const-string v1, "name"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;

    .line 45
    .local v0, "name":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;
    if-eqz v0, :cond_0

    .line 46
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;->getName()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 48
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getNameBox()Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;
    .locals 2

    .line 40
    const-class v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;

    const-string v1, "name"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox$RdnsNameBox;

    return-object v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 32
    nop

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_1

    .line 33
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->factory:Lorg/jcodec/containers/mp4/IBoxFactory;

    invoke-static {p1, v0}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->parseChildBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/IBoxFactory;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    .line 34
    .local v0, "child":Lorg/jcodec/containers/mp4/boxes/Box;
    if-eqz v0, :cond_0

    .line 35
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->boxes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    .end local v0    # "child":Lorg/jcodec/containers/mp4/boxes/Box;
    :cond_0
    goto :goto_0

    .line 37
    :cond_1
    return-void
.end method
