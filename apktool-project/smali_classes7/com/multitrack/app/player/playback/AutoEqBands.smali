.class public final Lcom/multitrack/app/player/playback/AutoEqBands;
.super Ljava/lang/Object;
.source "AutoEqBands.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0013\n\u0002\u0008\u0008\u0008\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/AutoEqBands;",
        "",
        "binToBand",
        "",
        "norm",
        "",
        "binCount",
        "([I[D[I)V",
        "getBinCount",
        "()[I",
        "getBinToBand",
        "getNorm",
        "()[D",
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
.field private final binCount:[I

.field private final binToBand:[I

.field private final norm:[D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/AutoEqBands;->$stable:I

    return-void
.end method

.method public constructor <init>([I[D[I)V
    .locals 1
    .param p1, "binToBand"    # [I
    .param p2, "norm"    # [D
    .param p3, "binCount"    # [I

    const-string v0, "binToBand"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "norm"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "binCount"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/multitrack/app/player/playback/AutoEqBands;->binToBand:[I

    .line 23
    iput-object p2, p0, Lcom/multitrack/app/player/playback/AutoEqBands;->norm:[D

    .line 24
    iput-object p3, p0, Lcom/multitrack/app/player/playback/AutoEqBands;->binCount:[I

    .line 21
    return-void
.end method


# virtual methods
.method public final getBinCount()[I
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/multitrack/app/player/playback/AutoEqBands;->binCount:[I

    return-object v0
.end method

.method public final getBinToBand()[I
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/multitrack/app/player/playback/AutoEqBands;->binToBand:[I

    return-object v0
.end method

.method public final getNorm()[D
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/multitrack/app/player/playback/AutoEqBands;->norm:[D

    return-object v0
.end method
