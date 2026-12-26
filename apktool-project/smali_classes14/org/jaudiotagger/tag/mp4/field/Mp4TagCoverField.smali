.class public Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;
.super Lorg/jaudiotagger/tag/mp4/field/Mp4TagBinaryField;
.source "Mp4TagCoverField.java"


# instance fields
.field private dataAndHeaderSize:I

.field private imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    sget-object v0, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->ARTWORK:Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jaudiotagger/tag/mp4/field/Mp4TagBinaryField;-><init>(Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method public constructor <init>([B)V
    .locals 2
    .param p1, "data"    # [B

    .line 67
    sget-object v0, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->ARTWORK:Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/mp4/Mp4FieldKey;->getFieldName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/jaudiotagger/tag/mp4/field/Mp4TagBinaryField;-><init>(Ljava/lang/String;[B)V

    .line 70
    invoke-static {p1}, Lorg/jaudiotagger/tag/id3/valuepair/ImageFormats;->binaryDataIsPngFormat([B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_PNG:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    iput-object v0, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    goto :goto_0

    .line 72
    :cond_0
    invoke-static {p1}, Lorg/jaudiotagger/tag/id3/valuepair/ImageFormats;->binaryDataIsJpgFormat([B)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_JPEG:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    iput-object v0, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    goto :goto_0

    .line 74
    :cond_1
    invoke-static {p1}, Lorg/jaudiotagger/tag/id3/valuepair/ImageFormats;->binaryDataIsGifFormat([B)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 75
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_GIF:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    iput-object v0, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    goto :goto_0

    .line 76
    :cond_2
    invoke-static {p1}, Lorg/jaudiotagger/tag/id3/valuepair/ImageFormats;->binaryDataIsBmpFormat([B)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 77
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_BMP:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    iput-object v0, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    goto :goto_0

    .line 79
    :cond_3
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->logger:Ljava/util/logging/Logger;

    sget-object v1, Lorg/jaudiotagger/logging/ErrorMessage;->GENERAL_UNIDENITIFED_IMAGE_FORMAT:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v1}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 80
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_PNG:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    iput-object v0, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    .line 82
    :goto_0
    return-void
.end method

.method public static getMimeTypeForImageType(Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;)Ljava/lang/String;
    .locals 1
    .param p0, "imageType"    # Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    .line 108
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_PNG:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    if-ne p0, v0, :cond_0

    .line 109
    const-string v0, "image/png"

    return-object v0

    .line 110
    :cond_0
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_JPEG:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    if-ne p0, v0, :cond_1

    .line 111
    const-string v0, "image/jpeg"

    return-object v0

    .line 112
    :cond_1
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_GIF:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    if-ne p0, v0, :cond_2

    .line 113
    const-string v0, "image/gif"

    return-object v0

    .line 114
    :cond_2
    sget-object v0, Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;->COVERART_BMP:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    if-ne p0, v0, :cond_3

    .line 115
    const-string v0, "image/bmp"

    return-object v0

    .line 117
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getDataAndHeaderSize()I
    .locals 1

    .line 54
    iget v0, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->dataAndHeaderSize:I

    return v0
.end method

.method public getFieldType()Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    return-object v0
.end method

.method public isBinary()Z
    .locals 1

    .line 95
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->imageType:Lorg/jaudiotagger/tag/mp4/field/Mp4FieldType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/jaudiotagger/tag/mp4/field/Mp4TagCoverField;->dataBytes:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "bytes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
