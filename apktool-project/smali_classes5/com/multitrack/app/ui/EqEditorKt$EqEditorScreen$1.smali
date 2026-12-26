.class final Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EqEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EqEditorKt;->EqEditorScreen(Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;[FLjava/lang/Float;ZLandroidx/compose/runtime/Composer;II)V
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
    c = "com.multitrack.app.ui.EqEditorKt$EqEditorScreen$1"
    f = "EqEditor.kt"
    i = {}
    l = {
        0x7b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $realLevelL$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $realLevelR$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $realSpectrum$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "[F>;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/runtime/MutableState<",
            "[F>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realSpectrum$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realLevelL$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realLevelR$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v6, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realSpectrum$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realLevelL$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realLevelR$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;-><init>(Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v1, p0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    :goto_0
    nop

    iget-object v2, v1, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realSpectrum$delegate:Landroidx/compose/runtime/MutableState;

    sget-object v3, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v3}, Lcom/multitrack/app/audio/ProQ;->getAnalyzerOn()Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v4, Lcom/multitrack/app/audio/SpectrumAnalyzer;->INSTANCE:Lcom/multitrack/app/audio/SpectrumAnalyzer;

    const/16 v9, 0xe

    const/4 v10, 0x0

    const/16 v5, 0x78

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lcom/multitrack/app/audio/SpectrumAnalyzer;->spectrum$default(Lcom/multitrack/app/audio/SpectrumAnalyzer;IFFIILjava/lang/Object;)[F

    move-result-object v3

    goto :goto_1

    :cond_0
    const/16 v3, 0x78

    new-array v3, v3, [F

    :goto_1
    invoke-static {v2, v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqEditorScreen$lambda$3(Landroidx/compose/runtime/MutableState;[F)V

    iget-object v2, v1, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realLevelL$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v1, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getEngine()Lcom/multitrack/app/audio/AudioEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine;->getLevelDbL()F

    move-result v3

    invoke-static {v2, v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqEditorScreen$lambda$6(Landroidx/compose/runtime/MutableState;F)V

    iget-object v2, v1, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$realLevelR$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v1, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v3}, Lcom/multitrack/app/ui/EditorState;->getEngine()Lcom/multitrack/app/audio/AudioEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioEngine;->getLevelDbR()F

    move-result v3

    invoke-static {v2, v3}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqEditorScreen$lambda$9(Landroidx/compose/runtime/MutableState;F)V

    move-object v2, v1

    check-cast v2, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, v1, Lcom/multitrack/app/ui/EqEditorKt$EqEditorScreen$1;->label:I

    const-wide/16 v3, 0x1e

    invoke-static {v3, v4, v2}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_1

    return-object v0

    :cond_1
    :goto_2
    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
