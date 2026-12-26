.class final Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlaybackManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;->apply(Landroidx/media3/session/MediaController;Lcom/multitrack/app/player/playback/PlaybackManager$Pending;)V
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
    value = "SMAP\nPlaybackManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaybackManager.kt\ncom/multitrack/app/player/playback/PlaybackManager$apply$3\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,632:1\n288#2:633\n289#2:635\n1#3:634\n*S KotlinDebug\n*F\n+ 1 PlaybackManager.kt\ncom/multitrack/app/player/playback/PlaybackManager$apply$3\n*L\n451#1:633\n451#1:635\n*E\n"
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
    c = "com.multitrack.app.player.playback.PlaybackManager$apply$3"
    f = "PlaybackManager.kt"
    i = {
        0x0
    }
    l = {
        0x1bf
    }
    m = "invokeSuspend"
    n = {
        "$this$launch"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $targetId:J

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/playback/PlaybackManager;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/playback/PlaybackManager;JLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/playback/PlaybackManager;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iput-wide p2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->$targetId:J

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

    new-instance v0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->$targetId:J

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;-><init>(Lcom/multitrack/app/player/playback/PlaybackManager;JLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 446
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->label:I

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v4, v0, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->L$0:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    .local v4, "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v4

    move-object v4, v2

    move-object v2, v0

    goto :goto_0

    .end local v0    # "this":Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v4    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;
    move-object/from16 v4, p1

    .local v4, "$result":Ljava/lang/Object;
    iget-object v5, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    .line 447
    .local v5, "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v5, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->L$0:Ljava/lang/Object;

    iput v3, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->label:I

    const-wide/16 v7, 0x96

    invoke-static {v7, v8, v6}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_0

    .line 446
    return-object v0

    .line 448
    :cond_0
    :goto_0
    iget-object v0, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v0}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$getController$p(Lcom/multitrack/app/player/playback/PlaybackManager;)Landroidx/media3/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_1

    .end local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .restart local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :cond_1
    move-object v6, v0

    .line 449
    .local v6, "c":Landroidx/media3/session/MediaController;
    invoke-virtual {v6}, Landroidx/media3/session/MediaController;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v0, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 450
    .local v0, "real":Ljava/lang/Long;
    :goto_1
    iget-wide v8, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->$targetId:J

    if-nez v0, :cond_3

    goto :goto_2

    .end local v0    # "real":Ljava/lang/Long;
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    cmp-long v0, v10, v8

    if-nez v0, :cond_4

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 451
    :cond_4
    :goto_2
    invoke-virtual {v6}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v0

    const/4 v8, 0x0

    invoke-static {v8, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    iget-wide v9, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->$targetId:J

    const/4 v11, 0x0

    .line 633
    .local v11, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v0, v13

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .local v0, "it":I
    const/4 v14, 0x0

    .line 452
    .local v14, "$i$a$-firstOrNull-PlaybackManager$apply$3$idx$1":I
    :try_start_0
    sget-object v15, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 634
    const/4 v15, 0x0

    .line 452
    .local v15, "$i$a$-runCatching-PlaybackManager$apply$3$idx$1$1":I
    invoke-virtual {v6, v0}, Landroidx/media3/session/MediaController;->getMediaItemAt(I)Landroidx/media3/common/MediaItem;

    move-result-object v3

    iget-object v3, v3, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    const-string v7, "mediaId"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_4

    .end local v0    # "it":I
    :cond_5
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v0, v16, v9

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_5

    :cond_6
    :goto_4
    move v0, v8

    .end local v15    # "$i$a$-runCatching-PlaybackManager$apply$3$idx$1$1":I
    :goto_5
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_6
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    move-object v0, v3

    :cond_7
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 633
    .end local v14    # "$i$a$-firstOrNull-PlaybackManager$apply$3$idx$1":I
    if-eqz v0, :cond_8

    move-object v7, v13

    goto :goto_7

    :cond_8
    const/4 v3, 0x1

    goto :goto_3

    .line 635
    .end local v13    # "element$iv":Ljava/lang/Object;
    :cond_9
    const/4 v7, 0x0

    .line 451
    .end local v11    # "$i$f$firstOrNull":I
    :goto_7
    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v3, v0

    .line 454
    .local v3, "idx":I
    nop

    .end local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 634
    const/4 v0, 0x0

    .line 454
    .local v0, "$i$a$-runCatching-PlaybackManager$apply$3$1":I
    invoke-virtual {v6, v3}, Landroidx/media3/session/MediaController;->seekToDefaultPosition(I)V

    .end local v0    # "$i$a$-runCatching-PlaybackManager$apply$3$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    :goto_8
    iget-object v0, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$setExpectedIndex$p(Lcom/multitrack/app/player/playback/PlaybackManager;Ljava/lang/Integer;)V

    .line 456
    iget-object v0, v2, Lcom/multitrack/app/player/playback/PlaybackManager$apply$3;->this$0:Lcom/multitrack/app/player/playback/PlaybackManager;

    move-object v5, v6

    check-cast v5, Landroidx/media3/common/Player;

    invoke-static {v0, v5}, Lcom/multitrack/app/player/playback/PlaybackManager;->access$publish(Lcom/multitrack/app/player/playback/PlaybackManager;Landroidx/media3/common/Player;)V

    .line 457
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 453
    .end local v3    # "idx":I
    .end local v6    # "c":Landroidx/media3/session/MediaController;
    :cond_a
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
