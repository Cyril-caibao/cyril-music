.class public Lorg/jaudiotagger/tag/images/AndroidArtwork;
.super Ljava/lang/Object;
.source "AndroidArtwork.java"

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

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const-string v0, ""

    iput-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->mimeType:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->description:Ljava/lang/String;

    .line 20
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->isLinked:Z

    .line 21
    iput-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->imageUrl:Ljava/lang/String;

    .line 22
    const/4 v0, -0x1

    iput v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->pictureType:I

    return-void
.end method

.method public static createArtworkFromFile(Ljava/io/File;)Lorg/jaudiotagger/tag/images/AndroidArtwork;
    .locals 1
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    new-instance v0, Lorg/jaudiotagger/tag/images/AndroidArtwork;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;-><init>()V

    .line 129
    .local v0, "artwork":Lorg/jaudiotagger/tag/images/AndroidArtwork;
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setFromFile(Ljava/io/File;)V

    .line 130
    return-object v0
.end method

.method public static createArtworkFromMetadataBlockDataPicture(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;)Lorg/jaudiotagger/tag/images/AndroidArtwork;
    .locals 1
    .param p0, "coverArt"    # Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;

    .line 181
    new-instance v0, Lorg/jaudiotagger/tag/images/AndroidArtwork;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;-><init>()V

    .line 182
    .local v0, "artwork":Lorg/jaudiotagger/tag/images/AndroidArtwork;
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setFromMetadataBlockDataPicture(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;)V

    .line 183
    return-object v0
.end method

.method public static createLinkedArtworkFromURL(Ljava/lang/String;)Lorg/jaudiotagger/tag/images/AndroidArtwork;
    .locals 1
    .param p0, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    new-instance v0, Lorg/jaudiotagger/tag/images/AndroidArtwork;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;-><init>()V

    .line 140
    .local v0, "artwork":Lorg/jaudiotagger/tag/images/AndroidArtwork;
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setLinkedFromURL(Ljava/lang/String;)V

    .line 141
    return-object v0
.end method


# virtual methods
.method public getBinaryData()[B
    .locals 1

    .line 27
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->binaryData:[B

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 47
    iget v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->height:I

    return v0
.end method

.method public getImage()Ljava/lang/Object;
    .locals 1

    .line 75
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getImageUrl()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public getPictureType()I
    .locals 1

    .line 95
    iget v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->pictureType:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 51
    iget v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->width:I

    return v0
.end method

.method public isLinked()Z
    .locals 1

    .line 79
    iget-boolean v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->isLinked:Z

    return v0
.end method

.method public setBinaryData([B)V
    .locals 0
    .param p1, "binaryData"    # [B

    .line 31
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->binaryData:[B

    .line 32
    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0
    .param p1, "description"    # Ljava/lang/String;

    .line 55
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->description:Ljava/lang/String;

    .line 56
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

    .line 109
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 110
    .local v0, "imageFile":Ljava/io/RandomAccessFile;
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 111
    .local v1, "imagedata":[B
    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->read([B)I

    .line 112
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 114
    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setBinaryData([B)V

    .line 115
    invoke-static {v1}, Lorg/jaudiotagger/tag/id3/valuepair/ImageFormats;->getMimeTypeForBinarySignature([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setMimeType(Ljava/lang/String;)V

    .line 116
    const-string v2, ""

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setDescription(Ljava/lang/String;)V

    .line 117
    sget-object v2, Lorg/jaudiotagger/tag/reference/PictureTypes;->DEFAULT_ID:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setPictureType(I)V

    .line 118
    return-void
.end method

.method public setFromMetadataBlockDataPicture(Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;)V
    .locals 1
    .param p1, "coverArt"    # Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;

    .line 161
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setMimeType(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setDescription(Ljava/lang/String;)V

    .line 163
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getPictureType()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setPictureType(I)V

    .line 164
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->isImageUrl()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->isImageUrl()Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setLinked(Z)V

    .line 166
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getImageUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setImageUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 168
    :cond_0
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getImageData()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setBinaryData([B)V

    .line 170
    :goto_0
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setWidth(I)V

    .line 171
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/flac/metadatablock/MetadataBlockDataPicture;->getHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setHeight(I)V

    .line 172
    return-void
.end method

.method public setHeight(I)V
    .locals 0
    .param p1, "height"    # I

    .line 191
    iput p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->height:I

    .line 192
    return-void
.end method

.method public setImageFromData()Z
    .locals 3

    .line 64
    iget-object v0, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->binaryData:[B

    iget-object v1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->binaryData:[B

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 65
    .local v0, "d":Landroid/graphics/Bitmap;
    if-nez v0, :cond_0

    .line 66
    return v2

    .line 69
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setWidth(I)V

    .line 70
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setHeight(I)V

    .line 71
    const/4 v1, 0x1

    return v1
.end method

.method public setImageUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "imageUrl"    # Ljava/lang/String;

    .line 91
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->imageUrl:Ljava/lang/String;

    .line 92
    return-void
.end method

.method public setLinked(Z)V
    .locals 0
    .param p1, "linked"    # Z

    .line 83
    iput-boolean p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->isLinked:Z

    .line 84
    return-void
.end method

.method public setLinkedFromURL(Ljava/lang/String;)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 150
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setLinked(Z)V

    .line 151
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/images/AndroidArtwork;->setImageUrl(Ljava/lang/String;)V

    .line 152
    return-void
.end method

.method public setMimeType(Ljava/lang/String;)V
    .locals 0
    .param p1, "mimeType"    # Ljava/lang/String;

    .line 39
    iput-object p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->mimeType:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public setPictureType(I)V
    .locals 0
    .param p1, "pictureType"    # I

    .line 99
    iput p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->pictureType:I

    .line 100
    return-void
.end method

.method public setWidth(I)V
    .locals 0
    .param p1, "width"    # I

    .line 187
    iput p1, p0, Lorg/jaudiotagger/tag/images/AndroidArtwork;->width:I

    .line 188
    return-void
.end method
