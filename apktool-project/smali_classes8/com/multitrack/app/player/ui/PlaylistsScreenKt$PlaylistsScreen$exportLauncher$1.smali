.class final Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;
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
        "Landroid/net/Uri;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "uri",
        "Landroid/net/Uri;",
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

.field final synthetic $exporting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Landroid/content/Context;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$context:Landroid/content/Context;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->invoke(Landroid/net/Uri;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroid/net/Uri;)V
    .locals 10

    iget-object v0, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$8(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/data/PlaylistEntity;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$9(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    iget-object v8, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v9, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$context:Landroid/content/Context;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v7, 0x0

    move-object v1, v9

    move-object v3, v0

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/PlaylistEntity;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object v6, v9

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v8

    move-object v8, v1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method
