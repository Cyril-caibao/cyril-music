.class public Lorg/jaudiotagger/tag/images/Images;
.super Ljava/lang/Object;
.source "Images.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getImage(Lorg/jaudiotagger/tag/images/Artwork;)Ljava/awt/image/BufferedImage;
    .locals 1
    .param p0, "artwork"    # Lorg/jaudiotagger/tag/images/Artwork;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    invoke-interface {p0}, Lorg/jaudiotagger/tag/images/Artwork;->getImage()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/awt/image/BufferedImage;

    return-object v0
.end method
