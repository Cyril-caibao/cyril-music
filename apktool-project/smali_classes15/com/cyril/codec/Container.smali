.class public final Lcom/cyril/codec/Container;
.super Ljava/lang/Object;
.source "Container.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/Container$Header;,
        Lcom/cyril/codec/Container$Parsed;
    }
.end annotation


# static fields
.field public static final HEADER_BYTES:I = 0x30

.field public static final MAGIC:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cyril/codec/Container;->MAGIC:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x43t
        0x59t
        0x52t
        0x31t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static packCodebooks([[[FII)[B
    .locals 7

    .line 108
    const/4 v0, 0x0

    if-nez p0, :cond_0

    new-array p0, v0, [B

    return-object p0

    .line 109
    :cond_0
    mul-int v1, p1, p2

    const/16 v2, 0x8

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 110
    move v3, v0

    :goto_0
    if-ge v3, p1, :cond_3

    .line 111
    move v4, v0

    :goto_1
    if-ge v4, p2, :cond_2

    .line 112
    move v5, v0

    :goto_2
    if-ge v5, v2, :cond_1

    aget-object v6, p0, v3

    aget-object v6, v6, v4

    aget v6, v6, v5

    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 111
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 110
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 115
    :cond_3
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static peek([B)Lcom/cyril/codec/Container$Header;
    .locals 0

    .line 132
    invoke-static {p0}, Lcom/cyril/codec/Container;->read([B)Lcom/cyril/codec/Container$Parsed;

    move-result-object p0

    iget-object p0, p0, Lcom/cyril/codec/Container$Parsed;->header:Lcom/cyril/codec/Container$Header;

    return-object p0
.end method

.method public static read([B)Lcom/cyril/codec/Container$Parsed;
    .locals 6

    .line 65
    if-eqz p0, :cond_5

    array-length v0, p0

    const/16 v1, 0x30

    if-lt v0, v1, :cond_5

    .line 66
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 67
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_1

    .line 68
    aget-byte v4, p0, v3

    sget-object v5, Lcom/cyril/codec/Container;->MAGIC:[B

    aget-byte v5, v5, v3

    if-ne v4, v5, :cond_0

    .line 67
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 68
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u4e0d\u662f CyrilCodec \u6587\u4ef6\uff08magic \u4e0d\u5339\u914d\uff09"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 70
    :cond_1
    new-instance v3, Lcom/cyril/codec/Container$Header;

    invoke-direct {v3}, Lcom/cyril/codec/Container$Header;-><init>()V

    .line 71
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 72
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    const v5, 0xffff

    and-int/2addr v4, v5

    iput v4, v3, Lcom/cyril/codec/Container$Header;->version:I

    .line 73
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    and-int/2addr v4, v5

    iput v4, v3, Lcom/cyril/codec/Container$Header;->preset:I

    .line 74
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v3, Lcom/cyril/codec/Container$Header;->sampleRate:I

    .line 75
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    and-int/2addr v4, v5

    iput v4, v3, Lcom/cyril/codec/Container$Header;->channels:I

    .line 76
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    and-int/2addr v4, v5

    iput v4, v3, Lcom/cyril/codec/Container$Header;->fftSize:I

    .line 77
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    and-int/2addr v4, v5

    iput v4, v3, Lcom/cyril/codec/Container$Header;->hop:I

    .line 78
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    and-int/2addr v4, v5

    iput v4, v3, Lcom/cyril/codec/Container$Header;->stages:I

    .line 79
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    and-int/2addr v4, v5

    iput v4, v3, Lcom/cyril/codec/Container$Header;->codebookSize:I

    .line 80
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 81
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v3, Lcom/cyril/codec/Container$Header;->frames:I

    .line 82
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v3, Lcom/cyril/codec/Container$Header;->pcmSamples:I

    .line 83
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v3, Lcom/cyril/codec/Container$Header;->payloadLen:I

    .line 84
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v3, Lcom/cyril/codec/Container$Header;->crc32:I

    .line 85
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v3, Lcom/cyril/codec/Container$Header;->modelId:I

    .line 86
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, v3, Lcom/cyril/codec/Container$Header;->codebookBytes:I

    .line 88
    nop

    .line 89
    iget v0, v3, Lcom/cyril/codec/Container$Header;->codebookBytes:I

    add-int/2addr v0, v1

    array-length v4, p0

    if-gt v0, v4, :cond_4

    .line 90
    iget v0, v3, Lcom/cyril/codec/Container$Header;->stages:I

    iget v4, v3, Lcom/cyril/codec/Container$Header;->codebookSize:I

    invoke-static {p0, v1, v0, v4}, Lcom/cyril/codec/Container;->unpackCodebooks([BIII)[[[F

    move-result-object v0

    iput-object v0, v3, Lcom/cyril/codec/Container$Header;->codebooks:[[[F

    .line 91
    iget v0, v3, Lcom/cyril/codec/Container$Header;->codebookBytes:I

    add-int/2addr v0, v1

    .line 92
    iget v1, v3, Lcom/cyril/codec/Container$Header;->payloadLen:I

    add-int/2addr v1, v0

    array-length v4, p0

    if-gt v1, v4, :cond_3

    .line 93
    iget v1, v3, Lcom/cyril/codec/Container$Header;->payloadLen:I

    new-array v1, v1, [B

    .line 94
    iget v4, v3, Lcom/cyril/codec/Container$Header;->payloadLen:I

    invoke-static {p0, v0, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 96
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 97
    invoke-virtual {v0, v1}, Ljava/util/zip/CRC32;->update([B)V

    .line 98
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    long-to-int v0, v4

    iget v2, v3, Lcom/cyril/codec/Container$Header;->crc32:I

    if-ne v0, v2, :cond_2

    .line 100
    new-instance v0, Lcom/cyril/codec/Container$Parsed;

    invoke-direct {v0}, Lcom/cyril/codec/Container$Parsed;-><init>()V

    .line 101
    iput-object v3, v0, Lcom/cyril/codec/Container$Parsed;->header:Lcom/cyril/codec/Container$Header;

    .line 102
    iput-object v1, v0, Lcom/cyril/codec/Container$Parsed;->payload:[B

    .line 103
    iput-object p0, v0, Lcom/cyril/codec/Container$Parsed;->raw:[B

    .line 104
    return-object v0

    .line 98
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CRC32 \u6821\u9a8c\u5931\u8d25\uff0c\u6587\u4ef6\u635f\u574f"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 92
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u7801\u6d41\u8d8a\u754c\uff0c\u6587\u4ef6\u635f\u574f"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 89
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u7801\u672c\u533a\u8d8a\u754c\uff0c\u6587\u4ef6\u635f\u574f"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 65
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u6587\u4ef6\u592a\u5c0f\uff0c\u4e0d\u662f .cyr"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static unpackCodebooks([BIII)[[[F
    .locals 7

    .line 119
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 120
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 121
    const/4 p1, 0x3

    new-array p1, p1, [I

    const/4 v0, 0x2

    const/16 v1, 0x8

    aput v1, p1, v0

    const/4 v0, 0x1

    aput p3, p1, v0

    const/4 v0, 0x0

    aput p2, p1, v0

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[[F

    .line 122
    move v2, v0

    :goto_0
    if-ge v2, p2, :cond_2

    .line 123
    move v3, v0

    :goto_1
    if-ge v3, p3, :cond_1

    .line 124
    move v4, v0

    :goto_2
    if-ge v4, v1, :cond_0

    aget-object v5, p1, v2

    aget-object v5, v5, v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v6

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 123
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 122
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 127
    :cond_2
    return-object p1
.end method

.method public static write(Ljava/io/ByteArrayOutputStream;Lcom/cyril/codec/Container$Header;[B)V
    .locals 5

    .line 40
    iget-object v0, p1, Lcom/cyril/codec/Container$Header;->codebooks:[[[F

    iget v1, p1, Lcom/cyril/codec/Container$Header;->stages:I

    iget v2, p1, Lcom/cyril/codec/Container$Header;->codebookSize:I

    invoke-static {v0, v1, v2}, Lcom/cyril/codec/Container;->packCodebooks([[[FII)[B

    move-result-object v0

    .line 41
    array-length v1, v0

    iput v1, p1, Lcom/cyril/codec/Container$Header;->codebookBytes:I

    .line 42
    const/16 v1, 0x30

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 43
    sget-object v3, Lcom/cyril/codec/Container;->MAGIC:[B

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 44
    iget v3, p1, Lcom/cyril/codec/Container$Header;->version:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 45
    iget v3, p1, Lcom/cyril/codec/Container$Header;->preset:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 46
    iget v3, p1, Lcom/cyril/codec/Container$Header;->sampleRate:I

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 47
    iget v3, p1, Lcom/cyril/codec/Container$Header;->channels:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 48
    iget v3, p1, Lcom/cyril/codec/Container$Header;->fftSize:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 49
    iget v3, p1, Lcom/cyril/codec/Container$Header;->hop:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 50
    iget v3, p1, Lcom/cyril/codec/Container$Header;->stages:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 51
    iget v3, p1, Lcom/cyril/codec/Container$Header;->codebookSize:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 52
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 53
    iget v4, p1, Lcom/cyril/codec/Container$Header;->frames:I

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 54
    iget v4, p1, Lcom/cyril/codec/Container$Header;->pcmSamples:I

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 55
    array-length v4, p2

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 56
    iget v4, p1, Lcom/cyril/codec/Container$Header;->crc32:I

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 57
    iget p1, p1, Lcom/cyril/codec/Container$Header;->modelId:I

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 58
    array-length p1, v0

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 59
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1, v3, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 60
    array-length p1, v0

    invoke-virtual {p0, v0, v3, p1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 61
    array-length p1, p2

    invoke-virtual {p0, p2, v3, p1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 62
    return-void
.end method
