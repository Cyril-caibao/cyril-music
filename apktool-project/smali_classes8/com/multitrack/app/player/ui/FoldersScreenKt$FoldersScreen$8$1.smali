.class final Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FoldersScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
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
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $newAsk$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $newName$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $selecting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$newAsk$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$newName$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    iget-object v0, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$newAsk$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$16(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$newName$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$18(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v8, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1$1;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v7, 0x0

    move-object v2, v8

    move-object v4, v0

    invoke-direct/range {v2 .. v7}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$8$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;Ljava/lang/String;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v8

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, v1

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method
