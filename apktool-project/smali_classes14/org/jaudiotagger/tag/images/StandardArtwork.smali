.class public Lorg/jaudiotagger/tag/images/StandardArtwork;
.super Ljava/lang/Object;
.source "StandardArtwork.java"

# interfaces
.implements Lorg/jaudiotagger/tag/images/Artwork;


# instance fields
.field private binaryData:[B

.field private description:Ljava/lang/String;

.field private height:I

.field private imageUrl:Ljava/lang/String;

.field private isLinked:Z

.field private mimeType:Ljava/lang/String;

.field private pictureType:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, ""

    iput-object v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->mimeType:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->description:Ljava/lang/String;

    .line 22
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->isLinked:Z

    .line 23
    iput-object v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->imageUrl:Ljava/lang/String;

    .line 24
    const/4 v0, -0x1

    iput v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->pictureType:I

    .line 30
    return-void
.end method

.method public static createArtworkFromFile(Ljava/io/File;)Lorg/jaudiotagger/tag/images/StandardArtwork;
    .locals 1
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    new-instance v0, Lorg/jaudiotagger/tag/images/StandardArtwork;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;-><init>()V

    .line 148
    .local v0, "artwork":Lorg/jaudiotagger/tag/images/StandardArtwork;
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setFromFile(Ljava/io/File;)V

    .line 149
    return-object v0
.end method

.method public static createArtworkFromMetadataBlockDataPicture(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;)Lorg/jaudiotagger/tag/images/StandardArtwork;
    .locals 1
    .param p0, "coverArt"    # Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;

    .line 184
    new-instance v0, Lorg/jaudiotagger/tag/images/StandardArtwork;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;-><init>()V

    .line 185
    .local v0, "artwork":Lorg/jaudiotagger/tag/images/StandardArtwork;
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setFromMetadataBlockDataPicture(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;)V

    .line 186
    return-object v0
.end method

.method public static createLinkedArtworkFromURL(Ljava/lang/String;)Lorg/jaudiotagger/tag/images/StandardArtwork;
    .locals 1
    .param p0, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    new-instance v0, Lorg/jaudiotagger/tag/images/StandardArtwork;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;-><init>()V

    .line 154
    .local v0, "artwork":Lorg/jaudiotagger/tag/images/StandardArtwork;
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setLinkedFromURL(Ljava/lang/String;)V

    .line 155
    return-object v0
.end method


# virtual methods
.method public getBinaryData()[B
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->binaryData:[B

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 53
    iget v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->height:I

    return v0
.end method

.method public getImage()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->getBinaryData()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v0}, Ljavax/imageio/ImageIO;->createImageInputStream(Ljava/lang/Object;)Ljavax/imageio/stream/ImageInputStream;

    move-result-object v0

    .line 82
    .local v0, "iis":Ljavax/imageio/stream/ImageInputStream;
    invoke-static {v0}, Ljavax/imageio/ImageIO;->read(Ljavax/imageio/stream/ImageInputStream;)Ljava/awt/image/BufferedImage;

    move-result-object v1

    .line 83
    .local v1, "bi":Ljava/awt/image/BufferedImage;
    return-object v1
.end method

.method public getImageUrl()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public getPictureType()I
    .locals 1

    .line 103
    iget v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->pictureType:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 57
    iget v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->width:I

    return v0
.end method

.method public isLinked()Z
    .locals 1

    .line 87
    iget-boolean v0, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->isLinked:Z

    return v0
.end method

.method public setBinaryData([B)V
    .locals 0
    .param p1, "binaryData"    # [B

    .line 37
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->binaryData:[B

    .line 38
    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0
    .param p1, "description"    # Ljava/lang/String;

    .line 61
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->description:Ljava/lang/String;

    .line 62
    return-void
.end method

.method public setFromFile(Ljava/io/File;)V
    .locals 3
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 118
    .local v0, "imageFile":Ljava/io/RandomAccessFile;
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 119
    .local v1, "imagedata":[B
    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 120
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 122
    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setBinaryData([B)V

    .line 123
    invoke-static {v1}, Lorg/jaudiotagger/tag/id3/valuepair/ImageFormats;->getMimeTypeForBinarySignature([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setMimeType(Ljava/lang/String;)V

    .line 124
    const-string v2, ""

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setDescription(Ljava/lang/String;)V

    .line 125
    sget-object v2, Lorg/jaudiotagger/tag/reference/PictureTypes;->DEFAULT_ID:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setPictureType(I)V

    .line 126
    return-void
.end method

.method public setFromMetadataBlockDataPicture(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;)V
    .locals 1
    .param p1, "coverArt"    # Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;

    .line 164
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setMimeType(Ljava/lang/String;)V

    .line 165
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setDescription(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getPictureType()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setPictureType(I)V

    .line 167
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->isImageUrl()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->isImageUrl()Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setLinked(Z)V

    .line 169
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getImageUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setImageUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getImageData()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setBinaryData([B)V

    .line 173
    :goto_0
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setWidth(I)V

    .line 174
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setHeight(I)V

    .line 175
    return-void
.end method

.method public setHeight(I)V
    .locals 0
    .param p1, "height"    # I

    .line 194
    iput p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->height:I

    .line 195
    return-void
.end method

.method public setImageFromData()Z
    .locals 2

    .line 71
    :try_start_0
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->getImage()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/awt/image/BufferedImage;

    .line 72
    .local v0, "image":Ljava/awt/image/BufferedImage;
    invoke-virtual {v0}, Ljava/awt/image/BufferedImage;->getWidth()I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setWidth(I)V

    .line 73
    invoke-virtual {v0}, Ljava/awt/image/BufferedImage;->getHeight()I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setHeight(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    .end local v0    # "image":Ljava/awt/image/BufferedImage;
    nop

    .line 77
    const/4 v0, 0x1

    return v0

    .line 74
    :catch_0
    move-exception v0

    .line 75
    .local v0, "ioe":Ljava/io/IOException;
    const/4 v1, 0x0

    return v1
.end method

.method public setImageUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "imageUrl"    # Ljava/lang/String;

    .line 99
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->imageUrl:Ljava/lang/String;

    .line 100
    return-void
.end method

.method public setLinked(Z)V
    .locals 0
    .param p1, "linked"    # Z

    .line 91
    iput-boolean p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->isLinked:Z

    .line 92
    return-void
.end method

.method public setLinkedFromURL(Ljava/lang/String;)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 134
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setLinked(Z)V

    .line 135
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/images/StandardArtwork;->setImageUrl(Ljava/lang/String;)V

    .line 136
    return-void
.end method

.method public setMimeType(Ljava/lang/String;)V
    .locals 0
    .param p1, "mimeType"    # Ljava/lang/String;

    .line 45
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->mimeType:Ljava/lang/String;

    .line 46
    return-void
.end method

.method public setPictureType(I)V
    .locals 0
    .param p1, "pictureType"    # I

    .line 107
    iput p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->pictureType:I

    .line 108
    return-void
.end method

.method public setWidth(I)V
    .locals 0
    .param p1, "width"    # I

    .line 190
    iput p1, p0, Lorg/jaudiotagger/tag/images/StandardArtwork;->width:I

    .line 191
    return-void
.end method
