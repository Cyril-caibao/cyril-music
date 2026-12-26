.class public final Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
.super Ljava/lang/Object;
.source "AudioFx.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/playback/AudioFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0016\u0008\u0007\u0018\u00002\u00020\u0001Bi\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u0011R\u0011\u0010\u000f\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\r\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0013R\u0011\u0010\u000e\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u000c\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0017R\u0011\u0010\u0010\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0013R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0017R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0013R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001fR\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0017\u00a8\u0006!"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/AudioFx$Snapshot;",
        "",
        "version",
        "",
        "eq",
        "",
        "bassDb",
        "",
        "width",
        "gainDb",
        "limiter",
        "",
        "ceilingDb",
        "autoEq",
        "autoSpatial",
        "aiTreble",
        "denoise",
        "(I[FFFFZFZZZZ)V",
        "getAiTreble",
        "()Z",
        "getAutoEq",
        "getAutoSpatial",
        "getBassDb",
        "()F",
        "getCeilingDb",
        "getDenoise",
        "getEq",
        "()[F",
        "getGainDb",
        "getLimiter",
        "getVersion",
        "()I",
        "getWidth",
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
.field private final aiTreble:Z

.field private final autoEq:Z

.field private final autoSpatial:Z

.field private final bassDb:F

.field private final ceilingDb:F

.field private final denoise:Z

.field private final eq:[F

.field private final gainDb:F

.field private final limiter:Z

.field private final version:I

.field private final width:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->$stable:I

    return-void
.end method

.method public constructor <init>(I[FFFFZFZZZZ)V
    .locals 1
    .param p1, "version"    # I
    .param p2, "eq"    # [F
    .param p3, "bassDb"    # F
    .param p4, "width"    # F
    .param p5, "gainDb"    # F
    .param p6, "limiter"    # Z
    .param p7, "ceilingDb"    # F
    .param p8, "autoEq"    # Z
    .param p9, "autoSpatial"    # Z
    .param p10, "aiTreble"    # Z
    .param p11, "denoise"    # Z

    const-string v0, "eq"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput p1, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->version:I

    .line 96
    iput-object p2, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->eq:[F

    .line 97
    iput p3, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->bassDb:F

    .line 98
    iput p4, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->width:F

    .line 99
    iput p5, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->gainDb:F

    .line 100
    iput-boolean p6, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->limiter:Z

    .line 101
    iput p7, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->ceilingDb:F

    .line 103
    iput-boolean p8, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->autoEq:Z

    .line 105
    iput-boolean p9, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->autoSpatial:Z

    .line 107
    iput-boolean p10, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->aiTreble:Z

    .line 109
    iput-boolean p11, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->denoise:Z

    .line 94
    return-void
.end method

.method public synthetic constructor <init>(I[FFFFZFZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 15

    .line 94
    move/from16 v0, p12

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 100
    move v9, v2

    goto :goto_0

    .line 94
    :cond_0
    move/from16 v9, p6

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    .line 101
    const/high16 v1, -0x40800000    # -1.0f

    move v10, v1

    goto :goto_1

    .line 94
    :cond_1
    move/from16 v10, p7

    :goto_1
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_2

    .line 103
    move v11, v2

    goto :goto_2

    .line 94
    :cond_2
    move/from16 v11, p8

    :goto_2
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_3

    .line 105
    move v12, v2

    goto :goto_3

    .line 94
    :cond_3
    move/from16 v12, p9

    :goto_3
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_4

    .line 107
    move v13, v2

    goto :goto_4

    .line 94
    :cond_4
    move/from16 v13, p10

    :goto_4
    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_5

    .line 109
    move v14, v2

    goto :goto_5

    .line 94
    :cond_5
    move/from16 v14, p11

    :goto_5
    move-object v3, p0

    move/from16 v4, p1

    move-object/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    invoke-direct/range {v3 .. v14}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;-><init>(I[FFFFZFZZZZ)V

    .line 110
    return-void
.end method


# virtual methods
.method public final getAiTreble()Z
    .locals 1

    .line 107
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->aiTreble:Z

    return v0
.end method

.method public final getAutoEq()Z
    .locals 1

    .line 103
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->autoEq:Z

    return v0
.end method

.method public final getAutoSpatial()Z
    .locals 1

    .line 105
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->autoSpatial:Z

    return v0
.end method

.method public final getBassDb()F
    .locals 1

    .line 97
    iget v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->bassDb:F

    return v0
.end method

.method public final getCeilingDb()F
    .locals 1

    .line 101
    iget v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->ceilingDb:F

    return v0
.end method

.method public final getDenoise()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->denoise:Z

    return v0
.end method

.method public final getEq()[F
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->eq:[F

    return-object v0
.end method

.method public final getGainDb()F
    .locals 1

    .line 99
    iget v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->gainDb:F

    return v0
.end method

.method public final getLimiter()Z
    .locals 1

    .line 100
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->limiter:Z

    return v0
.end method

.method public final getVersion()I
    .locals 1

    .line 95
    iget v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->version:I

    return v0
.end method

.method public final getWidth()F
    .locals 1

    .line 98
    iget v0, p0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;->width:F

    return v0
.end method
