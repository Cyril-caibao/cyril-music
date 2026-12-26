.class final Lcom/multitrack/app/ui/EditorState$importUri$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EditorState.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorState$importUri$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.multitrack.app.ui.EditorState$importUri$1$1"
    f = "EditorState.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $name:Ljava/lang/String;

.field final synthetic $res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

.field final synthetic $t0:J

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/audio/ImportAudio$ImportResult;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Lcom/multitrack/app/audio/ImportAudio$ImportResult;",
            "J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorState$importUri$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    iput-wide p3, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$t0:J

    iput-object p5, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$name:Ljava/lang/String;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lcom/multitrack/app/ui/EditorState$importUri$1$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    iget-wide v3, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$t0:J

    iget-object v5, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$name:Ljava/lang/String;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/ui/EditorState$importUri$1$1;-><init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/audio/ImportAudio$ImportResult;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/multitrack/app/ui/EditorState;->setImporting(Z)V

    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/multitrack/app/ui/EditorState;->setImportProgress(F)V

    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    const-string v2, "\u65e0\u6cd5\u89e3\u7801\u8be5\u97f3\u9891\u6587\u4ef6"

    invoke-virtual {v1, v2}, Lcom/multitrack/app/ui/EditorState;->showToast(Ljava/lang/String;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :cond_0
    const-string v1, "buf"

    invoke-static {v1}, Lcom/multitrack/app/audio/ConstantsKt;->genId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    invoke-virtual {v3}, Lcom/multitrack/app/audio/ImportAudio$ImportResult;->getPcm()Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/multitrack/app/audio/AudioBufferStore;->put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    iget-object v2, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v2}, Lcom/multitrack/app/ui/EditorState;->getSelectedTrack()Lcom/multitrack/app/model/Track;

    move-result-object v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project;->addTrack()Lcom/multitrack/app/model/Track;

    move-result-object v2

    :cond_1
    move-object v9, v2

    if-eqz v9, :cond_2

    sget-object v2, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    invoke-virtual {v3}, Lcom/multitrack/app/audio/ImportAudio$ImportResult;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    invoke-virtual {v3}, Lcom/multitrack/app/audio/ImportAudio$ImportResult;->getPcm()Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v3

    invoke-virtual {v3}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v6

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getPlayheadFrame()I

    move-result v7

    invoke-virtual {v9}, Lcom/multitrack/app/model/Track;->getColor()Ljava/lang/String;

    move-result-object v8

    move-object v3, v9

    move-object v4, v1

    invoke-virtual/range {v2 .. v8}, Lcom/multitrack/app/model/Project;->addClip(Lcom/multitrack/app/model/Track;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Lcom/multitrack/app/model/Clip;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$t0:J

    sub-long/2addr v1, v3

    long-to-double v1, v1

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v3

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v4, v0, Lcom/multitrack/app/ui/EditorState$importUri$1$1;->$name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5df2\u5bfc\u5165\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\uff08%.1f \u79d2\uff09"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "format(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/multitrack/app/ui/EditorState;->showToast(Ljava/lang/String;)V

    :cond_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
