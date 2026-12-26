.class public Lorg/jaudiotagger/tag/id3/ID3SyncSafeInteger;
.super Ljava/lang/Object;
.source "ID3SyncSafeInteger.java"


# static fields
.field public static final INTEGRAL_SIZE:I = 0x4

.field public static final MAX_SAFE_SIZE:I = 0x7f


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bufferToValue(Ljava/nio/ByteBuffer;)I
    .locals 3
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 55
    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 56
    .local v1, "byteBuffer":[B
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 57
    invoke-static {v1}, Lorg/jaudiotagger/tag/id3/ID3SyncSafeInteger;->bufferToValue([B)I

    move-result v0

    return v0
.end method

.method public static bufferToValue([B)I
    .locals 2
    .param p0, "buffer"    # [B

    .line 43
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x15

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0xe

    add-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x7

    add-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v0, v1

    return v0
.end method

.method protected static isBufferEmpty([B)Z
    .locals 4
    .param p0, "buffer"    # [B

    .line 96
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-byte v3, p0, v2

    .line 97
    .local v3, "aBuffer":B
    if-eqz v3, :cond_0

    .line 98
    return v1

    .line 96
    .end local v3    # "aBuffer":B
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 101
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method protected static isBufferNotSyncSafe(Ljava/nio/ByteBuffer;)Z
    .locals 4
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 75
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 78
    .local v0, "position":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    .line 79
    add-int v2, v0, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    .line 80
    .local v2, "nextByte":B
    and-int/lit16 v3, v2, 0x80

    if-lez v3, :cond_0

    .line 81
    const/4 v3, 0x1

    return v3

    .line 78
    .end local v2    # "nextByte":B
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 84
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method protected static valueToBuffer(I)[B
    .locals 3
    .param p0, "size"    # I

    .line 111
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 112
    .local v0, "buffer":[B
    const/high16 v1, 0xfe00000

    and-int/2addr v1, p0

    shr-int/lit8 v1, v1, 0x15

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 113
    const v1, 0x1fc000

    and-int/2addr v1, p0

    shr-int/lit8 v1, v1, 0xe

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 114
    and-int/lit16 v1, p0, 0x3f80

    shr-int/lit8 v1, v1, 0x7

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    .line 115
    and-int/lit8 v1, p0, 0x7f

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, v0, v2

    .line 116
    return-object v0
.end method
