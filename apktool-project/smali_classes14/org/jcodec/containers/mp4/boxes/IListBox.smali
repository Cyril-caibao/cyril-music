.class public Lorg/jcodec/containers/mp4/boxes/IListBox;
.super Lorg/jcodec/containers/mp4/boxes/Box;
.source "IListBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mp4/boxes/IListBox$LocalBoxes;
    }
.end annotation


# static fields
.field private static final FOURCC:Ljava/lang/String; = "ilst"


# instance fields
.field private factory:Lorg/jcodec/containers/mp4/IBoxFactory;

.field private rdnsValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;",
            ">;"
        }
    .end annotation
.end field

.field private values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Box;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 2
    .param p1, "atom"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 38
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/Box;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 39
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/SimpleBoxFactory;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/IListBox$LocalBoxes;

    invoke-direct {v1}, Lorg/jcodec/containers/mp4/boxes/IListBox$LocalBoxes;-><init>()V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/SimpleBoxFactory;-><init>(Lorg/jcodec/containers/mp4/Boxes;)V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->factory:Lorg/jcodec/containers/mp4/IBoxFactory;

    .line 40
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->values:Ljava/util/Map;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->rdnsValues:Ljava/util/List;

    .line 42
    return-void
.end method

.method public static createIListBox(Ljava/util/Map;)Lorg/jcodec/containers/mp4/boxes/IListBox;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Box;",
            ">;>;)",
            "Lorg/jcodec/containers/mp4/boxes/IListBox;"
        }
    .end annotation

    .line 45
    .local p0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/IListBox;

    const-string v1, "ilst"

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/IListBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 46
    .local v0, "box":Lorg/jcodec/containers/mp4/boxes/IListBox;
    iput-object p0, v0, Lorg/jcodec/containers/mp4/boxes/IListBox;->values:Ljava/util/Map;

    .line 47
    return-object v0
.end method

.method public static createIListBox(Ljava/util/Map;Ljava/util/List;)Lorg/jcodec/containers/mp4/boxes/IListBox;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Box;",
            ">;>;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;",
            ">;)",
            "Lorg/jcodec/containers/mp4/boxes/IListBox;"
        }
    .end annotation

    .line 51
    .local p0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    .local p1, "rdnsValues":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;>;"
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/IListBox;

    const-string v1, "ilst"

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/IListBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 52
    .local v0, "box":Lorg/jcodec/containers/mp4/boxes/IListBox;
    iput-object p0, v0, Lorg/jcodec/containers/mp4/boxes/IListBox;->values:Ljava/util/Map;

    .line 53
    iput-object p1, v0, Lorg/jcodec/containers/mp4/boxes/IListBox;->rdnsValues:Ljava/util/List;

    .line 54
    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 126
    const-string v0, "ilst"

    return-object v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 5
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 96
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->values:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 97
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 98
    .local v2, "fork":Ljava/nio/ByteBuffer;
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 99
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 100
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 101
    .local v4, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-virtual {v4, p1}, Lorg/jcodec/containers/mp4/boxes/Box;->write(Ljava/nio/ByteBuffer;)V

    .line 102
    .end local v4    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    goto :goto_1

    .line 103
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 104
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    .end local v2    # "fork":Ljava/nio/ByteBuffer;
    goto :goto_0

    .line 106
    :cond_1
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->rdnsValues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;

    .line 107
    .local v1, "rdns":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    invoke-virtual {v1, p1}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->write(Ljava/nio/ByteBuffer;)V

    .line 108
    .end local v1    # "rdns":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    goto :goto_2

    .line 109
    :cond_2
    return-void
.end method

.method public estimateSize()I
    .locals 6

    .line 113
    const/16 v0, 0x8

    .line 114
    .local v0, "sz":I
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->values:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 115
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 116
    .local v4, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Box;->estimateSize()I

    move-result v5

    add-int/lit8 v5, v5, 0x8

    add-int/2addr v0, v5

    .line 117
    .end local v4    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    goto :goto_1

    .line 118
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    :cond_0
    goto :goto_0

    .line 119
    :cond_1
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->rdnsValues:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;

    .line 120
    .local v2, "rdns":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->estimateSize()I

    move-result v3

    add-int/2addr v0, v3

    .line 121
    .end local v2    # "rdns":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    goto :goto_2

    .line 122
    :cond_2
    return v0
.end method

.method public getRdnsValues()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;",
            ">;"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->rdnsValues:Ljava/util/List;

    return-object v0
.end method

.method public getValues()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Box;",
            ">;>;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->values:Ljava/util/Map;

    return-object v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 9
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 58
    nop

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_3

    .line 59
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 60
    .local v0, "size":I
    add-int/lit8 v1, v0, -0x4

    invoke-static {p1, v1}, Lorg/jaudiotagger/audio/generic/Utils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 61
    .local v1, "local":Ljava/nio/ByteBuffer;
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 64
    .local v2, "index":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lorg/jaudiotagger/audio/generic/Utils;->reinterpretIntAsString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->fourcc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 65
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-static {v1, v3}, Lorg/jaudiotagger/audio/generic/Utils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->fourcc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    int-to-long v5, v5

    invoke-static {v4, v5, v6}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v4

    iget-object v5, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->factory:Lorg/jcodec/containers/mp4/IBoxFactory;

    invoke-static {v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/Box;->parseBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/boxes/Header;Lorg/jcodec/containers/mp4/IBoxFactory;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;

    .line 66
    .local v3, "box":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    iget-object v4, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->rdnsValues:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    goto :goto_0

    .line 71
    .end local v3    # "box":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 72
    .local v3, "children":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    iget-object v4, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->values:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    :goto_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 74
    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Header;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v4

    .line 75
    .local v4, "childAtom":Lorg/jcodec/containers/mp4/boxes/Header;
    if-eqz v4, :cond_1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    int-to-long v5, v5

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Header;->getBodySize()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-ltz v5, :cond_1

    .line 76
    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Header;->getBodySize()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-static {v1, v5}, Lorg/jaudiotagger/audio/generic/Utils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v5

    iget-object v6, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->factory:Lorg/jcodec/containers/mp4/IBoxFactory;

    invoke-static {v5, v4, v6}, Lorg/jcodec/containers/mp4/boxes/Box;->parseBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/boxes/Header;Lorg/jcodec/containers/mp4/IBoxFactory;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v5

    .line 77
    .local v5, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    .end local v4    # "childAtom":Lorg/jcodec/containers/mp4/boxes/Header;
    .end local v5    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    :cond_1
    goto :goto_1

    .line 80
    .end local v0    # "size":I
    .end local v1    # "local":Ljava/nio/ByteBuffer;
    .end local v2    # "index":I
    .end local v3    # "children":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    :cond_2
    goto/16 :goto_0

    .line 81
    :cond_3
    return-void
.end method

.method public setRdnsValues(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;",
            ">;)V"
        }
    .end annotation

    .line 92
    .local p1, "rdnsValues":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;>;"
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/IListBox;->rdnsValues:Ljava/util/List;

    .line 93
    return-void
.end method
