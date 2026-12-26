.class public final Lcom/cyril/codec/WavIo;
.super Ljava/lang/Object;
.source "WavIo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/WavIo$Wav;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static le16([BI)I
    .locals 1

    .line 86
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static le32([BI)I
    .locals 2

    .line 88
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method public static read(Ljava/io/InputStream;)Lcom/cyril/codec/WavIo$Wav;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-static {p0}, Lcom/cyril/codec/WavIo;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 21
    invoke-static {p0}, Lcom/cyril/codec/WavIo;->read([B)Lcom/cyril/codec/WavIo$Wav;

    move-result-object p0

    return-object p0
.end method

.method public static read([B)Lcom/cyril/codec/WavIo$Wav;
    .locals 19

    .line 25
    move-object/from16 v0, p0

    array-length v1, v0

    const/16 v2, 0x2c

    if-lt v1, v2, :cond_8

    .line 26
    const/4 v1, 0x0

    aget-byte v2, v0, v1

    const/16 v3, 0x52

    if-ne v2, v3, :cond_7

    const/4 v2, 0x1

    aget-byte v3, v0, v2

    const/16 v4, 0x49

    if-ne v3, v4, :cond_7

    const/4 v3, 0x2

    aget-byte v4, v0, v3

    const/16 v5, 0x46

    if-ne v4, v5, :cond_7

    const/4 v4, 0x3

    aget-byte v6, v0, v4

    if-ne v6, v5, :cond_7

    .line 28
    nop

    .line 29
    const/16 v6, 0xc

    const/4 v7, -0x1

    move v8, v1

    move v10, v8

    move v11, v10

    move v12, v11

    const/16 v9, 0x10

    .line 30
    :goto_0
    add-int/lit8 v13, v6, 0x8

    array-length v14, v0

    if-gt v13, v14, :cond_2

    .line 31
    new-instance v14, Ljava/lang/String;

    aget-byte v15, v0, v6

    add-int/lit8 v16, v6, 0x1

    aget-byte v16, v0, v16

    add-int/lit8 v17, v6, 0x2

    aget-byte v17, v0, v17

    add-int/lit8 v18, v6, 0x3

    aget-byte v18, v0, v18

    const/4 v5, 0x4

    new-array v5, v5, [B

    aput-byte v15, v5, v1

    aput-byte v16, v5, v2

    aput-byte v17, v5, v3

    aput-byte v18, v5, v4

    invoke-direct {v14, v5}, Ljava/lang/String;-><init>([B)V

    .line 32
    add-int/lit8 v6, v6, 0x4

    invoke-static {v0, v6}, Lcom/cyril/codec/WavIo;->le32([BI)I

    move-result v5

    .line 33
    nop

    .line 34
    const-string v6, "fmt "

    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 35
    invoke-static {v0, v13}, Lcom/cyril/codec/WavIo;->le16([BI)I

    move-result v11

    .line 36
    add-int/lit8 v6, v13, 0x2

    invoke-static {v0, v6}, Lcom/cyril/codec/WavIo;->le16([BI)I

    move-result v8

    .line 37
    add-int/lit8 v6, v13, 0x4

    invoke-static {v0, v6}, Lcom/cyril/codec/WavIo;->le32([BI)I

    move-result v12

    .line 38
    add-int/lit8 v6, v13, 0xe

    invoke-static {v0, v6}, Lcom/cyril/codec/WavIo;->le16([BI)I

    move-result v9

    goto :goto_1

    .line 39
    :cond_0
    const-string v6, "data"

    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 40
    nop

    .line 41
    array-length v6, v0

    sub-int/2addr v6, v13

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v10

    move v7, v13

    .line 43
    :cond_1
    :goto_1
    add-int/2addr v13, v5

    and-int/lit8 v5, v5, 0x1

    add-int v6, v13, v5

    .line 44
    goto :goto_0

    .line 45
    :cond_2
    if-ltz v7, :cond_6

    if-lt v8, v2, :cond_6

    .line 46
    const/16 v2, 0x10

    if-eq v9, v2, :cond_4

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53ea\u652f\u6301 16bit PCM\uff0c\u5f53\u524d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "bit"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v11, v4, :cond_3

    const-string v2, "\uff08\u6d6e\u70b9\uff09"

    goto :goto_2

    :cond_3
    const-string v2, ""

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 47
    :cond_4
    div-int/2addr v10, v3

    .line 48
    new-array v2, v10, [S

    .line 49
    nop

    :goto_3
    if-ge v1, v10, :cond_5

    mul-int/lit8 v3, v1, 0x2

    add-int/2addr v3, v7

    invoke-static {v0, v3}, Lcom/cyril/codec/WavIo;->le16([BI)I

    move-result v3

    int-to-short v3, v3

    aput-short v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 50
    :cond_5
    new-instance v0, Lcom/cyril/codec/WavIo$Wav;

    invoke-direct {v0}, Lcom/cyril/codec/WavIo$Wav;-><init>()V

    .line 51
    iput-object v2, v0, Lcom/cyril/codec/WavIo$Wav;->pcm:[S

    .line 52
    iput v12, v0, Lcom/cyril/codec/WavIo$Wav;->sampleRate:I

    .line 53
    iput v8, v0, Lcom/cyril/codec/WavIo$Wav;->channels:I

    .line 54
    iput v9, v0, Lcom/cyril/codec/WavIo$Wav;->bits:I

    .line 55
    return-object v0

    .line 45
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "WAV \u7f3a\u5c11 fmt/data \u5757"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 27
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4e0d\u662f RIFF/WAV \u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4e0d\u662f\u6709\u6548\u7684 WAV"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 80
    const/high16 v1, 0x10000

    new-array v1, v1, [B

    .line 82
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static write([SII)[B
    .locals 4

    .line 59
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x2

    .line 60
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    add-int/lit8 v2, v0, 0x2c

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 61
    const-string v2, "RIFF"

    invoke-static {v1, v2}, Lcom/cyril/codec/WavIo;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 62
    add-int/lit8 v2, v0, 0x24

    invoke-static {v1, v2}, Lcom/cyril/codec/WavIo;->write32(Ljava/io/ByteArrayOutputStream;I)V

    .line 63
    const-string v2, "WAVE"

    invoke-static {v1, v2}, Lcom/cyril/codec/WavIo;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 64
    const-string v2, "fmt "

    invoke-static {v1, v2}, Lcom/cyril/codec/WavIo;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 65
    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/cyril/codec/WavIo;->write32(Ljava/io/ByteArrayOutputStream;I)V

    .line 66
    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/cyril/codec/WavIo;->write16(Ljava/io/ByteArrayOutputStream;I)V

    .line 67
    invoke-static {v1, p2}, Lcom/cyril/codec/WavIo;->write16(Ljava/io/ByteArrayOutputStream;I)V

    .line 68
    invoke-static {v1, p1}, Lcom/cyril/codec/WavIo;->write32(Ljava/io/ByteArrayOutputStream;I)V

    .line 69
    mul-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x2

    invoke-static {v1, p1}, Lcom/cyril/codec/WavIo;->write32(Ljava/io/ByteArrayOutputStream;I)V

    .line 70
    mul-int/lit8 p2, p2, 0x2

    invoke-static {v1, p2}, Lcom/cyril/codec/WavIo;->write16(Ljava/io/ByteArrayOutputStream;I)V

    .line 71
    invoke-static {v1, v2}, Lcom/cyril/codec/WavIo;->write16(Ljava/io/ByteArrayOutputStream;I)V

    .line 72
    const-string p1, "data"

    invoke-static {v1, p1}, Lcom/cyril/codec/WavIo;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 73
    invoke-static {v1, v0}, Lcom/cyril/codec/WavIo;->write32(Ljava/io/ByteArrayOutputStream;I)V

    .line 74
    array-length p1, p0

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    aget-short v0, p0, p2

    const v2, 0xffff

    and-int/2addr v0, v2

    invoke-static {v1, v0}, Lcom/cyril/codec/WavIo;->write16(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 75
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static write16(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    .line 91
    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method static write32(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    .line 93
    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 94
    return-void
.end method

.method static writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .locals 2

    .line 90
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
