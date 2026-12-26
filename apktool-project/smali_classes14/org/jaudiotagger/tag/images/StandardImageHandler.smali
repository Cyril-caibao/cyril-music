.class public Lorg/jaudiotagger/tag/images/StandardImageHandler;
.super Ljava/lang/Object;
.source "StandardImageHandler.java"

# interfaces
.implements Lorg/jaudiotagger/tag/images/ImageHandler;


# static fields
.field private static instance:Lorg/jaudiotagger/tag/images/StandardImageHandler;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method public static getInstanceOf()Lorg/jaudiotagger/tag/images/StandardImageHandler;
    .locals 1

    .line 21
    sget-object v0, Lorg/jaudiotagger/tag/images/StandardImageHandler;->instance:Lorg/jaudiotagger/tag/images/StandardImageHandler;

    if-nez v0, :cond_0

    .line 22
    new-instance v0, Lorg/jaudiotagger/tag/images/StandardImageHandler;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/images/StandardImageHandler;-><init>()V

    sput-object v0, Lorg/jaudiotagger/tag/images/StandardImageHandler;->instance:Lorg/jaudiotagger/tag/images/StandardImageHandler;

    .line 24
    :cond_0
    sget-object v0, Lorg/jaudiotagger/tag/images/StandardImageHandler;->instance:Lorg/jaudiotagger/tag/images/StandardImageHandler;

    return-object v0
.end method


