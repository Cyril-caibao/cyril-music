.class public Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;
.super Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;
.source "AsfHeaderReader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader<",
        "Lorg/jaudiotagger/audio/asf/data/AsfHeader;",
        ">;"
    }
.end annotation


# static fields
.field private static final APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

.field private static final FULL_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

.field private static final INFO_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

.field private static final TAG_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 44
    const/4 v0, 0x1

    new-array v1, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    sget-object v2, Lorg/jaudiotagger/audio/asf/data/GUID;->GUID_HEADER:Lorg/jaudiotagger/audio/asf/data/GUID;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sput-object v1, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 62
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 63
    .local v1, "readers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<+Lorg/jaudiotagger/audio/asf/io/ChunkReader;>;>;"
    const-class v2, Lorg/jaudiotagger/audio/asf/io/FileHeaderReader;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    const-class v2, Lorg/jaudiotagger/audio/asf/io/StreamChunkReader;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance v2, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-direct {v2, v1, v0}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;-><init>(Ljava/util/List;Z)V

    sput-object v2, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->INFO_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    .line 66
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 67
    const-class v2, Lorg/jaudiotagger/audio/asf/io/ContentDescriptionReader;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    const-class v2, Lorg/jaudiotagger/audio/asf/io/ContentBrandingReader;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    const-class v2, Lorg/jaudiotagger/audio/asf/io/LanguageListReader;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    const-class v2, Lorg/jaudiotagger/audio/asf/io/MetadataReader;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    new-instance v2, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;

    invoke-direct {v2, v1, v0}, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;-><init>(Ljava/util/List;Z)V

    .line 77
    .local v2, "extReader":Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;
    new-instance v4, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;

    invoke-direct {v4, v1, v0}, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;-><init>(Ljava/util/List;Z)V

    .line 78
    .local v4, "extReader2":Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;
    new-instance v5, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-direct {v5, v1, v0}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;-><init>(Ljava/util/List;Z)V

    sput-object v5, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->TAG_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    .line 79
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->TAG_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-virtual {v0, v2}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->setExtendedHeaderReader(Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;)V

    .line 80
    const-class v0, Lorg/jaudiotagger/audio/asf/io/FileHeaderReader;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    const-class v0, Lorg/jaudiotagger/audio/asf/io/StreamChunkReader;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    const-class v0, Lorg/jaudiotagger/audio/asf/io/EncodingChunkReader;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    const-class v0, Lorg/jaudiotagger/audio/asf/io/EncryptionChunkReader;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    const-class v0, Lorg/jaudiotagger/audio/asf/io/StreamBitratePropertiesReader;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    new-instance v0, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-direct {v0, v1, v3}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;-><init>(Ljava/util/List;Z)V

    sput-object v0, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->FULL_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    .line 86
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->FULL_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-virtual {v0, v4}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->setExtendedHeaderReader(Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;)V

    .line 87
    .end local v1    # "readers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<+Lorg/jaudiotagger/audio/asf/io/ChunkReader;>;>;"
    .end local v2    # "extReader":Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;
    .end local v4    # "extReader2":Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Z)V
    .locals 0
    .param p2, "readChunkOnce"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lorg/jaudiotagger/audio/asf/io/ChunkReader;",
            ">;>;Z)V"
        }
    .end annotation

    .line 169
    .local p1, "toRegister":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<+Lorg/jaudiotagger/audio/asf/io/ChunkReader;>;>;"
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/audio/asf/io/ChunkContainerReader;-><init>(Ljava/util/List;Z)V

    .line 170
    return-void
.end method

