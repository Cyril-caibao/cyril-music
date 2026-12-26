.class public final Lcom/cyril/codec/Container$Header;
.super Ljava/lang/Object;
.source "Container.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/Container;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Header"
.end annotation


# instance fields
.field public channels:I

.field public codebookBytes:I

.field public codebookSize:I

.field public codebooks:[[[F

.field public crc32:I

.field public fftSize:I

.field public frames:I

.field public hop:I

.field public modelId:I

.field public payloadLen:I

.field public pcmSamples:I

.field public preset:I

.field public sampleRate:I

.field public stages:I

.field public version:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bitrate()I
    .locals 4

    .line 26
    invoke-virtual {p0}, Lcom/cyril/codec/Container$Header;->durationSec()D

    move-result-wide v0

    .line 27
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-lez v2, :cond_0

    iget v2, p0, Lcom/cyril/codec/Container$Header;->payloadLen:I

    mul-int/lit8 v2, v2, 0x8

    int-to-double v2, v2

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public durationSec()D
    .locals 4

    .line 22
    iget v0, p0, Lcom/cyril/codec/Container$Header;->sampleRate:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cyril/codec/Container$Header;->pcmSamples:I

    const/4 v1, 0x1

    iget v2, p0, Lcom/cyril/codec/Container$Header;->channels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    div-int/2addr v0, v1

    int-to-double v0, v0

    iget v2, p0, Lcom/cyril/codec/Container$Header;->sampleRate:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method
