.class public Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;
.super Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NodeDescriptor"
.end annotation


# instance fields
.field private children:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/util/Collection;)V
    .locals 1
    .param p1, "tag"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;",
            ">;)V"
        }
    .end annotation

    .line 52
    .local p2, "children":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;-><init>(II)V

    .line 53
    iput-object p2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->children:Ljava/util/Collection;

    .line 54
    return-void
.end method

.method public static findByTag(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;I)Ljava/lang/Object;
    .locals 3
    .param p0, "es"    # Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    .param p1, "tag"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;",
            "I)TT;"
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;->getTag()I

    move-result v0

    if-ne v0, p1, :cond_0

    .line 68
    return-object p0

    .line 70
    :cond_0
    instance-of v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;

    if-eqz v0, :cond_2

    .line 71
    move-object v0, p0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->getChildren()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;

    .line 72
    .local v1, "descriptor":Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    invoke-static {v1, p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->findByTag(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;I)Ljava/lang/Object;

    move-result-object v2

    .line 73
    .local v2, "res":Ljava/lang/Object;, "TT;"
    if-eqz v2, :cond_1

    .line 74
    return-object v2

    .line 75
    .end local v1    # "descriptor":Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    .end local v2    # "res":Ljava/lang/Object;, "TT;"
    :cond_1
    goto :goto_0

    .line 78
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 57
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->children:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;

    .line 58
    .local v1, "descr":Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    invoke-virtual {v1, p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;->write(Ljava/nio/ByteBuffer;)V

    .line 59
    .end local v1    # "descr":Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    goto :goto_0

    .line 60
    :cond_0
    return-void
.end method

.method public getChildren()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->children:Ljava/util/Collection;

    return-object v0
.end method