.method private static createStream(Ljava/io/RandomAccessFile;)Ljava/io/InputStream;
    .locals 3
    .param p0, "raf"    # Ljava/io/RandomAccessFile;

    .line 97
    new-instance v0, Lorg/jaudiotagger/audio/asf/io/FullRequestInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Lorg/jaudiotagger/audio/asf/io/RandomAccessFileInputstream;

    invoke-direct {v2, p0}, Lorg/jaudiotagger/audio/asf/io/RandomAccessFileInputstream;-><init>(Ljava/io/RandomAccessFile;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Lorg/jaudiotagger/audio/asf/io/FullRequestInputStream;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static readHeader(Ljava/io/File;)Lorg/jaudiotagger/audio/asf/data/AsfHeader;
    .locals 5
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 111
    .local v0, "stream":Ljava/io/InputStream;
    sget-object v1, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->FULL_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-static {v0}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/asf/data/AsfHeader;

    .line 112
    .local v1, "result":Lorg/jaudiotagger/audio/asf/data/AsfHeader;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 113
    return-object v1
.end method

.method public static readHeader(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/asf/data/AsfHeader;
    .locals 5
    .param p0, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-static {p0}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->createStream(Ljava/io/RandomAccessFile;)Ljava/io/InputStream;

    move-result-object v0

    .line 127
    .local v0, "stream":Ljava/io/InputStream;
    sget-object v1, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->FULL_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-static {v0}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/asf/data/AsfHeader;

    return-object v1
.end method

.method public static readInfoHeader(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/asf/data/AsfHeader;
    .locals 5
    .param p0, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-static {p0}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->createStream(Ljava/io/RandomAccessFile;)Ljava/io/InputStream;

    move-result-object v0

    .line 142
    .local v0, "stream":Ljava/io/InputStream;
    sget-object v1, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->INFO_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-static {v0}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/asf/data/AsfHeader;

    return-object v1
.end method

.method public static readTagHeader(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/asf/data/AsfHeader;
    .locals 5
    .param p0, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-static {p0}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->createStream(Ljava/io/RandomAccessFile;)Ljava/io/InputStream;

    move-result-object v0

    .line 157
    .local v0, "stream":Ljava/io/InputStream;
    sget-object v1, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->TAG_READER:Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;

    invoke-static {v0}, Lorg/jaudiotagger/audio/asf/util/Utils;->readGUID(Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->read(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;J)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/asf/data/AsfHeader;

    return-object v1
.end method


# virtual methods
.method public canFail()Z
    .locals 1

    .line 176
    const/4 v0, 0x0

    return v0
.end method

.method protected createContainer(JLjava/math/BigInteger;Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/AsfHeader;
    .locals 9
    .param p1, "streamPosition"    # J
    .param p3, "chunkLength"    # Ljava/math/BigInteger;
    .param p4, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    invoke-static {p4}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT32(Ljava/io/InputStream;)J

    move-result-wide v6

    .line 190
    .local v6, "chunkCount":J
    invoke-virtual {p4}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "No ASF"

    if-ne v0, v1, :cond_1

    .line 193
    invoke-virtual {p4}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 199
    new-instance v8, Lorg/jaudiotagger/audio/asf/data/AsfHeader;

    move-object v0, v8

    move-wide v1, p1

    move-object v3, p3

    move-wide v4, v6

    invoke-direct/range {v0 .. v5}, Lorg/jaudiotagger/audio/asf/data/AsfHeader;-><init>(JLjava/math/BigInteger;J)V

    return-object v8

    .line 194
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    :cond_1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected bridge synthetic createContainer(JLjava/math/BigInteger;Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/ChunkContainer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->createContainer(JLjava/math/BigInteger;Ljava/io/InputStream;)Lorg/jaudiotagger/audio/asf/data/AsfHeader;

    move-result-object p1

    return-object p1
.end method

.method public getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;
    .locals 1

    .line 206
    sget-object v0, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->APPLYING:[Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/asf/data/GUID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    return-object v0
.end method

.method public setExtendedHeaderReader(Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;)V
    .locals 5
    .param p1, "extReader"    # Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;

    .line 216
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/asf/io/AsfExtHeaderReader;->getApplyingIds()[Lorg/jaudiotagger/audio/asf/data/GUID;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 217
    .local v3, "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    iget-object v4, p0, Lorg/jaudiotagger/audio/asf/io/AsfHeaderReader;->readerMap:Ljava/util/Map;

    invoke-interface {v4, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    .end local v3    # "curr":Lorg/jaudiotagger/audio/asf/data/GUID;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 219
    :cond_0
    return-void
.end method
