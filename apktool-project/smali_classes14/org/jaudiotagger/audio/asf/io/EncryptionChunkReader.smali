.class Lorg/jaudiotagger/audio/asf/io/EncryptionChunkReader;
.super Ljava/lang/Object;
.source "EncryptionChunkReader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkReader;


# static fields
.field private static final APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 42
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    const/4 v1, 0x0

    sget-object v2, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_CONTENT_ENCRYPTION:Lorg/jaudiotagger/audio/asf/data/GUID;

    aput-object v2, v0, v1

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/EncryptionChunkReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method


# virtual methods
.method public canFail()Z
    .locals 1

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 1

    .line 62
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/EncryptionChunkReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/asf/data/GUID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    return-object v0
.end method

.method public read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 9
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "stream"    # Ljava/io/InputStream;
    .param p3, "chunkStart"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v0

    .line 71
    .local v0, "chunkLen":Ljava/math/BigInteger;
    new-instance v1, Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;

    invoke-direct {v1, v0}, Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;-><init>(Ljava/math/BigInteger;)V

    .line 87
    .local v1, "result":Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 89
    .local v2, "fieldLength":I
    add-int/lit8 v3, v2, 0x1

    new-array v3, v3, [B

    .line 90
    .local v3, "secretData":[B
    const/4 v4, 0x0

    invoke-virtual {p2, v3, v4, v2}, Ljava/io/InputStream;->read([BII)I

    .line 91
    aput-byte v4, v3, v2

    .line 94
    const/4 v2, 0x0

    .line 95
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v5

    long-to-int v2, v5

    .line 97
    add-int/lit8 v5, v2, 0x1

    new-array v5, v5, [B

    .line 98
    .local v5, "protectionType":[B
    invoke-virtual {p2, v5, v4, v2}, Ljava/io/InputStream;->read([BII)I

    .line 99
    aput-byte v4, v5, v2

    .line 102
    const/4 v2, 0x0

    .line 103
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v6

    long-to-int v2, v6

    .line 105
    add-int/lit8 v6, v2, 0x1

    new-array v6, v6, [B

    .line 106
    .local v6, "keyID":[B
    invoke-virtual {p2, v6, v4, v2}, Ljava/io/InputStream;->read([BII)I

    .line 107
    aput-byte v4, v6, v2

    .line 110
    const/4 v2, 0x0

    .line 111
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v7

    long-to-int v2, v7

    .line 113
    add-int/lit8 v7, v2, 0x1

    new-array v7, v7, [B

    .line 114
    .local v7, "licenseURL":[B
    invoke-virtual {p2, v7, v4, v2}, Ljava/io/InputStream;->read([BII)I

    .line 115
    aput-byte v4, v7, v2

    .line 117
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v4}, Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;->setSecretData(Ljava/lang/String;)V

    .line 118
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v4}, Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;->setProtectionType(Ljava/lang/String;)V

    .line 119
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v6}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v4}, Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;->setKeyID(Ljava/lang/String;)V

    .line 120
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v7}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v4}, Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;->setLicenseURL(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v1, p3, p4}, Lorg/jaudiotagger/audio/asf/data/EncryptionChunk;->setPosition(J)V

    .line 124
    return-object v1
.end method
