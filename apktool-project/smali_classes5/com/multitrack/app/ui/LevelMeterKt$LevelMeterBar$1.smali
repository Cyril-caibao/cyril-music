.class final Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LevelMeter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/LevelMeterKt;->LevelMeterBar(Lcom/multitrack/app/ui/EditorState;Ljava/lang/Float;Landroidx/compose/runtime/Composer;II)V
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
    c = "com.multitrack.app.ui.LevelMeterKt$LevelMeterBar$1"
    f = "LevelMeter.kt"
    i = {
        0x0
    }
    l = {
        0x54
    }
    m = "invokeSuspend"
    n = {
        "lastFrameNs"
    }
    s = {
        "J$0"
    }
.end annotation


# instance fields
.field final synthetic $clipL$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $clipR$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $levelL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $levelR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $overrideDb:Ljava/lang/Float;

.field final synthetic $peakAtL$delegate:Landroidx/compose/runtime/MutableLongState;

.field final synthetic $peakAtR$delegate:Landroidx/compose/runtime/MutableLongState;

.field final synthetic $peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;

.field J$0:J

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/Float;Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Float;",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableLongState;",
            "Landroidx/compose/runtime/MutableLongState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$overrideDb:Ljava/lang/Float;

    iput-object p2, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p3, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p4, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p5, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p6, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p7, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    iput-object p8, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    iput-object p9, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p11}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 13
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

    new-instance v12, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;

    iget-object v1, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$overrideDb:Ljava/lang/Float;

    iget-object v2, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iget-object v3, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v4, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v5, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v7, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    iget-object v8, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    iget-object v9, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v12

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;-><init>(Ljava/lang/Float;Lcom/multitrack/app/ui/EditorState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v12, Lkotlin/coroutines/Continuation;

    return-object v12
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-wide v4, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->J$0:J

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v5, v4

    move-object v4, v3

    goto :goto_1

    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$overrideDb:Ljava/lang/Float;

    if-eqz v4, :cond_0

    iget-object v0, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v4, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$overrideDb:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v0, v4}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$2(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v0, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v4, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$overrideDb:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v0, v4}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$5(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v0, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v4, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$overrideDb:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v0, v4}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$8(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v0, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v4, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$overrideDb:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v0, v4}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$11(Landroidx/compose/runtime/MutableFloatState;F)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_0
    const-wide/16 v4, 0x0

    :goto_0
    nop

    sget-object v6, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1$frameNs$1;->INSTANCE:Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1$frameNs$1;

    check-cast v6, Lkotlin/jvm/functions/Function1;

    move-object v7, v2

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-wide v4, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->J$0:J

    const/4 v8, 0x1

    iput v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->label:I

    invoke-static {v6, v7}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_1

    return-object v0

    :cond_1
    move-wide/from16 v16, v4

    move-object v4, v3

    move-object v3, v6

    move-wide/from16 v5, v16

    :goto_1
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v3, v5, v9

    if-nez v3, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    sub-long v9, v7, v5

    long-to-float v3, v9

    const v9, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v9

    :goto_2
    move-wide v5, v7

    iget-object v7, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v7}, Lcom/multitrack/app/ui/EditorState;->getPlaying()Z

    move-result v7

    const/high16 v8, -0x3d900000    # -60.0f

    if-eqz v7, :cond_3

    iget-object v9, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v9}, Lcom/multitrack/app/ui/EditorState;->getEngine()Lcom/multitrack/app/audio/AudioEngine;

    move-result-object v9

    invoke-virtual {v9}, Lcom/multitrack/app/audio/AudioEngine;->getLevelDbL()F

    move-result v9

    goto :goto_3

    :cond_3
    move v9, v8

    :goto_3
    if-eqz v7, :cond_4

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v8}, Lcom/multitrack/app/ui/EditorState;->getEngine()Lcom/multitrack/app/audio/AudioEngine;

    move-result-object v8

    invoke-virtual {v8}, Lcom/multitrack/app/audio/AudioEngine;->getLevelDbR()F

    move-result v8

    nop

    :cond_4
    move v7, v8

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v8, v9}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$2(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$levelR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v8, v7}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$5(Landroidx/compose/runtime/MutableFloatState;F)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    const/high16 v8, 0x41900000    # 18.0f

    mul-float/2addr v3, v8

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v8}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$7(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v8

    cmpl-float v8, v9, v8

    const-wide/16 v12, 0x5dc

    if-ltz v8, :cond_5

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v8, v9}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$8(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v8, v10, v11}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$14(Landroidx/compose/runtime/MutableLongState;J)V

    goto :goto_4

    :cond_5
    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtL$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v8}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$13(Landroidx/compose/runtime/MutableLongState;)J

    move-result-wide v14

    sub-long v14, v10, v14

    cmp-long v8, v14, v12

    if-lez v8, :cond_6

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v14, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakL$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v14}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$7(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v14

    sub-float/2addr v14, v3

    invoke-static {v9, v14}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-static {v8, v9}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$8(Landroidx/compose/runtime/MutableFloatState;F)V

    :cond_6
    :goto_4
    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v8}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$10(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v8

    cmpl-float v8, v7, v8

    if-ltz v8, :cond_7

    iget-object v3, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v3, v7}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$11(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v3, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v3, v10, v11}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$17(Landroidx/compose/runtime/MutableLongState;J)V

    goto :goto_5

    :cond_7
    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakAtR$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v8}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$16(Landroidx/compose/runtime/MutableLongState;)J

    move-result-wide v8

    sub-long v8, v10, v8

    cmp-long v8, v8, v12

    if-lez v8, :cond_8

    iget-object v8, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$peakR$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v9}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$10(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v9

    sub-float/2addr v9, v3

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v8, v3}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$11(Landroidx/compose/runtime/MutableFloatState;F)V

    :cond_8
    :goto_5
    iget-object v3, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$clipL$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v7}, Lcom/multitrack/app/ui/EditorState;->getEngine()Lcom/multitrack/app/audio/AudioEngine;

    move-result-object v7

    invoke-virtual {v7}, Lcom/multitrack/app/audio/AudioEngine;->getClipL()Z

    move-result v7

    invoke-static {v3, v7}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$20(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v3, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$clipR$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v2, Lcom/multitrack/app/ui/LevelMeterKt$LevelMeterBar$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v7}, Lcom/multitrack/app/ui/EditorState;->getEngine()Lcom/multitrack/app/audio/AudioEngine;

    move-result-object v7

    invoke-virtual {v7}, Lcom/multitrack/app/audio/AudioEngine;->getClipR()Z

    move-result v7

    invoke-static {v3, v7}, Lcom/multitrack/app/ui/LevelMeterKt;->access$LevelMeterBar$lambda$23(Landroidx/compose/runtime/MutableState;Z)V

    move-object v3, v4

    move-wide v4, v5

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
