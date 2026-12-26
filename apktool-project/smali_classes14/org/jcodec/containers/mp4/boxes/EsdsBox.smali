.class public Lorg/jcodec/containers/mp4/boxes/EsdsBox;
.super Lorg/jcodec/containers/mp4/boxes/FullBox;
.source "EsdsBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;,
        Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;
    }
.end annotation


# static fields
.field private static audioProfileMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;",
            ">;"
        }
    .end annotation
.end field

.field private static kindMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private avgBitrate:I

.field private bufSize:I

.field private maxBitrate:I

.field private objectType:I

.field private streamInfo:Ljava/nio/ByteBuffer;

.field private trackId:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 356
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->kindMap:Ljava/util/Map;

    .line 357
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->values()[Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 359
    .local v4, "next":Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;
    sget-object v5, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->kindMap:Ljava/util/Map;

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    .end local v4    # "next":Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 362
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->audioProfileMap:Ljava/util/Map;

    .line 363
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->values()[Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 365
    .local v3, "next":Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;
    sget-object v4, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->audioProfileMap:Ljava/util/Map;

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    .end local v3    # "next":Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 367
    :cond_1
    return-void
.end method

.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 0
    .param p1, "atom"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 381
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/FullBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 382
    return-void
.end method

.method public static createEsdsBox(Ljava/nio/ByteBuffer;IIIII)Lorg/jcodec/containers/mp4/boxes/EsdsBox;
    .locals 3
    .param p0, "streamInfo"    # Ljava/nio/ByteBuffer;
    .param p1, "objectType"    # I
    .param p2, "bufSize"    # I
    .param p3, "maxBitrate"    # I
    .param p4, "avgBitrate"    # I
    .param p5, "trackId"    # I

    .line 469
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 470
    .local v0, "esds":Lorg/jcodec/containers/mp4/boxes/EsdsBox;
    iput p1, v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->objectType:I

    .line 471
    iput p2, v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->bufSize:I

    .line 472
    iput p3, v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->maxBitrate:I

    .line 473
    iput p4, v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->avgBitrate:I

    .line 474
    iput p5, v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->trackId:I

    .line 475
    iput-object p0, v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    .line 476
    return-object v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 377
    const-string v0, "esds"

    return-object v0
.end method

.method public static newEsdsBox()Lorg/jcodec/containers/mp4/boxes/EsdsBox;
    .locals 3

    .line 480
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    return-object v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 9
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 386
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/boxes/FullBox;->doWrite(Ljava/nio/ByteBuffer;)V

    .line 388
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lez v0, :cond_0

    .line 389
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 390
    .local v0, "l":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 391
    .local v1, "l1":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    new-instance v2, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;

    iget-object v3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    invoke-direct {v2, v3}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 392
    new-instance v8, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;

    iget v3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->objectType:I

    iget v4, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->bufSize:I

    iget v5, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->maxBitrate:I

    iget v6, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->avgBitrate:I

    move-object v2, v8

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;-><init>(IIIILjava/util/Collection;)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 393
    new-instance v2, Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;

    invoke-direct {v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;-><init>()V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 394
    new-instance v2, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;

    iget v3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->trackId:I

    invoke-direct {v2, v3, v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;-><init>(ILjava/util/Collection;)V

    invoke-virtual {v2, p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;->write(Ljava/nio/ByteBuffer;)V

    .line 395
    .end local v0    # "l":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    .end local v1    # "l1":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    goto :goto_0

    .line 396
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 397
    .restart local v0    # "l":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    new-instance v7, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;

    iget v2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->objectType:I

    iget v3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->bufSize:I

    iget v4, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->maxBitrate:I

    iget v5, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->avgBitrate:I

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;-><init>(IIIILjava/util/Collection;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 398
    new-instance v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;

    invoke-direct {v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$SL;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 399
    new-instance v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;

    iget v2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->trackId:I

    invoke-direct {v1, v2, v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;-><init>(ILjava/util/Collection;)V

    invoke-virtual {v1, p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;->write(Ljava/nio/ByteBuffer;)V

    .line 401
    .end local v0    # "l":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;>;"
    :goto_0
    return-void
.end method

.method public estimateSize()I
    .locals 1

    .line 405
    const/16 v0, 0x40

    return v0
.end method

.method public getAudioProfile()Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;
    .locals 3

    .line 435
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 436
    .local v0, "data":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    .line 437
    sget-object v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;->MAIN:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    return-object v1

    .line 439
    :cond_0
    sget-object v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->audioProfileMap:Ljava/util/Map;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    shr-int/lit8 v2, v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    return-object v1
.end method

.method public getAvgBitrate()I
    .locals 1

    .line 460
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->avgBitrate:I

    return v0
.end method

.method public getBufSize()I
    .locals 1

    .line 452
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->bufSize:I

    return v0
.end method

.method public getKind()Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;
    .locals 2

    .line 431
    sget-object v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->kindMap:Ljava/util/Map;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->getObjectType()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    return-object v0
.end method

.method public getMaxBitrate()I
    .locals 1

    .line 456
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->maxBitrate:I

    return v0
.end method

.method public getNumberOfChannels()Ljava/lang/Integer;
    .locals 3

    .line 443
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 444
    .local v0, "data":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    .line 445
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    .line 447
    :cond_0
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 448
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    shl-int/lit8 v1, v2, 0x1

    shr-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method public getObjectType()I
    .locals 1

    .line 427
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->objectType:I

    return v0
.end method

.method public getStreamInfo()Ljava/nio/ByteBuffer;
    .locals 1

    .line 423
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getTrackId()I
    .locals 1

    .line 464
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->trackId:I

    return v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 4
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 409
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/boxes/FullBox;->parse(Ljava/nio/ByteBuffer;)V

    .line 410
    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DescriptorParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;

    .line 412
    .local v0, "es":Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$ES;->getTrackId()I

    move-result v1

    iput v1, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->trackId:I

    .line 413
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->tag()I

    move-result v1

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->findByTag(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;

    .line 414
    .local v1, "decoderConfig":Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->getObjectType()I

    move-result v2

    iput v2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->objectType:I

    .line 415
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->getBufSize()I

    move-result v2

    iput v2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->bufSize:I

    .line 416
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->getMaxBitrate()I

    move-result v2

    iput v2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->maxBitrate:I

    .line 417
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderConfig;->getAvgBitrate()I

    move-result v2

    iput v2, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->avgBitrate:I

    .line 418
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;->tag()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$NodeDescriptor;->findByTag(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Descriptor;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;

    .line 419
    .local v2, "decoderSpecific":Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/EsdsBox$DecoderSpecific;->getData()Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, p0, Lorg/jcodec/containers/mp4/boxes/EsdsBox;->streamInfo:Ljava/nio/ByteBuffer;

    .line 420
    return-void
.end method
