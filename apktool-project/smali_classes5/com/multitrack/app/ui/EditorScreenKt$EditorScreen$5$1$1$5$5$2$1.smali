.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "target",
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
.field final synthetic $hState:Landroidx/compose/foundation/ScrollState;

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/ScrollState;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1;->$hState:Landroidx/compose/foundation/ScrollState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 6

    iget-object v0, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1$1;

    iget-object v2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1;->$hState:Landroidx/compose/foundation/ScrollState;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1, v3}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$1$5$5$2$1$1;-><init>(Landroidx/compose/foundation/ScrollState;ILkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
