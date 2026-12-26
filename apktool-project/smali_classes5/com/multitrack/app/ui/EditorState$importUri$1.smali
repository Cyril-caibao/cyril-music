.class final Lcom/multitrack/app/ui/EditorState$importUri$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EditorState.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorState;->importUri(Landroid/net/Uri;)V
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
    c = "com.multitrack.app.ui.EditorState$importUri$1"
    f = "EditorState.kt"
    i = {}
    l = {
        0x2ad
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $name:Ljava/lang/String;

.field final synthetic $uri:Landroid/net/Uri;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Landroid/net/Uri;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorState$importUri$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorState$importUri$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorState$importUri$1;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorState$importUri$1;->$name:Ljava/lang/String;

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

    new-instance v0, Lcom/multitrack/app/ui/EditorState$importUri$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorState$importUri$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/EditorState$importUri$1;->$uri:Landroid/net/Uri;

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorState$importUri$1;->$name:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/ui/EditorState$importUri$1;-><init>(Lcom/multitrack/app/ui/EditorState;Landroid/net/Uri;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$importUri$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$importUri$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorState$importUri$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState$importUri$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, p0

    iget v0, v2, Lcom/multitrack/app/ui/EditorState$importUri$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v0, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v5, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->$uri:Landroid/net/Uri;

    invoke-static {v0, v5}, Lcom/multitrack/app/ui/EditorState;->access$querySize(Lcom/multitrack/app/ui/EditorState;Landroid/net/Uri;)J

    move-result-wide v5

    nop

    :try_start_0
    sget-object v14, Lcom/multitrack/app/audio/ImportAudio;->INSTANCE:Lcom/multitrack/app/audio/ImportAudio;

    iget-object v0, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-static {v0}, Lcom/multitrack/app/ui/EditorState;->access$getAppContext$p(Lcom/multitrack/app/ui/EditorState;)Landroid/content/Context;

    move-result-object v15

    iget-object v0, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->$uri:Landroid/net/Uri;

    iget-object v7, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->$name:Ljava/lang/String;

    new-instance v8, Lcom/multitrack/app/ui/EditorState$importUri$1$res$1;

    iget-object v9, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-direct {v8, v9}, Lcom/multitrack/app/ui/EditorState$importUri$1$res$1;-><init>(Lcom/multitrack/app/ui/EditorState;)V

    move-object/from16 v20, v8

    check-cast v20, Lkotlin/jvm/functions/Function1;

    move-object/from16 v16, v0

    move-object/from16 v17, v7

    move-wide/from16 v18, v5

    invoke-virtual/range {v14 .. v20}, Lcom/multitrack/app/audio/ImportAudio;->import(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;JLkotlin/jvm/functions/Function1;)Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    move-object v7, v0

    :goto_0
    nop

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v14, Lcom/multitrack/app/ui/EditorState$importUri$1$1;

    iget-object v6, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v10, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->$name:Ljava/lang/String;

    const/4 v11, 0x0

    move-object v5, v14

    move-wide v8, v12

    invoke-direct/range {v5 .. v11}, Lcom/multitrack/app/ui/EditorState$importUri$1$1;-><init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/audio/ImportAudio$ImportResult;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v14, Lkotlin/jvm/functions/Function2;

    move-object v5, v3

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v6, 0x1

    iput v6, v3, Lcom/multitrack/app/ui/EditorState$importUri$1;->label:I

    invoke-static {v0, v14, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_0

    return-object v1

    :cond_0
    move-object v0, v3

    move-object v1, v4

    :goto_1
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
