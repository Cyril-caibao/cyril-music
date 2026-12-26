.class public Lorg/jaudiotagger/audio/asf/io/LanguageListReader;
.super Ljava/lang/Object;
.source "LanguageListReader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkReader;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 17
    nop

    .line 22
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    const/4 v1, 0x0

    sget-object v2, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_LANGUAGE_LIST:Lorg/jaudiotagger/audio/asf/data/GUID;

    aput-object v2, v0, v1

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/LanguageListReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canFail()Z
    .locals 1

    .line 28
    const/4 v0, 0x0

    return v0
.end method

.method public getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 1

    .line 35
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/LanguageListReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/asf/data/GUID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    return-object v0
.end method

.method public read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 8
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "stream"    # Ljava/io/InputStream;
    .param p3, "streamPosition"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_LANGUAGE_LIST:Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 43
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v0

    .line 45
    .local v0, "chunkLen":Ljava/math/BigInteger;
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT16(Ljava/io/InputStream;)I

    move-result v1

    .line 47
    .local v1, "readUINT16":I
    new-instance v2, Lorg/jaudiotagger/audio/asf/data/LanguageList;

    invoke-direct {v2, p3, p4, v0}, Lorg/jaudiotagger/audio/asf/data/LanguageList;-><init>(JLjava/math/BigInteger;)V

    .line 48
    .local v2, "result":Lorg/jaudiotagger/audio/asf/data/LanguageList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_2

    .line 49
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    .line 50
    .local v4, "langIdLen":I
    invoke-static {p2, v4}, Lorg/jaudiotagger/audio/asf/util/Utils;->readFixedSizeUTF16Str(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v5

    .line 53
    .local v5, "langId":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    div-int/lit8 v7, v4, 0x2

    add-int/lit8 v7, v7, -0x1

    if-eq v6, v7, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    div-int/lit8 v7, v4, 0x2

    if-ne v6, v7, :cond_0

    goto :goto_1

    :cond_0
    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6

    .line 54
    :cond_1
    :goto_1
    invoke-virtual {v2, v5}, Lorg/jaudiotagger/audio/asf/data/LanguageList;->addLanguage(Ljava/lang/String;)V

    .line 48
    .end local v4    # "langIdLen":I
    .end local v5    # "langId":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 57
    .end local v3    # "i":I
    :cond_2
    return-object v2

    .line 42
    .end local v0    # "chunkLen":Ljava/math/BigInteger;
    .end local v1    # "readUINT16":I
    .end local v2    # "result":Lorg/jaudiotagger/audio/asf/data/LanguageList;
    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
