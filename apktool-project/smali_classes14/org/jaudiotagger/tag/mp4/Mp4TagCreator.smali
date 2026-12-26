.class public Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;
.super Lorg/jaudiotagger/audio/generic/AbstractTagCreator;
.source "Mp4TagCreator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jaudiotagger/audio/generic/AbstractTagCreator<",
        "Lorg/jcodec/containers/mp4/boxes/IListBox;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AbstractTagCreator;-><init>()V

    return-void
.end method

.method static synthetic lambda$convert$0(Ljava/lang/Integer;)Ljava/util/List;
    .locals 1
    .param p0, "idx"    # Ljava/lang/Integer;

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic convert(Lorg/jaudiotagger/tag/Tag;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 64
    invoke-virtual {p0, p1, p2}, Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;->convert(Lorg/jaudiotagger/tag/Tag;I)Lorg/jcodec/containers/mp4/boxes/IListBox;

    move-result-object p1

    return-object p1
.end method

.method public convert(Lorg/jaudiotagger/tag/Tag;I)Lorg/jcodec/containers/mp4/boxes/IListBox;
    .locals 9
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "padding"    # I

    .line 73
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 74
    .local v0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/Box;>;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 77
    .local v1, "rdnsBoxes":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;>;"
    :try_start_0
    invoke-interface {p1}, Lorg/jaudiotagger/tag/Tag;->getFields()Ljava/util/Iterator;

    move-result-object v2

    .line 78
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/jaudiotagger/tag/TagField;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 79
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/TagField;

    .line 80
    .local v3, "frame":Lorg/jaudiotagger/tag/TagField;
    instance-of v4, v3, Lorg/jaudiotagger/tag/mp4/Mp4TagField;

    if-eqz v4, :cond_1

    .line 81
    move-object v4, v3

    check-cast v4, Lorg/jaudiotagger/tag/mp4/Mp4TagField;

    .line 82
    .local v4, "mp4Frame":Lorg/jaudiotagger/tag/mp4/Mp4TagField;
    invoke-interface {v3}, Lorg/jaudiotagger/tag/TagField;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->byFieldName(Ljava/lang/String;)Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;

    move-result-object v5

    .line 83
    .local v5, "key":Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/mp4/Mp4TagField;->getFieldType()Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->getFileClassId()I

    move-result v6

    invoke-virtual {v4}, Lorg/jaudiotagger/tag/mp4/Mp4TagField;->getDataBytes()[B

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v6, v8, v7}, Lorg/jcodec/containers/mp4/boxes/DataBox;->createDataBox(II[B)Lorg/jcodec/containers/mp4/boxes/DataBox;

    move-result-object v6

    .line 84
    .local v6, "data":Lorg/jcodec/containers/mp4/boxes/DataBox;
    invoke-virtual {v5}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->isReverseDnsType()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 85
    invoke-virtual {v5}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getIssuer()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getIdentifier()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v6}, Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;->createReverseDnsBox(Ljava/lang/String;Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/DataBox;)Lorg/jcodec/containers/mp4/boxes/ReverseDnsBox;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 87
    :cond_0
    invoke-virtual {v5}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/jaudiotagger/audio/generic/Utils;->reinterpretStringAsInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    .line 88
    .local v7, "keyAsInt":Ljava/lang/Integer;
    new-instance v8, Lorg/jaudiotagger/tag/mp4/Mp4TagCreator$$ExternalSyntheticLambda0;

    invoke-direct {v8}, Lorg/jaudiotagger/tag/mp4/Mp4TagCreator$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v7, v8}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    .end local v3    # "frame":Lorg/jaudiotagger/tag/TagField;
    .end local v4    # "mp4Frame":Lorg/jaudiotagger/tag/mp4/Mp4TagField;
    .end local v5    # "key":Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;
    .end local v6    # "data":Lorg/jcodec/containers/mp4/boxes/DataBox;
    .end local v7    # "keyAsInt":Ljava/lang/Integer;
    :cond_1
    :goto_1
    goto :goto_0

    .line 93
    :cond_2
    invoke-static {v0, v1}, Lorg/jcodec/containers/mp4/boxes/IListBox;->createIListBox(Ljava/util/Map;Ljava/util/List;)Lorg/jcodec/containers/mp4/boxes/IListBox;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 94
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/jaudiotagger/tag/TagField;>;"
    :catch_0
    move-exception v2

    .line 96
    .local v2, "ioe":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v3
.end method
