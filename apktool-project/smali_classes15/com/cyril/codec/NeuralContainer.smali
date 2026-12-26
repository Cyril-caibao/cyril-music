.class public final Lcom/cyril/codec/NeuralContainer;
.super Ljava/lang/Object;
.source "NeuralContainer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/NeuralContainer$Header;,
        Lcom/cyril/codec/NeuralContainer$Parsed;
    }
.end annotation


# static fields
.field public static final FLAG_GATED:I = 0x8

.field public static final FLAG_HIFI:I = 0x2

.field public static final FLAG_RESIDUAL:I = 0x4

.field public static final HEADER_BYTES:I = 0x30

.field public static final MAGIC:[B

.field public static final MODEL_ENCODEC24K:I = 0x1

.field public static final VERSION:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cyril/codec/NeuralContainer;->MAGIC:[B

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

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static deflate([B)[B
    .locals 4

    .line 297
    new-instance v0, Ljava/util/zip/Deflater;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    .line 298
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 299
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 300
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 301
    const/16 p0, 0x4000

    new-array p0, p0, [B

    .line 302
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 303
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    .line 304
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 305
    if-nez v2, :cond_0

    goto :goto_1

    .line 306
    :cond_0
    goto :goto_0

    .line 307
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 308
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static inflate([B)[B
    .locals 4

    .line 312
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 313
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 314
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x3

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 315
    const/16 p0, 0x4000

    new-array p0, p0, [B

    .line 317
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 318
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 319
    if-nez v2, :cond_0

    .line 320
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 322
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    goto :goto_0

    .line 327
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 328
    nop

    .line 329
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 327
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 324
    :catch_0
    move-exception p0

    .line 325
    :try_start_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u89e3\u538b\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 327
    :goto_2
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 328
    throw p0
.end method

.method static pack10([I)[B
    .locals 15

    .line 270
    array-length v0, p0

    int-to-long v0, v0

    const-wide/16 v2, 0xa

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x7

    add-long/2addr v0, v2

    const-wide/16 v4, 0x8

    div-long/2addr v0, v4

    long-to-int v0, v0

    new-array v0, v0, [B

    .line 271
    nop

    .line 272
    array-length v1, p0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v1, :cond_2

    aget v8, p0, v7

    .line 273
    move v9, v6

    :goto_1
    const/16 v10, 0xa

    if-ge v9, v10, :cond_1

    .line 274
    ushr-int v10, v8, v9

    const/4 v11, 0x1

    and-int/2addr v10, v11

    if-eqz v10, :cond_0

    const/4 v10, 0x3

    ushr-long v12, v4, v10

    long-to-int v10, v12

    aget-byte v12, v0, v10

    and-long v13, v4, v2

    long-to-int v13, v13

    shl-int/2addr v11, v13

    int-to-byte v11, v11

    or-int/2addr v11, v12

    int-to-byte v11, v11

    aput-byte v11, v0, v10

    .line 275
    :cond_0
    const-wide/16 v10, 0x1

    add-long/2addr v4, v10

    .line 273
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 272
    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 278
    :cond_2
    return-object v0
.end method

.method public static read([B)Lcom/cyril/codec/NeuralContainer$Parsed;
    .locals 14

    .line 204
    array-length v0, p0

    const/16 v1, 0x30

    if-lt v0, v1, :cond_10

    .line 205
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    aget-byte v3, p0, v2

    sget-object v4, Lcom/cyril/codec/NeuralContainer;->MAGIC:[B

    aget-byte v4, v4, v2

    if-ne v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "magic \u4e0d\u5339\u914d"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 206
    :cond_1
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 207
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 208
    new-instance v4, Lcom/cyril/codec/NeuralContainer$Parsed;

    invoke-direct {v4}, Lcom/cyril/codec/NeuralContainer$Parsed;-><init>()V

    .line 209
    new-instance v5, Lcom/cyril/codec/NeuralContainer$Header;

    invoke-direct {v5}, Lcom/cyril/codec/NeuralContainer$Header;-><init>()V

    .line 210
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    const v7, 0xffff

    and-int/2addr v6, v7

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->version:I

    .line 211
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    and-int/2addr v6, v7

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    .line 212
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    and-int/2addr v6, v7

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->preset:I

    .line 213
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    .line 214
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    and-int/2addr v6, v7

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->channels:I

    .line 215
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    and-int/2addr v6, v7

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->hop:I

    .line 216
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    and-int/2addr v6, v7

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    .line 217
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    and-int/2addr v6, v7

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->codebookSize:I

    .line 218
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    .line 219
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    .line 220
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    .line 221
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->crc32:I

    .line 222
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->modelId:I

    .line 223
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    iput v6, v5, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    .line 224
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    and-int/2addr v2, v7

    iput v2, v5, Lcom/cyril/codec/NeuralContainer$Header;->resDelay:I

    .line 225
    iget v2, v5, Lcom/cyril/codec/NeuralContainer$Header;->version:I

    const/4 v6, 0x2

    if-ne v2, v6, :cond_f

    .line 226
    iget v2, v5, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    if-lez v2, :cond_e

    iget v2, v5, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    add-int/2addr v2, v1

    array-length v7, p0

    if-gt v2, v7, :cond_e

    .line 228
    iget v2, v5, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    new-array v7, v2, [B

    .line 229
    iget v8, v5, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    invoke-static {p0, v1, v7, v0, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 230
    new-instance p0, Ljava/util/zip/CRC32;

    invoke-direct {p0}, Ljava/util/zip/CRC32;-><init>()V

    .line 231
    invoke-virtual {p0, v7, v0, v2}, Ljava/util/zip/CRC32;->update([BII)V

    .line 232
    invoke-virtual {p0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    long-to-int p0, v1

    iget v1, v5, Lcom/cyril/codec/NeuralContainer$Header;->crc32:I

    if-ne p0, v1, :cond_d

    .line 234
    iget p0, v5, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    const/4 v1, 0x1

    and-int/2addr p0, v1

    if-eqz p0, :cond_2

    invoke-static {v7}, Lcom/cyril/codec/NeuralContainer;->inflate([B)[B

    move-result-object v7

    .line 235
    :cond_2
    iput-object v5, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    .line 236
    iget p0, v5, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    and-int/2addr p0, v6

    const/16 v2, 0x8

    if-eqz p0, :cond_6

    .line 237
    array-length p0, v7

    const/16 v1, 0xc

    if-lt p0, v1, :cond_5

    .line 238
    invoke-static {v7, v2, v3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    .line 239
    if-lez p0, :cond_4

    add-int/lit8 v3, p0, 0xc

    array-length v6, v7

    if-gt v3, v6, :cond_4

    .line 240
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 241
    move v6, v0

    :goto_1
    if-ge v6, v2, :cond_3

    aget-byte v8, v7, v6

    if-eqz v8, :cond_3

    aget-byte v8, v7, v6

    and-int/lit16 v8, v8, 0xff

    int-to-char v8, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 242
    :cond_3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v5, Lcom/cyril/codec/NeuralContainer$Header;->mediaExt:Ljava/lang/String;

    .line 243
    new-array v2, p0, [B

    iput-object v2, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    .line 244
    iget-object v2, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->media:[B

    invoke-static {v7, v1, v2, v0, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 245
    return-object v4

    .line 239
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u9ad8\u4fdd\u771f\u8f7d\u8377\u957f\u5ea6\u5f02\u5e38"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 237
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u9ad8\u4fdd\u771f\u8f7d\u8377\u8fc7\u77ed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 247
    :cond_6
    iget p0, v5, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    iget v8, v5, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    mul-int/2addr p0, v8

    .line 248
    iget v8, v5, Lcom/cyril/codec/NeuralContainer$Header;->channels:I

    if-lt v8, v6, :cond_7

    move v1, v6

    .line 249
    :cond_7
    int-to-long v8, p0

    const-wide/16 v10, 0xa

    mul-long/2addr v8, v10

    const-wide/16 v10, 0x7

    add-long/2addr v8, v10

    const-wide/16 v10, 0x8

    div-long/2addr v8, v10

    long-to-int v8, v8

    .line 250
    mul-int v9, v8, v1

    .line 251
    iget v10, v5, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    and-int/2addr v10, v3

    if-eqz v10, :cond_a

    .line 252
    array-length v10, v7

    add-int/lit8 v11, v9, 0x8

    const-string v12, "\u6b8b\u5dee\u6bb5\u957f\u5ea6\u5f02\u5e38"

    if-lt v10, v11, :cond_9

    .line 253
    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v10

    sget-object v13, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v10, v13}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 254
    invoke-virtual {v10, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    .line 255
    add-int/2addr v9, v3

    invoke-virtual {v10, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    iput v3, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->resGain:F

    .line 256
    if-lez v13, :cond_8

    add-int v3, v11, v13

    array-length v9, v7

    if-gt v3, v9, :cond_8

    .line 258
    new-array v3, v13, [B

    iput-object v3, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->residual:[B

    .line 259
    iget-object v3, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->residual:[B

    invoke-static {v7, v11, v3, v0, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2

    .line 257
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 252
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 261
    :cond_a
    :goto_2
    array-length v0, v7

    mul-int/2addr v0, v2

    mul-int v2, p0, v1

    mul-int/lit8 v2, v2, 0xa

    if-lt v0, v2, :cond_c

    .line 262
    iput-object v5, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    .line 263
    invoke-static {v7, p0}, Lcom/cyril/codec/NeuralContainer;->unpack10([BI)[I

    move-result-object v0

    iput-object v0, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->codes:[I

    .line 264
    if-ne v1, v6, :cond_b

    mul-int/lit8 v0, v8, 0x2

    invoke-static {v7, v8, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-static {v0, p0}, Lcom/cyril/codec/NeuralContainer;->unpack10([BI)[I

    move-result-object p0

    iput-object p0, v4, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    .line 265
    :cond_b
    return-object v4

    .line 261
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7801\u6d41\u4e0d\u8db3\u4ee5\u89e3\u51fa "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " \u4e2a\u7801"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CRC32 \u6821\u9a8c\u5931\u8d25\uff0c\u6587\u4ef6\u53ef\u80fd\u635f\u574f"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 226
    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u7801\u6d41\u957f\u5ea6\u5f02\u5e38"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 225
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e0d\u662f V2 \u5bb9\u5668 (version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v5, Lcom/cyril/codec/NeuralContainer$Header;->version:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 204
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u6587\u4ef6\u8fc7\u77ed\uff0c\u4e0d\u662f .cyr"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static unpack10([BI)[I
    .locals 10

    .line 282
    new-array v0, p1, [I

    .line 283
    nop

    .line 284
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p1, :cond_1

    .line 285
    nop

    .line 286
    move v5, v3

    move v6, v5

    :goto_1
    const/16 v7, 0xa

    if-ge v5, v7, :cond_0

    .line 287
    const/4 v7, 0x3

    ushr-long v7, v1, v7

    long-to-int v7, v7

    aget-byte v7, p0, v7

    const-wide/16 v8, 0x7

    and-long/2addr v8, v1

    long-to-int v8, v8

    ushr-int/2addr v7, v8

    and-int/lit8 v7, v7, 0x1

    .line 288
    shl-int/2addr v7, v5

    or-int/2addr v6, v7

    .line 289
    const-wide/16 v7, 0x1

    add-long/2addr v1, v7

    .line 286
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 291
    :cond_0
    aput v6, v0, v4

    .line 284
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 293
    :cond_1
    return-object v0
.end method

.method public static write(Lcom/cyril/codec/NeuralContainer$Header;[I)[B
    .locals 2

    .line 137
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, p1, v0, v0, v1}, Lcom/cyril/codec/NeuralContainer;->write(Lcom/cyril/codec/NeuralContainer$Header;[I[I[BF)[B

    move-result-object p0

    return-object p0
.end method

.method public static write(Lcom/cyril/codec/NeuralContainer$Header;[I[I[BF)[B
    .locals 3

    .line 146
    invoke-static {p1}, Lcom/cyril/codec/NeuralContainer;->pack10([I)[B

    move-result-object p1

    .line 147
    nop

    .line 148
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 149
    invoke-static {p2}, Lcom/cyril/codec/NeuralContainer;->pack10([I)[B

    move-result-object p2

    .line 150
    array-length v1, p1

    array-length v2, p2

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 151
    array-length v2, p1

    invoke-static {p1, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 152
    array-length p1, p1

    array-length v2, p2

    invoke-static {p2, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p1, v1

    .line 156
    :cond_0
    nop

    .line 157
    if-eqz p3, :cond_2

    .line 159
    array-length p2, p1

    const/16 v1, 0x8

    add-int/2addr p2, v1

    array-length v2, p3

    add-int/2addr p2, v2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 160
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 161
    array-length p1, p3

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 162
    invoke-static {p4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 163
    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 164
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    .line 165
    iget-boolean p2, p0, Lcom/cyril/codec/NeuralContainer$Header;->gated:Z

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    or-int/lit8 p2, v1, 0x4

    .line 166
    iput p2, p0, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    .line 167
    goto :goto_2

    .line 168
    :cond_2
    invoke-static {p1}, Lcom/cyril/codec/NeuralContainer;->deflate([B)[B

    move-result-object p2

    .line 169
    array-length p3, p2

    array-length p4, p1

    if-ge p3, p4, :cond_3

    const/4 p3, 0x1

    goto :goto_1

    :cond_3
    move p3, v0

    .line 170
    :goto_1
    if-eqz p3, :cond_4

    move-object p1, p2

    .line 171
    :cond_4
    or-int/lit8 p2, p3, 0x0

    iput p2, p0, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    .line 173
    :goto_2
    array-length p2, p1

    iput p2, p0, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    .line 175
    new-instance p2, Ljava/util/zip/CRC32;

    invoke-direct {p2}, Ljava/util/zip/CRC32;-><init>()V

    .line 176
    array-length p3, p1

    invoke-virtual {p2, p1, v0, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 177
    invoke-virtual {p2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p2

    long-to-int p2, p2

    iput p2, p0, Lcom/cyril/codec/NeuralContainer$Header;->crc32:I

    .line 179
    const/16 p2, 0x30

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    sget-object p4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p3

    .line 180
    sget-object p4, Lcom/cyril/codec/NeuralContainer;->MAGIC:[B

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 181
    const/4 p4, 0x2

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 182
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 183
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->preset:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 184
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 185
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->channels:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 186
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->hop:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 187
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 188
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->codebookSize:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 189
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 190
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 191
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 192
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->crc32:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 193
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->modelId:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 194
    iget p4, p0, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    invoke-static {p4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 195
    iget p0, p0, Lcom/cyril/codec/NeuralContainer$Header;->resDelay:I

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const p4, 0xffff

    invoke-static {p4, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-short p0, p0

    invoke-virtual {p3, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 197
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    array-length p4, p1

    add-int/2addr p4, p2

    invoke-direct {p0, p4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 198
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p3

    invoke-virtual {p0, p3, v0, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 199
    array-length p2, p1

    invoke-virtual {p0, p1, v0, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 200
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static writeHiFi([BLjava/lang/String;III)[B
    .locals 5

    .line 82
    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 83
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 84
    :goto_0
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    if-ge v3, v0, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 86
    :cond_1
    array-length p1, p0

    add-int/lit8 p1, p1, 0xc

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 87
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 88
    array-length v0, p0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 89
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 90
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    .line 92
    new-instance p1, Lcom/cyril/codec/NeuralContainer$Header;

    invoke-direct {p1}, Lcom/cyril/codec/NeuralContainer$Header;-><init>()V

    .line 93
    const/4 v0, 0x2

    iput v0, p1, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    .line 94
    iput v2, p1, Lcom/cyril/codec/NeuralContainer$Header;->preset:I

    .line 95
    if-lez p2, :cond_2

    goto :goto_2

    :cond_2
    const p2, 0xac44

    :goto_2
    iput p2, p1, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    .line 96
    if-lez p3, :cond_3

    goto :goto_3

    :cond_3
    move p3, v0

    :goto_3
    iput p3, p1, Lcom/cyril/codec/NeuralContainer$Header;->channels:I

    .line 97
    iput v2, p1, Lcom/cyril/codec/NeuralContainer$Header;->hop:I

    .line 98
    iput v2, p1, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    .line 99
    iput v2, p1, Lcom/cyril/codec/NeuralContainer$Header;->codebookSize:I

    .line 100
    iput v2, p1, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    .line 101
    invoke-static {v2, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    .line 102
    array-length p2, p0

    iput p2, p1, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    .line 103
    iput v2, p1, Lcom/cyril/codec/NeuralContainer$Header;->modelId:I

    .line 104
    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p1, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    .line 106
    new-instance p2, Ljava/util/zip/CRC32;

    invoke-direct {p2}, Ljava/util/zip/CRC32;-><init>()V

    .line 107
    array-length p3, p0

    invoke-virtual {p2, p0, v2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 108
    invoke-virtual {p2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p2

    long-to-int p2, p2

    iput p2, p1, Lcom/cyril/codec/NeuralContainer$Header;->crc32:I

    .line 110
    const/16 p2, 0x30

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    sget-object p4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p3

    .line 111
    sget-object p4, Lcom/cyril/codec/NeuralContainer;->MAGIC:[B

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 112
    invoke-virtual {p3, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 113
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 114
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->preset:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 115
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 116
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->channels:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 117
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->hop:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 118
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 119
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->codebookSize:I

    int-to-short p4, p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 120
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 121
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 122
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 123
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->crc32:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 124
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->modelId:I

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 125
    iget p4, p1, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    invoke-static {p4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 126
    iget p1, p1, Lcom/cyril/codec/NeuralContainer$Header;->resDelay:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const p4, 0xffff

    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-short p1, p1

    invoke-virtual {p3, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 128
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    array-length p4, p0

    add-int/2addr p4, p2

    invoke-direct {p1, p4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 129
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p3

    invoke-virtual {p1, p3, v2, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 130
    array-length p2, p0

    invoke-virtual {p1, p0, v2, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 131
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method
