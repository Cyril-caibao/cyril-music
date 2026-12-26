.class public final Lcom/multitrack/app/player/playback/AudioProbe$AiState;
.super Ljava/lang/Object;
.source "AudioProbe.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/playback/AudioProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AiState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/AudioProbe$AiState;",
        "",
        "()V",
        "BYPASS",
        "",
        "LOADING",
        "OFF",
        "PROBING",
        "RUNNING",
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
.field public static final $stable:I = 0x0

.field public static final BYPASS:I = 0x3

.field public static final INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe$AiState;

.field public static final LOADING:I = 0x1

.field public static final OFF:I = 0x0

.field public static final PROBING:I = 0x4

.field public static final RUNNING:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/playback/AudioProbe$AiState;

    invoke-direct {v0}, Lcom/multitrack/app/player/playback/AudioProbe$AiState;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/playback/AudioProbe$AiState;->INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe$AiState;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
