.class final Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Long;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "now",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $last:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic $vxNow:Lkotlin/jvm/internal/Ref$FloatRef;

.field final synthetic $vyNow:Lkotlin/jvm/internal/Ref$FloatRef;

.field final synthetic this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$LongRef;Lcom/multitrack/app/player/ui/wall/WallCamera;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$last:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vxNow:Lkotlin/jvm/internal/Ref$FloatRef;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vyNow:Lkotlin/jvm/internal/Ref$FloatRef;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;

    .line 476
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->invoke(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(J)V
    .locals 5
    .param p1, "now"    # J

    .line 477
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$last:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v0, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const v0, 0x3c888889

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$last:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v0, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 478
    .local v0, "dt":F
    :goto_0
    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$last:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide p1, v1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 479
    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vxNow:Lkotlin/jvm/internal/Ref$FloatRef;

    iget v3, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/wall/WallCamera;->access$setX(Lcom/multitrack/app/player/ui/wall/WallCamera;F)V

    .line 480
    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vyNow:Lkotlin/jvm/internal/Ref$FloatRef;

    iget v3, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/wall/WallCamera;->access$setY(Lcom/multitrack/app/player/ui/wall/WallCamera;F)V

    .line 481
    const-wide v1, 0x3f947ae147ae147bL    # 0.02

    float-to-double v3, v0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 482
    .local v1, "k":F
    iget-object v2, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vxNow:Lkotlin/jvm/internal/Ref$FloatRef;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vxNow:Lkotlin/jvm/internal/Ref$FloatRef;

    iget v3, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    mul-float/2addr v3, v1

    iput v3, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 483
    iget-object v2, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vyNow:Lkotlin/jvm/internal/Ref$FloatRef;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;->$vyNow:Lkotlin/jvm/internal/Ref$FloatRef;

    iget v3, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    mul-float/2addr v3, v1

    iput v3, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 484
    return-void
.end method
