.class final Lcom/multitrack/app/ui/Plot;
.super Ljava/lang/Object;
.source "EqEditor.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0082\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001J\u000e\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0003J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\u000e\u0010\u0017\u001a\u00020\u00032\u0006\u0010\u0018\u001a\u00020\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\u000e\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u0003J\u000e\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u001e\u001a\u00020\u0003R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/multitrack/app/ui/Plot;",
        "",
        "left",
        "",
        "top",
        "w",
        "h",
        "(FFFF)V",
        "getH",
        "()F",
        "getLeft",
        "getTop",
        "getW",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "dbAt",
        "y",
        "equals",
        "",
        "other",
        "freqAt",
        "x",
        "hashCode",
        "",
        "toString",
        "",
        "freq",
        "db",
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


# instance fields
.field private final h:F

.field private final left:F

.field private final top:F

.field private final w:F


# direct methods
.method public constructor <init>(FFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/ui/Plot;->left:F

    iput p2, p0, Lcom/multitrack/app/ui/Plot;->top:F

    iput p3, p0, Lcom/multitrack/app/ui/Plot;->w:F

    iput p4, p0, Lcom/multitrack/app/ui/Plot;->h:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/ui/Plot;FFFFILjava/lang/Object;)Lcom/multitrack/app/ui/Plot;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/multitrack/app/ui/Plot;->left:F

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/multitrack/app/ui/Plot;->top:F

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/multitrack/app/ui/Plot;->w:F

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/multitrack/app/ui/Plot;->h:F

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/ui/Plot;->copy(FFFF)Lcom/multitrack/app/ui/Plot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->left:F

    return v0
.end method

.method public final component2()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->top:F

    return v0
.end method

.method public final component3()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->w:F

    return v0
.end method

.method public final component4()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->h:F

    return v0
.end method

.method public final copy(FFFF)Lcom/multitrack/app/ui/Plot;
    .locals 1

    new-instance v0, Lcom/multitrack/app/ui/Plot;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/multitrack/app/ui/Plot;-><init>(FFFF)V

    return-object v0
.end method

.method public final dbAt(F)F
    .locals 2

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->top:F

    sub-float v0, p1, v0

    iget v1, p0, Lcom/multitrack/app/ui/Plot;->h:F

    div-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v1, v0

    const/4 v0, 0x2

    int-to-float v0, v0

    mul-float/2addr v1, v0

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v1, v0

    return v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/ui/Plot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/ui/Plot;

    iget v3, p0, Lcom/multitrack/app/ui/Plot;->left:F

    iget v4, v1, Lcom/multitrack/app/ui/Plot;->left:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/ui/Plot;->top:F

    iget v4, v1, Lcom/multitrack/app/ui/Plot;->top:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/ui/Plot;->w:F

    iget v4, v1, Lcom/multitrack/app/ui/Plot;->w:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/ui/Plot;->h:F

    iget v1, v1, Lcom/multitrack/app/ui/Plot;->h:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final freqAt(F)F
    .locals 3

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->left:F

    sub-float v0, p1, v0

    iget v1, p0, Lcom/multitrack/app/ui/Plot;->w:F

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    invoke-static {v0}, Lcom/multitrack/app/ui/EqEditorKt;->access$fracToFreq(F)F

    move-result v0

    return v0
.end method

.method public final getH()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->h:F

    return v0
.end method

.method public final getLeft()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->left:F

    return v0
.end method

.method public final getTop()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->top:F

    return v0
.end method

.method public final getW()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->w:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->left:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/ui/Plot;->top:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/ui/Plot;->w:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/ui/Plot;->h:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->left:F

    iget v1, p0, Lcom/multitrack/app/ui/Plot;->top:F

    iget v2, p0, Lcom/multitrack/app/ui/Plot;->w:F

    iget v3, p0, Lcom/multitrack/app/ui/Plot;->h:F

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Plot(left="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", top="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", w="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", h="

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

.method public final x(F)F
    .locals 3

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->left:F

    invoke-static {p1}, Lcom/multitrack/app/ui/EqEditorKt;->access$freqToFrac(F)F

    move-result v1

    iget v2, p0, Lcom/multitrack/app/ui/Plot;->w:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public final y(F)F
    .locals 3

    iget v0, p0, Lcom/multitrack/app/ui/Plot;->top:F

    const/high16 v1, 0x41a00000    # 20.0f

    div-float v1, p1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float/2addr v2, v1

    iget v1, p0, Lcom/multitrack/app/ui/Plot;->h:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    return v0
.end method
