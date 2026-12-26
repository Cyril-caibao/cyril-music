.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt;->QueueScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nQueueScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueScreen.kt\ncom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,392:1\n2624#2,3:393\n288#2,2:396\n*S KotlinDebug\n*F\n+ 1 QueueScreen.kt\ncom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1\n*L\n84#1:393,3\n85#1:396,2\n*E\n"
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
    c = "com.multitrack.app.player.ui.QueueScreenKt$QueueScreen$2$1"
    f = "QueueScreen.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $queues$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $selectedId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$selectedId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$queues$delegate:Landroidx/compose/runtime/State;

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

    new-instance v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$selectedId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$queues$delegate:Landroidx/compose/runtime/State;

    invoke-direct {v0, v1, v2, p2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$selectedId$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$3(Landroidx/compose/runtime/MutableState;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$queues$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$selectedId$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v3, 0x0

    instance-of v4, v1, Ljava/util/Collection;

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    move-object v4, v1

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/multitrack/app/player/data/QueueEntity;

    const/4 v6, 0x0

    invoke-virtual {v1}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v7

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$3(Landroidx/compose/runtime/MutableState;)Ljava/lang/Long;

    move-result-object v9

    const/4 v10, 0x0

    if-nez v9, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    cmp-long v1, v7, v11

    if-nez v1, :cond_3

    move v1, v5

    goto :goto_1

    :cond_3
    :goto_0
    move v1, v10

    :goto_1
    if-eqz v1, :cond_1

    move v5, v10

    goto :goto_2

    :cond_4
    nop

    :goto_2
    if-eqz v5, :cond_a

    :cond_5
    iget-object v1, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$selectedId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$queues$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    const/4 v3, 0x0

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/multitrack/app/player/data/QueueEntity;

    const/4 v7, 0x0

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/QueueEntity;->isActive()Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_3

    :cond_7
    move-object v2, v5

    :goto_3
    check-cast v2, Lcom/multitrack/app/player/data/QueueEntity;

    if-eqz v2, :cond_8

    :goto_4
    invoke-virtual {v2}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v2

    invoke-static {v2, v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v5

    goto :goto_5

    :cond_8
    iget-object v2, v0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$2$1;->$queues$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$0(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/data/QueueEntity;

    if-eqz v2, :cond_9

    goto :goto_4

    :cond_9
    :goto_5
    invoke-static {v1, v5}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$4(Landroidx/compose/runtime/MutableState;Ljava/lang/Long;)V

    :cond_a
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
