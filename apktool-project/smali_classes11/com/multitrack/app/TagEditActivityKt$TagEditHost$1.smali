.class final Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TagEditActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/TagEditActivityKt;->TagEditHost(Lcom/multitrack/app/player/AppContainer;Landroid/net/Uri;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nTagEditActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TagEditActivity.kt\ncom/multitrack/app/TagEditActivityKt$TagEditHost$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,122:1\n1#2:123\n*E\n"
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
    c = "com.multitrack.app.TagEditActivityKt$TagEditHost$1"
    f = "TagEditActivity.kt"
    i = {}
    l = {
        0x61
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $error$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $incoming:Landroid/net/Uri;

.field final synthetic $perm:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $song$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/net/Uri;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Landroid/content/Context;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$incoming:Landroid/net/Uri;

    iput-object p2, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$perm:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p4, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$song$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v8, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;

    iget-object v1, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$incoming:Landroid/net/Uri;

    iget-object v2, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$perm:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v4, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$song$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;-><init>(Landroid/net/Uri;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 88
    iget v1, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->label:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;
    .local p1, "$result":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "$i$a$-runCatching-TagEditActivityKt$TagEditHost$1$s$1":I
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v3, v1

    move-object v1, v0

    move-object v0, p1

    goto :goto_1

    .line 97
    .end local v1    # "$i$a$-runCatching-TagEditActivityKt$TagEditHost$1$s$1":I
    :catchall_0
    move-exception v1

    goto/16 :goto_2

    .line 88
    .end local v0    # "this":Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v3, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    .line 89
    .local v3, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v4, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$incoming:Landroid/net/Uri;

    if-eqz v4, :cond_6

    iget-object v4, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$song$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost$lambda$1(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/data/SongEntity;

    move-result-object v4

    if-eqz v4, :cond_0

    goto/16 :goto_6

    .line 90
    :cond_0
    iget-object v4, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$context:Landroid/content/Context;

    invoke-static {}, Lcom/multitrack/app/player/CyrilAppKt;->audioPermission()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_1

    move v4, v5

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 92
    .local v4, "granted":Z
    :goto_0
    if-nez v4, :cond_2

    .line 93
    .end local v3    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local v4    # "granted":Z
    iget-object v0, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$perm:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-static {}, Lcom/multitrack/app/player/CyrilAppKt;->audioPermission()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 94
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 96
    .restart local v3    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :cond_2
    iget-object v4, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4, v2}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 97
    iget-object v4, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v6, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$incoming:Landroid/net/Uri;

    .end local v3    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 123
    const/4 v3, 0x0

    .line 97
    .local v3, "$i$a$-runCatching-TagEditActivityKt$TagEditHost$1$s$1":I
    iput v5, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->label:I

    invoke-virtual {v4, v6, v1}, Lcom/multitrack/app/player/AppContainer;->resolveExternal(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ne v4, v0, :cond_3

    .line 88
    return-object v0

    .line 97
    :cond_3
    move-object v0, p1

    move-object p1, v4

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_1
    :try_start_2
    check-cast p1, Lcom/multitrack/app/player/data/SongEntity;

    .end local v3    # "$i$a$-runCatching-TagEditActivityKt$TagEditHost$1$s$1":I
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v7, v1

    move-object v1, p1

    move-object p1, v0

    move-object v0, v7

    goto :goto_2

    .end local v0    # "$result":Ljava/lang/Object;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_2
    move-exception v0

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    .end local v1    # "this":Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;
    .local v0, "this":Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;
    :goto_2
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v7, v0

    move-object v0, p1

    move-object p1, v1

    move-object v1, v7

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    .restart local v1    # "this":Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;
    :goto_3
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    move-object v2, p1

    :goto_4
    move-object p1, v2

    check-cast p1, Lcom/multitrack/app/player/data/SongEntity;

    .line 98
    .local p1, "s":Lcom/multitrack/app/player/data/SongEntity;
    if-nez p1, :cond_5

    iget-object v2, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    const-string v3, "\u65e0\u6cd5\u8bc6\u522b\u8fd9\u4e2a\u6587\u4ef6\uff1a\u5b83\u4e0d\u5728\u7cfb\u7edf\u97f3\u4e50\u5e93\u91cc\uff0c\u6216\u683c\u5f0f\u4e0d\u53d7\u652f\u6301"

    invoke-static {v2, v3}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto :goto_5

    .line 99
    :cond_5
    iget-object v2, v1, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$1;->$song$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2, p1}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost$lambda$2(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/SongEntity;)V

    .line 100
    .end local p1    # "s":Lcom/multitrack/app/player/data/SongEntity;
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 89
    .end local v0    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    :cond_6
    :goto_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
