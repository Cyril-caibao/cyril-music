.class final Lcom/multitrack/app/ui/EditorState$exportTo$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EditorState.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorState;->exportTo(Landroid/net/Uri;Ljava/lang/String;)V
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
    c = "com.multitrack.app.ui.EditorState$exportTo$1"
    f = "EditorState.kt"
    i = {}
    l = {
        0x318,
        0x320
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $format:Ljava/lang/String;

.field final synthetic $uri:Landroid/net/Uri;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Ljava/lang/String;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorState$exportTo$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorState$exportTo$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorState$exportTo$1;->$format:Ljava/lang/String;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorState$exportTo$1;->$uri:Landroid/net/Uri;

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

    new-instance v0, Lcom/multitrack/app/ui/EditorState$exportTo$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorState$exportTo$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/EditorState$exportTo$1;->$format:Ljava/lang/String;

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorState$exportTo$1;->$uri:Landroid/net/Uri;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/ui/EditorState$exportTo$1;-><init>(Lcom/multitrack/app/ui/EditorState;Ljava/lang/String;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$exportTo$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$exportTo$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorState$exportTo$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState$exportTo$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/ui/EditorState$exportTo$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_1
    move-object v0, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    iget-object v2, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v2}, Lcom/multitrack/app/ui/EditorState;->getEngine()Lcom/multitrack/app/audio/AudioEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/audio/AudioEngine;->renderMix()Lcom/multitrack/app/audio/AudioEngine$MixResult;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/multitrack/app/ui/EditorState$exportTo$1$1;

    iget-object v5, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-direct {v4, v5, v3}, Lcom/multitrack/app/ui/EditorState$exportTo$1$1;-><init>(Lcom/multitrack/app/ui/EditorState;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x1

    iput v5, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->label:I

    invoke-static {v2, v4, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    return-object v0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :cond_1
    nop

    :try_start_0
    sget-object v4, Lcom/multitrack/app/audio/ExportAudio;->INSTANCE:Lcom/multitrack/app/audio/ExportAudio;

    iget-object v5, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-static {v5}, Lcom/multitrack/app/ui/EditorState;->access$getAppContext$p(Lcom/multitrack/app/ui/EditorState;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v2}, Lcom/multitrack/app/audio/AudioEngine$MixResult;->getLeft()[F

    move-result-object v6

    invoke-virtual {v2}, Lcom/multitrack/app/audio/AudioEngine$MixResult;->getRight()[F

    move-result-object v7

    iget-object v9, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->$format:Ljava/lang/String;

    const v8, 0xac44

    invoke-virtual/range {v4 .. v9}, Lcom/multitrack/app/audio/ExportAudio;->encode(Landroid/content/Context;[F[FILjava/lang/String;)[B

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v3

    goto :goto_1

    :catch_0
    move-exception v4

    move-object v5, v3

    :goto_1
    nop

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lkotlin/coroutines/CoroutineContext;

    new-instance v11, Lcom/multitrack/app/ui/EditorState$exportTo$1$2;

    iget-object v4, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v6, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->$uri:Landroid/net/Uri;

    iget-object v7, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->$format:Ljava/lang/String;

    const/4 v9, 0x0

    move-object v3, v11

    move-object v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/multitrack/app/ui/EditorState$exportTo$1$2;-><init>(Lcom/multitrack/app/ui/EditorState;[BLandroid/net/Uri;Ljava/lang/String;Lcom/multitrack/app/audio/AudioEngine$MixResult;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x2

    iput v4, v1, Lcom/multitrack/app/ui/EditorState$exportTo$1;->label:I

    invoke-static {v10, v11, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, v1

    :goto_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
