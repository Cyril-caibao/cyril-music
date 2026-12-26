.class final Lcom/multitrack/app/audio/AudioEngine$PeakSlot;
.super Ljava/lang/Object;
.source "AudioEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/AudioEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PeakSlot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u0007\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001a\u0010\u0012\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u000f\"\u0004\u0008\u0014\u0010\u0011R\u001a\u0010\u0015\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0006\"\u0004\u0008\u0017\u0010\u0008\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AudioEngine$PeakSlot;",
        "",
        "()V",
        "fromFrame",
        "",
        "getFromFrame",
        "()I",
        "setFromFrame",
        "(I)V",
        "id",
        "getId",
        "setId",
        "peakL",
        "",
        "getPeakL",
        "()F",
        "setPeakL",
        "(F)V",
        "peakR",
        "getPeakR",
        "setPeakR",
        "toFrame",
        "getToFrame",
        "setToFrame",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private volatile fromFrame:I

.field private volatile id:I

.field private volatile peakL:F

.field private volatile peakR:F

.field private volatile toFrame:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    const/4 v0, -0x1

    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->id:I

    .line 114
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->fromFrame:I

    .line 115
    iput v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->toFrame:I

    .line 111
    return-void
.end method


# virtual methods
.method public final getFromFrame()I
    .locals 1

    .line 114
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->fromFrame:I

    return v0
.end method

.method public final getId()I
    .locals 1

    .line 113
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->id:I

    return v0
.end method

.method public final getPeakL()F
    .locals 1

    .line 116
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->peakL:F

    return v0
.end method

.method public final getPeakR()F
    .locals 1

    .line 117
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->peakR:F

    return v0
.end method

.method public final getToFrame()I
    .locals 1

    .line 115
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->toFrame:I

    return v0
.end method

.method public final setFromFrame(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 114
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->fromFrame:I

    return-void
.end method

.method public final setId(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 113
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->id:I

    return-void
.end method

.method public final setPeakL(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 116
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->peakL:F

    return-void
.end method

.method public final setPeakR(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 117
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->peakR:F

    return-void
.end method

.method public final setToFrame(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 115
    iput p1, p0, Lcom/multitrack/app/audio/AudioEngine$PeakSlot;->toFrame:I

    return-void
.end method
