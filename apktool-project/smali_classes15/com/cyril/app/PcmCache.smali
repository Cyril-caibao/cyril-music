.class public final Lcom/cyril/app/PcmCache;
.super Ljava/lang/Object;
.source "PcmCache.java"


# static fields
.field private static final HEADER:I = 0x18

.field private static final MAX_BYTES:J = 0x14000000L


# instance fields
.field private final dir:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "pcm"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/cyril/app/PcmCache;->dir:Ljava/io/File;

    .line 29
    iget-object p1, p0, Lcom/cyril/app/PcmCache;->dir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/cyril/app/PcmCache;->dir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 30
    :cond_0
    return-void
.end method

.method private evict()V
    .locals 11

    .line 133
    iget-object v0, p0, Lcom/cyril/app/PcmCache;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 134
    if-nez v0, :cond_0

    return-void

    .line 135
    :cond_0
    nop

    .line 136
    array-length v1, v0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move v5, v2

    :goto_0
    const-string v6, ".tmp"

    if-ge v5, v1, :cond_2

    aget-object v7, v0, v5

    .line 137
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 138
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 139
    goto :goto_1

    .line 141
    :cond_1
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v3, v6

    .line 136
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 143
    :cond_2
    const-wide/32 v7, 0x14000000

    cmp-long v1, v3, v7

    if-gtz v1, :cond_3

    return-void

    .line 144
    :cond_3
    new-instance v1, Lcom/cyril/app/PcmCache$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/cyril/app/PcmCache$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 145
    array-length v1, v0

    :goto_2
    if-ge v2, v1, :cond_7

    aget-object v5, v0, v2

    .line 146
    cmp-long v9, v3, v7

    if-gtz v9, :cond_4

    goto :goto_4

    .line 147
    :cond_4
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_3

    .line 148
    :cond_5
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    .line 149
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v5

    if-eqz v5, :cond_6

    sub-long/2addr v3, v9

    .line 145
    :cond_6
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 151
    :cond_7
    :goto_4
    return-void
.end method

