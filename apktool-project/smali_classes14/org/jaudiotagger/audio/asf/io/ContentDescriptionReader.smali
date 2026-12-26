.class public Lorg/jaudiotagger/audio/asf/io/ContentDescriptionReader;
.super Ljava/lang/Object;
.source "ContentDescriptionReader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkReader;


# static fields
.field private static final APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 41
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    const/4 v1, 0x0

    sget-object v2, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_CONTENTDESCRIPTION:Lorg/jaudiotagger/audio/asf/data/GUID;

    aput-object v2, v0, v1

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/ContentDescriptionReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    return-void
.end method

.method private getStringSizes(Ljava/io/InputStream;)[I
    .locals 3
    .param p1, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 73
    .local v0, "result":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 74
    invoke-static {p1}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v2

    aput v2, v0, v1

    .line 73
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 76
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method


# virtual methods
.method public canFail()Z
    .locals 1

    .line 54
    const/4 v0, 0x0

    return v0
.end method

.method public getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 1

    .line 61
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/ContentDescriptionReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/asf/data/GUID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    return-object v0
.end method

.method public read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 6
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "stream"    # Ljava/io/InputStream;
    .param p3, "chunkStart"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v0

    .line 88
    .local v0, "chunkSize":Ljava/math/BigInteger;
    invoke-direct {p0, p2}, Lorg/jaudiotagger/audio/asf/io/ContentDescriptionReader;->getStringSizes(Ljava/io/InputStream;)[I

    move-result-object v1

    .line 93
    .local v1, "stringSizes":[I
    array-length v2, v1

    new-array v2, v2, [Ljava/lang/String;

    .line 94
    .local v2, "strings":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_1

    .line 95
    aget v4, v1, v3

    if-lez v4, :cond_0

    .line 96
    aget v4, v1, v3

    invoke-static {p2, v4}, Lorg/jaudiotagger/audio/asf/util/Utils;->readFixedSizeUTF16Str(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 94
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 102
    .end local v3    # "i":I
    :cond_1
    new-instance v3, Lorg/jaudiotagger/audio/asf/data/ContentDescription;

    invoke-direct {v3, p3, p4, v0}, Lorg/jaudiotagger/audio/asf/data/ContentDescription;-><init>(JLjava/math/BigInteger;)V

    .line 103
    .local v3, "result":Lorg/jaudiotagger/audio/asf/data/ContentDescription;
    const/4 v4, 0x0

    aget v5, v1, v4

    if-lez v5, :cond_2

    .line 104
    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/audio/asf/data/ContentDescription;->setTitle(Ljava/lang/String;)V

    .line 106
    :cond_2
    const/4 v4, 0x1

    aget v5, v1, v4

    if-lez v5, :cond_3

    .line 107
    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/audio/asf/data/ContentDescription;->setAuthor(Ljava/lang/String;)V

    .line 109
    :cond_3
    const/4 v4, 0x2

    aget v5, v1, v4

    if-lez v5, :cond_4

    .line 110
    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/audio/asf/data/ContentDescription;->setCopyright(Ljava/lang/String;)V

    .line 112
    :cond_4
    const/4 v4, 0x3

    aget v5, v1, v4

    if-lez v5, :cond_5

    .line 113
    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/audio/asf/data/ContentDescription;->setComment(Ljava/lang/String;)V

    .line 115
    :cond_5
    const/4 v4, 0x4

    aget v5, v1, v4

    if-lez v5, :cond_6

    .line 116
    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Lorg/jaudiotagger/audio/asf/data/ContentDescription;->setRating(Ljava/lang/String;)V

    .line 118
    :cond_6
    return-object v3
.end method
