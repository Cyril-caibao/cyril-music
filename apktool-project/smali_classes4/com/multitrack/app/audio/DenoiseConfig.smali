.class public final Lcom/multitrack/app/audio/DenoiseConfig;
.super Ljava/lang/Object;
.source "SpectralDenoise.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0016\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B/\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\rJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J8\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u001fH\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\tR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\tR\u0011\u0010\u0010\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\t\u00a8\u0006 "
    }
    d2 = {
        "Lcom/multitrack/app/audio/DenoiseConfig;",
        "",
        "strength",
        "",
        "bandWidthHz",
        "floorDb",
        "protectLowHz",
        "(FFLjava/lang/Float;F)V",
        "getBandWidthHz",
        "()F",
        "effectiveFloorDb",
        "getEffectiveFloorDb",
        "getFloorDb",
        "()Ljava/lang/Float;",
        "Ljava/lang/Float;",
        "getProtectLowHz",
        "reductionDb",
        "getReductionDb",
        "getStrength",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(FFLjava/lang/Float;F)Lcom/multitrack/app/audio/DenoiseConfig;",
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
.field private final bandWidthHz:F

.field private final floorDb:Ljava/lang/Float;

.field private final protectLowHz:F

.field private final strength:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/audio/DenoiseConfig;-><init>(FFLjava/lang/Float;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(FFLjava/lang/Float;F)V
    .locals 0
    .param p1, "strength"    # F
    .param p2, "bandWidthHz"    # F
    .param p3, "floorDb"    # Ljava/lang/Float;
    .param p4, "protectLowHz"    # F

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    .line 41
    iput p2, p0, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    .line 43
    iput-object p3, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    .line 45
    iput p4, p0, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    .line 37
    return-void
.end method

.method public synthetic constructor <init>(FFLjava/lang/Float;FILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    .line 37
    and-int/lit8 p6, p5, 0x1

    const/high16 v0, 0x42700000    # 60.0f

    if-eqz p6, :cond_0

    .line 39
    move p1, v0

    .line 37
    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    .line 41
    const/high16 p2, 0x42f00000    # 120.0f

    .line 37
    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    .line 43
    const/4 p3, 0x0

    .line 37
    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    .line 45
    move p4, v0

    .line 37
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/DenoiseConfig;-><init>(FFLjava/lang/Float;F)V

    .line 50
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/audio/DenoiseConfig;FFLjava/lang/Float;FILjava/lang/Object;)Lcom/multitrack/app/audio/DenoiseConfig;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/DenoiseConfig;->copy(FFLjava/lang/Float;F)Lcom/multitrack/app/audio/DenoiseConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    return v0
.end method

.method public final component2()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    return v0
.end method

.method public final component3()Ljava/lang/Float;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    return-object v0
.end method

.method public final component4()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    return v0
.end method

.method public final copy(FFLjava/lang/Float;F)Lcom/multitrack/app/audio/DenoiseConfig;
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/DenoiseConfig;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/DenoiseConfig;-><init>(FFLjava/lang/Float;F)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/audio/DenoiseConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/audio/DenoiseConfig;

    iget v3, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    iget v4, v1, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    iget v4, v1, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    iget-object v4, v1, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    iget v1, v1, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getBandWidthHz()F
    .locals 1

    .line 41
    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    return v0
.end method

.method public final getEffectiveFloorDb()F
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/multitrack/app/audio/DenoiseConfig;->getReductionDb()F

    move-result v0

    neg-float v0, v0

    :goto_0
    return v0
.end method

.method public final getFloorDb()Ljava/lang/Float;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    return-object v0
.end method

.method public final getProtectLowHz()F
    .locals 1

    .line 45
    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    return v0
.end method

.method public final getReductionDb()F
    .locals 3

    .line 48
    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    const/4 v1, 0x0

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    div-float/2addr v0, v2

    const/high16 v1, 0x42080000    # 34.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x40c00000    # 6.0f

    add-float/2addr v0, v1

    return v0
.end method

.method public final getStrength()F
    .locals 1

    .line 39
    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/multitrack/app/audio/DenoiseConfig;->strength:F

    iget v1, p0, Lcom/multitrack/app/audio/DenoiseConfig;->bandWidthHz:F

    iget-object v2, p0, Lcom/multitrack/app/audio/DenoiseConfig;->floorDb:Ljava/lang/Float;

    iget v3, p0, Lcom/multitrack/app/audio/DenoiseConfig;->protectLowHz:F

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DenoiseConfig(strength="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", bandWidthHz="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", floorDb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", protectLowHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
