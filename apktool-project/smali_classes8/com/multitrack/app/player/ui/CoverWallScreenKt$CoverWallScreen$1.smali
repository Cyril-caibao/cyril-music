.class final Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CoverWallScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/CoverWallScreenKt;->CoverWallScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nCoverWallScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CoverWallScreen.kt\ncom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,251:1\n1#2:252\n*E\n"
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
    c = "com.multitrack.app.player.ui.CoverWallScreenKt$CoverWallScreen$1"
    f = "CoverWallScreen.kt"
    i = {
        0x1
    }
    l = {
        0x55,
        0x56,
        0x5c
    }
    m = "invokeSuspend"
    n = {
        "activeQueue"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $loaded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $queueId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $songs$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$loaded$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v6, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$loaded$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;-><init>(Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v1

    move-object v1, p1

    goto/16 :goto_3

    :pswitch_1
    move-object v1, p0

    const/4 v4, 0x0

    iget-object v5, v1, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->L$0:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v8, v4

    move-object v4, v1

    move-object v1, p1

    goto :goto_1

    :pswitch_2
    move-object v1, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v1

    move-object v1, p1

    goto :goto_0

    :pswitch_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v4, v1, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v4}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object v4

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v3, v1, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->label:I

    invoke-virtual {v4, v5}, Lcom/multitrack/app/player/data/QueueRepository;->activeQueueIdOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_0

    return-object v0

    :cond_0
    move-object v10, v1

    move-object v1, p1

    move-object p1, v4

    move-object v4, v10

    :goto_0
    move-object v5, p1

    check-cast v5, Ljava/lang/Long;

    if-eqz v5, :cond_2

    iget-object p1, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    const/4 v8, 0x0

    invoke-virtual {p1}, Lcom/multitrack/app/player/AppContainer;->getQueueRepo()Lcom/multitrack/app/player/data/QueueRepository;

    move-result-object p1

    iput-object v5, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->L$0:Ljava/lang/Object;

    const/4 v9, 0x2

    iput v9, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->label:I

    invoke-virtual {p1, v6, v7, v4}, Lcom/multitrack/app/player/data/QueueRepository;->songs(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_1

    return-object v0

    :cond_1
    :goto_1
    check-cast p1, Ljava/util/List;

    goto :goto_2

    :cond_2
    move-object p1, v2

    :goto_2
    if-nez p1, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_3
    move-object v6, p1

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    xor-int/2addr v6, v3

    if-eqz v6, :cond_4

    iget-object v0, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v5}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Long;)V

    iget-object v0, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, p1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    goto :goto_4

    :cond_4
    iget-object p1, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$queueId$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v2}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Long;)V

    iget-object p1, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$songs$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v2}, Lcom/multitrack/app/player/AppContainer;->songDao()Lcom/multitrack/app/player/data/SongDao;

    move-result-object v2

    move-object v5, v4

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object p1, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->L$0:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->label:I

    invoke-interface {v2, v5}, Lcom/multitrack/app/player/data/SongDao;->allOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_5

    return-object v0

    :cond_5
    move-object v0, v4

    move-object v10, v2

    move-object v2, p1

    move-object p1, v10

    :goto_3
    check-cast p1, Ljava/util/List;

    invoke-static {v2, p1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    move-object v4, v0

    :goto_4
    iget-object p1, v4, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$1;->$loaded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v3}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$8(Landroidx/compose/runtime/MutableState;Z)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
