.class public final Lcom/multitrack/app/audio/AudioEngine$Companion;
.super Ljava/lang/Object;
.source "AudioEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/AudioEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0006\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J%\u0010\n\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0000\u00a2\u0006\u0002\u0008\u000eR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AudioEngine$Companion;",
        "",
        "()V",
        "BLOCK_FRAMES",
        "",
        "METER_RELEASE_DB_PER_SEC",
        "",
        "OFFLINE_CHUNK",
        "RENDER_JOIN_MS",
        "",
        "meterStep",
        "prevDb",
        "rawDb",
        "dtSec",
        "meterStep$app_debug",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 569
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/multitrack/app/audio/AudioEngine$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final meterStep$app_debug(FFF)F
    .locals 2
    .param p1, "prevDb"    # F
    .param p2, "rawDb"    # F
    .param p3, "dtSec"    # F

    .line 580
    const/high16 v0, 0x41b00000    # 22.0f

    mul-float/2addr v0, p3

    sub-float v0, p1, v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, -0x3d900000    # -60.0f

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v0

    return v0
.end method
