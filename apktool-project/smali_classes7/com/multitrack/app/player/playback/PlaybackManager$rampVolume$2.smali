.class final Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlaybackManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;->rampVolume(Landroidx/media3/common/Player;FJ)V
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
    value = "SMAP\nPlaybackManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaybackManager.kt\ncom/multitrack/app/player/playback/PlaybackManager$rampVolume$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,632:1\n1#2:633\n*E\n"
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
    c = "com.multitrack.app.player.playback.PlaybackManager$rampVolume$2"
    f = "PlaybackManager.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x23a
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "steps",
        "i"
    }
    s = {
        "L$0",
        "I$0",
        "I$1"
    }
.end annotation


# instance fields
.field final synthetic $from:F

.field final synthetic $p:Landroidx/media3/common/Player;

.field final synthetic $songId:J

.field final synthetic $target:F

.field I$0:I

.field I$1:I

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/playback/PlaybackManager;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackManager;JLandroidx/media3/common/Player;FFLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/playback/PlaybackManager;",
            "J",
            "Landroidx/media3/common/Player;",
            "FF",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iput-wide p2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$songId:J

    iput-object p4, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$p:Landroidx/media3/common/Player;

    iput p5, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$from:F

    iput p6, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$target:F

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

    new-instance v8, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$songId:J

    iget-object v4, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$p:Landroidx/media3/common/Player;

    iget v5, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$from:F

    iget v6, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$target:F

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;JLandroidx/media3/common/Player;FFLkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 565
    iget v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;
    .local p1, "$result":Ljava/lang/Object;
    iget v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->I$1:I

    .local v2, "i":I
    iget v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->I$0:I

    .local v3, "steps":I
    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->L$0:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    .local v4, "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    .end local v1    # "this":Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;
    .end local v2    # "i":I
    .end local v3    # "steps":I
    .end local v4    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .restart local v1    # "this":Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 566
    .local v2, "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    const/16 v3, 0xc

    .line 567
    .restart local v3    # "steps":I
    const/4 v4, 0x1

    move v11, v4

    move-object v4, v2

    move v2, v11

    .line 568
    .local v2, "i":I
    .restart local v4    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :goto_0
    iget-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getAutoGainSongId$p(Lcom/multitrack/app/player/playback/PlaybackManager;)J

    move-result-wide v5

    iget-wide v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$songId:J

    cmp-long v5, v5, v7

    if-eqz v5, :cond_0

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 569
    :cond_0
    iget-object v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$p:Landroidx/media3/common/Player;

    iget v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$from:F

    iget v7, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->$target:F

    :try_start_0
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 633
    const/4 v8, 0x0

    .line 569
    .local v8, "$i$a$-runCatching-PlaybackManager$rampVolume$2$1":I
    sub-float/2addr v7, v6

    int-to-float v9, v2

    int-to-float v10, v3

    div-float/2addr v9, v10

    mul-float/2addr v7, v9

    add-float/2addr v6, v7

    invoke-interface {v5, v6}, Landroidx/media3/common/Player;->setVolume(F)V

    .end local v8    # "$i$a$-runCatching-PlaybackManager$rampVolume$2$1":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v5

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    :goto_1
    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->L$0:Ljava/lang/Object;

    iput v3, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->I$0:I

    iput v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->I$1:I

    const/4 v6, 0x1

    iput v6, v1, Lcom/multitrack/app/player/playback/PlaybackManager$rampVolume$2;->label:I

    const-wide/16 v6, 0x14

    invoke-static {v6, v7, v5}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_1

    .line 565
    return-object v0

    .line 567
    :cond_1
    :goto_2
    if-eq v2, v3, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 572
    .end local v2    # "i":I
    .end local v3    # "steps":I
    .end local v4    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :cond_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
