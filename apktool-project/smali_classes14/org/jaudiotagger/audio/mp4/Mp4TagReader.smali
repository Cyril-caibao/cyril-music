.class public Lorg/jaudiotagger/audio/mp4/Mp4TagReader;
.super Ljava/lang/Object;
.source "Mp4TagReader.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 75
    const-string v0, "org.jaudiotagger.tag.mp4"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/mp4/Mp4TagReader;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createMp4Field(Lorg/jaudiotagger/tag/mp4/Mp4Tag;Lorg/jcodec/containers/mp4/boxes/MetaBox;Lorg/jcodec/containers/mp4/boxes/IListBox;)V
    .locals 16
    .param p1, "tag"    # Lorg/jaudiotagger/tag/mp4/Mp4Tag;
    .param p2, "meta"    # Lorg/jcodec/containers/mp4/boxes/MetaBox;
    .param p3, "ilst"    # Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 148
    move-object/from16 v0, p1

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/containers/mp4/boxes/IListBox;->getValues()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 149
    return-void

    .line 153
    :cond_0
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->getItunesMeta()Ljava/util/Map;

    move-result-object v1

    .line 154
    .local v1, "rawMeta":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Lorg/jcodec/containers/mp4/boxes/MetaValue;>;>;"
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->getKeyedMeta()Ljava/util/Map;

    move-result-object v2

    .line 155
    .local v2, "keyedMeta":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/containers/mp4/boxes/MetaBox;->getRdnsMeta()Ljava/util/Map;

    move-result-object v3

    .line 156
    .local v3, "rdnsMeta":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/MetaValue;>;"
    invoke-static {}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->values()[Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    .line 157
    .local v7, "key":Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;
    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ISO-8859-1"

    invoke-static {v9}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    .line 158
    .local v8, "nameBytes":[B
    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 160
    .local v9, "nameCoded":Ljava/lang/Integer;
    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 161
    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jcodec/containers/mp4/boxes/MetaValue;

    .line 162
    .local v10, "rdns":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    new-instance v11, Lorg/jaudiotagger/tag/mp4/field/Mp4TagReverseDnsField;

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getIssuer()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getIdentifier()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v11, v12, v13, v14, v15}, Lorg/jaudiotagger/tag/mp4/field/Mp4TagReverseDnsField;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    .local v11, "field":Lorg/jaudiotagger/tag/mp4/field/Mp4TagReverseDnsField;
    invoke-virtual {v0, v11}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;->addField(Lorg/jaudiotagger/tag/TagField;)V

    .line 164
    goto/16 :goto_3

    .line 167
    .end local v10    # "rdns":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    .end local v11    # "field":Lorg/jaudiotagger/tag/mp4/field/Mp4TagReverseDnsField;
    :cond_1
    invoke-interface {v1, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 168
    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jcodec/containers/mp4/boxes/MetaValue;

    .line 169
    .local v11, "metaValue":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    sget-object v12, Lorg/jaudiotagger/audio/mp4/Mp4TagReader$1;->$SwitchMap$org$jaudiotagger$tag$mp4$Mp4FieldKey:[I

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->ordinal()I

    move-result v13

    aget v12, v12, v13

    packed-switch v12, :pswitch_data_0

    .line 183
    sget-object v12, Lorg/jaudiotagger/audio/mp4/Mp4TagReader$1;->$SwitchMap$org$jaudiotagger$tag$mp4$Mp4TagFieldSubType:[I

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getSubClassFieldType()Lorg/jaudiotagger/tag/mp4/Mp4TagFieldSubType;

    move-result-object v13

    invoke-virtual {v13}, Lorg/jaudiotagger/tag/mp4/Mp4TagFieldSubType;->ordinal()I

    move-result v13

    aget v12, v12, v13

    packed-switch v12, :pswitch_data_1

    goto :goto_2

    .line 180
    :pswitch_0
    new-instance v12, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;

    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object v13

    invoke-direct {v12, v13}, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;-><init>([B)V

    invoke-virtual {v0, v12}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;->addField(Lorg/jaudiotagger/tag/TagField;)V

    .line 181
    goto :goto_2

    .line 177
    :pswitch_1
    new-instance v12, Lorg/jaudiotagger/tag/mp4/field/Mp4GenreField;

    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object v13

    invoke-direct {v12, v13}, Lorg/jaudiotagger/tag/mp4/field/Mp4GenreField;-><init>([B)V

    invoke-virtual {v0, v12}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;->addField(Lorg/jaudiotagger/tag/TagField;)V

    .line 178
    goto :goto_2

    .line 174
    :pswitch_2
    new-instance v12, Lorg/jaudiotagger/tag/mp4/field/Mp4DiscNoField;

    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object v13

    invoke-direct {v12, v13}, Lorg/jaudiotagger/tag/mp4/field/Mp4DiscNoField;-><init>([B)V

    invoke-virtual {v0, v12}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;->addField(Lorg/jaudiotagger/tag/TagField;)V

    .line 175
    goto :goto_2

    .line 171
    :pswitch_3
    new-instance v12, Lorg/jaudiotagger/tag/mp4/field/Mp4TrackField;

    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object v13

    invoke-direct {v12, v13}, Lorg/jaudiotagger/tag/mp4/field/Mp4TrackField;-><init>([B)V

    invoke-virtual {v0, v12}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;->addField(Lorg/jaudiotagger/tag/TagField;)V

    .line 172
    goto :goto_2

    .line 189
    :pswitch_4
    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getInt()I

    move-result v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    .line 190
    .local v12, "number":Ljava/lang/String;
    new-instance v13, Lorg/jaudiotagger/tag/mp4/field/Mp4TagTextSingleNumberField;

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14, v12}, Lorg/jaudiotagger/tag/mp4/field/Mp4TagTextSingleNumberField;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;->addField(Lorg/jaudiotagger/tag/TagField;)V

    goto :goto_2

    .line 185
    .end local v12    # "number":Ljava/lang/String;
    :pswitch_5
    new-instance v12, Lorg/jaudiotagger/tag/mp4/field/Mp4TagTextField;

    invoke-virtual {v7}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v13, v14}, Lorg/jaudiotagger/tag/mp4/field/Mp4TagTextField;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;->addField(Lorg/jaudiotagger/tag/TagField;)V

    .line 186
    nop

    .line 195
    .end local v11    # "metaValue":Lorg/jcodec/containers/mp4/boxes/MetaValue;
    :goto_2
    goto/16 :goto_1

    .line 156
    .end local v7    # "key":Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;
    .end local v8    # "nameBytes":[B
    .end local v9    # "nameCoded":Ljava/lang/Integer;
    :cond_2
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 198
    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/tag/mp4/Mp4Tag;
    .locals 8
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v0

    .line 85
    .local v0, "mp4":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    new-instance v1, Lorg/jaudiotagger/tag/mp4/Mp4Tag;

    invoke-direct {v1}, Lorg/jaudiotagger/tag/mp4/Mp4Tag;-><init>()V

    .line 90
    .local v1, "tag":Lorg/jaudiotagger/tag/mp4/Mp4Tag;
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 93
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v2

    .line 96
    .local v2, "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    const-class v3, Lorg/jcodec/containers/mp4/boxes/UdtaBox;

    const-string v4, "udta"

    invoke-static {v2, v3, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/UdtaBox;

    .line 99
    .local v3, "udta":Lorg/jcodec/containers/mp4/boxes/UdtaBox;
    const-string v4, "ilst"

    if-eqz v3, :cond_1

    .line 101
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/UdtaBox;->meta()Lorg/jcodec/containers/mp4/boxes/MetaBox;

    move-result-object v5

    .line 102
    .local v5, "meta":Lorg/jcodec/containers/mp4/boxes/MetaBox;
    if-nez v5, :cond_0

    .line 103
    sget-object v4, Lorg/jaudiotagger/audio/mp4/Mp4TagReader;->logger:Ljava/util/logging/Logger;

    sget-object v6, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_HAS_NO_METADATA:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v6}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 104
    return-object v1

    .line 108
    :cond_0
    const-class v6, Lorg/jcodec/containers/mp4/boxes/IListBox;

    invoke-static {v5, v6, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 110
    .local v4, "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    if-nez v4, :cond_3

    .line 111
    sget-object v6, Lorg/jaudiotagger/audio/mp4/Mp4TagReader;->logger:Ljava/util/logging/Logger;

    sget-object v7, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_HAS_NO_METADATA:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v7}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 112
    return-object v1

    .line 117
    .end local v4    # "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    .end local v5    # "meta":Lorg/jcodec/containers/mp4/boxes/MetaBox;
    :cond_1
    const-class v5, Lorg/jcodec/containers/mp4/boxes/MetaBox;

    const-string v6, "meta"

    invoke-static {v2, v5, v6}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v5

    check-cast v5, Lorg/jcodec/containers/mp4/boxes/MetaBox;

    .line 118
    .restart local v5    # "meta":Lorg/jcodec/containers/mp4/boxes/MetaBox;
    if-nez v5, :cond_2

    .line 119
    sget-object v4, Lorg/jaudiotagger/audio/mp4/Mp4TagReader;->logger:Ljava/util/logging/Logger;

    sget-object v6, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_HAS_NO_METADATA:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v6}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 120
    return-object v1

    .line 124
    :cond_2
    const-class v6, Lorg/jcodec/containers/mp4/boxes/IListBox;

    invoke-static {v5, v6, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 126
    .restart local v4    # "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    if-nez v4, :cond_3

    .line 127
    sget-object v6, Lorg/jaudiotagger/audio/mp4/Mp4TagReader;->logger:Ljava/util/logging/Logger;

    sget-object v7, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_HAS_NO_METADATA:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v7}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 128
    return-object v1

    .line 132
    :cond_3
    invoke-direct {p0, v1, v5, v4}, Lorg/jaudiotagger/audio/mp4/Mp4TagReader;->createMp4Field(Lorg/jaudiotagger/tag/mp4/Mp4Tag;Lorg/jcodec/containers/mp4/boxes/MetaBox;Lorg/jcodec/containers/mp4/boxes/IListBox;)V

    .line 133
    return-object v1

    .line 91
    .end local v2    # "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .end local v3    # "udta":Lorg/jcodec/containers/mp4/boxes/UdtaBox;
    .end local v4    # "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    .end local v5    # "meta":Lorg/jcodec/containers/mp4/boxes/MetaBox;
    :cond_4
    new-instance v2, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v3, Lorg/jaudiotagger/logging/ErrorMessage;->MP4_FILE_NOT_CONTAINER:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v3}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
