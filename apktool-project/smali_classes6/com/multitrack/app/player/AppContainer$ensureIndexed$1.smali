.class final Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CyrilApp.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/AppContainer;->ensureIndexed(Z)V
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
    c = "com.multitrack.app.player.AppContainer$ensureIndexed$1"
    f = "CyrilApp.kt"
    i = {}
    l = {
        0x72,
        0x79
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/AppContainer;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance v0, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;

    iget-object v1, p0, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-direct {v0, v1, p2}, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;-><init>(Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 111
    iget v1, p0, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->label:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .local p1, "$result":Ljava/lang/Object;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p1

    check-cast v1, Lkotlin/Result;

    invoke-virtual {v1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    goto/16 :goto_3

    .end local v0    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    const/4 v3, 0x0

    .local v3, "$i$a$-runCatching-AppContainer$ensureIndexed$1$n$1":I
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v4, v3

    move-object v3, v1

    move-object v1, p1

    goto :goto_0

    .end local v1    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .end local v3    # "$i$a$-runCatching-AppContainer$ensureIndexed$1$n$1":I
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .restart local v1    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v3, v1, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    .line 112
    .local v3, "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    iget-object v4, v1, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-static {v4}, Lcom/multitrack/app/player/AppContainer;->access$get_scan$p(Lcom/multitrack/app/player/AppContainer;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-static {}, Lcom/cyril/app/CyrScanGate;->showProgress()Z

    move-result v3

    if-eqz v3, :cond_silent_scanui_404

    new-instance v12, Lcom/multitrack/app/player/ScanUi;

    const/16 v10, 0xc

    const/4 v11, 0x0

    const/4 v6, 0x1

    const-string v7, "\u6b63\u5728\u7d22\u5f15\u672c\u673a\u97f3\u4e50\u2026"

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lcom/multitrack/app/player/ScanUi;-><init>(ZLjava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_scanui_done_404

    :cond_silent_scanui_404
    new-instance v12, Lcom/multitrack/app/player/ScanUi;

    const/16 v10, 0xc

    const/4 v11, 0x0

    const/4 v6, 0x0

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lcom/multitrack/app/player/ScanUi;-><init>(ZLjava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :goto_scanui_done_404
    invoke-interface {v4, v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 113
    iget-object v4, v1, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    .end local v3    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v3, 0x0

    .line 114
    .local v3, "$i$a$-runCatching-AppContainer$ensureIndexed$1$n$1":I
    invoke-static {v4}, Lcom/multitrack/app/player/AppContainer;->access$getScanner(Lcom/multitrack/app/player/AppContainer;)Lcom/multitrack/app/player/data/MediaScanner;

    move-result-object v5

    new-instance v6, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1$n$1$1;

    invoke-direct {v6, v4}, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1$n$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;)V

    check-cast v6, Lkotlin/jvm/functions/Function1;

    iput v2, v1, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->label:I

    invoke-virtual {v5, v6, v1}, Lcom/multitrack/app/player/data/MediaScanner;->scan(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v4, v0, :cond_0

    .line 111
    return-object v0

    .line 114
    :cond_0
    move-object v13, v1

    move-object v1, p1

    move-object p1, v4

    move v4, v3

    move-object v3, v13

    .end local p1    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    .local v3, "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .local v4, "$i$a$-runCatching-AppContainer$ensureIndexed$1$n$1":I
    :goto_0
    :try_start_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .end local v4    # "$i$a$-runCatching-AppContainer$ensureIndexed$1$n$1":I
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    .line 113
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v13, v3

    move-object v3, p1

    move-object p1, v1

    move-object v1, v13

    goto :goto_1

    .end local v3    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .local v1, "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_1
    move-exception v3

    :goto_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v13, v1

    move-object v1, p1

    move-object p1, v3

    move-object v3, v13

    .line 115
    .end local p1    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    .restart local v3    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    :goto_2
    iget-object v4, v3, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v5

    if-nez v5, :cond_3

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 113
    nop

    invoke-static {}, Lcom/cyril/app/CyrScanGate;->markDone()V

    .line 119
    .local p1, "n":I
    iget-object v4, v3, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-static {v4}, Lcom/multitrack/app/player/AppContainer;->access$get_scan$p(Lcom/multitrack/app/player/AppContainer;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v11

    new-instance v12, Lcom/multitrack/app/player/ScanUi;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u7d22\u5f15 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u9996"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object v4, v12

    move v7, p1

    invoke-direct/range {v4 .. v10}, Lcom/multitrack/app/player/ScanUi;-><init>(ZLjava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v11, v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 120
    .end local p1    # "n":I
    # 4.2.0：主播放器已有队列时跳过恢复（避免 activate(autoPlay=false) 重新装载并暂停正在播放的歌）
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->isQueueLoaded()Z

    move-result p1

    if-eqz p1, :cond_cyr_restore_check

    # 已跳过恢复也标记 restored，避免下次回到播放页再次全量扫描
    iget-object p1, v3, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    const/4 v2, 0x1

    invoke-static {p1, v2}, Lcom/multitrack/app/player/AppContainer;->access$setRestored$p(Lcom/multitrack/app/player/AppContainer;Z)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_cyr_restore_check
    iget-object p1, v3, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-static {p1}, Lcom/multitrack/app/player/AppContainer;->access$getRestored$p(Lcom/multitrack/app/player/AppContainer;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 121
    iget-object p1, v3, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    move-object v4, v3

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x2

    iput v5, v3, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->label:I

    invoke-static {p1, v4}, Lcom/multitrack/app/player/AppContainer;->access$restoreLastPlayback-IoAF18A(Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_1

    .line 111
    return-object v0

    .line 121
    :cond_1
    move-object p1, v1

    move-object v0, v3

    .end local v1    # "$result":Ljava/lang/Object;
    .end local v3    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .restart local v0    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .local p1, "$result":Ljava/lang/Object;
    :goto_3
    nop

    .line 122
    iget-object v1, v0, Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-static {v1, v2}, Lcom/multitrack/app/player/AppContainer;->access$setRestored$p(Lcom/multitrack/app/player/AppContainer;Z)V

    move-object v1, p1

    move-object v3, v0

    .line 124
    .end local v0    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local v3    # "this":Lcom/multitrack/app/player/AppContainer$ensureIndexed$1;
    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 115
    :cond_3
    move-object p1, v5

    .local p1, "it":Ljava/lang/Throwable;
    const/4 v0, 0x0

    .line 116
    .local v0, "$i$a$-getOrElse-AppContainer$ensureIndexed$1$n$2":I
    invoke-static {v4}, Lcom/multitrack/app/player/AppContainer;->access$get_scan$p(Lcom/multitrack/app/player/AppContainer;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    new-instance v11, Lcom/multitrack/app/player/ScanUi;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u7d22\u5f15\u5931\u8d25\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0xc

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, v11

    invoke-direct/range {v4 .. v10}, Lcom/multitrack/app/player/ScanUi;-><init>(ZLjava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v2, v11}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 117
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
