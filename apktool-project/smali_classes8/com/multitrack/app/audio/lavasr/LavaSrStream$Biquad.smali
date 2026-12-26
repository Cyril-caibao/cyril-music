.class final Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;
.super Ljava/lang/Object;
.source "LavaSrStream.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/lavasr/LavaSrStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Biquad"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0006\n\u0002\u0008\u0008\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0000J\u000e\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0004J\u0006\u0010\u0012\u001a\u00020\u000eJF\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u00152\u0006\u0010\u001a\u001a\u00020\u00152\u0006\u0010\u001b\u001a\u00020\u00152\u0006\u0010\u001c\u001a\u00020\u0015R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;",
        "",
        "()V",
        "a1",
        "",
        "a2",
        "b0",
        "b1",
        "b2",
        "x1",
        "x2",
        "y1",
        "y2",
        "copyFrom",
        "",
        "o",
        "process",
        "x",
        "reset",
        "set",
        "nb0",
        "",
        "nb1",
        "nb2",
        "na1",
        "na2",
        "a0",
        "na1b",
        "na2b",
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
.field private a1:F

.field private a2:F

.field private b0:F

.field private b1:F

.field private b2:F

.field private x1:F

.field private x2:F

.field private y1:F

.field private y2:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b0:F

    return-void
.end method


# virtual methods
.method public final copyFrom(Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;)V
    .locals 1

    const-string v0, "o"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p1, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b0:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b0:F

    iget v0, p1, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b1:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b1:F

    iget v0, p1, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b2:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b2:F

    iget v0, p1, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a1:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a1:F

    iget v0, p1, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a2:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a2:F

    return-void
.end method

.method public final process(F)F
    .locals 3

    iget v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b0:F

    mul-float/2addr v0, p1

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b1:F

    iget v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->x1:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b2:F

    iget v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->x2:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a1:F

    iget v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->y1:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a2:F

    iget v2, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->y2:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->x1:F

    iput v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->x2:F

    iput p1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->x1:F

    iget v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->y1:F

    iput v1, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->y2:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->y1:F

    return v0
.end method

.method public final reset()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->x1:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->x2:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->y1:F

    iput v0, p0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->y2:F

    return-void
.end method

.method public final set(DDDDDDDD)V
    .locals 3

    move-object v0, p0

    div-double v1, p1, p11

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b0:F

    div-double v1, p3, p11

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b1:F

    div-double v1, p5, p11

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->b2:F

    div-double v1, p13, p11

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a1:F

    div-double v1, p15, p11

    double-to-float v1, v1

    iput v1, v0, Lcom/multitrack/app/audio/lavasr/LavaSrStream$Biquad;->a2:F

    return-void
.end method
