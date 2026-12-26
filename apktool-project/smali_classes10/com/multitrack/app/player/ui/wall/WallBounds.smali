.class public final Lcom/multitrack/app/player/ui/wall/WallBounds;
.super Ljava/lang/Object;
.source "WallLattice.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0080\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\u000e\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0019J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/wall/WallBounds;",
        "",
        "left",
        "",
        "top",
        "right",
        "bottom",
        "(FFFF)V",
        "getBottom",
        "()F",
        "getLeft",
        "getRight",
        "getTop",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "intersects",
        "rect",
        "Lcom/multitrack/app/player/ui/wall/WallRect;",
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
.field private final bottom:F

.field private final left:F

.field private final right:F

.field private final top:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 0
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    iput p2, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    iput p3, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    iput p4, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/ui/wall/WallBounds;FFFFILjava/lang/Object;)Lcom/multitrack/app/player/ui/wall/WallBounds;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/player/ui/wall/WallBounds;->copy(FFFF)Lcom/multitrack/app/player/ui/wall/WallBounds;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    return v0
.end method

.method public final component2()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    return v0
.end method

.method public final component3()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    return v0
.end method

.method public final component4()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    return v0
.end method

.method public final copy(FFFF)Lcom/multitrack/app/player/ui/wall/WallBounds;
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallBounds;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/multitrack/app/player/ui/wall/WallBounds;-><init>(FFFF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/ui/wall/WallBounds;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/ui/wall/WallBounds;

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    iget v1, v1, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getBottom()F
    .locals 1

    .line 35
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    return v0
.end method

.method public final getLeft()F
    .locals 1

    .line 35
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    return v0
.end method

.method public final getRight()F
    .locals 1

    .line 35
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    return v0
.end method

.method public final getTop()F
    .locals 1

    .line 35
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final intersects(Lcom/multitrack/app/player/ui/wall/WallRect;)Z
    .locals 2
    .param p1, "rect"    # Lcom/multitrack/app/player/ui/wall/WallRect;

    const-string v0, "rect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallRect;->getX()F

    move-result v0

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallRect;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallRect;->getWidth()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallRect;->getY()F

    move-result v0

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallRect;->getY()F

    move-result v0

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/WallRect;->getHeight()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->left:F

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->top:F

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->right:F

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallBounds;->bottom:F

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "WallBounds(left="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", top="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", right="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bottom="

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
