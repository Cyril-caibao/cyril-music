.class final Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerApp.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerApp.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerApp.kt\ncom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2\n+ 2 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,288:1\n37#2,2:289\n*S KotlinDebug\n*F\n+ 1 PlayerApp.kt\ncom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2\n*L\n112#1:289,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.multitrack.app.player.ui.PlayerAppKt$PlayerApp$1$2"
    f = "PlayerApp.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $launcher:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/multitrack/app/player/AppContainer;Landroidx/activity/compose/ManagedActivityResultLauncher;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$launcher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$launcher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;-><init>(Landroid/content/Context;Lcom/multitrack/app/player/AppContainer;Landroidx/activity/compose/ManagedActivityResultLauncher;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$context:Landroid/content/Context;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/PlayerAppKt;->hasAudioPermission(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v5, 0x0

    invoke-static {v1, v4, v3, v5}, Lcom/multitrack/app/player/AppContainer;->ensureIndexed$default(Lcom/multitrack/app/player/AppContainer;ZILjava/lang/Object;)V

    iget-object v1, v0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$context:Landroid/content/Context;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/PlayerAppKt;->hasNotificationPermission(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$launcher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    new-array v3, v3, [Ljava/lang/String;

    aput-object v2, v3, v4

    invoke-virtual {v1, v3}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array v1, v3, [Ljava/lang/String;

    invoke-static {}, Lcom/multitrack/app/player/CyrilAppKt;->audioPermission()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v4

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x21

    if-lt v3, v5, :cond_1

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v2, v0, Lcom/multitrack/app/player/ui/PlayerAppKt$PlayerApp$1$2;->$launcher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    const/4 v5, 0x0

    move-object v6, v3

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v6, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
