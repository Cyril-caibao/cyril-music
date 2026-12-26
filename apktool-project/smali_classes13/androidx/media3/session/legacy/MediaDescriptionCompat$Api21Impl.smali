.class Landroidx/media3/session/legacy/MediaDescriptionCompat$Api21Impl;
.super Ljava/lang/Object;
.source "MediaDescriptionCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/session/legacy/MediaDescriptionCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Api21Impl"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 551
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static build(Landroid/media/MediaDescription$Builder;)Landroid/media/MediaDescription;
    .locals 1
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;

    .line 596
    invoke-virtual {p0}, Landroid/media/MediaDescription$Builder;->build()Landroid/media/MediaDescription;

    move-result-object v0

    return-object v0
.end method

.method static createBuilder()Landroid/media/MediaDescription$Builder;
    .locals 1

    .line 555
    new-instance v0, Landroid/media/MediaDescription$Builder;

    invoke-direct {v0}, Landroid/media/MediaDescription$Builder;-><init>()V

    return-object v0
.end method

.method static getDescription(Landroid/media/MediaDescription;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "description"    # Landroid/media/MediaDescription;

    .line 620
    invoke-virtual {p0}, Landroid/media/MediaDescription;->getDescription()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method static getExtras(Landroid/media/MediaDescription;)Landroid/os/Bundle;
    .locals 1
    .param p0, "description"    # Landroid/media/MediaDescription;

    .line 638
    invoke-virtual {p0}, Landroid/media/MediaDescription;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method static getIconBitmap(Landroid/media/MediaDescription;)Landroid/graphics/Bitmap;
    .locals 1
    .param p0, "description"    # Landroid/media/MediaDescription;

    .line 626
    invoke-virtual {p0}, Landroid/media/MediaDescription;->getIconBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static getIconUri(Landroid/media/MediaDescription;)Landroid/net/Uri;
    .locals 1
    .param p0, "description"    # Landroid/media/MediaDescription;

    .line 632
    invoke-virtual {p0}, Landroid/media/MediaDescription;->getIconUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method static getMediaId(Landroid/media/MediaDescription;)Ljava/lang/String;
    .locals 1
    .param p0, "description"    # Landroid/media/MediaDescription;

    .line 602
    invoke-virtual {p0}, Landroid/media/MediaDescription;->getMediaId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static getSubtitle(Landroid/media/MediaDescription;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "description"    # Landroid/media/MediaDescription;

    .line 614
    invoke-virtual {p0}, Landroid/media/MediaDescription;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method static getTitle(Landroid/media/MediaDescription;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "description"    # Landroid/media/MediaDescription;

    .line 608
    invoke-virtual {p0}, Landroid/media/MediaDescription;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method static setDescription(Landroid/media/MediaDescription$Builder;Ljava/lang/CharSequence;)V
    .locals 0
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;
    .param p1, "description"    # Ljava/lang/CharSequence;

    .line 576
    invoke-virtual {p0, p1}, Landroid/media/MediaDescription$Builder;->setDescription(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    .line 577
    return-void
.end method

.method static setExtras(Landroid/media/MediaDescription$Builder;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;
    .param p1, "extras"    # Landroid/os/Bundle;

    .line 591
    invoke-virtual {p0, p1}, Landroid/media/MediaDescription$Builder;->setExtras(Landroid/os/Bundle;)Landroid/media/MediaDescription$Builder;

    .line 592
    return-void
.end method

.method static setIconBitmap(Landroid/media/MediaDescription$Builder;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;
    .param p1, "icon"    # Landroid/graphics/Bitmap;

    .line 581
    invoke-virtual {p0, p1}, Landroid/media/MediaDescription$Builder;->setIconBitmap(Landroid/graphics/Bitmap;)Landroid/media/MediaDescription$Builder;

    .line 582
    return-void
.end method

.method static setIconUri(Landroid/media/MediaDescription$Builder;Landroid/net/Uri;)V
    .locals 0
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;
    .param p1, "iconUri"    # Landroid/net/Uri;

    .line 586
    invoke-virtual {p0, p1}, Landroid/media/MediaDescription$Builder;->setIconUri(Landroid/net/Uri;)Landroid/media/MediaDescription$Builder;

    .line 587
    return-void
.end method

.method static setMediaId(Landroid/media/MediaDescription$Builder;Ljava/lang/String;)V
    .locals 0
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;
    .param p1, "mediaId"    # Ljava/lang/String;

    .line 560
    invoke-virtual {p0, p1}, Landroid/media/MediaDescription$Builder;->setMediaId(Ljava/lang/String;)Landroid/media/MediaDescription$Builder;

    .line 561
    return-void
.end method

.method static setSubtitle(Landroid/media/MediaDescription$Builder;Ljava/lang/CharSequence;)V
    .locals 0
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;
    .param p1, "subtitle"    # Ljava/lang/CharSequence;

    .line 570
    invoke-virtual {p0, p1}, Landroid/media/MediaDescription$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    .line 571
    return-void
.end method

.method static setTitle(Landroid/media/MediaDescription$Builder;Ljava/lang/CharSequence;)V
    .locals 0
    .param p0, "builder"    # Landroid/media/MediaDescription$Builder;
    .param p1, "title"    # Ljava/lang/CharSequence;

    .line 565
    invoke-virtual {p0, p1}, Landroid/media/MediaDescription$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    .line 566
    return-void
.end method
