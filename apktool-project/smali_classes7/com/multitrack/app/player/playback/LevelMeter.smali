.class public final Lcom/multitrack/app/player/playback/LevelMeter;
.super Ljava/lang/Object;
.source "LevelMeter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/playback/LevelMeter$Companion;,
        Lcom/multitrack/app/player/playback/LevelMeter$Reading;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0013\n\u0002\u0008\u0006\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 \u001d2\u00020\u0001:\u0002\u001d\u001eB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0005J.\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u001a\u001a\u00020\u0003J\u0006\u0010\u001b\u001a\u00020\u001cR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0003X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/LevelMeter;",
        "",
        "sampleRate",
        "",
        "windowMs",
        "(II)V",
        "accL",
        "",
        "accR",
        "cap",
        "counts",
        "",
        "head",
        "out",
        "Lcom/multitrack/app/player/playback/LevelMeter$Reading;",
        "size",
        "sumL",
        "",
        "sumR",
        "tail",
        "total",
        "windowSamples",
        "push",
        "peakL",
        "",
        "peakR",
        "frames",
        "reset",
        "",
        "Companion",
        "Reading",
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

.field public static final Companion:Lcom/multitrack/app/player/playback/LevelMeter$Companion;

.field public static final FLOOR_DB:F = -120.0f


# instance fields
.field private accL:D

.field private accR:D

.field private final cap:I

.field private final counts:[I

.field private head:I

.field private final out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

.field private final sampleRate:I

.field private size:I

.field private final sumL:[D

.field private final sumR:[D

.field private tail:I

.field private total:I

.field private final windowSamples:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/playback/LevelMeter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/playback/LevelMeter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/player/playback/LevelMeter;->Companion:Lcom/multitrack/app/player/playback/LevelMeter$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/LevelMeter;->$stable:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 8
    .param p1, "sampleRate"    # I
    .param p2, "windowMs"    # I

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput p1, p0, Lcom/multitrack/app/player/playback/LevelMeter;->sampleRate:I

    .line 35
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->sampleRate:I

    mul-int/2addr v0, p2

    div-int/lit16 v0, v0, 0x3e8

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->windowSamples:I

    .line 37
    const/16 v0, 0x80

    iput v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    .line 38
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->sumL:[D

    .line 39
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->sumR:[D

    .line 40
    iget v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->counts:[I

    .line 49
    new-instance v0, Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    const/16 v6, 0xf

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;-><init>(FFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    .line 22
    return-void
.end method

.method public synthetic constructor <init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 22
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 25
    const/16 p2, 0x12c

    .line 22
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/player/playback/LevelMeter;-><init>(II)V

    .line 108
    return-void
.end method


# virtual methods
.method public final push(FFDDI)Lcom/multitrack/app/player/playback/LevelMeter$Reading;
    .locals 12
    .param p1, "peakL"    # F
    .param p2, "peakR"    # F
    .param p3, "sumL"    # D
    .param p5, "sumR"    # D
    .param p7, "frames"    # I

    .line 72
    move-object v0, p0

    if-gtz p7, :cond_0

    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    return-object v1

    .line 74
    :cond_0
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->sumL:[D

    iget v2, v0, Lcom/multitrack/app/player/playback/LevelMeter;->tail:I

    aput-wide p3, v1, v2

    .line 75
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->sumR:[D

    iget v2, v0, Lcom/multitrack/app/player/playback/LevelMeter;->tail:I

    aput-wide p5, v1, v2

    .line 76
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->counts:[I

    iget v2, v0, Lcom/multitrack/app/player/playback/LevelMeter;->tail:I

    aput p7, v1, v2

    .line 77
    iget-wide v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accL:D

    add-double/2addr v1, p3

    iput-wide v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accL:D

    .line 78
    iget-wide v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accR:D

    add-double v1, v1, p5

    iput-wide v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accR:D

    .line 79
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    add-int v1, v1, p7

    iput v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    .line 80
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->tail:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iget v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    rem-int/2addr v1, v3

    iput v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->tail:I

    .line 81
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->size:I

    iget v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    if-ge v1, v3, :cond_1

    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->size:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->size:I

    goto :goto_0

    :cond_1
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    add-int/2addr v1, v2

    iget v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    rem-int/2addr v1, v3

    iput v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    .line 84
    :goto_0
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->size:I

    if-le v1, v2, :cond_2

    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    iget-object v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->counts:[I

    iget v4, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    aget v3, v3, v4

    sub-int/2addr v1, v3

    iget v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->windowSamples:I

    if-lt v1, v3, :cond_2

    .line 85
    iget-wide v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accL:D

    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->sumL:[D

    iget v5, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    aget-wide v5, v1, v5

    sub-double/2addr v3, v5

    iput-wide v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accL:D

    .line 86
    iget-wide v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accR:D

    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->sumR:[D

    iget v5, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    aget-wide v5, v1, v5

    sub-double/2addr v3, v5

    iput-wide v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accR:D

    .line 87
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    iget-object v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->counts:[I

    iget v4, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    aget v3, v3, v4

    sub-int/2addr v1, v3

    iput v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    .line 88
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    add-int/2addr v1, v2

    iget v3, v0, Lcom/multitrack/app/player/playback/LevelMeter;->cap:I

    rem-int/2addr v1, v3

    iput v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    .line 89
    iget v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->size:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->size:I

    goto :goto_0

    .line 92
    :cond_2
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    move v2, p1

    invoke-virtual {v1, p1}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setPeakL(F)V

    .line 93
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    move v3, p2

    invoke-virtual {v1, p2}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setPeakR(F)V

    .line 94
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    iget v4, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    if-lez v4, :cond_3

    iget-wide v8, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accL:D

    iget v4, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    int-to-double v10, v4

    div-double/2addr v8, v10

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v4, v8

    goto :goto_1

    :cond_3
    move v4, v7

    :goto_1
    invoke-virtual {v1, v4}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setRmsL(F)V

    .line 95
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    iget v4, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    if-lez v4, :cond_4

    iget-wide v7, v0, Lcom/multitrack/app/player/playback/LevelMeter;->accR:D

    iget v4, v0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    int-to-double v9, v4

    div-double/2addr v7, v9

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v7, v4

    :cond_4
    invoke-virtual {v1, v7}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setRmsR(F)V

    .line 96
    iget-object v1, v0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    return-object v1
.end method

.method public final reset()V
    .locals 4

    .line 52
    iget-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->sumL:[D

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 53
    iget-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->sumR:[D

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 54
    iget-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->counts:[I

    const/4 v3, 0x0

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([II)V

    .line 55
    iput v3, p0, Lcom/multitrack/app/player/playback/LevelMeter;->head:I

    iput v3, p0, Lcom/multitrack/app/player/playback/LevelMeter;->tail:I

    iput v3, p0, Lcom/multitrack/app/player/playback/LevelMeter;->size:I

    iput v3, p0, Lcom/multitrack/app/player/playback/LevelMeter;->total:I

    .line 56
    iput-wide v1, p0, Lcom/multitrack/app/player/playback/LevelMeter;->accL:D

    iput-wide v1, p0, Lcom/multitrack/app/player/playback/LevelMeter;->accR:D

    .line 57
    iget-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setPeakL(F)V

    iget-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setPeakR(F)V

    iget-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setRmsL(F)V

    iget-object v0, p0, Lcom/multitrack/app/player/playback/LevelMeter;->out:Lcom/multitrack/app/player/playback/LevelMeter$Reading;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/LevelMeter$Reading;->setRmsR(F)V

    .line 58
    return-void
.end method