.method public static key(Ljava/lang/String;JI)Ljava/lang/String;
    .locals 5

    .line 34
    const-string v0, "|"

    :try_start_0
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 35
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|v4"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 37
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    const-string v3, "%02x"

    aget-byte v4, v0, v2

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 39
    :catch_0
    move-exception v0

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$evict$0(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 144
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public static writeHeader(Ljava/io/DataOutputStream;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    const/16 v0, 0x50

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 59
    const/16 v0, 0x43

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 60
    const/16 v0, 0x4d

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 61
    const/16 v0, 0x31

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 62
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 63
    invoke-virtual {p0, p2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 64
    const-wide/16 p1, 0x0

    invoke-virtual {p0, p1, p2}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 65
    return-void
.end method


# virtual methods
.method public abort(Ljava/lang/String;)V
    .locals 0

    .line 86
    invoke-virtual {p0, p1}, Lcom/cyril/app/PcmCache;->tmp(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 87
    return-void
.end method

.method public commit(Ljava/lang/String;J)V
    .locals 4

    .line 69
    invoke-virtual {p0, p1}, Lcom/cyril/app/PcmCache;->tmp(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 71
    :cond_0
    invoke-virtual {p0, p1}, Lcom/cyril/app/PcmCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 72
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    const-wide/16 v2, 0x10

    :try_start_1
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 74
    invoke-virtual {v1, p2, p3}, Ljava/io/RandomAccessFile;->writeLong(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 76
    goto :goto_1

    .line 72
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p3

    :try_start_4
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 75
    :catch_0
    move-exception p2

    .line 77
    :goto_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 78
    :cond_1
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 79
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 80
    return-void

    .line 82
    :cond_2
    invoke-direct {p0}, Lcom/cyril/app/PcmCache;->evict()V

    .line 83
    return-void
.end method

.method public file(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 45
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cyril/app/PcmCache;->dir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".pcm"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public has(Ljava/lang/String;)Z
    .locals 4

    .line 53
    invoke-virtual {p0, p1}, Lcom/cyril/app/PcmCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 54
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x18

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public header(Ljava/lang/String;)[J
    .locals 13

    .line 90
    invoke-virtual {p0, p1}, Lcom/cyril/app/PcmCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 91
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 92
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    const/4 p1, 0x4

    :try_start_1
    new-array p1, p1, [B

    .line 94
    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 95
    const/4 v2, 0x0

    aget-byte v3, p1, v2

    const/16 v4, 0x50

    if-ne v3, v4, :cond_2

    const/4 v3, 0x1

    aget-byte v4, p1, v3

    const/16 v5, 0x43

    if-ne v4, v5, :cond_2

    const/4 v4, 0x2

    aget-byte v5, p1, v4

    const/16 v6, 0x4d

    if-ne v5, v6, :cond_2

    const/4 v5, 0x3

    aget-byte p1, p1, v5

    const/16 v6, 0x31

    if-eq p1, v6, :cond_1

    goto :goto_0

    .line 96
    :cond_1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    .line 97
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    .line 98
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v7

    .line 99
    int-to-long v9, p1

    int-to-long v11, v6

    new-array p1, v5, [J

    aput-wide v9, p1, v2

    aput-wide v11, p1, v3

    aput-wide v7, p1, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 100
    :try_start_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 99
    return-object p1

    .line 100
    :cond_2
    :goto_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 95
    return-object v1

    .line 92
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 100
    :catch_0
    move-exception p1

    .line 101
    return-object v1
.end method

.method public readAll(Ljava/lang/String;)[S
    .locals 13

    .line 107
    invoke-virtual {p0, p1}, Lcom/cyril/app/PcmCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 108
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 109
    :cond_0
    invoke-virtual {p0, p1}, Lcom/cyril/app/PcmCache;->header(Ljava/lang/String;)[J

    move-result-object p1

    .line 110
    if-eqz p1, :cond_5

    const/4 v1, 0x2

    aget-wide v3, p1, v1

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    goto :goto_4

    .line 111
    :cond_1
    const-wide/32 v3, 0x7ffffff7

    aget-wide v5, p1, v1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int p1, v3

    .line 112
    new-array v3, p1, [S

    .line 113
    :try_start_0
    new-instance v4, Ljava/io/DataInputStream;

    new-instance v5, Ljava/io/BufferedInputStream;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v0, 0x10000

    invoke-direct {v5, v6, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v4, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    const/16 v5, 0x18

    :try_start_1
    invoke-virtual {v4, v5}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 115
    new-array v5, v0, [B

    .line 116
    const/4 v6, 0x0

    move v7, v6

    .line 117
    :goto_0
    if-ge v7, p1, :cond_4

    .line 118
    sub-int v8, p1, v7

    mul-int/2addr v8, v1

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 119
    invoke-virtual {v4, v5, v6, v8}, Ljava/io/DataInputStream;->read([BII)I

    move-result v8

    .line 120
    if-gtz v8, :cond_2

    goto :goto_2

    .line 121
    :cond_2
    move v9, v6

    :goto_1
    add-int/lit8 v10, v9, 0x1

    if-ge v10, v8, :cond_3

    .line 122
    add-int/lit8 v11, v7, 0x1

    aget-byte v12, v5, v9

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    aget-byte v10, v5, v10

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v10, v12

    int-to-short v10, v10

    aput-short v10, v3, v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 121
    add-int/lit8 v9, v9, 0x2

    move v7, v11

    goto :goto_1

    .line 124
    :cond_3
    goto :goto_0

    .line 125
    :cond_4
    :goto_2
    nop

    .line 126
    :try_start_2
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 125
    return-object v3

    .line 113
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 126
    :catch_0
    move-exception p1

    .line 127
    return-object v2

    .line 110
    :cond_5
    :goto_4
    return-object v2
.end method

.method public tmp(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 49
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cyril/app/PcmCache;->dir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".tmp"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
