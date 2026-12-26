.class public Lorg/jaudiotagger/audio/asf/io/ContentBrandingReader;
.super Ljava/lang/Object;
.source "ContentBrandingReader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkReader;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 19
    nop

    .line 23
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    const/4 v1, 0x0

    sget-object v2, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_CONTENT_BRANDING:Lorg/jaudiotagger/audio/asf/data/GUID;

    aput-object v2, v0, v1

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/ContentBrandingReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method


# virtual methods
.method public canFail()Z
    .locals 1

    .line 36
    const/4 v0, 0x0

    return v0
.end method

.method public getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 1

    .line 43
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/ContentBrandingReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/asf/data/GUID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    return-object v0
.end method

.method public read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/Chunk;
    .locals 17
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "stream"    # Ljava/io/InputStream;
    .param p3, "streamPosition"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    move-object/from16 v0, p2

    sget-object v1, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_CONTENT_BRANDING:Lorg/jaudiotagger/audio/asf/data/GUID;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/audio/asf/data/GUID;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 51
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBig64(Ljava/io/InputStream;)Ljava/math/BigInteger;

    move-result-object v1

    .line 52
    .local v1, "chunkSize":Ljava/math/BigInteger;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v3

    .line 53
    .local v3, "imageType":J
    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_3

    const-wide/16 v7, 0x3

    cmp-long v7, v3, v7

    if-gtz v7, :cond_3

    .line 54
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v7

    .line 55
    .local v7, "imageDataSize":J
    cmp-long v9, v3, v5

    if-gtz v9, :cond_1

    cmp-long v5, v7, v5

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5, v7, v8}, Ljava/lang/AssertionError;-><init>(J)V

    throw v5

    .line 56
    :cond_1
    :goto_0
    const-wide/32 v5, 0x7fffffff

    cmp-long v5, v7, v5

    if-gez v5, :cond_2

    .line 57
    invoke-static {v0, v7, v8}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBinary(Ljava/io/InputStream;J)[B

    move-result-object v5

    .line 58
    .local v5, "imageData":[B
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v9

    .line 59
    .local v9, "copyRightUrlLen":J
    new-instance v6, Ljava/lang/String;

    invoke-static {v0, v9, v10}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBinary(Ljava/io/InputStream;J)[B

    move-result-object v11

    invoke-direct {v6, v11}, Ljava/lang/String;-><init>([B)V

    .line 60
    .local v6, "copyRight":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v11

    .line 61
    .local v11, "imageUrlLen":J
    new-instance v13, Ljava/lang/String;

    invoke-static {v0, v11, v12}, Lorg/jaudiotagger/audio/asf/util/Utils;->readBinary(Ljava/io/InputStream;J)[B

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/String;-><init>([B)V

    .line 62
    .local v13, "imageUrl":Ljava/lang/String;
    new-instance v14, Lorg/jaudiotagger/audio/asf/data/ContentBranding;

    move-wide v15, v7

    move-wide/from16 v7, p3

    .end local v7    # "imageDataSize":J
    .local v15, "imageDataSize":J
    invoke-direct {v14, v7, v8, v1}, Lorg/jaudiotagger/audio/asf/data/ContentBranding;-><init>(JLjava/math/BigInteger;)V

    .line 63
    .local v14, "result":Lorg/jaudiotagger/audio/asf/data/ContentBranding;
    invoke-virtual {v14, v3, v4, v5}, Lorg/jaudiotagger/audio/asf/data/ContentBranding;->setImage(J[B)V

    .line 64
    invoke-virtual {v14, v6}, Lorg/jaudiotagger/audio/asf/data/ContentBranding;->setCopyRightURL(Ljava/lang/String;)V

    .line 65
    invoke-virtual {v14, v13}, Lorg/jaudiotagger/audio/asf/data/ContentBranding;->setBannerImageURL(Ljava/lang/String;)V

    .line 66
    return-object v14

    .line 56
    .end local v5    # "imageData":[B
    .end local v6    # "copyRight":Ljava/lang/String;
    .end local v9    # "copyRightUrlLen":J
    .end local v11    # "imageUrlLen":J
    .end local v13    # "imageUrl":Ljava/lang/String;
    .end local v14    # "result":Lorg/jaudiotagger/audio/asf/data/ContentBranding;
    .end local v15    # "imageDataSize":J
    .restart local v7    # "imageDataSize":J
    :cond_2
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    .line 53
    .end local v7    # "imageDataSize":J
    :cond_3
    move-wide/from16 v7, p3

    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5, v3, v4}, Ljava/lang/AssertionError;-><init>(J)V

    throw v5

    .line 50
    .end local v1    # "chunkSize":Ljava/math/BigInteger;
    .end local v3    # "imageType":J
    :cond_4
    move-wide/from16 v7, p3

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1
.end method
