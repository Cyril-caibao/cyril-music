.class final Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;
.super Ljava/lang/Object;
.source "Dfn3.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/dfn3/Dfn3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChannelState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;",
        "",
        "()V",
        "meanNorm",
        "",
        "getMeanNorm",
        "()[F",
        "nextFrame",
        "",
        "getNextFrame",
        "()I",
        "setNextFrame",
        "(I)V",
        "unitNorm",
        "getUnitNorm",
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
.field private final meanNorm:[F

.field private nextFrame:I

.field private final unitNorm:[F


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    const/16 v0, 0x20

    new-array v1, v0, [F

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    int-to-float v4, v3

    const v5, -0x40884211

    mul-float/2addr v4, v5

    const/high16 v5, -0x3d900000    # -60.0f

    add-float/2addr v4, v5

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iput-object v1, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->meanNorm:[F

    .line 123
    const/16 v0, 0x60

    new-array v1, v0, [F

    :goto_1
    if-ge v2, v0, :cond_1

    int-to-float v3, v2

    const v4, 0x371ef12a

    mul-float/2addr v3, v4

    const v4, 0x3a83126f    # 0.001f

    add-float/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    iput-object v1, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->unitNorm:[F

    .line 121
    return-void
.end method


# virtual methods
.method public final getMeanNorm()[F
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->meanNorm:[F

    return-object v0
.end method

.method public final getNextFrame()I
    .locals 1

    .line 132
    iget v0, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->nextFrame:I

    return v0
.end method

.method public final getUnitNorm()[F
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->unitNorm:[F

    return-object v0
.end method

.method public final setNextFrame(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 132
    iput p1, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$ChannelState;->nextFrame:I

    return-void
.end method
