.class final Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;
.super Lkotlin/jvm/internal/Lambda;
.source "AddToPlaylistDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2;->invoke(Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nAddToPlaylistDialog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddToPlaylistDialog.kt\ncom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,185:1\n139#2,12:186\n*S KotlinDebug\n*F\n+ 1 AddToPlaylistDialog.kt\ncom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5\n*L\n163#1:186,12\n*E\n"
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
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $onDismiss:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playlists$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/State;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;>;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$playlists$delegate:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$songs:Ljava/util/List;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$onDismiss:Lkotlin/jvm/functions/Function0;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$context:Landroid/content/Context;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "$this$LazyColumn"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$playlists$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt;->access$AddToPlaylistDialog$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    sget-object v3, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$1;->INSTANCE:Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$1;

    move-object v10, v3

    check-cast v10, Lkotlin/jvm/functions/Function1;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$songs:Ljava/util/List;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$onDismiss:Lkotlin/jvm/functions/Function0;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5;->$context:Landroid/content/Context;

    move-object/from16 v11, p1

    nop

    sget-object v3, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$1;

    move-object v12, v3

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x0

    nop

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v14

    if-eqz v10, :cond_0

    new-instance v3, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$2;

    invoke-direct {v3, v10, v1}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v3, Lkotlin/jvm/functions/Function1;

    move-object v15, v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    move-object v15, v3

    :goto_0
    new-instance v3, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$3;

    invoke-direct {v3, v12, v1}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function1;

    new-instance v3, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$4;

    move-object/from16 v16, v3

    move-object v0, v4

    move-object v4, v1

    invoke-direct/range {v3 .. v9}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$2$1$5$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroid/content/Context;)V

    const v3, -0x25b7f321

    const/4 v4, 0x1

    move-object/from16 v5, v16

    invoke-static {v3, v4, v5}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    check-cast v3, Lkotlin/jvm/functions/Function4;

    invoke-interface {v11, v14, v15, v0, v3}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    return-void
.end method
