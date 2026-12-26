.class public Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;
.super Ljava/lang/Object;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DescriptorParser"
.end annotation


# static fields
.field private static final DC_TAG:I = 0x4

.field private static final DS_TAG:I = 0x5

.field private static final ES_TAG:I = 0x3

.field private static final SL_TAG:I = 0x6


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static parseDecoderConfig(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;
    .locals 12
    .param p0, "input"    # Ljava/nio/ByteBuffer;

    .line 247
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 248
    .local v0, "objectType":I
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    .line 249
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    or-int v7, v1, v2

    .line 250
    .local v7, "bufSize":I
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    .line 251
    .local v8, "maxBitrate":I
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    .line 253
    .local v9, "avgBitrate":I
    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->parseNodeDesc(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;

    move-result-object v10

    .line 254
    .local v10, "node":Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;
    new-instance v11, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;

    invoke-virtual {v10}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->getChildren()Ljava/util/Collection;

    move-result-object v6

    move-object v1, v11

    move v2, v0

    move v3, v7

    move v4, v8

    move v5, v9

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;-><init>(IIIILjava/util/Collection;)V

    return-object v11
.end method

.method private static parseDecoderSpecific(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;
    .locals 2
    .param p0, "input"    # Ljava/nio/ByteBuffer;

    .line 242
    invoke-static {p0}, Lorg/jaudiotagger/audio/generic/Utils;->readBuf(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 243
    .local v0, "data":Ljava/nio/ByteBuffer;
    new-instance v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;

    invoke-direct {v1, v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v1
.end method

.method private static parseES(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;
    .locals 4
    .param p0, "input"    # Ljava/nio/ByteBuffer;

    .line 231
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    .line 232
    .local v0, "trackId":I
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    .line 233
    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->parseNodeDesc(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;

    move-result-object v1

    .line 234
    .local v1, "node":Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;
    new-instance v2, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->getChildren()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;-><init>(ILjava/util/Collection;)V

    return-object v2
.end method

.method private static parseNodeDesc(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;
    .locals 4
    .param p0, "input"    # Ljava/nio/ByteBuffer;

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 223
    .local v0, "children":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    :cond_0
    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;

    move-result-object v1

    .line 224
    .local v1, "d":Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    if-eqz v1, :cond_1

    .line 225
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 226
    :cond_1
    if-nez v1, :cond_0

    .line 227
    new-instance v2, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;-><init>(ILjava/util/Collection;)V

    return-object v2
.end method

.method private static parseSL(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;
    .locals 1
    .param p0, "input"    # Ljava/nio/ByteBuffer;

    .line 238
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;

    invoke-direct {v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;-><init>()V

    return-object v0
.end method

.method public static read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    .locals 6
    .param p0, "input"    # Ljava/nio/ByteBuffer;

    .line 198
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 199
    const/4 v0, 0x0

    return-object v0

    .line 200
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 201
    .local v0, "tag":I
    invoke-static {p0}, Lorg/jaudiotagger/audio/generic/Utils;->readBER32(Ljava/nio/ByteBuffer;)I

    move-result v1

    .line 203
    .local v1, "size":I
    invoke-static {p0, v1}, Lorg/jaudiotagger/audio/generic/Utils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 205
    .local v2, "byteBuffer":Ljava/nio/ByteBuffer;
    packed-switch v0, :pswitch_data_0

    .line 215
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "unknown tag "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 209
    :pswitch_0
    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->parseSL(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;

    move-result-object v3

    return-object v3

    .line 213
    :pswitch_1
    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->parseDecoderSpecific(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;

    move-result-object v3

    return-object v3

    .line 211
    :pswitch_2
    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->parseDecoderConfig(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;

    move-result-object v3

    return-object v3

    .line 207
    :pswitch_3
    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->parseES(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;

    move-result-object v3

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
