.class public Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;
.super Lorg/jcodec/containers/mp4/boxes/ClearApertureBox;
.source "ProductionApertureBox.java"


# static fields
.field public static final PROF:Ljava/lang/String; = "prof"


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 0
    .param p1, "atom"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 22
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/ClearApertureBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 23
    return-void
.end method

.method public static createProductionApertureBox(II)Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;
    .locals 3
    .param p0, "width"    # I
    .param p1, "height"    # I

    .line 15
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string v2, "prof"

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 16
    .local v0, "prof":Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;
    int-to-float v1, p0

    iput v1, v0, Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;->width:F

    .line 17
    int-to-float v1, p1

    iput v1, v0, Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;->height:F

    .line 18
    return-object v0
.end method
