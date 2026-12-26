.class public final Lcom/multitrack/app/audio/EqBand;
.super Ljava/lang/Object;
.source "ProQ.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0017\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cJ\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0007H\u00c6\u0003J\t\u0010 \u001a\u00020\u000bH\u00c6\u0003JE\u0010!\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\u00072\u0008\u0008\u0002\u0010\n\u001a\u00020\u000bH\u00c6\u0001J\u0013\u0010\"\u001a\u00020\u000b2\u0008\u0010#\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010$\u001a\u00020\u0003H\u00d6\u0001J\t\u0010%\u001a\u00020&H\u00d6\u0001R\u0011\u0010\r\u001a\u00020\u000e8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\u00a8\u0006\'"
    }
    d2 = {
        "Lcom/multitrack/app/audio/EqBand;",
        "",
        "id",
        "",
        "type",
        "Lcom/multitrack/app/audio/EqType;",
        "freq",
        "",
        "gainDb",
        "q",
        "enabled",
        "",
        "(ILcom/multitrack/app/audio/EqType;FFFZ)V",
        "color",
        "",
        "getColor",
        "()J",
        "getEnabled",
        "()Z",
        "getFreq",
        "()F",
        "getGainDb",
        "getId",
        "()I",
        "getQ",
        "getType",
        "()Lcom/multitrack/app/audio/EqType;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "other",
        "hashCode",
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
.field private final enabled:Z

.field private final freq:F

.field private final gainDb:F

.field private final id:I

.field private final q:F

.field private final type:Lcom/multitrack/app/audio/EqType;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ILcom/multitrack/app/audio/EqType;FFFZ)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "type"    # Lcom/multitrack/app/audio/EqType;
    .param p3, "freq"    # F
    .param p4, "gainDb"    # F
    .param p5, "q"    # F
    .param p6, "enabled"    # Z

    const-string v0, "type"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    .line 46
    iput-object p2, p0, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    .line 47
    iput p3, p0, Lcom/multitrack/app/audio/EqBand;->freq:F

    .line 48
    iput p4, p0, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    .line 49
    iput p5, p0, Lcom/multitrack/app/audio/EqBand;->q:F

    .line 50
    iput-boolean p6, p0, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    .line 44
    return-void
.end method

.method public synthetic constructor <init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    .line 44
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    .line 46
    sget-object p2, Lcom/multitrack/app/audio/EqType;->BELL:Lcom/multitrack/app/audio/EqType;

    move-object v2, p2

    goto :goto_0

    .line 44
    :cond_0
    move-object v2, p2

    :goto_0
    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_1

    .line 47
    const/high16 p3, 0x447a0000    # 1000.0f

    move v3, p3

    goto :goto_1

    .line 44
    :cond_1
    move v3, p3

    :goto_1
    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_2

    .line 48
    const/4 p4, 0x0

    move v4, p4

    goto :goto_2

    .line 44
    :cond_2
    move v4, p4

    :goto_2
    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_3

    .line 49
    const p5, 0x3f333333    # 0.7f

    move v5, p5

    goto :goto_3

    .line 44
    :cond_3
    move v5, p5

    :goto_3
    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_4

    .line 50
    const/4 p6, 0x1

    move v6, p6

    goto :goto_4

    .line 44
    :cond_4
    move v6, p6

    :goto_4
    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZ)V

    .line 53
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/audio/EqBand;ILcom/multitrack/app/audio/EqType;FFFZILjava/lang/Object;)Lcom/multitrack/app/audio/EqBand;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/multitrack/app/audio/EqBand;->freq:F

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/multitrack/app/audio/EqBand;->q:F

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move-object p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/multitrack/app/audio/EqBand;->copy(ILcom/multitrack/app/audio/EqType;FFFZ)Lcom/multitrack/app/audio/EqBand;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    return v0
.end method

.method public final component2()Lcom/multitrack/app/audio/EqType;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    return-object v0
.end method

.method public final component3()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->freq:F

    return v0
.end method

.method public final component4()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    return v0
.end method

.method public final component5()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->q:F

    return v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    return v0
.end method

.method public final copy(ILcom/multitrack/app/audio/EqType;FFFZ)Lcom/multitrack/app/audio/EqBand;
    .locals 8

    const-string v0, "type"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/audio/EqBand;

    move-object v1, v0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/audio/EqBand;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/audio/EqBand;

    iget v3, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    iget v4, v1, Lcom/multitrack/app/audio/EqBand;->id:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    iget-object v4, v1, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/audio/EqBand;->freq:F

    iget v4, v1, Lcom/multitrack/app/audio/EqBand;->freq:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    iget v4, v1, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/audio/EqBand;->q:F

    iget v4, v1, Lcom/multitrack/app/audio/EqBand;->q:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_6

    return v2

    :cond_6
    iget-boolean v3, p0, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    iget-boolean v1, v1, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getColor()J
    .locals 3

    .line 52
    invoke-static {}, Lcom/multitrack/app/audio/ProQKt;->getEQ_COLORS()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    invoke-static {}, Lcom/multitrack/app/audio/ProQKt;->getEQ_COLORS()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getEnabled()Z
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    return v0
.end method

.method public final getFreq()F
    .locals 1

    .line 47
    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->freq:F

    return v0
.end method

.method public final getGainDb()F
    .locals 1

    .line 48
    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    return v0
.end method

.method public final getId()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    return v0
.end method

.method public final getQ()F
    .locals 1

    .line 49
    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->q:F

    return v0
.end method

.method public final getType()Lcom/multitrack/app/audio/EqType;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    invoke-virtual {v2}, Lcom/multitrack/app/audio/EqType;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/EqBand;->freq:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/EqBand;->q:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/multitrack/app/audio/EqBand;->id:I

    iget-object v1, p0, Lcom/multitrack/app/audio/EqBand;->type:Lcom/multitrack/app/audio/EqType;

    iget v2, p0, Lcom/multitrack/app/audio/EqBand;->freq:F

    iget v3, p0, Lcom/multitrack/app/audio/EqBand;->gainDb:F

    iget v4, p0, Lcom/multitrack/app/audio/EqBand;->q:F

    iget-boolean v5, p0, Lcom/multitrack/app/audio/EqBand;->enabled:Z

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EqBand(id="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", type="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", freq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", gainDb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", q="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
