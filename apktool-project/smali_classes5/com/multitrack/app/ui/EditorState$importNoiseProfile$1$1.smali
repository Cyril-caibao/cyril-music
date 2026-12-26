.class final Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EditorState.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.multitrack.app.ui.EditorState$importNoiseProfile$1$1"
    f = "EditorState.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $rawName:Ljava/lang/String;

.field final synthetic $res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

.field label:I

.field final synthetic this$0:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/audio/ImportAudio$ImportResult;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Lcom/multitrack/app/audio/ImportAudio$ImportResult;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$rawName:Ljava/lang/String;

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

    new-instance v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$rawName:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;-><init>(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/audio/ImportAudio$ImportResult;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/multitrack/app/ui/EditorState;->access$setFxBusy(Lcom/multitrack/app/ui/EditorState;Z)V

    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    const-string v2, "\u8fd9\u4e2a\u6587\u4ef6\u8bfb\u4e0d\u51fa\u97f3\u9891"

    invoke-virtual {v1, v2}, Lcom/multitrack/app/ui/EditorState;->showToast(Ljava/lang/String;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :cond_0
    iget-object v1, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$res:Lcom/multitrack/app/audio/ImportAudio$ImportResult;

    invoke-virtual {v1}, Lcom/multitrack/app/audio/ImportAudio$ImportResult;->getPcm()Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v1

    sget-object v2, Lcom/multitrack/app/audio/SpectralDenoise;->INSTANCE:Lcom/multitrack/app/audio/SpectralDenoise;

    invoke-virtual {v1}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v3

    invoke-virtual {v1}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v4

    iget-object v5, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$rawName:Ljava/lang/String;

    const/16 v6, 0x2e

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v5, v6, v8, v7, v8}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x18

    invoke-static {v5, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    iget-object v5, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$rawName:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u5bfc\u5165\uff1a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const v5, 0xac44

    invoke-virtual/range {v2 .. v7}, Lcom/multitrack/app/audio/SpectralDenoise;->profileFrom([F[FILjava/lang/String;Ljava/lang/String;)Lcom/multitrack/app/audio/NoiseProfile;

    move-result-object v2

    if-nez v2, :cond_1

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    const-string v4, "\u6587\u4ef6\u592a\u77ed\u6216\u51e0\u4e4e\u65e0\u58f0\uff0c\u505a\u4e0d\u51fa\u566a\u58f0\u8c31"

    invoke-virtual {v3, v4}, Lcom/multitrack/app/ui/EditorState;->showToast(Ljava/lang/String;)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :cond_1
    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-static {v3, v2}, Lcom/multitrack/app/ui/EditorState;->access$setNoiseProfile(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/audio/NoiseProfile;)V

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    iget-object v4, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->$rawName:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/multitrack/app/ui/EditorState;->access$setNoiseSourceLabel(Lcom/multitrack/app/ui/EditorState;Ljava/lang/String;)V

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    sget-object v4, Lcom/multitrack/app/audio/NoiseProfileStore;->INSTANCE:Lcom/multitrack/app/audio/NoiseProfileStore;

    iget-object v5, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-static {v5}, Lcom/multitrack/app/ui/EditorState;->access$getAppContext$p(Lcom/multitrack/app/ui/EditorState;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Lcom/multitrack/app/audio/NoiseProfileStore;->save(Landroid/content/Context;Lcom/multitrack/app/audio/NoiseProfile;)Ljava/util/List;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/multitrack/app/ui/EditorState;->access$setNoiseProfiles(Lcom/multitrack/app/ui/EditorState;Ljava/util/List;)V

    iget-object v3, v0, Lcom/multitrack/app/ui/EditorState$importNoiseProfile$1$1;->this$0:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v2}, Lcom/multitrack/app/audio/NoiseProfile;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5df2\u5bfc\u5165\u566a\u58f0\u6837\u672c\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/multitrack/app/ui/EditorState;->showToast(Ljava/lang/String;)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
