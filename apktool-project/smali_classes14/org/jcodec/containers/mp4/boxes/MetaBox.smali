.class public Lorg/jcodec/containers/mp4/boxes/MetaBox;
.super Lorg/jcodec/containers/mp4/boxes/NodeBox;
.source "MetaBox.java"


# static fields
.field private static final FOURCC:Ljava/lang/String; = "meta"


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 0
    .param p1, "atom"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 22
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 23
    return-void
.end method

.method public static createMetaBox()Lorg/jcodec/containers/mp4/boxes/MetaBox;
    .locals 4

    .line 26
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/MetaBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->fourcc()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/MetaBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    return-object v0
.end method

.method private dropChildBox(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .param p2, "fourcc2"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Box;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 174
    .local p1, "children":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    invoke-interface {p1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    .line 175
    .local v0, "listIterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 176
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 177
    .local v1, "next":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->getFourcc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 178
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    .line 180
    .end local v1    # "next":Lorg/jcodec/containers/mp4/boxes/Box;
    :cond_0
    goto :goto_0

    .line 181
    :cond_1
    return-void
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 184
    const-string v0, "meta"

    return-object v0
.end method

.method private getDataBox(Ljava/util/List;)Lorg/jcodec/containers/mp4/boxes/DataBox;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Box;",
            ">;)",
            "Lorg/jcodec/containers/mp4/boxes/DataBox;"
        }
    .end annotation

    .line 54
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 55
    .local v1, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    instance-of v2, v1, Lorg/jcodec/containers/mp4/boxes/DataBox;

    if-eqz v2, :cond_0

    .line 56
    move-object v0, v1

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/DataBox;

    return-object v0

    .line 58
    .end local v1    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    :cond_0
    goto :goto_0

    .line 59
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getItunesMeta()Ljava/util/Map;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;>;"
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 65
    .local v0, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/MetaValue;>;>;"
    const-class v1, Lorg/jcodec/containers/mp4/boxes/IListBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/IListBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 67
    .local v1, "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    if-nez v1, :cond_0

    .line 68
    return-object v0

    .line 70
    :cond_0
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/IListBox;->getValues()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 71
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 72
    .local v4, "index":Ljava/lang/Integer;
    if-nez v4, :cond_1

    .line 73
    goto :goto_0

    .line 75
    :cond_1
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 76
    .local v6, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    instance-of v7, v6, Lorg/jcodec/containers/mp4/boxes/DataBox;

    if-eqz v7, :cond_3

    .line 77
    move-object v7, v6

    check-cast v7, Lorg/jcodec/containers/mp4/boxes/DataBox;

    .line 78
    .local v7, "db":Lorg/jcodec/containers/mp4/boxes/DataBox;
    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/DataBox;->getType()I

    move-result v8

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/DataBox;->getLocale()I

    move-result v9

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/DataBox;->getData()[B

    move-result-object v10

    invoke-static {v8, v9, v10}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->createOtherWithLocale(II[B)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object v8

    .line 79
    .local v8, "value":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 80
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 82
    :cond_2
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 83
    .local v9, "metaVals":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    invoke-interface {v0, v4, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .end local v6    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    .end local v7    # "db":Lorg/jcodec/containers/mp4/boxes/DataBox;
    .end local v8    # "value":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    .end local v9    # "metaVals":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    :cond_3
    :goto_2
    goto :goto_1

    .line 88
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    .end local v4    # "index":Ljava/lang/Integer;
    :cond_4
    goto :goto_0

    .line 89
    :cond_5
    return-object v0
.end method

.method public getKeyedMeta()Ljava/util/Map;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;"
        }
    .end annotation

    .line 30
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 32
    .local v0, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    const-class v1, Lorg/jcodec/containers/mp4/boxes/IListBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/IListBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 33
    .local v1, "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    const-class v2, Lorg/jcodec/containers/mp4/boxes/MdtaBox;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/KeysBox;->fourcc()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MdtaBox;->fourcc()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-static {p0, v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findAllPath(Lorg/jcodec/containers/mp4/boxes/Box;Ljava/lang/Class;[Ljava/lang/String;)[Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v2

    check-cast v2, [Lorg/jcodec/containers/mp4/boxes/MdtaBox;

    .line 35
    .local v2, "keys":[Lorg/jcodec/containers/mp4/boxes/MdtaBox;
    if-eqz v1, :cond_5

    array-length v3, v2

    if-nez v3, :cond_0

    goto :goto_1

    .line 38
    :cond_0
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/IListBox;->getValues()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 39
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 40
    .local v6, "index":Ljava/lang/Integer;
    if-nez v6, :cond_1

    .line 41
    goto :goto_0

    .line 42
    :cond_1
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-direct {p0, v7}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->getDataBox(Ljava/util/List;)Lorg/jcodec/containers/mp4/boxes/DataBox;

    move-result-object v7

    .line 43
    .local v7, "db":Lorg/jcodec/containers/mp4/boxes/DataBox;
    if-nez v7, :cond_2

    .line 44
    goto :goto_0

    .line 45
    :cond_2
    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/DataBox;->getType()I

    move-result v8

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/DataBox;->getLocale()I

    move-result v9

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/DataBox;->getData()[B

    move-result-object v10

    invoke-static {v8, v9, v10}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->createOtherWithLocale(II[B)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object v8

    .line 46
    .local v8, "value":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-lez v9, :cond_3

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v9

    array-length v10, v2

    if-gt v9, v10, :cond_3

    .line 47
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v9

    sub-int/2addr v9, v5

    aget-object v9, v2, v9

    invoke-virtual {v9}, Lorg/jcodec/containers/mp4/boxes/MdtaBox;->getKey()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    .end local v6    # "index":Ljava/lang/Integer;
    .end local v7    # "db":Lorg/jcodec/containers/mp4/boxes/DataBox;
    .end local v8    # "value":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    :cond_3
    goto :goto_0

    .line 50
    :cond_4
    return-object v0

    .line 36
    :cond_5
    :goto_1
    return-object v0
.end method

.method public getRdnsMeta()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;"
        }
    .end annotation

    .line 93
    const-class v0, Lorg/jcodec/containers/mp4/boxes/IListBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/IListBox;->fourcc()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 95
    .local v0, "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/IListBox;->getRdnsValues()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 98
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 99
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/IListBox;->getRdnsValues()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;

    .line 100
    .local v3, "rdns":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->getIssuer()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 101
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->getData()[B

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->getData()[B

    move-result-object v4

    array-length v4, v4

    if-lez v4, :cond_1

    .line 102
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "----:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->getIssuer()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->getDataBox()Lorg/jcodec/containers/mp4/boxes/DataBox;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->createOtherWithLocale(Lorg/jcodec/containers/mp4/boxes/DataBox;)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .end local v3    # "rdns":Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;
    :cond_1
    goto :goto_0

    .line 106
    :cond_2
    return-object v1

    .line 96
    .end local v1    # "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    :cond_3
    :goto_1
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method

.method public setItunesMeta(Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;)V"
        }
    .end annotation

    .line 129
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    return-void

    .line 131
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 132
    .local v0, "copy":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 133
    const-class v1, Lorg/jcodec/containers/mp4/boxes/IListBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/IListBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 135
    .local v1, "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    if-nez v1, :cond_1

    .line 136
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .local v2, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    goto :goto_1

    .line 138
    .end local v2    # "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    :cond_1
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/IListBox;->getValues()Ljava/util/Map;

    move-result-object v2

    .line 141
    .restart local v2    # "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 142
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 143
    .local v5, "index":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mp4/boxes/MetaValue;

    .line 144
    .local v6, "v":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    if-eqz v6, :cond_2

    .line 145
    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getType()I

    move-result v7

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getLocale()I

    move-result v8

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object v9

    invoke-static {v7, v8, v9}, Lorg/jcodec/containers/mp4/boxes/DataBox;->createDataBox(II[B)Lorg/jcodec/containers/mp4/boxes/DataBox;

    move-result-object v7

    .line 146
    .local v7, "dataBox":Lorg/jcodec/containers/mp4/boxes/DataBox;
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/DataBox;->fourcc()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v8, v9}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->dropChildBox(Ljava/util/List;Ljava/lang/String;)V

    .line 147
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    .end local v5    # "index":I
    .end local v6    # "v":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    .end local v7    # "dataBox":Lorg/jcodec/containers/mp4/boxes/DataBox;
    :cond_2
    goto :goto_0

    .line 154
    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 155
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 156
    .restart local v5    # "index":I
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mp4/boxes/MetaValue;

    .line 157
    .restart local v6    # "v":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getType()I

    move-result v7

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getLocale()I

    move-result v8

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object v9

    invoke-static {v7, v8, v9}, Lorg/jcodec/containers/mp4/boxes/DataBox;->createDataBox(II[B)Lorg/jcodec/containers/mp4/boxes/DataBox;

    move-result-object v7

    .line 158
    .restart local v7    # "dataBox":Lorg/jcodec/containers/mp4/boxes/DataBox;
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 159
    .local v8, "children":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v2, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    .end local v5    # "index":I
    .end local v6    # "v":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    .end local v7    # "dataBox":Lorg/jcodec/containers/mp4/boxes/DataBox;
    .end local v8    # "children":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    goto :goto_2

    .line 164
    :cond_4
    new-instance v3, Ljava/util/HashSet;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 165
    .local v3, "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 166
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 167
    .local v5, "dropped":Ljava/lang/Integer;
    invoke-interface {v2, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .end local v5    # "dropped":Ljava/lang/Integer;
    goto :goto_3

    .line 170
    :cond_5
    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/IListBox;->createIListBox(Ljava/util/Map;)Lorg/jcodec/containers/mp4/boxes/IListBox;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->replaceBox(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 171
    return-void
.end method

.method public setKeyedMeta(Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;)V"
        }
    .end annotation

    .line 110
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 111
    return-void

    .line 112
    :cond_0
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/KeysBox;->createKeysBox()Lorg/jcodec/containers/mp4/boxes/KeysBox;

    move-result-object v0

    .line 113
    .local v0, "keys":Lorg/jcodec/containers/mp4/boxes/KeysBox;
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 114
    .local v1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    const/4 v2, 0x1

    .line 115
    .local v2, "i":I
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 116
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lorg/jcodec/containers/mp4/boxes/MdtaBox;->createMdtaBox(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/MdtaBox;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/jcodec/containers/mp4/boxes/KeysBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 117
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jcodec/containers/mp4/boxes/MetaValue;

    .line 118
    .local v5, "v":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 119
    .local v6, "children":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getType()I

    move-result v7

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getLocale()I

    move-result v8

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object v9

    invoke-static {v7, v8, v9}, Lorg/jcodec/containers/mp4/boxes/DataBox;->createDataBox(II[B)Lorg/jcodec/containers/mp4/boxes/DataBox;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    nop

    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    .end local v5    # "v":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    .end local v6    # "children":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;"
    add-int/lit8 v2, v2, 0x1

    .line 122
    goto :goto_0

    .line 123
    :cond_1
    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/IListBox;->createIListBox(Ljava/util/Map;)Lorg/jcodec/containers/mp4/boxes/IListBox;

    move-result-object v3

    .line 124
    .local v3, "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->replaceBox(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 125
    invoke-virtual {p0, v3}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->replaceBox(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 126
    return-void
.end method
