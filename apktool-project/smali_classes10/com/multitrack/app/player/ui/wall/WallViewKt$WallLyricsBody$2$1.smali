.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt;->WallLyricsBody(Ljava/util/List;JLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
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
    c = "com.multitrack.app.player.ui.wall.WallViewKt$WallLyricsBody$2$1"
    f = "WallView.kt"
    i = {}
    l = {
        0x303,
        0x304
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $current:I

.field final synthetic $listState:Landroidx/compose/foundation/lazy/LazyListState;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ILandroidx/compose/foundation/lazy/LazyListState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/foundation/lazy/LazyListState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$current:I

    iput-object p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$listState:Landroidx/compose/foundation/lazy/LazyListState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$current:I

    iget-object v2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$listState:Landroidx/compose/foundation/lazy/LazyListState;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;-><init>(ILandroidx/compose/foundation/lazy/LazyListState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 766
    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .local p1, "$result":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .end local v1    # "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object v0, p0

    .restart local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    const/4 v1, 0x0

    .restart local v1    # "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 770
    .end local v1    # "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    :catchall_0
    move-exception v1

    goto/16 :goto_3

    .line 766
    .end local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 767
    .local v2, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget v3, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$current:I

    if-gez v3, :cond_0

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 768
    :cond_0
    iget v3, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$current:I

    const/4 v4, 0x2

    sub-int/2addr v3, v4

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    .line 769
    .local v8, "target":I
    iget-object v3, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$listState:Landroidx/compose/foundation/lazy/LazyListState;

    invoke-virtual {v3}, Landroidx/compose/foundation/lazy/LazyListState;->getFirstVisibleItemIndex()I

    move-result v3

    .line 770
    .local v3, "first":I
    iget-object v5, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->$listState:Landroidx/compose/foundation/lazy/LazyListState;

    .end local v2    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v9, 0x0

    .line 771
    .local v9, "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    sub-int v2, v8, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .end local v3    # "first":I
    if-le v2, v4, :cond_2

    const/4 v2, 0x1

    iput v2, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->label:I

    const/4 v4, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    move-object v2, v5

    move v3, v8

    move-object v5, v1

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/LazyListState;->scrollToItem$default(Landroidx/compose/foundation/lazy/LazyListState;IILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .end local v8    # "target":I
    if-ne v2, v0, :cond_1

    .line 766
    return-object v0

    .line 771
    :cond_1
    move-object v0, v1

    move v1, v9

    .end local v9    # "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    .restart local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .local v1, "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    :goto_0
    goto :goto_2

    .line 772
    .end local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .local v1, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .restart local v8    # "target":I
    .restart local v9    # "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    :cond_2
    iput v4, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;->label:I

    const/4 v4, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    move-object v2, v5

    move v3, v8

    move-object v5, v1

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/LazyListState;->animateScrollToItem$default(Landroidx/compose/foundation/lazy/LazyListState;IILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .end local v8    # "target":I
    if-ne v2, v0, :cond_3

    .line 766
    return-object v0

    .line 772
    :cond_3
    move-object v0, v1

    move v1, v9

    .line 773
    .end local v9    # "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    .restart local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .local v1, "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    :goto_1
    nop

    .end local v1    # "$i$a$-runCatching-WallViewKt$WallLyricsBody$2$1$1":I
    :goto_2
    :try_start_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 770
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    .end local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .local v1, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    :catchall_1
    move-exception v0

    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    .end local v1    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    .restart local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$2$1;
    :goto_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 774
    :goto_4
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
