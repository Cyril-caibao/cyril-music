.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$6$4;
.super Lkotlin/jvm/internal/Lambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWallView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$6$4\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,953:1\n174#2:954\n174#2:955\n*S KotlinDebug\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$6$4\n*L\n341#1:954\n342#1:955\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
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

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$6$4;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 340
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$6$4;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 2
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 341
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$6$4;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getX()F

    move-result v0

    .local v0, "$this$dp$iv":F
    const/4 v1, 0x0

    .line 954
    .local v1, "$i$f$getDp":I
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 341
    .end local v0    # "$this$dp$iv":F
    .end local v1    # "$i$f$getDp":I
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v0

    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 342
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$6$4;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getY()F

    move-result v0

    .restart local v0    # "$this$dp$iv":F
    const/4 v1, 0x0

    .line 955
    .restart local v1    # "$i$f$getDp":I
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 342
    .end local v0    # "$this$dp$iv":F
    .end local v1    # "$i$f$getDp":I
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v0

    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 343
    return-void
.end method