# virtual methods
.method public isMimeTypeWritable(Ljava/lang/String;)Z
    .locals 2
    .param p1, "mimeType"    # Ljava/lang/String;

    .line 86
    invoke-static {p1}, Ljavax/imageio/ImageIO;->getImageWritersByMIMEType(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v0

    .line 87
    .local v0, "writers":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljavax/imageio/ImageWriter;>;"
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    return v1
.end method

.method public makeSmaller(Lorg/jaudiotagger/tag/images/Artwork;I)V
    .locals 12
    .param p1, "artwork"    # Lorg/jaudiotagger/tag/images/Artwork;
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-interface {p1}, Lorg/jaudiotagger/tag/images/Artwork;->getImage()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/awt/Image;

    .line 57
    .local v0, "srcImage":Ljava/awt/Image;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/awt/Image;->getWidth(Ljava/awt/image/ImageObserver;)I

    move-result v2

    .line 58
    .local v2, "w":I
    invoke-virtual {v0, v1}, Ljava/awt/Image;->getHeight(Ljava/awt/image/ImageObserver;)I

    move-result v3

    .line 61
    .local v3, "h":I
    int-to-float v4, p2

    int-to-float v5, v2

    div-float/2addr v4, v5

    .line 62
    .local v4, "scaleW":F
    int-to-float v5, p2

    int-to-float v6, v3

    div-float/2addr v5, v6

    .line 66
    .local v5, "scaleH":F
    new-instance v6, Ljava/awt/image/BufferedImage;

    const/4 v7, 0x1

    invoke-direct {v6, p2, p2, v7}, Ljava/awt/image/BufferedImage;-><init>(III)V

    .line 69
    .local v6, "bi":Ljava/awt/image/BufferedImage;
    new-instance v7, Ljava/awt/geom/AffineTransform;

    invoke-direct {v7}, Ljava/awt/geom/AffineTransform;-><init>()V

    .line 70
    .local v7, "tx":Ljava/awt/geom/AffineTransform;
    float-to-double v8, v4

    float-to-double v10, v5

    invoke-virtual {v7, v8, v9, v10, v11}, Ljava/awt/geom/AffineTransform;->scale(DD)V

    .line 73
    invoke-virtual {v6}, Ljava/awt/image/BufferedImage;->createGraphics()Ljava/awt/Graphics2D;

    move-result-object v8

    .line 74
    .local v8, "g2d":Ljava/awt/Graphics2D;
    invoke-virtual {v8, v0, v7, v1}, Ljava/awt/Graphics2D;->drawImage(Ljava/awt/Image;Ljava/awt/geom/AffineTransform;Ljava/awt/image/ImageObserver;)Z

    .line 75
    invoke-virtual {v8}, Ljava/awt/Graphics2D;->dispose()V

    .line 78
    invoke-interface {p1}, Lorg/jaudiotagger/tag/images/Artwork;->getMimeType()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Lorg/jaudiotagger/tag/images/Artwork;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/images/StandardImageHandler;->isMimeTypeWritable(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 79
    invoke-interface {p1}, Lorg/jaudiotagger/tag/images/Artwork;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v6, v1}, Lorg/jaudiotagger/tag/images/StandardImageHandler;->writeImage(Ljava/awt/image/BufferedImage;Ljava/lang/String;)[B

    move-result-object v1

    invoke-interface {p1, v1}, Lorg/jaudiotagger/tag/images/Artwork;->setBinaryData([B)V

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {p0, v6}, Lorg/jaudiotagger/tag/images/StandardImageHandler;->writeImageAsPng(Ljava/awt/image/BufferedImage;)[B

    move-result-object v1

    invoke-interface {p1, v1}, Lorg/jaudiotagger/tag/images/Artwork;->setBinaryData([B)V

    .line 83
    :goto_0
    return-void
.end method

.method public reduceQuality(Lorg/jaudiotagger/tag/images/Artwork;I)V
    .locals 3
    .param p1, "artwork"    # Lorg/jaudiotagger/tag/images/Artwork;
    .param p2, "maxSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    nop

    :goto_0
    invoke-interface {p1}, Lorg/jaudiotagger/tag/images/Artwork;->getBinaryData()[B

    move-result-object v0

    array-length v0, v0

    if-le v0, p2, :cond_0

    .line 40
    invoke-interface {p1}, Lorg/jaudiotagger/tag/images/Artwork;->getImage()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/awt/Image;

    .line 41
    .local v0, "srcImage":Ljava/awt/Image;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/awt/Image;->getWidth(Ljava/awt/image/ImageObserver;)I

    move-result v1

    .line 42
    .local v1, "w":I
    div-int/lit8 v2, v1, 0x2

    .line 43
    .local v2, "newSize":I
    invoke-virtual {p0, p1, v2}, Lorg/jaudiotagger/tag/images/StandardImageHandler;->makeSmaller(Lorg/jaudiotagger/tag/images/Artwork;I)V

    .line 44
    .end local v0    # "srcImage":Ljava/awt/Image;
    .end local v1    # "w":I
    .end local v2    # "newSize":I
    goto :goto_0

    .line 45
    :cond_0
    return-void
.end method

.method public showReadFormats()V
    .locals 7

    .line 127
    invoke-static {}, Ljavax/imageio/ImageIO;->getReaderMIMETypes()[Ljava/lang/String;

    move-result-object v0

    .line 128
    .local v0, "formats":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 129
    .local v3, "f":Ljava/lang/String;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "r"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 128
    .end local v3    # "f":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 131
    :cond_0
    return-void
.end method

.method public showWriteFormats()V
    .locals 5

    .line 139
    invoke-static {}, Ljavax/imageio/ImageIO;->getWriterMIMETypes()[Ljava/lang/String;

    move-result-object v0

    .line 140
    .local v0, "formats":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 141
    .local v3, "f":Ljava/lang/String;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 140
    .end local v3    # "f":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 143
    :cond_0
    return-void
.end method

.method public writeImage(Ljava/awt/image/BufferedImage;Ljava/lang/String;)[B
    .locals 4
    .param p1, "bi"    # Ljava/awt/image/BufferedImage;
    .param p2, "mimeType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-static {p2}, Ljavax/imageio/ImageIO;->getImageWritersByMIMEType(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v0

    .line 100
    .local v0, "writers":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljavax/imageio/ImageWriter;>;"
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 101
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/imageio/ImageWriter;

    .line 102
    .local v1, "writer":Ljavax/imageio/ImageWriter;
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 103
    .local v2, "baos":Ljava/io/ByteArrayOutputStream;
    invoke-static {v2}, Ljavax/imageio/ImageIO;->createImageOutputStream(Ljava/lang/Object;)Ljavax/imageio/stream/ImageOutputStream;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljavax/imageio/ImageWriter;->setOutput(Ljava/lang/Object;)V

    .line 104
    invoke-virtual {v1, p1}, Ljavax/imageio/ImageWriter;->write(Ljava/awt/image/RenderedImage;)V

    .line 105
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    return-object v3

    .line 107
    .end local v1    # "writer":Ljavax/imageio/ImageWriter;
    .end local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Cannot write to this mimetype"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public writeImageAsPng(Ljava/awt/image/BufferedImage;)[B
    .locals 2
    .param p1, "bi"    # Ljava/awt/image/BufferedImage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 117
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    const-string v1, "image/png"

    invoke-static {p1, v1, v0}, Ljavax/imageio/ImageIO;->write(Ljava/awt/image/RenderedImage;Ljava/lang/String;Ljava/io/OutputStream;)Z

    .line 118
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    return-object v1
.end method
