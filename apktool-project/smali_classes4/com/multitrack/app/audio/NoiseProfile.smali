.class public final Lcom/multitrack/app/audio/NoiseProfile;
.super Ljava/lang/Object;
.source "SpectralDenoise.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\r\u0008\u0007\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\nR\u0011\u0010\u000b\u001a\u00020\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u000f\u001a\u00020\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0011R\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0016\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/multitrack/app/audio/NoiseProfile;",
        "",
        "name",
        "",
        "sampleRate",
        "",
        "fftSize",
        "magnitude",
        "",
        "source",
        "(Ljava/lang/String;II[FLjava/lang/String;)V",
        "binHz",
        "",
        "getBinHz",
        "()F",
        "bins",
        "getBins",
        "()I",
        "getFftSize",
        "getMagnitude",
        "()[F",
        "getName",
        "()Ljava/lang/String;",
        "getSampleRate",
        "getSource",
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
.field private final fftSize:I

.field private final magnitude:[F

.field private final name:Ljava/lang/String;

.field private final sampleRate:I

.field private final source:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/NoiseProfile;->$stable:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II[FLjava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "sampleRate"    # I
    .param p3, "fftSize"    # I
    .param p4, "magnitude"    # [F
    .param p5, "source"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "magnitude"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/multitrack/app/audio/NoiseProfile;->name:Ljava/lang/String;

    .line 21
    iput p2, p0, Lcom/multitrack/app/audio/NoiseProfile;->sampleRate:I

    .line 22
    iput p3, p0, Lcom/multitrack/app/audio/NoiseProfile;->fftSize:I

    .line 23
    iput-object p4, p0, Lcom/multitrack/app/audio/NoiseProfile;->magnitude:[F

    .line 25
    iput-object p5, p0, Lcom/multitrack/app/audio/NoiseProfile;->source:Ljava/lang/String;

    .line 19
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;II[FLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    .line 19
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 25
    const-string p5, ""

    move-object v5, p5

    goto :goto_0

    .line 19
    :cond_0
    move-object v5, p5

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/audio/NoiseProfile;-><init>(Ljava/lang/String;II[FLjava/lang/String;)V

    .line 29
    return-void
.end method


# virtual methods
.method public final getBinHz()F
    .locals 2

    .line 28
    iget v0, p0, Lcom/multitrack/app/audio/NoiseProfile;->sampleRate:I

    int-to-float v0, v0

    iget v1, p0, Lcom/multitrack/app/audio/NoiseProfile;->fftSize:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public final getBins()I
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/multitrack/app/audio/NoiseProfile;->magnitude:[F

    array-length v0, v0

    return v0
.end method

.method public final getFftSize()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/multitrack/app/audio/NoiseProfile;->fftSize:I

    return v0
.end method

.method public final getMagnitude()[F
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/multitrack/app/audio/NoiseProfile;->magnitude:[F

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/multitrack/app/audio/NoiseProfile;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSampleRate()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/multitrack/app/audio/NoiseProfile;->sampleRate:I

    return v0
.end method

.method public final getSource()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/multitrack/app/audio/NoiseProfile;->source:Ljava/lang/String;

    return-object v0
.end method
