.class public Lorg/jaudiotagger/audio/asf/util/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final DIFF_BETWEEN_ASF_DATE_AND_JAVA_DATE:J = 0xa97307f7980L

.field public static final LINE_SEPARATOR:Ljava/lang/String;

.field private static final MAXIMUM_STRING_LENGTH_ALLOWED:I = 0x7ffe


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    nop

    .line 47
    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/asf/util/Utils;->LINE_SEPARATOR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkStringLengthNullSafe(Ljava/lang/String;)V
    .locals 3
    .param p0, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 62
    if-eqz p0, :cond_1

    .line 63
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x7ffe

    if-gt v0, v1, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    sget-object v1, Lorg/jaudiotagger/logging/ErrorMessage;->WMA_LENGTH_OF_STRING_IS_TOO_LARGE:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_1
    :goto_0
    return-void
.end method

.method public static copy(Ljava/io/InputStream;Ljava/io/OutputStream;J)V
    .locals 9
    .param p0, "source"    # Ljava/io/InputStream;
    .param p1, "dest"    # Ljava/io/OutputStream;
    .param p2, "amount"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 93
    .local v0, "buf":[B
    const-wide/16 v1, 0x0

    .line 94
    .local v1, "copied":J
    :goto_0
    cmp-long v3, v1, p2

    if-gez v3, :cond_2

    .line 95
    const/16 v3, 0x2000

    .line 96
    .local v3, "toRead":I
    sub-long v4, p2, v1

    const-wide/16 v6, 0x2000

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    .line 97
    sub-long v4, p2, v1

    long-to-int v3, v4

    .line 99
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    .line 100
    .local v5, "read":I
    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    .line 104
    invoke-virtual {p1, v0, v4, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 105
    int-to-long v6, v5

    add-long/2addr v1, v6

    .line 106
    .end local v3    # "toRead":I
    .end local v5    # "read":I
    goto :goto_0

    .line 101
    .restart local v3    # "toRead":I
    .restart local v5    # "read":I
    :cond_1
    new-instance v4, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Inputstream has to continue for another "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sub-long v7, p2, v1

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " bytes."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 107
    .end local v3    # "toRead":I
    .end local v5    # "read":I
    :cond_2
    return-void
.end method

.method public static flush(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    .param p0, "source"    # Ljava/io/InputStream;
    .param p1, "dest"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 119
    .local v0, "buf":[B
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    move v2, v1

    .local v2, "read":I
    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    .line 120
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 122
    :cond_0
    return-void
.end method

.method public static getBytes(JI)[B
    .locals 6
    .param p0, "value"    # J
    .param p2, "byteCount"    # I

    .line 139
    new-array v0, p2, [B

    .line 140
    .local v0, "result":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 141
    mul-int/lit8 v2, v1, 0x8

    ushr-long v2, p0, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 140
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 143
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public static getBytes(Ljava/lang/String;Ljava/nio/charset/Charset;)[B
    .locals 2
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "charset"    # Ljava/nio/charset/Charset;

    .line 155
    if-eqz p1, :cond_1

    .line 156
    if-eqz p0, :cond_0

    .line 157
    invoke-virtual {p1, p0}, Ljava/nio/charset/Charset;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 158
    .local v0, "encoded":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    new-array v1, v1, [B

    .line 159
    .local v1, "result":[B
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 160
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 161
    return-object v1

    .line 156
    .end local v0    # "encoded":Ljava/nio/ByteBuffer;
    .end local v1    # "result":[B
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 155
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public static getDateOf(Ljava/math/BigInteger;)Ljava/util/GregorianCalendar;
    .locals 7
    .param p0, "fileTime"    # Ljava/math/BigInteger;

    .line 198
    new-instance v0, Ljava/util/GregorianCalendar;

    invoke-direct {v0}, Ljava/util/GregorianCalendar;-><init>()V

    .line 201
    .local v0, "result":Ljava/util/GregorianCalendar;
    new-instance v1, Ljava/math/BigInteger;

    const-string v2, "10"

    invoke-direct {v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 203
    .local v1, "time":Ljava/math/BigInteger;
    new-instance v2, Ljava/util/Date;

    invoke-virtual {v1}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v3

    const-wide v5, 0xa97307f7980L

    sub-long/2addr v3, v5

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 204
    .local v2, "date":Ljava/util/Date;
    invoke-virtual {v0, v2}, Ljava/util/GregorianCalendar;->setTime(Ljava/util/Date;)V

    .line 205
    return-object v0
.end method

.method public static isBlank(Ljava/lang/String;)Z
    .locals 3
    .param p0, "toTest"    # Ljava/lang/String;

    .line 216
    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 217
    return v0

    .line 220
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 221
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_1

    .line 222
    const/4 v0, 0x0

    return v0

    .line 220
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 225
    .end local v1    # "i":I
    :cond_2
    return v0
.end method

.method public static isStringLengthValidNullSafe(Ljava/lang/String;)Z
    .locals 3
    .param p0, "value"    # Ljava/lang/String;

    .line 75
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 76
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x7ffe

    if-gt v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 78
    :cond_1
    return v0
.end method

.method public static readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;
    .locals 6
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 238
    .local v1, "bytes":[B
    new-array v2, v0, [B

    .line 239
    .local v2, "oa":[B
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 240
    .local v3, "read":I
    if-ne v3, v0, :cond_1

    .line 244
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v4, v1

    if-ge v0, v4, :cond_0

    .line 245
    rsub-int/lit8 v4, v0, 0x7

    aget-byte v5, v1, v0

    aput-byte v5, v2, v4

    .line 244
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 247
    .end local v0    # "i":I
    :cond_0
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v2}, Ljava/math/BigInteger;-><init>([B)V

    return-object v0

    .line 242
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public static readBinary(Ljava/io/InputStream;J)[B
    .locals 1
    .param p0, "stream"    # Ljava/io/InputStream;
    .param p1, "size"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    long-to-int v0, p1

    new-array v0, v0, [B

    .line 260
    .local v0, "result":[B
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    .line 261
    return-object v0
.end method

.method public static readCharacterSizedString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 5
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 276
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-static {p0}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v1

    .line 277
    .local v1, "strLen":I
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 278
    .local v2, "character":I
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    .line 280
    :cond_0
    if-eqz v2, :cond_1

    .line 281
    int-to-char v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 282
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 283
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    .line 286
    :cond_1
    if-nez v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    if-gt v3, v1, :cond_0

    .line 287
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    if-ne v1, v3, :cond_2

    .line 290
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 288
    :cond_2
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Invalid Data for current interpretation"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static readFixedSizeUTF16Str(Ljava/io/InputStream;I)Ljava/lang/String;
    .locals 5
    .param p0, "stream"    # Ljava/io/InputStream;
    .param p1, "strLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 306
    new-array v0, p1, [B

    .line 307
    .local v0, "strBytes":[B
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    .line 308
    .local v1, "read":I
    array-length v2, v0

    if-ne v1, v2, :cond_1

    .line 309
    array-length v2, v0

    const/4 v3, 0x2

    if-lt v2, v3, :cond_0

    .line 314
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    aget-byte v2, v0, v2

    if-nez v2, :cond_0

    array-length v2, v0

    sub-int/2addr v2, v3

    aget-byte v2, v0, v2

    if-nez v2, :cond_0

    .line 315
    array-length v2, v0

    sub-int/2addr v2, v3

    new-array v2, v2, [B

    .line 316
    .local v2, "copy":[B
    array-length v4, v0

    sub-int/2addr v4, v3

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 317
    move-object v0, v2

    .line 320
    .end local v2    # "copy":[B
    :cond_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v2

    .line 322
    :cond_1
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Couldn\'t read the necessary amount of bytes."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 3
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    if-eqz p0, :cond_1

    .line 340
    const/16 v0, 0x10

    new-array v0, v0, [I

    .line 341
    .local v0, "binaryGuid":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 342
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    aput v2, v0, v1

    .line 341
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 344
    .end local v1    # "i":I
    :cond_0
    new-instance v1, Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-direct {v1, v0}, Lorg/jaudiotagger/audio/asf/data/GUID;-><init>([I)V

    return-object v1

    .line 338
    .end local v0    # "binaryGuid":[I
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Argument must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static readUINT16(Ljava/io/InputStream;)I
    .locals 2
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 355
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    .line 356
    .local v0, "result":I
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 357
    return v0
.end method

.method public static readUINT32(Ljava/io/InputStream;)J
    .locals 5
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    const-wide/16 v0, 0x0

    .line 369
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0x18

    if-gt v2, v3, :cond_0

    .line 374
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    int-to-long v3, v3

    shl-long/2addr v3, v2

    or-long/2addr v0, v3

    .line 369
    add-int/lit8 v2, v2, 0x8

    goto :goto_0

    .line 376
    .end local v2    # "i":I
    :cond_0
    return-wide v0
.end method

.method public static readUINT64(Ljava/io/InputStream;)J
    .locals 5
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    const-wide/16 v0, 0x0

    .line 388
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0x38

    if-gt v2, v3, :cond_0

    .line 393
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    int-to-long v3, v3

    shl-long/2addr v3, v2

    or-long/2addr v0, v3

    .line 388
    add-int/lit8 v2, v2, 0x8

    goto :goto_0

    .line 395
    .end local v2    # "i":I
    :cond_0
    return-wide v0
.end method

.method public static readUTF16LEStr(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    invoke-static {p0}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v0

    .line 409
    .local v0, "strLen":I
    new-array v1, v0, [B

    .line 410
    .local v1, "buf":[B
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    .line 411
    .local v2, "read":I
    if-eq v2, v0, :cond_1

    if-nez v0, :cond_0

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    goto :goto_0

    .line 424
    :cond_0
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Invalid Data for current interpretation"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 415
    :cond_1
    :goto_0
    array-length v3, v1

    const/4 v4, 0x2

    if-lt v3, v4, :cond_2

    .line 416
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    aget-byte v3, v1, v3

    if-nez v3, :cond_2

    array-length v3, v1

    sub-int/2addr v3, v4

    aget-byte v3, v1, v3

    if-nez v3, :cond_2

    .line 417
    array-length v3, v1

    sub-int/2addr v3, v4

    new-array v3, v3, [B

    .line 418
    .local v3, "copy":[B
    array-length v5, v1

    sub-int/2addr v5, v4

    const/4 v4, 0x0

    invoke-static {v1, v4, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 419
    move-object v1, v3

    .line 422
    .end local v3    # "copy":[B
    :cond_2
    new-instance v3, Ljava/lang/String;

    sget-object v4, Lorg/jaudiotagger/audio/asf/data/AsfHeader;->ASF_CHARSET:Ljava/nio/charset/Charset;

    invoke-virtual {v4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v3
.end method

.method public static writeUINT16(ILjava/io/OutputStream;)V
    .locals 4
    .param p0, "number"    # I
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 435
    if-ltz p0, :cond_1

    .line 438
    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 439
    .local v0, "toWrite":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x8

    if-gt v1, v2, :cond_0

    .line 440
    div-int/lit8 v2, v1, 0x8

    shr-int v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 439
    add-int/lit8 v1, v1, 0x8

    goto :goto_0

    .line 442
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 443
    return-void

    .line 436
    .end local v0    # "toWrite":[B
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "positive value expected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static writeUINT32(JLjava/io/OutputStream;)V
    .locals 7
    .param p0, "number"    # J
    .param p2, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 453
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1

    .line 456
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 457
    .local v0, "toWrite":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x18

    if-gt v1, v2, :cond_0

    .line 458
    div-int/lit8 v2, v1, 0x8

    shr-long v3, p0, v1

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    long-to-int v3, v3

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 457
    add-int/lit8 v1, v1, 0x8

    goto :goto_0

    .line 460
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 461
    return-void

    .line 454
    .end local v0    # "toWrite":[B
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "positive value expected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static writeUINT64(JLjava/io/OutputStream;)V
    .locals 7
    .param p0, "number"    # J
    .param p2, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 471
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1

    .line 474
    const/16 v0, 0x8

    new-array v0, v0, [B

    .line 475
    .local v0, "toWrite":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x38

    if-gt v1, v2, :cond_0

    .line 476
    div-int/lit8 v2, v1, 0x8

    shr-long v3, p0, v1

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    long-to-int v3, v3

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 475
    add-int/lit8 v1, v1, 0x8

    goto :goto_0

    .line 478
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 479
    return-void

    .line 472
    .end local v0    # "toWrite":[B
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "positive value expected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
