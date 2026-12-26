.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;
.super Lkotlin/jvm/internal/Lambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt;->EditorMenuPanel(Ljava/lang/String;Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEditorScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,940:1\n139#2,12:941\n*S KotlinDebug\n*F\n+ 1 EditorScreen.kt\ncom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3\n*L\n903#1:941,12\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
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
.field final synthetic $entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/ui/MenuRow;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $menu:Ljava/lang/String;

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;Lcom/multitrack/app/ui/EditorState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/ui/MenuRow;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/multitrack/app/ui/EditorState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;->$entries:Ljava/util/List;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;->$menu:Ljava/lang/String;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 10

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;->$menu:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$1;-><init>(Ljava/lang/String;)V

    const v1, 0x48f2acde

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function3;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;->$entries:Ljava/util/List;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3;->$state:Lcom/multitrack/app/ui/EditorState;

    nop

    const/4 v4, 0x0

    nop

    sget-object v5, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$invoke$$inlined$items$default$1;

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/4 v6, 0x0

    nop

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    nop

    new-instance v8, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$invoke$$inlined$items$default$3;

    invoke-direct {v8, v5, v0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v8, Lkotlin/jvm/functions/Function1;

    new-instance v9, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$invoke$$inlined$items$default$4;

    invoke-direct {v9, v0, v1}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$3$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Lcom/multitrack/app/ui/EditorState;)V

    const v1, -0x25b7f321

    invoke-static {v1, v2, v9}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function4;

    const/4 v2, 0x0

    invoke-interface {v3, v7, v2, v8, v1}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    return-void
.end method
