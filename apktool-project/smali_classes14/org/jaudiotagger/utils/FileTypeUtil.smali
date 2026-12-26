.class public Lorg/jaudiotagger/utils/FileTypeUtil;
.super Ljava/lang/Object;
.source "FileTypeUtil.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x1000

.field private static final MAX_SIGNATURE_SIZE:I = 0x8

.field private static extensionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final mp3v1Sig_1:[Ljava/lang/Integer;

.field private static final mp3v1Sig_2:[Ljava/lang/Integer;

.field private static final mp3v1Sig_3:[Ljava/lang/Integer;

.field private static final mp3v1Sig_4:[Ljava/lang/Integer;

.field private static final mp3v2Sig:[Ljava/lang/Integer;

.field private static final mp4Sig:[Ljava/lang/Integer;

.field private static signatureMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 22
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Integer;

    const/16 v2, 0x49

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    .line 27
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 22
    aput-object v2, v1, v3

    const/16 v2, 0x44

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x1

    aput-object v2, v1, v5

    const/16 v2, 0x33

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v6, 0x2

    aput-object v2, v1, v6

    sput-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v2Sig:[Ljava/lang/Integer;

    .line 23
    new-array v1, v6, [Ljava/lang/Integer;

    const/16 v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    const/16 v7, 0xf3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v1, v5

    sput-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_1:[Ljava/lang/Integer;

    .line 24
    new-array v1, v6, [Ljava/lang/Integer;

    aput-object v2, v1, v3

    const/16 v7, 0xfa

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v1, v5

    sput-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_2:[Ljava/lang/Integer;

    .line 25
    new-array v1, v6, [Ljava/lang/Integer;

    aput-object v2, v1, v3

    const/16 v7, 0xf2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v1, v5

    sput-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_3:[Ljava/lang/Integer;

    .line 26
    new-array v1, v6, [Ljava/lang/Integer;

    aput-object v2, v1, v3

    const/16 v2, 0xfb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    sput-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_4:[Ljava/lang/Integer;

    .line 27
    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/Integer;

    aput-object v4, v1, v3

    aput-object v4, v1, v5

    aput-object v4, v1, v6

    const/4 v2, 0x0

    aput-object v2, v1, v0

    const/16 v0, 0x66

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    const/16 v0, 0x74

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x5

    aput-object v0, v1, v2

    const/16 v0, 0x79

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v1, v2

    const/16 v0, 0x70

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x7

    aput-object v0, v1, v2

    sput-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp4Sig:[Ljava/lang/Integer;

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    .line 34
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    sget-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v2Sig:[Ljava/lang/Integer;

    const-string v2, "MP3IDv2"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    sget-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_1:[Ljava/lang/Integer;

    const-string v3, "MP3IDv1_1"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    sget-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_2:[Ljava/lang/Integer;

    const-string v4, "MP3IDv1_2"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    sget-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_3:[Ljava/lang/Integer;

    const-string v5, "MP3IDv1_3"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    sget-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp3v1Sig_4:[Ljava/lang/Integer;

    const-string v6, "MP3IDv1_4"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    sget-object v1, Lorg/jaudiotagger/utils/FileTypeUtil;->mp4Sig:[Ljava/lang/Integer;

    const-string v7, "MP4"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    .line 42
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    const-string v1, "mp3"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    const-string v1, "m4a"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    const-string v1, "UNKNOWN"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getMagicExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "fileType"    # Ljava/lang/String;

    .line 77
    sget-object v0, Lorg/jaudiotagger/utils/FileTypeUtil;->extensionMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public static getMagicFileType(Ljava/io/File;)Ljava/lang/String;
    .locals 8
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    const/16 v0, 0x1000

    new-array v1, v0, [B

    .line 53
    .local v1, "buffer":[B
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 55
    .local v2, "in":Ljava/io/InputStream;
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v2, v1, v3, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    .line 56
    .local v0, "n":I
    move v3, v0

    .line 57
    .local v3, "m":I
    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    if-lez v0, :cond_0

    .line 58
    rsub-int v4, v3, 0x1000

    invoke-virtual {v2, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    move v0, v4

    .line 59
    add-int/2addr v3, v0

    goto :goto_0

    .line 62
    :cond_0
    const-string v4, "UNKNOWN"

    .line 63
    .local v4, "fileType":Ljava/lang/String;
    sget-object v5, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .local v5, "i":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 64
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 65
    .local v6, "key":Ljava/lang/String;
    sget-object v7, Lorg/jaudiotagger/utils/FileTypeUtil;->signatureMap:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/Integer;

    invoke-static {v7, v1, v3}, Lorg/jaudiotagger/utils/FileTypeUtil;->matchesSignature([Ljava/lang/Integer;[BI)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v7, :cond_1

    .line 66
    move-object v4, v6

    .line 67
    goto :goto_2

    .line 69
    .end local v6    # "key":Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 70
    .end local v5    # "i":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_2
    :goto_2
    nop

    .line 72
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 70
    return-object v4

    .line 72
    .end local v0    # "n":I
    .end local v3    # "m":I
    .end local v4    # "fileType":Ljava/lang/String;
    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 73
    throw v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 5
    .param p0, "args"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    const-string v0, "C:/Users/keerthi/Dropbox/Works/Java/github/GaanaExtractor/workspace/jaudiotagger/testm4a"

    .line 107
    .local v0, "testFileLoc":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/jaudiotagger/utils/FileTypeUtil;->getMagicFileType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 108
    .local v1, "fileType":Ljava/lang/String;
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 109
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File Extension: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lorg/jaudiotagger/utils/FileTypeUtil;->getMagicExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 110
    return-void
.end method

.method private static matchesSignature([Ljava/lang/Integer;[BI)Z
    .locals 4
    .param p0, "signature"    # [Ljava/lang/Integer;
    .param p1, "buffer"    # [B
    .param p2, "size"    # I

    .line 82
    array-length v0, p0

    if-ge p2, v0, :cond_0

    .line 83
    const/4 v0, 0x0

    return v0

    .line 86
    :cond_0
    const/4 v0, 0x1

    .line 87
    .local v0, "b":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 88
    aget-object v2, p0, v1

    if-eqz v2, :cond_1

    .line 89
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-byte v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    if-eq v2, v3, :cond_1

    .line 90
    const/4 v0, 0x0

    .line 91
    goto :goto_1

    .line 87
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 96
    .end local v1    # "i":I
    :cond_2
    :goto_1
    return v0
.end method
