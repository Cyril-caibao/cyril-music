.class final Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->NavigatorView(Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;FFFFFILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/PointerInputScope;",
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
        "Landroidx/compose/ui/input/pointer/PointerInputScope;"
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
    c = "com.multitrack.app.ui.TimelineViewsKt$NavigatorView$2"
    f = "TimelineViews.kt"
    i = {}
    l = {
        0x2c1
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $g:[F

.field final synthetic $minSpanS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $mode:[I

.field final synthetic $navS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onScrollS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $ppsS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $previewSpan:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $previewStart:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $previewing:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $spanS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $startS:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/State;[FLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;[ILandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;[F",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;[I",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$navS:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$g:[F

    iput-object p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$startS:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$spanS:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$mode:[I

    iput-object p6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewing:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    iput-object p9, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$minSpanS:Landroidx/compose/runtime/State;

    iput-object p10, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$onScrollS:Landroidx/compose/runtime/State;

    iput-object p11, p0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$ppsS:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p12}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 15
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

    move-object v0, p0

    new-instance v14, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;

    iget-object v2, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$navS:Landroidx/compose/runtime/State;

    iget-object v3, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$g:[F

    iget-object v4, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$startS:Landroidx/compose/runtime/State;

    iget-object v5, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$spanS:Landroidx/compose/runtime/State;

    iget-object v6, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$mode:[I

    iget-object v7, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewing:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    iget-object v10, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$minSpanS:Landroidx/compose/runtime/State;

    iget-object v11, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$onScrollS:Landroidx/compose/runtime/State;

    iget-object v12, v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$ppsS:Landroidx/compose/runtime/State;

    move-object v1, v14

    move-object/from16 v13, p2

    invoke-direct/range {v1 .. v13}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;-><init>(Landroidx/compose/runtime/State;[FLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;[ILandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v1, p1

    iput-object v1, v14, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->L$0:Ljava/lang/Object;

    check-cast v14, Lkotlin/coroutines/Continuation;

    return-object v14
.end method

.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->L$0:Ljava/lang/Object;

    check-cast v4, Landroidx/compose/ui/input/pointer/PointerInputScope;

    new-instance v15, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;

    iget-object v7, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$navS:Landroidx/compose/runtime/State;

    iget-object v8, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$g:[F

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$startS:Landroidx/compose/runtime/State;

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$spanS:Landroidx/compose/runtime/State;

    iget-object v11, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$mode:[I

    iget-object v12, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewing:Landroidx/compose/runtime/MutableState;

    iget-object v13, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    iget-object v14, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    move-object v5, v15

    move-object v6, v4

    invoke-direct/range {v5 .. v14}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$1;-><init>(Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/State;[FLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;[ILandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;)V

    check-cast v15, Lkotlin/jvm/functions/Function1;

    new-instance v5, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$2;

    iget-object v6, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewing:Landroidx/compose/runtime/MutableState;

    invoke-direct {v5, v6}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$2;-><init>(Landroidx/compose/runtime/MutableState;)V

    move-object/from16 v16, v5

    check-cast v16, Lkotlin/jvm/functions/Function0;

    new-instance v5, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$3;

    iget-object v6, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewing:Landroidx/compose/runtime/MutableState;

    invoke-direct {v5, v6}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$3;-><init>(Landroidx/compose/runtime/MutableState;)V

    move-object/from16 v17, v5

    check-cast v17, Lkotlin/jvm/functions/Function0;

    new-instance v18, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$4;

    iget-object v7, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$navS:Landroidx/compose/runtime/State;

    iget-object v8, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$g:[F

    iget-object v9, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$minSpanS:Landroidx/compose/runtime/State;

    iget-object v10, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewing:Landroidx/compose/runtime/MutableState;

    iget-object v11, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewStart:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$previewSpan:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$onScrollS:Landroidx/compose/runtime/State;

    iget-object v14, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->$ppsS:Landroidx/compose/runtime/State;

    move-object/from16 v5, v18

    move-object v6, v4

    invoke-direct/range {v5 .. v14}, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2$4;-><init>(Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/State;[FLandroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;)V

    move-object/from16 v9, v18

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x1

    iput v5, v2, Lcom/multitrack/app/ui/TimelineViewsKt$NavigatorView$2;->label:I

    move-object v5, v4

    move-object v6, v15

    move-object/from16 v7, v16

    move-object/from16 v8, v17

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGestures(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_0

    return-object v0

    :cond_0
    move-object v0, v2

    move-object v2, v3

    :goto_0
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
