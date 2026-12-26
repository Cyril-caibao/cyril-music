.class public final Lcom/cyril/codec/AudioImport$Result;
.super Ljava/lang/Object;
.source "AudioImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/AudioImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public pcm:[F

.field public sampleRate:I

.field public source:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public seconds()D
    .locals 4

    .line 28
    iget v0, p0, Lcom/cyril/codec/AudioImport$Result;->sampleRate:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cyril/codec/AudioImport$Result;->pcm:[F

    array-length v0, v0

    int-to-double v0, v0

    iget v2, p0, Lcom/cyril/codec/AudioImport$Result;->sampleRate:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method
