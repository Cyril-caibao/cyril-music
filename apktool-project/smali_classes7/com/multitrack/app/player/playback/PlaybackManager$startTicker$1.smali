.class final Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlaybackManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;->startTicker()V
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
    c = "com.multitrack.app.player.playback.PlaybackManager$startTicker$1"
    f = "PlaybackManager.kt"
    i = {}
    l = {
        0x1d5
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/playback/PlaybackManager;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/playback/PlaybackManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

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

    new-instance v0, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-direct {v0, v1, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 465
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;
    move-object/from16 v3, p1

    .local v3, "$result":Ljava/lang/Object;
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local v2    # "this":Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;
    .end local v3    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;
    move-object/from16 v3, p1

    .line 466
    .restart local v3    # "$result":Ljava/lang/Object;
    :cond_0
    :goto_0
    nop

    .line 469
    move-object v4, v2

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x1

    iput v5, v2, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->label:I

    const-wide/16 v5, 0x32

    invoke-static {v5, v6, v4}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_1

    .line 465
    return-object v0

    .line 470
    :cond_1
    :goto_1
    iget-object v4, v2, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v4}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getController$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Landroidx/media3/session/MediaController;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v5, v2, Lcom/multitrack/app/player/playback/PlaybackManager$startTicker$1;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    .local v4, "c":Landroidx/media3/session/MediaController;
    const/4 v6, 0x0

    .line 472
    .local v6, "$i$a$-let-PlaybackManager$startTicker$1$1":I
    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getAbStart$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-ltz v7, :cond_2

    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getAbEnd$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v7

    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getAbStart$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v11

    cmp-long v7, v7, v11

    if-lez v7, :cond_2

    .line 473
    invoke-virtual {v4}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v7

    .line 474
    .local v7, "pos":J
    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getAbEnd$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v11

    cmp-long v11, v7, v11

    if-ltz v11, :cond_2

    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getAbStart$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v11

    invoke-virtual {v4, v11, v12}, Landroidx/media3/session/MediaController;->seekTo(J)V

    .line 477
    .end local v7    # "pos":J
    :cond_2
    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getSleepAt$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v7

    cmp-long v7, v7, v9

    if-lez v7, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getSleepAt$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v11

    cmp-long v7, v7, v11

    if-ltz v7, :cond_3

    .line 478
    invoke-static {v5, v9, v10}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$setSleepAt$p(Lcom/multitrack/app/player/playback/PlaybackManager;J)V

    .line 479
    # 4.2.0：定时停止触发的暂停不抢播
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onInternalPause()V

    invoke-virtual {v4}, Landroidx/media3/session/MediaController;->pause()V

    .line 480
    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$get_state$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$get_state$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    invoke-interface {v8}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcom/multitrack/app/player/playback/PlaybackUi;

    const/16 v30, 0x2fff

    const/16 v31, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const-wide/16 v25, 0x0

    const-wide/16 v27, 0x0

    const/16 v29, 0x0

    invoke-static/range {v9 .. v31}, Lcom/multitrack/app/player/playback/PlaybackUi;->copy$default(Lcom/multitrack/app/player/playback/PlaybackUi;ZZJJIIJFZIJJJLjava/lang/String;ILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackUi;

    move-result-object v8

    invoke-interface {v7, v8}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 482
    :cond_3
    move-object v7, v4

    check-cast v7, Landroidx/media3/common/Player;

    invoke-static {v5, v7}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$publish(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;)V

    .line 483
    nop

    .line 470
    .end local v4    # "c":Landroidx/media3/session/MediaController;
    .end local v6    # "$i$a$-let-PlaybackManager$startTicker$1$1":I
    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
