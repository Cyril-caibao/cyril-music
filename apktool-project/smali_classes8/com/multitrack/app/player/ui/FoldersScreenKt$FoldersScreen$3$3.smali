.class final Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;
.super Lkotlin/jvm/internal/Lambda;
.source "FoldersScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/FoldersScreenKt;->FoldersScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nFoldersScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FoldersScreen.kt\ncom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,321:1\n139#2,12:322\n139#2,12:334\n*S KotlinDebug\n*F\n+ 1 FoldersScreen.kt\ncom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3\n*L\n186#1:322,12\n202#1:334,12\n*E\n"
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
.field final synthetic $children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $current:Lcom/multitrack/app/player/data/FolderEntity;

.field final synthetic $currentId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onEditTags:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onPlayed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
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

.field final synthetic $songs$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/data/FolderEntity;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$children:Ljava/util/List;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$currentId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$songs$delegate:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$current:Lcom/multitrack/app/player/data/FolderEntity;

    iput-object p9, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$onPlayed:Lkotlin/jvm/functions/Function0;

    iput-object p10, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$onEditTags:Lkotlin/jvm/functions/Function1;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 26

    move-object/from16 v0, p0

    const-string v1, "$this$LazyColumn"

    move-object/from16 v8, p1

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$children:Ljava/util/List;

    sget-object v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$1;->INSTANCE:Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$1;

    check-cast v2, Lkotlin/jvm/functions/Function1;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$currentId$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v4, p1

    nop

    sget-object v5, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$1;

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/4 v6, 0x0

    nop

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-eqz v2, :cond_0

    new-instance v10, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$2;

    invoke-direct {v10, v2, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v10, Lkotlin/jvm/functions/Function1;

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    :goto_0
    new-instance v11, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$3;

    invoke-direct {v11, v5, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v11, Lkotlin/jvm/functions/Function1;

    new-instance v12, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$4;

    invoke-direct {v12, v1, v3}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Landroidx/compose/runtime/MutableState;)V

    const v3, -0x25b7f321

    const/4 v13, 0x1

    invoke-static {v3, v13, v12}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v12

    check-cast v12, Lkotlin/jvm/functions/Function4;

    invoke-interface {v4, v7, v10, v11, v12}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    iget-object v1, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$songs$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$30(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    sget-object v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$3;->INSTANCE:Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$3;

    check-cast v2, Lkotlin/jvm/functions/Function1;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$current:Lcom/multitrack/app/player/data/FolderEntity;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$onPlayed:Lkotlin/jvm/functions/Function0;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$onEditTags:Lkotlin/jvm/functions/Function1;

    move-object/from16 v15, p1

    nop

    sget-object v14, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$5;->INSTANCE:Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$5;

    check-cast v14, Lkotlin/jvm/functions/Function1;

    const/16 v23, 0x0

    nop

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-eqz v2, :cond_1

    new-instance v3, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$6;

    invoke-direct {v3, v2, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$6;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v3, Lkotlin/jvm/functions/Function1;

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    new-instance v13, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$7;

    invoke-direct {v13, v14, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$7;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v13, Lkotlin/jvm/functions/Function1;

    move-object/from16 v24, v2

    new-instance v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;

    move-object/from16 v25, v14

    move-object v14, v2

    move-object v8, v15

    move-object v15, v1

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v10

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    invoke-direct/range {v14 .. v22}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3$invoke$$inlined$items$default$8;-><init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/data/FolderEntity;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    const/4 v4, 0x1

    const v5, -0x25b7f321

    invoke-static {v5, v4, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function4;

    invoke-interface {v8, v9, v3, v13, v2}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    iget-object v1, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$3$3;->$songs$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$30(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$FoldersScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$FoldersScreenKt;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$FoldersScreenKt;->getLambda-6$app_debug()Lkotlin/jvm/functions/Function3;

    move-result-object v5

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    :cond_2
    return-void
.end method
