.class public final Lcom/cyril/codec/NeuralContainer$Header;
.super Ljava/lang/Object;
.source "NeuralContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/NeuralContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Header"
.end annotation


# instance fields
.field public channels:I

.field public codebookSize:I

.field public codebooks:I

.field public crc32:I

.field public flags:I

.field public frameCount:I

.field public gain:F

.field public gated:Z

.field public hop:I

.field public mediaExt:Ljava/lang/String;

.field public modelId:I

.field public payloadLen:I

.field public pcmSamples:I

.field public preset:I

.field public resDelay:I

.field public sampleRate:I

.field public version:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    return-void
.end method


# virtual methods
.method public bitrate()I
    .locals 4

    .line 56
    invoke-virtual {p0}, Lcom/cyril/codec/NeuralContainer$Header;->durationSec()D

    move-result-wide v0

    .line 57
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-lez v2, :cond_0

    iget v2, p0, Lcom/cyril/codec/NeuralContainer$Header;->payloadLen:I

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

    .line 52
    iget v0, p0, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    int-to-double v0, v0

    iget v2, p0, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method
