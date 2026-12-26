.class final Lcom/multitrack/app/audio/BiquadState;
.super Ljava/lang/Object;
.source "ProQ.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0004J\u0006\u0010\u0016\u001a\u00020\u0017R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R\u001a\u0010\u000c\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u0006\"\u0004\u0008\u000e\u0010\u0008R\u001a\u0010\u000f\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0006\"\u0004\u0008\u0011\u0010\u0008\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/multitrack/app/audio/BiquadState;",
        "",
        "()V",
        "x1",
        "",
        "getX1",
        "()D",
        "setX1",
        "(D)V",
        "x2",
        "getX2",
        "setX2",
        "y1",
        "getY1",
        "setY1",
        "y2",
        "getY2",
        "setY2",
        "process",
        "c",
        "Lcom/multitrack/app/audio/Coefficients;",
        "input",
        "reset",
        "",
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
.field private x1:D

.field private x2:D

.field private y1:D

.field private y2:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getX1()D
    .locals 2

    .line 135
    iget-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->x1:D

    return-wide v0
.end method

.method public final getX2()D
    .locals 2

    .line 135
    iget-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->x2:D

    return-wide v0
.end method

.method public final getY1()D
    .locals 2

    .line 135
    iget-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->y1:D

    return-wide v0
.end method

.method public final getY2()D
    .locals 2

    .line 135
    iget-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->y2:D

    return-wide v0
.end method

.method public final process(Lcom/multitrack/app/audio/Coefficients;D)D
    .locals 6
    .param p1, "c"    # Lcom/multitrack/app/audio/Coefficients;
    .param p2, "input"    # D

    const-string v0, "c"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p1}, Lcom/multitrack/app/audio/Coefficients;->getB0()D

    move-result-wide v0

    mul-double/2addr v0, p2

    invoke-virtual {p1}, Lcom/multitrack/app/audio/Coefficients;->getB1()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/multitrack/app/audio/BiquadState;->x1:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    invoke-virtual {p1}, Lcom/multitrack/app/audio/Coefficients;->getB2()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/multitrack/app/audio/BiquadState;->x2:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    invoke-virtual {p1}, Lcom/multitrack/app/audio/Coefficients;->getA1()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/multitrack/app/audio/BiquadState;->y1:D

    mul-double/2addr v2, v4

    sub-double/2addr v0, v2

    invoke-virtual {p1}, Lcom/multitrack/app/audio/Coefficients;->getA2()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/multitrack/app/audio/BiquadState;->y2:D

    mul-double/2addr v2, v4

    sub-double/2addr v0, v2

    .line 141
    .local v0, "out":D
    iget-wide v2, p0, Lcom/multitrack/app/audio/BiquadState;->x1:D

    iput-wide v2, p0, Lcom/multitrack/app/audio/BiquadState;->x2:D

    iput-wide p2, p0, Lcom/multitrack/app/audio/BiquadState;->x1:D

    .line 142
    iget-wide v2, p0, Lcom/multitrack/app/audio/BiquadState;->y1:D

    iput-wide v2, p0, Lcom/multitrack/app/audio/BiquadState;->y2:D

    iput-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->y1:D

    .line 143
    return-wide v0
.end method

.method public final reset()V
    .locals 2

    .line 137
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->x1:D

    iput-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->x2:D

    iput-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->y1:D

    iput-wide v0, p0, Lcom/multitrack/app/audio/BiquadState;->y2:D

    return-void
.end method

.method public final setX1(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 135
    iput-wide p1, p0, Lcom/multitrack/app/audio/BiquadState;->x1:D

    return-void
.end method

.method public final setX2(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 135
    iput-wide p1, p0, Lcom/multitrack/app/audio/BiquadState;->x2:D

    return-void
.end method

.method public final setY1(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 135
    iput-wide p1, p0, Lcom/multitrack/app/audio/BiquadState;->y1:D

    return-void
.end method

.method public final setY2(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 135
    iput-wide p1, p0, Lcom/multitrack/app/audio/BiquadState;->y2:D

    return-void
.end method
