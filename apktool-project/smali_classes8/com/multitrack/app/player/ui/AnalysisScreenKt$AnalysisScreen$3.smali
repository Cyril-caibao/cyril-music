.class final Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AnalysisScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/AnalysisScreenKt;->AnalysisScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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
    c = "com.multitrack.app.player.ui.AnalysisScreenKt$AnalysisScreen$3"
    f = "AnalysisScreen.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x8c
    }
    m = "invokeSuspend"
    n = {
        "lastNs",
        "lastClipL",
        "lastClipR"
    }
    s = {
        "J$0",
        "I$0",
        "I$1"
    }
.end annotation


# instance fields
.field final synthetic $autoActive$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $autoOn$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $blockMs$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $chain$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/ChainView;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $chainRate$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $clipL$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $clipN$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $clipR$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $eq$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "[F>;"
        }
    .end annotation
.end field

.field final synthetic $holdAtL$delegate:Landroidx/compose/runtime/MutableLongState;

.field final synthetic $holdAtR$delegate:Landroidx/compose/runtime/MutableLongState;

.field final synthetic $holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $makeupDb$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $probe:[F

.field final synthetic $rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field I$0:I

.field I$1:I

.field J$0:J

.field label:I


# direct methods
.method constructor <init>([FLandroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableLongState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableLongState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/ChainView;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "[F>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$autoOn$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$autoActive$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$makeupDb$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chainRate$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$blockMs$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chain$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$eq$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x2

    move-object/from16 v2, p20

    invoke-direct {v0, v1, v2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 24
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

    move-object/from16 v0, p0

    move-object/from16 v21, p2

    new-instance v22, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;

    move-object/from16 v1, v22

    iget-object v2, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    iget-object v3, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$autoOn$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$autoActive$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v23, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$makeupDb$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chainRate$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$blockMs$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chain$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$eq$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v20, v1

    move-object/from16 v1, v23

    invoke-direct/range {v1 .. v21}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;-><init>([FLandroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v22, Lkotlin/coroutines/Continuation;

    return-object v22
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->label:I

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    move-object/from16 v4, p1

    iget v5, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->I$1:I

    iget v6, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->I$0:I

    iget-wide v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->J$0:J

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v8, v7

    move v7, v6

    move v6, v5

    move-object v5, v4

    goto :goto_1

    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v4, p1

    const-wide/16 v5, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    move-wide/from16 v30, v5

    move v6, v7

    move v5, v8

    move-wide/from16 v7, v30

    :goto_0
    nop

    sget-object v9, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3$frameNs$1;->INSTANCE:Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3$frameNs$1;

    check-cast v9, Lkotlin/jvm/functions/Function1;

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-wide v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->J$0:J

    iput v6, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->I$0:I

    iput v5, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->I$1:I

    iput v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->label:I

    invoke-static {v9, v10}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v0, :cond_0

    return-object v0

    :cond_0
    move/from16 v30, v5

    move-object v5, v4

    move-object v4, v9

    move-wide v8, v7

    move v7, v6

    move/from16 v6, v30

    :goto_1
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v4, v8, v12

    if-nez v4, :cond_1

    const/4 v4, 0x0

    goto :goto_2

    :cond_1
    sub-long v14, v10, v8

    long-to-float v4, v14

    const v14, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v4, v14

    :goto_2
    move-wide v8, v10

    sget-object v10, Lcom/multitrack/app/player/playback/AudioProbe;->INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    invoke-virtual {v10, v11}, Lcom/multitrack/app/player/playback/AudioProbe;->read([F)Z

    move-result v10

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    const-wide/32 v16, 0xf4240

    div-long v14, v14, v16

    sget-object v11, Lcom/multitrack/app/player/playback/AudioProbe;->INSTANCE:Lcom/multitrack/app/player/playback/AudioProbe;

    invoke-virtual {v11}, Lcom/multitrack/app/player/playback/AudioProbe;->getStampMs()J

    move-result-wide v18

    sub-long v14, v14, v18

    const/4 v11, 0x0

    if-eqz v10, :cond_3

    cmp-long v12, v12, v14

    if-gtz v12, :cond_2

    const-wide/16 v12, 0xfb

    cmp-long v12, v14, v12

    if-gez v12, :cond_2

    move v10, v3

    goto :goto_3

    :cond_2
    move v10, v11

    :goto_3
    if-eqz v10, :cond_3

    move v10, v3

    goto :goto_4

    :cond_3
    move v10, v11

    :goto_4
    const/high16 v12, -0x3d100000    # -120.0f

    if-eqz v10, :cond_4

    sget-object v13, Lcom/multitrack/app/player/playback/LevelMeter;->Companion:Lcom/multitrack/app/player/playback/LevelMeter$Companion;

    iget-object v14, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    aget v14, v14, v11

    invoke-virtual {v13, v14}, Lcom/multitrack/app/player/playback/LevelMeter$Companion;->db(F)F

    move-result v13

    goto :goto_5

    :cond_4
    move v13, v12

    :goto_5
    if-eqz v10, :cond_5

    sget-object v14, Lcom/multitrack/app/player/playback/LevelMeter;->Companion:Lcom/multitrack/app/player/playback/LevelMeter$Companion;

    iget-object v15, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    aget v15, v15, v3

    invoke-virtual {v14, v15}, Lcom/multitrack/app/player/playback/LevelMeter$Companion;->db(F)F

    move-result v14

    goto :goto_6

    :cond_5
    move v14, v12

    :goto_6
    if-eqz v10, :cond_6

    sget-object v15, Lcom/multitrack/app/player/playback/LevelMeter;->Companion:Lcom/multitrack/app/player/playback/LevelMeter$Companion;

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v19, 0x2

    aget v3, v3, v19

    invoke-virtual {v15, v3}, Lcom/multitrack/app/player/playback/LevelMeter$Companion;->db(F)F

    move-result v3

    goto :goto_7

    :cond_6
    move v3, v12

    :goto_7
    if-eqz v10, :cond_7

    sget-object v12, Lcom/multitrack/app/player/playback/LevelMeter;->Companion:Lcom/multitrack/app/player/playback/LevelMeter$Companion;

    iget-object v15, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v19, 0x3

    aget v15, v15, v19

    invoke-virtual {v12, v15}, Lcom/multitrack/app/player/playback/LevelMeter$Companion;->db(F)F

    move-result v12

    :cond_7
    iget-object v15, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$7(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v11

    cmpl-float v11, v13, v11

    const/high16 v20, 0x41c00000    # 24.0f

    if-ltz v11, :cond_8

    goto :goto_8

    :cond_8
    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$7(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v11

    mul-float v21, v4, v20

    sub-float v11, v11, v21

    invoke-static {v13, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    move v13, v11

    :goto_8
    invoke-static {v15, v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$8(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$10(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    cmpl-float v13, v14, v13

    if-ltz v13, :cond_9

    goto :goto_9

    :cond_9
    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$10(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    mul-float v20, v20, v4

    sub-float v13, v13, v20

    invoke-static {v14, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    move v14, v13

    :goto_9
    invoke-static {v11, v14}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$11(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$13(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    cmpl-float v13, v3, v13

    const/high16 v14, 0x42200000    # 40.0f

    if-ltz v13, :cond_a

    goto :goto_a

    :cond_a
    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$13(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    mul-float v15, v4, v14

    sub-float/2addr v13, v15

    invoke-static {v3, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    move v3, v13

    :goto_a
    invoke-static {v11, v3}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$14(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$16(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v11

    cmpl-float v11, v12, v11

    if-ltz v11, :cond_b

    goto :goto_b

    :cond_b
    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$rmsR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$16(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v11

    mul-float/2addr v14, v4

    sub-float/2addr v11, v14

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    move v12, v11

    :goto_b
    invoke-static {v3, v12}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$17(Landroidx/compose/runtime/MutableFloatState;F)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    div-long v11, v11, v16

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$7(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v3

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$19(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    cmpl-float v3, v3, v13

    const-wide/16 v14, 0x5dc

    if-ltz v3, :cond_c

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$7(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    invoke-static {v3, v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$20(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v3, v11, v12}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$26(Landroidx/compose/runtime/MutableLongState;J)V

    goto :goto_c

    :cond_c
    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$25(Landroidx/compose/runtime/MutableLongState;)J

    move-result-wide v20

    sub-long v20, v11, v20

    cmp-long v3, v20, v14

    if-lez v3, :cond_d

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$7(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    iget-object v14, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v14}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$19(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v14

    const/high16 v15, 0x41400000    # 12.0f

    mul-float v17, v4, v15

    sub-float v14, v14, v17

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    invoke-static {v3, v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$20(Landroidx/compose/runtime/MutableFloatState;F)V

    :cond_d
    :goto_c
    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$10(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v3

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$22(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    cmpl-float v3, v3, v13

    if-ltz v3, :cond_e

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$10(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    invoke-static {v3, v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$23(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v3, v11, v12}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$29(Landroidx/compose/runtime/MutableLongState;J)V

    goto :goto_d

    :cond_e
    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$28(Landroidx/compose/runtime/MutableLongState;)J

    move-result-wide v13

    sub-long v13, v11, v13

    const-wide/16 v20, 0x5dc

    cmp-long v3, v13, v20

    if-lez v3, :cond_f

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$dbR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$10(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v11

    iget-object v12, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$holdR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v12}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$22(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v12

    const/high16 v13, 0x41400000    # 12.0f

    mul-float/2addr v13, v4

    sub-float/2addr v12, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v4}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$23(Landroidx/compose/runtime/MutableFloatState;F)V

    :cond_f
    :goto_d
    if-eqz v10, :cond_24

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/4 v4, 0x4

    aget v3, v3, v4

    float-to-int v3, v3

    iget-object v4, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/4 v10, 0x5

    aget v4, v4, v10

    float-to-int v4, v4

    if-gez v7, :cond_10

    move v7, v3

    move v6, v4

    :cond_10
    if-lt v3, v7, :cond_18

    if-ge v4, v6, :cond_11

    goto :goto_13

    :cond_11
    if-gt v3, v7, :cond_13

    if-le v4, v6, :cond_12

    goto :goto_e

    :cond_12
    move v4, v6

    move v6, v7

    goto :goto_14

    :cond_13
    :goto_e
    iget-object v10, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$31(Landroidx/compose/runtime/MutableState;)Z

    move-result v11

    if-nez v11, :cond_15

    if-le v3, v7, :cond_14

    goto :goto_f

    :cond_14
    const/4 v11, 0x0

    goto :goto_10

    :cond_15
    :goto_f
    const/4 v11, 0x1

    :goto_10
    invoke-static {v10, v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$32(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v10, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$34(Landroidx/compose/runtime/MutableState;)Z

    move-result v11

    if-nez v11, :cond_17

    if-le v4, v6, :cond_16

    goto :goto_11

    :cond_16
    const/4 v11, 0x0

    goto :goto_12

    :cond_17
    :goto_11
    const/4 v11, 0x1

    :goto_12
    invoke-static {v10, v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$35(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v10, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$37(Landroidx/compose/runtime/MutableIntState;)I

    move-result v11

    sub-int v12, v3, v7

    sub-int v13, v4, v6

    add-int/2addr v12, v13

    add-int/2addr v11, v12

    invoke-static {v10, v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$38(Landroidx/compose/runtime/MutableIntState;I)V

    move v6, v4

    move v6, v3

    goto :goto_14

    :cond_18
    :goto_13
    # 4.2.0：probe 计数回落（切歌/onFlush 清零/用户复位）时同步清过载锁存与累计计数
    iget-object v10, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v11, 0x0

    invoke-static {v10, v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$32(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v10, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v10, v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$35(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v10, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$clipN$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v10, v11}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$38(Landroidx/compose/runtime/MutableIntState;I)V

    move v6, v3

    :goto_14
    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$autoOn$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/4 v10, 0x6

    aget v7, v7, v10

    const/high16 v10, 0x3f000000    # 0.5f

    cmpl-float v7, v7, v10

    if-lez v7, :cond_19

    const/4 v7, 0x1

    goto :goto_15

    :cond_19
    const/4 v7, 0x0

    :goto_15
    invoke-static {v3, v7}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$44(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$autoActive$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/4 v11, 0x7

    aget v7, v7, v11

    cmpl-float v7, v7, v10

    if-lez v7, :cond_1a

    const/4 v7, 0x1

    goto :goto_16

    :cond_1a
    const/4 v7, 0x0

    :goto_16
    invoke-static {v3, v7}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$47(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$makeupDb$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v11, 0x8

    aget v7, v7, v11

    invoke-static {v3, v7}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$50(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chainRate$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v11, 0x9

    aget v7, v7, v11

    float-to-int v7, v7

    invoke-static {v3, v7}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$53(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v7, 0xa

    aget v3, v3, v7

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$blockMs$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chainRate$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v12}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$52(Landroidx/compose/runtime/MutableIntState;)I

    move-result v12

    if-lez v12, :cond_1b

    iget-object v12, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chainRate$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v12}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$52(Landroidx/compose/runtime/MutableIntState;)I

    move-result v12

    int-to-float v12, v12

    div-float v12, v3, v12

    const/high16 v13, 0x447a0000    # 1000.0f

    mul-float v14, v12, v13

    goto :goto_17

    :cond_1b
    const/4 v14, 0x0

    :goto_17
    invoke-static {v11, v14}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$56(Landroidx/compose/runtime/MutableFloatState;F)V

    new-instance v3, Lcom/multitrack/app/player/ui/ChainView;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v12, 0x15

    aget v11, v11, v12

    float-to-int v11, v11

    iget-object v12, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v13, 0x16

    aget v12, v12, v13

    float-to-int v12, v12

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v14, 0x17

    aget v13, v13, v14

    float-to-int v13, v13

    iget-object v14, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v15, 0x18

    aget v14, v14, v15

    cmpl-float v14, v14, v10

    if-lez v14, :cond_1c

    const/16 v24, 0x1

    goto :goto_18

    :cond_1c
    const/16 v24, 0x0

    :goto_18
    iget-object v14, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v15, 0x19

    aget v14, v14, v15

    float-to-int v14, v14

    iget-object v15, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v16, 0x1a

    aget v15, v15, v16

    cmpl-float v15, v15, v10

    if-lez v15, :cond_1d

    const/16 v26, 0x1

    goto :goto_19

    :cond_1d
    const/16 v26, 0x0

    :goto_19
    iget-object v15, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v16, 0x1b

    aget v15, v15, v16

    float-to-int v15, v15

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v16, 0x1c

    aget v28, v7, v16

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    const/16 v16, 0x1d

    aget v7, v7, v16

    cmpl-float v7, v7, v10

    if-lez v7, :cond_1e

    const/16 v29, 0x1

    goto :goto_1a

    :cond_1e
    const/16 v29, 0x0

    :goto_1a
    move-object/from16 v20, v3

    move/from16 v21, v11

    move/from16 v22, v12

    move/from16 v23, v13

    move/from16 v25, v14

    move/from16 v27, v15

    invoke-direct/range {v20 .. v29}, Lcom/multitrack/app/player/ui/ChainView;-><init>(IIIZIZIFZ)V

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chain$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$58(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/ui/ChainView;

    move-result-object v7

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1f

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$chain$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7, v3}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$59(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/ui/ChainView;)V

    :cond_1f
    const/16 v3, 0xa

    new-array v7, v3, [F

    const/4 v11, 0x0

    :goto_1b
    if-ge v11, v3, :cond_20

    iget-object v3, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$probe:[F

    add-int/lit8 v10, v11, 0xb

    aget v3, v3, v10

    aput v3, v7, v11

    add-int/lit8 v11, v11, 0x1

    const/16 v3, 0xa

    goto :goto_1b

    :cond_20
    move-object v3, v7

    const/4 v7, 0x0

    const/4 v10, 0x0

    :goto_1c
    const/16 v11, 0xa

    if-ge v10, v11, :cond_22

    aget v12, v3, v10

    iget-object v13, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$eq$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v13}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$40(Landroidx/compose/runtime/MutableState;)[F

    move-result-object v13

    aget v13, v13, v10

    sub-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const v13, 0x3d4ccccd    # 0.05f

    cmpl-float v12, v12, v13

    if-lez v12, :cond_21

    const/4 v7, 0x1

    goto :goto_1d

    :cond_21
    add-int/lit8 v10, v10, 0x1

    goto :goto_1c

    :cond_22
    :goto_1d
    if-eqz v7, :cond_23

    iget-object v10, v2, Lcom/multitrack/app/player/ui/AnalysisScreenKt$AnalysisScreen$3;->$eq$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v10, v3}, Lcom/multitrack/app/player/ui/AnalysisScreenKt;->access$AnalysisScreen$lambda$41(Landroidx/compose/runtime/MutableState;[F)V

    :cond_23
    move-wide v7, v8

    const/4 v3, 0x1

    move-object/from16 v30, v5

    move v5, v4

    move-object/from16 v4, v30

    goto/16 :goto_0

    :cond_24
    move-object v4, v5

    move v5, v6

    move v6, v7

    move-wide v7, v8

    const/4 v3, 0x1

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
