.class final Lcom/multitrack/app/ui/BarsKt$EqWindow$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Bars.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/BarsKt;->EqWindow(Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/unit/Dp;",
        "Landroidx/compose/ui/unit/Dp;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0005\u0010\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "w",
        "Landroidx/compose/ui/unit/Dp;",
        "h",
        "invoke-YgX7TsA",
        "(FF)V"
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
.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/BarsKt$EqWindow$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/unit/Dp;

    invoke-virtual {v0}, Landroidx/compose/ui/unit/Dp;->unbox-impl()F

    move-result v0

    move-object v1, p2

    check-cast v1, Landroidx/compose/ui/unit/Dp;

    invoke-virtual {v1}, Landroidx/compose/ui/unit/Dp;->unbox-impl()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/ui/BarsKt$EqWindow$1;->invoke-YgX7TsA(FF)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-YgX7TsA(FF)V
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$EqWindow$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0, p1}, Lcom/multitrack/app/ui/EditorState;->setEqWinW(F)V

    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$EqWindow$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0, p2}, Lcom/multitrack/app/ui/EditorState;->setEqWinH(F)V

    return-void
.end method
