.class public final Lcom/cyril/codec/Gated;
.super Ljava/lang/Object;
.source "Gated.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/Gated$Encoded;,
        Lcom/cyril/codec/Gated$BitWriter;,
        Lcom/cyril/codec/Gated$BitReader;
    }
.end annotation


# static fields
.field private static final ABS_FLOOR:I = 0x6

.field private static final ALPHA:D = 0.035

.field private static final BLOCK:I = 0x100

.field private static final M0:B = -0x39t

.field private static final M1:B = 0x3at


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    return-void
.end method

.method private static bestK([I[I[ZII)I
    .locals 13

    .line 112
    nop

    .line 113
    nop

    .line 114
    const/16 v0, 0x8

    const-wide v1, 0x7fffffffffffffffL

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0xf

    if-gt v4, v5, :cond_4

    .line 115
    nop

    .line 116
    nop

    .line 117
    const-wide/16 v5, 0x0

    move/from16 v7, p3

    :goto_1
    move/from16 v8, p4

    if-ge v7, v8, :cond_2

    .line 118
    aget-boolean v9, p2, v7

    if-nez v9, :cond_0

    goto :goto_2

    .line 119
    :cond_0
    aget v9, p0, v7

    aget v10, p1, v7

    sub-int/2addr v9, v10

    invoke-static {v9}, Lcom/cyril/codec/Gated;->zigzag(I)I

    move-result v9

    .line 120
    ushr-int/2addr v9, v4

    .line 121
    const/16 v10, 0x30

    if-le v9, v10, :cond_1

    .line 122
    nop

    .line 123
    move v7, v3

    goto :goto_3

    .line 125
    :cond_1
    int-to-long v9, v9

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    int-to-long v11, v4

    add-long/2addr v9, v11

    add-long/2addr v5, v9

    .line 117
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x1

    .line 127
    :goto_3
    if-eqz v7, :cond_3

    cmp-long v7, v5, v1

    if-gez v7, :cond_3

    .line 128
    nop

    .line 129
    move v0, v4

    move-wide v1, v5

    .line 114
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 132
    :cond_4
    return v0
.end method

.method public static decode([B)[I
    .locals 5

    .line 180
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    array-length v1, p0

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 181
    :cond_0
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0xc7

    if-ne v1, v3, :cond_1

    const/4 v1, 0x1

    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x3a

    if-ne v3, v4, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    .line 182
    :goto_0
    if-eqz v1, :cond_2

    move v0, v2

    :cond_2
    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {p0, v0}, Lcom/cyril/codec/Gated;->readVarint([B[I)I

    move-result v0

    .line 183
    invoke-static {p0, v0}, Lcom/cyril/codec/Gated;->decode([BI)[I

    move-result-object p0

    return-object p0

    .line 180
    :cond_3
    :goto_1
    new-array p0, v0, [I

    return-object p0
.end method

.method public static decode([BI)[I
    .locals 10

    .line 137
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array v1, p1, [I

    .line 138
    if-eqz p0, :cond_10

    array-length v2, p0

    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    goto/16 :goto_9

    .line 139
    :cond_0
    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0xc7

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    aget-byte v2, p0, v4

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x3a

    if-ne v2, v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v0

    .line 140
    :goto_0
    new-array v3, v4, [I

    if-eqz v2, :cond_2

    const/4 v5, 0x2

    goto :goto_1

    :cond_2
    move v5, v0

    :goto_1
    aput v5, v3, v0

    .line 141
    invoke-static {p0, v3}, Lcom/cyril/codec/Gated;->readVarint([B[I)I

    move-result v5

    .line 142
    invoke-static {p0, v3}, Lcom/cyril/codec/Gated;->readVarint([B[I)I

    move-result v6

    .line 143
    invoke-static {p0, v3}, Lcom/cyril/codec/Gated;->readVarint([B[I)I

    move-result v7

    .line 144
    if-lez v7, :cond_f

    aget v8, v3, v0

    add-int/2addr v8, v7

    array-length v9, p0

    if-le v8, v9, :cond_3

    goto/16 :goto_8

    .line 145
    :cond_3
    new-array v8, v7, [B

    .line 146
    aget v9, v3, v0

    invoke-static {p0, v9, v8, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 147
    aget v9, v3, v0

    add-int/2addr v9, v7

    aput v9, v3, v0

    .line 148
    invoke-static {v8, v6}, Lcom/cyril/codec/Gated;->inflate([BI)[B

    move-result-object v6

    .line 149
    if-nez v6, :cond_4

    return-object v1

    .line 150
    :cond_4
    invoke-static {v5, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    array-length v5, v6

    mul-int/lit8 v5, v5, 0x8

    invoke-static {p1, v5}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 152
    if-nez v2, :cond_7

    .line 153
    move v2, v0

    :goto_2
    if-ge v2, p1, :cond_6

    .line 154
    shr-int/lit8 v5, v2, 0x3

    aget-byte v5, v6, v5

    and-int/lit8 v7, v2, 0x7

    shl-int v7, v4, v7

    and-int/2addr v5, v7

    if-eqz v5, :cond_5

    aget v5, v3, v0

    array-length v7, p0

    if-ge v5, v7, :cond_5

    .line 155
    invoke-static {p0, v3}, Lcom/cyril/codec/Gated;->readVarint([B[I)I

    move-result v5

    invoke-static {v5}, Lcom/cyril/codec/Gated;->unzigzag(I)I

    move-result v5

    aput v5, v1, v2

    .line 153
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 158
    :cond_6
    return-object v1

    .line 161
    :cond_7
    new-instance v2, Lcom/cyril/codec/Gated$BitReader;

    aget v3, v3, v0

    invoke-direct {v2, p0, v3}, Lcom/cyril/codec/Gated$BitReader;-><init>([BI)V

    .line 162
    move p0, v0

    :goto_3
    if-ge p0, p1, :cond_e

    .line 163
    add-int/lit16 v3, p0, 0x100

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 164
    invoke-virtual {v2}, Lcom/cyril/codec/Gated$BitReader;->byteRead()I

    move-result v7

    .line 165
    if-ltz v7, :cond_e

    const/16 v8, 0x10

    if-le v7, v8, :cond_8

    goto :goto_7

    .line 166
    :cond_8
    nop

    :goto_4
    if-ge p0, v5, :cond_d

    .line 167
    shr-int/lit8 v8, p0, 0x3

    aget-byte v8, v6, v8

    and-int/lit8 v9, p0, 0x7

    shl-int v9, v4, v9

    and-int/2addr v8, v9

    if-nez v8, :cond_9

    goto :goto_6

    .line 168
    :cond_9
    move v8, v0

    .line 169
    :cond_a
    invoke-virtual {v2}, Lcom/cyril/codec/Gated$BitReader;->bitRead()I

    move-result v9

    if-ne v9, v4, :cond_b

    .line 170
    add-int/lit8 v8, v8, 0x1

    const/16 v9, 0x40

    if-le v8, v9, :cond_a

    return-object v1

    .line 172
    :cond_b
    if-nez v7, :cond_c

    move v9, v0

    goto :goto_5

    :cond_c
    invoke-virtual {v2, v7}, Lcom/cyril/codec/Gated$BitReader;->bitsRead(I)I

    move-result v9

    .line 173
    :goto_5
    shl-int/2addr v8, v7

    or-int/2addr v8, v9

    invoke-static {v8}, Lcom/cyril/codec/Gated;->unzigzag(I)I

    move-result v8

    aput v8, v1, p0

    .line 166
    :goto_6
    add-int/lit8 p0, p0, 0x1

    goto :goto_4

    .line 162
    :cond_d
    move p0, v3

    goto :goto_3

    .line 176
    :cond_e
    :goto_7
    return-object v1

    .line 144
    :cond_f
    :goto_8
    return-object v1

    .line 138
    :cond_10
    :goto_9
    return-object v1
.end method

.method private static deflate([B)[B
    .locals 5

    .line 261
    new-instance v0, Ljava/util/zip/Deflater;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    .line 263
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 264
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 265
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length v2, p0

    div-int/lit8 v2, v2, 0x8

    const/16 v3, 0x40

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 266
    const v2, 0x8000

    new-array v2, v2, [B

    .line 267
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v3

    if-nez v3, :cond_1

    .line 268
    invoke-virtual {v0, v2}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v3

    .line 269
    if-gtz v3, :cond_0

    goto :goto_1

    .line 270
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 271
    goto :goto_0

    .line 272
    :cond_1
    :goto_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 272
    return-object p0

    .line 273
    :catchall_0
    move-exception v1

    .line 274
    nop

    .line 276
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 274
    return-object p0
.end method

.method public static encode([I[I)Lcom/cyril/codec/Gated$Encoded;
    .locals 18

    .line 54
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    array-length v2, v0

    array-length v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 55
    new-instance v3, Lcom/cyril/codec/Gated$Encoded;

    invoke-direct {v3}, Lcom/cyril/codec/Gated$Encoded;-><init>()V

    .line 56
    iput v2, v3, Lcom/cyril/codec/Gated$Encoded;->total:I

    .line 57
    const/4 v4, 0x3

    if-gtz v2, :cond_0

    .line 58
    new-array v0, v4, [B

    fill-array-data v0, :array_0

    iput-object v0, v3, Lcom/cyril/codec/Gated$Encoded;->data:[B

    .line 59
    return-object v3

    .line 62
    :cond_0
    new-array v5, v2, [Z

    .line 63
    nop

    .line 64
    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_0
    if-ge v7, v2, :cond_4

    .line 65
    add-int/lit16 v10, v7, 0x100

    invoke-static {v2, v10}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 66
    nop

    .line 67
    const-wide/16 v12, 0x0

    move v14, v7

    :goto_1
    if-ge v14, v11, :cond_1

    aget v15, v0, v14

    move-object/from16 v16, v5

    int-to-double v4, v15

    aget v15, v0, v14

    move/from16 v17, v10

    int-to-double v9, v15

    mul-double/2addr v4, v9

    add-double/2addr v12, v4

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, v16

    move/from16 v10, v17

    const/4 v4, 0x3

    goto :goto_1

    .line 68
    :cond_1
    move-object/from16 v16, v5

    move/from16 v17, v10

    sub-int v4, v11, v7

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-double v4, v4

    div-double/2addr v12, v4

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    .line 69
    const-wide v9, 0x3fa1eb851eb851ecL    # 0.035

    mul-double/2addr v4, v9

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    const/4 v5, 0x6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 70
    nop

    :goto_2
    if-ge v7, v11, :cond_3

    .line 71
    aget v5, v0, v7

    aget v9, v1, v7

    sub-int/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-lt v5, v4, :cond_2

    .line 72
    const/4 v5, 0x1

    aput-boolean v5, v16, v7

    .line 73
    add-int/lit8 v8, v8, 0x1

    .line 70
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 64
    :cond_3
    move-object/from16 v5, v16

    move/from16 v7, v17

    const/4 v4, 0x3

    goto :goto_0

    .line 77
    :cond_4
    move-object/from16 v16, v5

    iput v8, v3, Lcom/cyril/codec/Gated$Encoded;->kept:I

    .line 79
    add-int/lit8 v4, v2, 0x7

    const/4 v5, 0x3

    shr-int/2addr v4, v5

    new-array v5, v4, [B

    .line 80
    move v7, v6

    :goto_3
    if-ge v7, v2, :cond_6

    aget-boolean v9, v16, v7

    if-eqz v9, :cond_5

    shr-int/lit8 v9, v7, 0x3

    aget-byte v10, v5, v9

    and-int/lit8 v11, v7, 0x7

    const/4 v12, 0x1

    shl-int v11, v12, v11

    int-to-byte v11, v11

    or-int/2addr v10, v11

    int-to-byte v10, v10

    aput-byte v10, v5, v9

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 81
    :cond_6
    invoke-static {v5}, Lcom/cyril/codec/Gated;->deflate([B)[B

    move-result-object v5

    .line 83
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    mul-int/lit8 v8, v8, 0x2

    array-length v9, v5

    add-int/2addr v8, v9

    add-int/lit8 v8, v8, 0x10

    const/16 v9, 0x40

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 84
    const/16 v8, -0x39

    invoke-virtual {v7, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 85
    const/16 v8, 0x3a

    invoke-virtual {v7, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 86
    invoke-static {v7, v2}, Lcom/cyril/codec/Gated;->writeVarint(Ljava/io/ByteArrayOutputStream;I)V

    .line 87
    invoke-static {v7, v4}, Lcom/cyril/codec/Gated;->writeVarint(Ljava/io/ByteArrayOutputStream;I)V

    .line 88
    array-length v4, v5

    invoke-static {v7, v4}, Lcom/cyril/codec/Gated;->writeVarint(Ljava/io/ByteArrayOutputStream;I)V

    .line 89
    array-length v4, v5

    invoke-virtual {v7, v5, v6, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 91
    new-instance v4, Lcom/cyril/codec/Gated$BitWriter;

    invoke-direct {v4, v7}, Lcom/cyril/codec/Gated$BitWriter;-><init>(Ljava/io/ByteArrayOutputStream;)V

    .line 92
    move v5, v6

    :goto_4
    if-ge v5, v2, :cond_b

    .line 93
    add-int/lit16 v8, v5, 0x100

    invoke-static {v2, v8}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 94
    move-object/from16 v10, v16

    invoke-static {v0, v1, v10, v5, v9}, Lcom/cyril/codec/Gated;->bestK([I[I[ZII)I

    move-result v11

    .line 95
    invoke-virtual {v4, v11}, Lcom/cyril/codec/Gated$BitWriter;->writeByte(I)V

    .line 96
    nop

    :goto_5
    if-ge v5, v9, :cond_a

    .line 97
    aget-boolean v12, v10, v5

    if-nez v12, :cond_7

    const/4 v15, 0x1

    goto :goto_7

    .line 98
    :cond_7
    aget v12, v0, v5

    aget v13, v1, v5

    sub-int/2addr v12, v13

    invoke-static {v12}, Lcom/cyril/codec/Gated;->zigzag(I)I

    move-result v12

    .line 99
    ushr-int v13, v12, v11

    .line 100
    move v14, v6

    :goto_6
    if-ge v14, v13, :cond_8

    const/4 v15, 0x1

    invoke-virtual {v4, v15}, Lcom/cyril/codec/Gated$BitWriter;->bit(I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    .line 101
    :cond_8
    const/4 v15, 0x1

    invoke-virtual {v4, v6}, Lcom/cyril/codec/Gated$BitWriter;->bit(I)V

    .line 102
    if-lez v11, :cond_9

    shl-int v13, v15, v11

    sub-int/2addr v13, v15

    and-int/2addr v12, v13

    invoke-virtual {v4, v12, v11}, Lcom/cyril/codec/Gated$BitWriter;->bits(II)V

    .line 96
    :cond_9
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 92
    :cond_a
    const/4 v15, 0x1

    move v5, v8

    move-object/from16 v16, v10

    goto :goto_4

    .line 105
    :cond_b
    invoke-virtual {v4}, Lcom/cyril/codec/Gated$BitWriter;->flush()V

    .line 107
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, v3, Lcom/cyril/codec/Gated$Encoded;->data:[B

    .line 108
    return-object v3

    :array_0
    .array-data 1
        -0x39t
        0x3at
        0x0t
    .end array-data
.end method

.method private static inflate([BI)[B
    .locals 5

    .line 281
    const/4 v0, 0x0

    if-gtz p1, :cond_0

    return-object v0

    .line 282
    :cond_0
    new-instance v1, Ljava/util/zip/Inflater;

    invoke-direct {v1}, Ljava/util/zip/Inflater;-><init>()V

    .line 284
    :try_start_0
    invoke-virtual {v1, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 285
    new-array p0, p1, [B

    .line 286
    const/4 v2, 0x0

    move v3, v2

    .line 287
    :goto_0
    if-ge v3, p1, :cond_2

    .line 288
    sub-int v4, p1, v3

    invoke-virtual {v1, p0, v3, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v4

    .line 289
    if-gtz v4, :cond_1

    goto :goto_1

    .line 290
    :cond_1
    add-int/2addr v3, v4

    .line 291
    goto :goto_0

    .line 292
    :cond_2
    :goto_1
    if-ge v3, p1, :cond_3

    .line 293
    new-array p1, v3, [B

    .line 294
    invoke-static {p0, v2, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    nop

    .line 301
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 295
    return-object p1

    .line 297
    :cond_3
    nop

    .line 301
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 297
    return-object p0

    .line 298
    :catchall_0
    move-exception p0

    .line 299
    nop

    .line 301
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 299
    return-object v0
.end method

.method private static readVarint([B[I)I
    .locals 5

    .line 323
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 324
    :goto_0
    aget v3, p1, v0

    array-length v4, p0

    if-ge v3, v4, :cond_2

    .line 325
    aget v3, p1, v0

    add-int/lit8 v4, v3, 0x1

    aput v4, p1, v0

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    .line 326
    and-int/lit8 v4, v3, 0x7f

    shl-int/2addr v4, v2

    or-int/2addr v1, v4

    .line 327
    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_0

    goto :goto_1

    .line 328
    :cond_0
    add-int/lit8 v2, v2, 0x7

    .line 329
    const/16 v3, 0x1c

    if-le v2, v3, :cond_1

    goto :goto_1

    .line 330
    :cond_1
    goto :goto_0

    .line 331
    :cond_2
    :goto_1
    return v1
.end method

.method private static unzigzag(I)I
    .locals 1

    .line 310
    ushr-int/lit8 v0, p0, 0x1

    and-int/lit8 p0, p0, 0x1

    neg-int p0, p0

    xor-int/2addr p0, v0

    return p0
.end method

.method private static writeVarint(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    .line 314
    nop

    .line 315
    :goto_0
    and-int/lit8 v0, p1, -0x80

    if-eqz v0, :cond_0

    .line 316
    and-int/lit8 v0, p1, 0x7f

    or-int/lit16 v0, v0, 0x80

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 317
    ushr-int/lit8 p1, p1, 0x7

    goto :goto_0

    .line 319
    :cond_0
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 320
    return-void
.end method

.method private static zigzag(I)I
    .locals 1

    .line 306
    shl-int/lit8 v0, p0, 0x1

    shr-int/lit8 p0, p0, 0x1f

    xor-int/2addr p0, v0

    return p0
.end method
