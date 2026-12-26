.class public final Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
.super Ljava/lang/Object;
.source "WallLattice.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0016\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0080\u0008\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\u0007\u0012\u0006\u0010\n\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u000bJ\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0007H\u00c6\u0003JO\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\u00072\u0008\u0008\u0002\u0010\n\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010 \u001a\u00020\u0003H\u00d6\u0001J\t\u0010!\u001a\u00020\"H\u00d6\u0001R\u0011\u0010\n\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\r\u00a8\u0006#"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
        "",
        "blocksPerRow",
        "",
        "blockRows",
        "cellSlots",
        "cellWidth",
        "",
        "cellHeight",
        "blockWidth",
        "blockHeight",
        "(IIIFFFF)V",
        "getBlockHeight",
        "()F",
        "getBlockRows",
        "()I",
        "getBlockWidth",
        "getBlocksPerRow",
        "getCellHeight",
        "getCellSlots",
        "getCellWidth",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
        "equals",
        "",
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
.field private final blockHeight:F

.field private final blockRows:I

.field private final blockWidth:F

.field private final blocksPerRow:I

.field private final cellHeight:F

.field private final cellSlots:I

.field private final cellWidth:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IIIFFFF)V
    .locals 0
    .param p1, "blocksPerRow"    # I
    .param p2, "blockRows"    # I
    .param p3, "cellSlots"    # I
    .param p4, "cellWidth"    # F
    .param p5, "cellHeight"    # F
    .param p6, "blockWidth"    # F
    .param p7, "blockHeight"    # F

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    .line 45
    iput p2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    .line 46
    iput p3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    .line 47
    iput p4, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    .line 48
    iput p5, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    .line 49
    iput p6, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    .line 50
    iput p7, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    .line 43
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIIFFFFILjava/lang/Object;)Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget p2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    :cond_1
    move p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    :cond_3
    move v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    :cond_4
    move v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    :cond_5
    move v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_6

    iget p7, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    :cond_6
    move v4, p7

    move-object p2, p0

    move p3, p1

    move p4, p9

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->copy(IIIFFFF)Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    return v0
.end method

.method public final component4()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    return v0
.end method

.method public final component5()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    return v0
.end method

.method public final component6()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    return v0
.end method

.method public final component7()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    return v0
.end method

.method public final copy(IIIFFFF)Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .locals 9

    new-instance v8, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    move-object v0, v8

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;-><init>(IIIFFFF)V

    return-object v8
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    iget v1, v1, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getBlockHeight()F
    .locals 1

    .line 50
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    return v0
.end method

.method public final getBlockRows()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    return v0
.end method

.method public final getBlockWidth()F
    .locals 1

    .line 49
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    return v0
.end method

.method public final getBlocksPerRow()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    return v0
.end method

.method public final getCellHeight()F
    .locals 1

    .line 48
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    return v0
.end method

.method public final getCellSlots()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    return v0
.end method

.method public final getCellWidth()F
    .locals 1

    .line 47
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blocksPerRow:I

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockRows:I

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellSlots:I

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellWidth:F

    iget v4, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->cellHeight:F

    iget v5, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockWidth:F

    iget v6, p0, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->blockHeight:F

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "LatticeGeometry(blocksPerRow="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", blockRows="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cellSlots="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cellWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cellHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", blockWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", blockHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
