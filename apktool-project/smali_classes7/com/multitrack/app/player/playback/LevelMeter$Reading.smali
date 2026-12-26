.class public final Lcom/multitrack/app/player/playback/LevelMeter$Reading;
.super Ljava/lang/Object;
.source "LevelMeter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/playback/LevelMeter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Reading"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000f\u0008\u0007\u0018\u00002\u00020\u0001B-\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\t\"\u0004\u0008\r\u0010\u000bR\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\t\"\u0004\u0008\u000f\u0010\u000bR\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\t\"\u0004\u0008\u0011\u0010\u000b\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/LevelMeter$Reading;",
        "",
        "peakL",
        "",
        "peakR",
        "rmsL",
        "rmsR",
        "(FFFF)V",
        "getPeakL",
        "()F",
        "setPeakL",
        "(F)V",
        "getPeakR",
        "setPeakR",
        "getRmsL",
        "setRmsL",
        "getRmsR",
        "setRmsR",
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


# static fields
.field public static final $stable:I


# instance fields
.field private peakL:F

.field private peakR:F

.field private rmsL:F

.field private rmsR:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;-><init>(FFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 0
    .param p1, "peakL"    # F
    .param p2, "peakR"    # F
    .param p3, "rmsL"    # F
    .param p4, "rmsR"    # F

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->peakL:F

    .line 30
    iput p2, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->peakR:F

    .line 31
    iput p3, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->rmsL:F

    .line 32
    iput p4, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->rmsR:F

    .line 28
    return-void
.end method

.method public synthetic constructor <init>(FFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    .line 28
    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    .line 29
    move p1, v0

    .line 28
    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    .line 30
    move p2, v0

    .line 28
    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    .line 31
    move p3, v0

    .line 28
    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    .line 32
    move p4, v0

    .line 28
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;-><init>(FFFF)V

    .line 33
    return-void
.end method


# virtual methods
.method public final getPeakL()F
    .locals 1

    .line 29
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->peakL:F

    return v0
.end method

.method public final getPeakR()F
    .locals 1

    .line 30
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->peakR:F

    return v0
.end method

.method public final getRmsL()F
    .locals 1

    .line 31
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->rmsL:F

    return v0
.end method

.method public final getRmsR()F
    .locals 1

    .line 32
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->rmsR:F

    return v0
.end method

.method public final setPeakL(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 29
    iput p1, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->peakL:F

    return-void
.end method

.method public final setPeakR(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 30
    iput p1, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->peakR:F

    return-void
.end method

.method public final setRmsL(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 31
    iput p1, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->rmsL:F

    return-void
.end method

.method public final setRmsR(F)V
    .locals 0
    .param p1, "<set-?>"    # F

    .line 32
    iput p1, p0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->rmsR:F

    return-void
.end method
