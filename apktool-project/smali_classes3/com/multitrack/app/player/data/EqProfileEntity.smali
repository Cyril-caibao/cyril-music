.class public final Lcom/multitrack/app/player/data/EqProfileEntity;
.super Ljava/lang/Object;
.source "Entities.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\tH\u00c6\u0003J;\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000e\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/EqProfileEntity;",
        "",
        "deviceKey",
        "",
        "bandCount",
        "",
        "gains",
        "presetName",
        "headroomDb",
        "",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V",
        "getBandCount",
        "()I",
        "getDeviceKey",
        "()Ljava/lang/String;",
        "getGains",
        "getHeadroomDb",
        "()F",
        "getPresetName",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private final bandCount:I

.field private final deviceKey:Ljava/lang/String;

.field private final gains:Ljava/lang/String;

.field private final headroomDb:F

.field private final presetName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V
    .locals 1
    .param p1, "deviceKey"    # Ljava/lang/String;
    .param p2, "bandCount"    # I
    .param p3, "gains"    # Ljava/lang/String;
    .param p4, "presetName"    # Ljava/lang/String;
    .param p5, "headroomDb"    # F

    const-string v0, "deviceKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gains"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "presetName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    .line 90
    iput p2, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    .line 91
    iput-object p3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    .line 92
    iput-object p4, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    .line 93
    iput p5, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    .line 88
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    .line 88
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    .line 92
    const-string p4, ""

    move-object v4, p4

    goto :goto_0

    .line 88
    :cond_0
    move-object v4, p4

    :goto_0
    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    .line 93
    const/4 p5, 0x0

    move v5, p5

    goto :goto_1

    .line 88
    :cond_1
    move v5, p5

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/data/EqProfileEntity;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V

    .line 94
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/data/EqProfileEntity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;FILjava/lang/Object;)Lcom/multitrack/app/player/data/EqProfileEntity;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    :cond_4
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move p4, p7

    move-object p5, v0

    move-object p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/multitrack/app/player/data/EqProfileEntity;->copy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)Lcom/multitrack/app/player/data/EqProfileEntity;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    return v0
.end method

.method public final copy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)Lcom/multitrack/app/player/data/EqProfileEntity;
    .locals 7

    const-string v0, "deviceKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gains"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "presetName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/player/data/EqProfileEntity;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/data/EqProfileEntity;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/data/EqProfileEntity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/data/EqProfileEntity;

    iget-object v3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    iget v4, v1, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    iget v1, v1, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBandCount()I
    .locals 1

    .line 90
    iget v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    return v0
.end method

.method public final getDeviceKey()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getGains()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    return-object v0
.end method

.method public final getHeadroomDb()F
    .locals 1

    .line 93
    iget v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    return v0
.end method

.method public final getPresetName()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->deviceKey:Ljava/lang/String;

    iget v1, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->bandCount:I

    iget-object v2, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->gains:Ljava/lang/String;

    iget-object v3, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->presetName:Ljava/lang/String;

    iget v4, p0, Lcom/multitrack/app/player/data/EqProfileEntity;->headroomDb:F

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EqProfileEntity(deviceKey="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", bandCount="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", gains="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", presetName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", headroomDb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
