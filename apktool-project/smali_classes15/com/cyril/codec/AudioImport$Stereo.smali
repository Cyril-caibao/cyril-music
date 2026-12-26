.class public final Lcom/cyril/codec/AudioImport$Stereo;
.super Ljava/lang/Object;
.source "AudioImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/AudioImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Stereo"
.end annotation


# instance fields
.field public left:[F

.field public right:[F

.field public sampleRate:I

.field public source:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isStereo()Z
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/cyril/codec/AudioImport$Stereo;->right:[F

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public seconds()D
    .locals 4

    .line 60
    iget v0, p0, Lcom/cyril/codec/AudioImport$Stereo;->sampleRate:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cyril/codec/AudioImport$Stereo;->left:[F

    array-length v0, v0

    int-to-double v0, v0

    iget v2, p0, Lcom/cyril/codec/AudioImport$Stereo;->sampleRate:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method
