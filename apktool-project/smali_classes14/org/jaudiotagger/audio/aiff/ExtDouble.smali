.class public Lorg/jaudiotagger/audio/aiff/ExtDouble;
.super Ljava/lang/Object;
.source "ExtDouble.java"


# instance fields
.field _rawData:[B


# direct methods
.method public constructor <init>([B)V
    .locals 0
    .param p1, "rawData"    # [B

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lorg/jaudiotagger/audio/aiff/ExtDouble;->_rawData:[B

    .line 32
    return-void
.end method


# virtual methods
.method public toDouble()D
    .locals 11

    .line 43
    const-wide/16 v0, 0x0

    .line 46
    .local v0, "mantissa":J
    iget-object v2, p0, Lorg/jaudiotagger/audio/aiff/ExtDouble;->_rawData:[B

    const/4 v3, 0x0

    aget-byte v2, v2, v3

    shr-int/lit8 v2, v2, 0x7

    .line 53
    .local v2, "sign":I
    iget-object v4, p0, Lorg/jaudiotagger/audio/aiff/ExtDouble;->_rawData:[B

    aget-byte v3, v4, v3

    shl-int/lit8 v3, v3, 0x8

    iget-object v4, p0, Lorg/jaudiotagger/audio/aiff/ExtDouble;->_rawData:[B

    const/4 v5, 0x1

    aget-byte v4, v4, v5

    or-int/2addr v3, v4

    .line 54
    .local v3, "exponent":I
    and-int/lit16 v3, v3, 0x7fff

    .line 55
    add-int/lit16 v3, v3, -0x403d

    .line 62
    const/16 v4, 0x37

    .line 63
    .local v4, "shifter":I
    const/4 v6, 0x2

    .local v6, "i":I
    :goto_0
    const/16 v7, 0x9

    if-ge v6, v7, :cond_0

    .line 64
    iget-object v7, p0, Lorg/jaudiotagger/audio/aiff/ExtDouble;->_rawData:[B

    aget-byte v7, v7, v6

    int-to-long v7, v7

    const-wide/16 v9, 0xff

    and-long/2addr v7, v9

    shl-long/2addr v7, v4

    or-long/2addr v0, v7

    .line 65
    add-int/lit8 v4, v4, -0x8

    .line 63
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 67
    .end local v6    # "i":I
    :cond_0
    iget-object v6, p0, Lorg/jaudiotagger/audio/aiff/ExtDouble;->_rawData:[B

    aget-byte v6, v6, v7

    ushr-int/lit8 v5, v6, 0x1

    int-to-long v5, v5

    or-long/2addr v0, v5

    .line 70
    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    int-to-double v7, v3

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    .line 71
    .local v5, "val":D
    long-to-double v7, v0

    mul-double/2addr v5, v7

    .line 72
    if-eqz v2, :cond_1

    .line 73
    neg-double v5, v5

    .line 75
    :cond_1
    return-wide v5
.end method
