.class public final Lcom/multitrack/app/player/ui/wall/WallInstance;
.super Ljava/lang/Object;
.source "WallLattice.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0008\u0008\u0080\u0008\u0018\u00002\u00020\u0001BM\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\n\u0012\u0006\u0010\u000c\u001a\u00020\n\u0012\u0006\u0010\r\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000eJ\t\u0010#\u001a\u00020\u0003H\u00c6\u0003J\t\u0010$\u001a\u00020\u0005H\u00c6\u0003J\t\u0010%\u001a\u00020\u0005H\u00c6\u0003J\t\u0010&\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\'\u001a\u00020\u0005H\u00c6\u0003J\t\u0010(\u001a\u00020\nH\u00c6\u0003J\t\u0010)\u001a\u00020\nH\u00c6\u0003J\t\u0010*\u001a\u00020\nH\u00c6\u0003J\t\u0010+\u001a\u00020\nH\u00c6\u0003J\u0016\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\n2\u0006\u0010/\u001a\u00020\nJc\u00100\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\n2\u0008\u0008\u0002\u0010\r\u001a\u00020\nH\u00c6\u0001J\u0013\u00101\u001a\u00020-2\u0008\u00102\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00103\u001a\u00020\u0005H\u00d6\u0001J\t\u00104\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0011\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0014\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0013R\u0011\u0010\r\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0013R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0010R\u0011\u0010\u001a\u001a\u00020\u001b8F\u00a2\u0006\u0006\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0010R\u0011\u0010\u000c\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0013R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u0013\u00a8\u00065"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/wall/WallInstance;",
        "",
        "instanceId",
        "",
        "queueIndex",
        "",
        "cellSlot",
        "repeatX",
        "repeatY",
        "x",
        "",
        "y",
        "width",
        "height",
        "(Ljava/lang/String;IIIIFFFF)V",
        "getCellSlot",
        "()I",
        "centerX",
        "getCenterX",
        "()F",
        "centerY",
        "getCenterY",
        "getHeight",
        "getInstanceId",
        "()Ljava/lang/String;",
        "getQueueIndex",
        "rect",
        "Lcom/multitrack/app/player/ui/wall/WallRect;",
        "getRect",
        "()Lcom/multitrack/app/player/ui/wall/WallRect;",
        "getRepeatX",
        "getRepeatY",
        "getWidth",
        "getX",
        "getY",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "contains",
        "",
        "px",
        "py",
        "copy",
        "equals",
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
.field private final cellSlot:I

.field private final height:F

.field private final instanceId:Ljava/lang/String;

.field private final queueIndex:I

.field private final repeatX:I

.field private final repeatY:I

.field private final width:F

.field private final x:F

.field private final y:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIIFFFF)V
    .locals 1
    .param p1, "instanceId"    # Ljava/lang/String;
    .param p2, "queueIndex"    # I
    .param p3, "cellSlot"    # I
    .param p4, "repeatX"    # I
    .param p5, "repeatY"    # I
    .param p6, "x"    # F
    .param p7, "y"    # F
    .param p8, "width"    # F
    .param p9, "height"    # F

    const-string v0, "instanceId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    .line 56
    iput p2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    .line 57
    iput p3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    .line 58
    iput p4, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    .line 59
    iput p5, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    .line 60
    iput p6, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    .line 61
    iput p7, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    .line 62
    iput p8, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    .line 63
    iput p9, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    .line 54
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/ui/wall/WallInstance;Ljava/lang/String;IIIIFFFFILjava/lang/Object;)Lcom/multitrack/app/player/ui/wall/WallInstance;
    .locals 10

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    goto :goto_2

    :cond_2
    move v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    goto :goto_3

    :cond_3
    move v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    goto :goto_4

    :cond_4
    move v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_8

    iget v1, v0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    goto :goto_8

    :cond_8
    move/from16 v1, p9

    :goto_8
    move-object p1, v2

    move p2, v3

    move p3, v4

    move p4, v5

    move p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/multitrack/app/player/ui/wall/WallInstance;->copy(Ljava/lang/String;IIIIFFFF)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    return v0
.end method

.method public final component6()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    return v0
.end method

.method public final component7()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    return v0
.end method

.method public final component8()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    return v0
.end method

.method public final component9()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    return v0
.end method

.method public final contains(FF)Z
    .locals 2
    .param p1, "px"    # F
    .param p2, "py"    # F

    .line 69
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    add-float/2addr v0, v1

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    add-float/2addr v0, v1

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final copy(Ljava/lang/String;IIIIFFFF)Lcom/multitrack/app/player/ui/wall/WallInstance;
    .locals 12

    const-string v0, "instanceId"

    move-object v11, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v1 .. v10}, Lcom/multitrack/app/player/ui/wall/WallInstance;-><init>(Ljava/lang/String;IIIIFFFF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/ui/wall/WallInstance;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/ui/wall/WallInstance;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_9

    return v2

    :cond_9
    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    iget v1, v1, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final getCellSlot()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    return v0
.end method

.method public final getCenterX()F
    .locals 3

    .line 66
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public final getCenterY()F
    .locals 3

    .line 67
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public final getHeight()F
    .locals 1

    .line 63
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    return v0
.end method

.method public final getInstanceId()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    return-object v0
.end method

.method public final getQueueIndex()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    return v0
.end method

.method public final getRect()Lcom/multitrack/app/player/ui/wall/WallRect;
    .locals 5

    .line 65
    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallRect;

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    iget v4, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/multitrack/app/player/ui/wall/WallRect;-><init>(FFFF)V

    return-object v0
.end method

.method public final getRepeatX()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    return v0
.end method

.method public final getRepeatY()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    return v0
.end method

.method public final getWidth()F
    .locals 1

    .line 62
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    return v0
.end method

.method public final getX()F
    .locals 1

    .line 60
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    return v0
.end method

.method public final getY()F
    .locals 1

    .line 61
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 11

    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->instanceId:Ljava/lang/String;

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->queueIndex:I

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->cellSlot:I

    iget v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatX:I

    iget v4, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->repeatY:I

    iget v5, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->x:F

    iget v6, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->y:F

    iget v7, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->width:F

    iget v8, p0, Lcom/multitrack/app/player/ui/wall/WallInstance;->height:F

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "WallInstance(instanceId="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ", queueIndex="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cellSlot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", repeatX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", repeatY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
