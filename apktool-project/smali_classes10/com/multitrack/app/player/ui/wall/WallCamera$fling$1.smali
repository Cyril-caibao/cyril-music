.class final Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallCamera;->fling(Lkotlinx/coroutines/CoroutineScope;FF)V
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
    c = "com.multitrack.app.player.ui.wall.WallCamera$fling$1"
    f = "WallView.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x1dc
    }
    m = "invokeSuspend"
    n = {
        "vxNow",
        "vyNow",
        "last"
    }
    s = {
        "L$0",
        "L$1",
        "L$2"
    }
.end annotation


# instance fields
.field final synthetic $vx:F

.field final synthetic $vy:F

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;


# direct methods
.method constructor <init>(FFLcom/multitrack/app/player/ui/wall/WallCamera;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF",
            "Lcom/multitrack/app/player/ui/wall/WallCamera;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->$vx:F

    iput p2, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->$vy:F

    iput-object p3, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;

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

    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;

    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->$vx:F

    iget v2, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->$vy:F

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;-><init>(FFLcom/multitrack/app/player/ui/wall/WallCamera;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 471
    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->L$2:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/Ref$LongRef;

    .local v2, "last":Lkotlin/jvm/internal/Ref$LongRef;
    iget-object v3, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$FloatRef;

    .local v3, "vyNow":Lkotlin/jvm/internal/Ref$FloatRef;
    iget-object v4, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$FloatRef;

    .local v4, "vxNow":Lkotlin/jvm/internal/Ref$FloatRef;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local v1    # "this":Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;
    .end local v2    # "last":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v3    # "vyNow":Lkotlin/jvm/internal/Ref$FloatRef;
    .end local v4    # "vxNow":Lkotlin/jvm/internal/Ref$FloatRef;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .line 472
    .restart local v1    # "this":Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    new-instance v2, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .local v2, "vxNow":Lkotlin/jvm/internal/Ref$FloatRef;
    iget v3, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->$vx:F

    iput v3, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 473
    new-instance v3, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .restart local v3    # "vyNow":Lkotlin/jvm/internal/Ref$FloatRef;
    iget v4, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->$vy:F

    iput v4, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 474
    new-instance v4, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    move-object v9, v4

    move-object v4, v2

    move-object v2, v9

    .line 475
    .local v2, "last":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v4    # "vxNow":Lkotlin/jvm/internal/Ref$FloatRef;
    :goto_0
    iget v5, v4, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    float-to-double v5, v5

    iget v7, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    float-to-double v7, v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    const/high16 v6, 0x42200000    # 40.0f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_1

    .line 476
    new-instance v5, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;

    iget-object v6, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->this$0:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-direct {v5, v2, v6, v4, v3}, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1$1;-><init>(Lkotlin/jvm/internal/Ref$LongRef;Lcom/multitrack/app/player/ui/wall/WallCamera;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;)V

    check-cast v5, Lkotlin/jvm/functions/Function1;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v4, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->L$1:Ljava/lang/Object;

    iput-object v2, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->L$2:Ljava/lang/Object;

    const/4 v7, 0x1

    iput v7, v1, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;->label:I

    invoke-static {v5, v6}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_0

    .line 471
    return-object v0

    .line 476
    :cond_0
    :goto_1
    goto :goto_0

    .line 486
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
