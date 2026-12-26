.class public Lorg/jaudiotagger/audio/asf/io/FullRequestInputStream;
.super Ljava/io/FilterInputStream;
.source "FullRequestInputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0
    .param p1, "source"    # Ljava/io/InputStream;

    .line 21
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 22
    return-void
.end method


# virtual methods
.method public read([B)I
    .locals 2
    .param p1, "buffer"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/jaudiotagger/audio/asf/io/FullRequestInputStream;->read([BII)I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 5
    .param p1, "buffer"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    const/4 v0, 0x0

    .line 39
    .local v0, "totalRead":I
    :goto_0
    if-ge v0, p3, :cond_2

    .line 40
    add-int v1, p2, v0

    sub-int v2, p3, v0

    invoke-super {p0, p1, v1, v2}, Ljava/io/FilterInputStream;->read([BII)I

    move-result v1

    .line 41
    .local v1, "read":I
    if-ltz v1, :cond_0

    .line 42
    add-int/2addr v0, v1

    .line 44
    :cond_0
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sub-int v4, p3, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " more bytes expected."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 48
    .end local v1    # "read":I
    :cond_2
    return v0
.end method

.method public skip(J)J
    .locals 7
    .param p1, "amount"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    const-wide/16 v0, 0x0

    .line 57
    .local v0, "skipped":J
    const/4 v2, 0x0

    .line 59
    .local v2, "zeroSkipCnt":I
    :goto_0
    cmp-long v3, v0, p1

    if-gez v3, :cond_1

    .line 60
    sub-long v3, p1, v0

    invoke-super {p0, v3, v4}, Ljava/io/FilterInputStream;->skip(J)J

    move-result-wide v3

    .line 61
    .local v3, "currSkipped":J
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-nez v5, :cond_0

    .line 62
    add-int/lit8 v2, v2, 0x1

    .line 63
    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    .line 67
    goto :goto_1

    .line 70
    :cond_0
    add-long/2addr v0, v3

    goto :goto_0

    .line 72
    .end local v3    # "currSkipped":J
    :cond_1
    :goto_1
    return-wide v0
.end method
