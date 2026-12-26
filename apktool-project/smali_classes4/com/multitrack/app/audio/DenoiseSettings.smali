.class public final Lcom/multitrack/app/audio/DenoiseSettings;
.super Ljava/lang/Object;
.source "Dsp.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/multitrack/app/audio/DenoiseSettings;",
        "",
        "highpassHz",
        "",
        "gateDb",
        "(FF)V",
        "getGateDb",
        "()F",
        "getHighpassHz",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final gateDb:F

.field private final highpassHz:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v0, v1}, Lcom/multitrack/app/audio/DenoiseSettings;-><init>(FFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 0
    .param p1, "highpassHz"    # F
    .param p2, "gateDb"    # F

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    iput p2, p0, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    return-void
.end method

.method public synthetic constructor <init>(FFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 320
    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    const/high16 p1, 0x42a00000    # 80.0f

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/high16 p2, -0x3db80000    # -50.0f

    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/audio/DenoiseSettings;-><init>(FF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/audio/DenoiseSettings;FFILjava/lang/Object;)Lcom/multitrack/app/audio/DenoiseSettings;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/audio/DenoiseSettings;->copy(FF)Lcom/multitrack/app/audio/DenoiseSettings;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    return v0
.end method

.method public final component2()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    return v0
.end method

.method public final copy(FF)Lcom/multitrack/app/audio/DenoiseSettings;
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/DenoiseSettings;

    invoke-direct {v0, p1, p2}, Lcom/multitrack/app/audio/DenoiseSettings;-><init>(FF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/audio/DenoiseSettings;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/audio/DenoiseSettings;

    iget v3, p0, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    iget v4, v1, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    iget v1, v1, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getGateDb()F
    .locals 1

    .line 320
    iget v0, p0, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    return v0
.end method

.method public final getHighpassHz()F
    .locals 1

    .line 320
    iget v0, p0, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseSettings;->highpassHz:F

    iget v1, p0, Lcom/multitrack/app/audio/DenoiseSettings;->gateDb:F

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DenoiseSettings(highpassHz="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", gateDb="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
