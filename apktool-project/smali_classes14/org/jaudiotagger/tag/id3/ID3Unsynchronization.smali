.class public Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;
.super Ljava/lang/Object;
.source "ID3Unsynchronization.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-string v0, "org.jaudiotagger.tag.id3"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static requiresUnsynchronization([B)Z
    .locals 5
    .param p0, "abySource"    # [B

    .line 29
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_2

    .line 30
    aget-byte v1, p0, v0

    const/16 v3, 0xff

    and-int/2addr v1, v3

    if-ne v1, v3, :cond_1

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    const/16 v3, 0xe0

    and-int/2addr v1, v3

    if-ne v1, v3, :cond_1

    .line 31
    sget-object v1, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v1, v3}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 32
    sget-object v1, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsynchronisation required found bit at:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 34
    :cond_0
    return v2

    .line 29
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 38
    .end local v0    # "i":I
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static synchronize(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 9
    .param p0, "source"    # Ljava/nio/ByteBuffer;

    .line 205
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 206
    .local v0, "len":I
    add-int/lit8 v1, v0, 0x1

    new-array v1, v1, [B

    .line 207
    .local v1, "bytes":[B
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 208
    const/4 v3, 0x0

    .local v3, "from":I
    const/4 v4, 0x0

    .line 209
    .local v4, "to":I
    const/4 v5, 0x1

    .line 210
    .local v5, "copy":Z
    :goto_0
    if-ge v3, v0, :cond_3

    .line 211
    add-int/lit8 v6, v3, 0x1

    .end local v3    # "from":I
    .local v6, "from":I
    aget-byte v3, v1, v3

    .line 212
    .local v3, "byteValue":B
    if-nez v5, :cond_0

    if-eqz v3, :cond_1

    :cond_0
    add-int/lit8 v7, v4, 0x1

    .end local v4    # "to":I
    .local v7, "to":I
    aput-byte v3, v1, v4

    move v4, v7

    .line 213
    .end local v7    # "to":I
    .restart local v4    # "to":I
    :cond_1
    and-int/lit16 v7, v3, 0xff

    const/16 v8, 0xff

    if-eq v7, v8, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    move v7, v2

    :goto_1
    move v5, v7

    .line 214
    .end local v3    # "byteValue":B
    move v3, v6

    goto :goto_0

    .line 216
    .end local v6    # "from":I
    .local v3, "from":I
    :cond_3
    invoke-static {v1, v2, v4}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 219
    .local v2, "bb2":Ljava/nio/ByteBuffer;
    return-object v2
.end method

.method public static unsynchronize([B)[B
    .locals 9
    .param p0, "abySource"    # [B

    .line 54
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 55
    .local v0, "input":Ljava/io/ByteArrayInputStream;
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length v2, p0

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 57
    .local v1, "output":Ljava/io/ByteArrayOutputStream;
    const/4 v2, 0x0

    .line 58
    .local v2, "count":I
    :goto_0
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v6, 0xff

    if-lez v3, :cond_5

    .line 59
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v3

    .line 60
    .local v3, "firstByte":I
    add-int/lit8 v2, v2, 0x1

    .line 61
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 62
    and-int/lit16 v7, v3, 0xff

    if-ne v7, v6, :cond_4

    .line 64
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v6

    if-lez v6, :cond_4

    .line 65
    invoke-virtual {v0, v5}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 66
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v5

    .line 67
    .local v5, "secondByte":I
    and-int/lit16 v6, v5, 0xe0

    const/16 v7, 0xe0

    if-ne v6, v7, :cond_1

    .line 69
    sget-object v6, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    sget-object v7, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 70
    sget-object v6, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Writing unsynchronisation bit at:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 72
    :cond_0
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 74
    :cond_1
    if-nez v5, :cond_3

    .line 76
    sget-object v6, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    sget-object v7, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 77
    sget-object v6, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Inserting zero unsynchronisation bit at:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 79
    :cond_2
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 81
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 84
    .end local v3    # "firstByte":I
    .end local v5    # "secondByte":I
    :cond_4
    goto :goto_0

    .line 87
    :cond_5
    array-length v3, p0

    sub-int/2addr v3, v5

    aget-byte v3, p0, v3

    and-int/2addr v3, v6

    if-ne v3, v6, :cond_6

    .line 88
    sget-object v3, Lorg/jaudiotagger/tag/id3/ID3Unsynchronization;->logger:Ljava/util/logging/Logger;

    const-string v5, "Adding unsynchronisation bit at end of stream"

    invoke-virtual {v3, v5}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 91
    :cond_6
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    return-object v3
.end method
