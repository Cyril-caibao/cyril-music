.class public Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;
.super Ljava/lang/Object;
.source "OggCRCFactory.java"


# static fields
.field private static crc_lookup:[J

.field private static init:Z

.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-string v0, "org.jaudiotagger.audio.ogg"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->logger:Ljava/util/logging/Logger;

    .line 36
    const/16 v0, 0x100

    new-array v0, v0, [J

    sput-object v0, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->crc_lookup:[J

    .line 37
    const/4 v0, 0x0

    sput-boolean v0, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->init:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static computeCRC([B)[B
    .locals 12
    .param p0, "data"    # [B

    .line 64
    sget-boolean v0, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->init:Z

    if-nez v0, :cond_0

    .line 65
    invoke-static {}, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->init()V

    .line 68
    :cond_0
    const-wide/16 v0, 0x0

    .line 70
    .local v0, "crc_reg":J
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x18

    const/16 v6, 0x8

    const-wide/16 v7, 0xff

    if-ge v4, v2, :cond_1

    aget-byte v9, p0, v4

    .line 71
    .local v9, "aData":B
    ushr-long v10, v0, v5

    and-long/2addr v7, v10

    invoke-static {v9}, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->u(I)I

    move-result v5

    int-to-long v10, v5

    xor-long/2addr v7, v10

    long-to-int v5, v7

    .line 73
    .local v5, "tmp":I
    shl-long v6, v0, v6

    sget-object v8, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->crc_lookup:[J

    aget-wide v10, v8, v5

    xor-long v0, v6, v10

    .line 74
    const-wide/16 v6, -0x1

    and-long/2addr v0, v6

    .line 70
    .end local v5    # "tmp":I
    .end local v9    # "aData":B
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 77
    :cond_1
    const/4 v2, 0x4

    new-array v2, v2, [B

    .line 79
    .local v2, "sum":[B
    and-long v9, v0, v7

    long-to-int v4, v9

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 80
    ushr-long v3, v0, v6

    and-long/2addr v3, v7

    long-to-int v3, v3

    int-to-byte v3, v3

    const/4 v4, 0x1

    aput-byte v3, v2, v4

    .line 81
    const/16 v3, 0x10

    ushr-long v3, v0, v3

    and-long/2addr v3, v7

    long-to-int v3, v3

    int-to-byte v3, v3

    const/4 v4, 0x2

    aput-byte v3, v2, v4

    .line 82
    ushr-long v3, v0, v5

    and-long/2addr v3, v7

    long-to-int v3, v3

    int-to-byte v3, v3

    const/4 v4, 0x3

    aput-byte v3, v2, v4

    .line 84
    return-object v2
.end method

.method public static init()V
    .locals 9

    .line 41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x100

    const/4 v2, 0x1

    if-ge v0, v1, :cond_2

    .line 42
    shl-int/lit8 v1, v0, 0x18

    int-to-long v3, v1

    .line 44
    .local v3, "r":J
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_1
    const/16 v5, 0x8

    if-ge v1, v5, :cond_1

    .line 45
    const-wide v5, 0x80000000L

    and-long/2addr v5, v3

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_0

    .line 46
    shl-long v5, v3, v2

    const-wide/32 v7, 0x4c11db7

    xor-long v3, v5, v7

    goto :goto_2

    .line 48
    :cond_0
    shl-long/2addr v3, v2

    .line 44
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 52
    .end local v1    # "j":I
    :cond_1
    sget-object v1, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->crc_lookup:[J

    aput-wide v3, v1, v0

    .line 41
    .end local v3    # "r":J
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 54
    .end local v0    # "i":I
    :cond_2
    sput-boolean v2, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->init:Z

    .line 55
    return-void
.end method

.method private static u(I)I
    .locals 1
    .param p0, "n"    # I

    .line 89
    and-int/lit16 v0, p0, 0xff

    return v0
.end method


# virtual methods
.method public checkCRC([B[B)Z
    .locals 3
    .param p1, "data"    # [B
    .param p2, "crc"    # [B

    .line 59
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p2}, Ljava/lang/String;-><init>([B)V

    new-instance v1, Ljava/lang/String;

    invoke-static {p1}, Lorg/jaudiotagger/audio/ogg/util/OggCRCFactory;->computeCRC([B)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
