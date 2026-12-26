.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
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
.field final synthetic $dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $isDragged:Z


# direct methods
.method constructor <init>(ZLandroidx/compose/runtime/MutableFloatState;)V
    .locals 1

    iput-boolean p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;->$isDragged:Z

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 1

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;->$isDragged:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$4$5$2$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$32(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    return-void
.end method
