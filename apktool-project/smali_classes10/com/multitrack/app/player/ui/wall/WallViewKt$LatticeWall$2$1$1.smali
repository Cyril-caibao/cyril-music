.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Pair<",
        "+",
        "Ljava/lang/Float;",
        "+",
        "Ljava/lang/Float;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0000\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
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
.field final synthetic $camera:Lcom/multitrack/app/player/ui/wall/WallCamera;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/ui/wall/WallCamera;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 169
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$1;->invoke()Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lkotlin/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method
