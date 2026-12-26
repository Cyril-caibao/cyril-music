.class final Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "PlaylistsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->PlaylistsScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nPlaylistsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n+ 3 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,223:1\n139#2,12:224\n81#3:236\n107#3,2:237\n*S KotlinDebug\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2\n*L\n117#1:224,12\n137#1:236\n137#1:237,2\n*E\n"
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

.field final synthetic $exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exporting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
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

.field final synthetic $renameText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $renaming$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method constructor <init>(Landroidx/compose/runtime/State;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V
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
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$playlists$delegate:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$onPlayed:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$renameText$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$renaming$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method public static final synthetic access$invoke$lambda$7$lambda$6$lambda$1(Landroidx/compose/runtime/MutableState;)Z
    .locals 1

    invoke-static {p0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->invoke$lambda$7$lambda$6$lambda$1(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    return v0
.end method

.method public static final synthetic access$invoke$lambda$7$lambda$6$lambda$2(Landroidx/compose/runtime/MutableState;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->invoke$lambda$7$lambda$6$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method

.method private static final invoke$lambda$7$lambda$6$lambda$1(Landroidx/compose/runtime/MutableState;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static final invoke$lambda$7$lambda$6$lambda$2(Landroidx/compose/runtime/MutableState;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object v3, p0

    const/4 v4, 0x0

    invoke-interface {v3, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 21

    move-object/from16 v0, p0

    const-string v1, "$this$LazyColumn"

    move-object/from16 v8, p1

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$playlists$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    sget-object v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$1;->INSTANCE:Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$1;

    check-cast v2, Lkotlin/jvm/functions/Function1;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$onPlayed:Lkotlin/jvm/functions/Function0;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$renameText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$renaming$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v5, p1

    nop

    sget-object v6, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$1;

    check-cast v6, Lkotlin/jvm/functions/Function1;

    const/4 v7, 0x0

    nop

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    if-eqz v2, :cond_0

    new-instance v9, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$2;

    invoke-direct {v9, v2, v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v9, Lkotlin/jvm/functions/Function1;

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    :goto_0
    move-object/from16 v18, v2

    new-instance v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$3;

    invoke-direct {v2, v6, v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v2, Lkotlin/jvm/functions/Function1;

    move-object/from16 v19, v6

    new-instance v6, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$4;

    move/from16 v20, v7

    move-object v7, v9

    move-object v9, v6

    move v8, v10

    move-object v10, v1

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    invoke-direct/range {v9 .. v17}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V

    const v3, -0x25b7f321

    const/4 v4, 0x1

    invoke-static {v3, v4, v6}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    check-cast v3, Lkotlin/jvm/functions/Function4;

    invoke-interface {v5, v8, v7, v2, v3}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    iget-object v1, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->$playlists$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->INSTANCE:Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/ComposableSingletons$PlaylistsScreenKt;->getLambda-9$app_debug()Lkotlin/jvm/functions/Function3;

    move-result-object v5

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    :cond_1
    return-void
.end method
