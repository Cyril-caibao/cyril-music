.class public final Lcom/cyril/codec/WavIo$Wav;
.super Ljava/lang/Object;
.source "WavIo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/WavIo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Wav"
.end annotation


# instance fields
.field public bits:I

.field public channels:I

.field public pcm:[S

.field public sampleRate:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const/16 v0, 0x10

    iput v0, p0, Lcom/cyril/codec/WavIo$Wav;->bits:I

    return-void
.end method


# virtual methods
.method public seconds()D
    .locals 4

    .line 14
    iget v0, p0, Lcom/cyril/codec/WavIo$Wav;->sampleRate:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cyril/codec/WavIo$Wav;->pcm:[S

    array-length v0, v0

    iget v1, p0, Lcom/cyril/codec/WavIo$Wav;->channels:I

    div-int/2addr v0, v1

    int-to-double v0, v0

    iget v2, p0, Lcom/cyril/codec/WavIo$Wav;->sampleRate:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method
