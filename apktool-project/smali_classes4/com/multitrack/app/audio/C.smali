.class public final Lcom/multitrack/app/audio/C;
.super Ljava/lang/Object;
.source "Constants.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/multitrack/app/audio/C;",
        "",
        "()V",
        "CHANNELS",
        "",
        "MAX_TRACKS",
        "PEAK_BUCKET",
        "SAMPLE_RATE",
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

.field public static final CHANNELS:I = 0x2

.field public static final INSTANCE:Lcom/multitrack/app/audio/C;

.field public static final MAX_TRACKS:I = 0x14

.field public static final PEAK_BUCKET:I = 0x200

.field public static final SAMPLE_RATE:I = 0xac44


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/C;

    invoke-direct {v0}, Lcom/multitrack/app/audio/C;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/C;->INSTANCE:Lcom/multitrack/app/audio/C;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
