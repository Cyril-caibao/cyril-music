.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    c = "com.multitrack.app.player.ui.wall.WallViewKt$LatticeWall$2$1"
    f = "WallView.kt"
    i = {}
    l = {
        0xa9
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

.field final synthetic $geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

.field final synthetic $instances$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $keepX:F

.field final synthetic $keepY:F

.field final synthetic $metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

.field final synthetic $overscanX:F

.field final synthetic $overscanY:F

.field final synthetic $stepX:F

.field final synthetic $stepY:F

.field final synthetic $store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

.field final synthetic $total:I

.field final synthetic $vh:F

.field final synthetic $vw:F

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/ui/wall/WallCamera;FFFFLcom/multitrack/app/player/ui/wall/LatticeGeometry;IFFLcom/multitrack/app/player/ui/wall/WallMetrics;FFLcom/multitrack/app/player/ui/wall/WallInstanceStore;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/WallCamera;",
            "FFFF",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "IFF",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            "FF",
            "Lcom/multitrack/app/player/ui/wall/WallInstanceStore;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    move/from16 v2, p2

    iput v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$stepX:F

    move/from16 v3, p3

    iput v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$stepY:F

    move/from16 v4, p4

    iput v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$vw:F

    move/from16 v5, p5

    iput v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$vh:F

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    move/from16 v7, p7

    iput v7, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$total:I

    move/from16 v8, p8

    iput v8, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$overscanX:F

    move/from16 v9, p9

    iput v9, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$overscanY:F

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    move/from16 v11, p11

    iput v11, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$keepX:F

    move/from16 v12, p12

    iput v12, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$keepY:F

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$instances$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v15, 0x2

    move-object/from16 v1, p15

    invoke-direct {v0, v15, v1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 18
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

    new-instance v17, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;

    iget-object v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$stepX:F

    iget v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$stepY:F

    iget v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$vw:F

    iget v6, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$vh:F

    iget-object v7, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v8, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$total:I

    iget v9, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$overscanX:F

    iget v10, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$overscanY:F

    iget-object v11, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iget v12, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$keepX:F

    iget v13, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$keepY:F

    iget-object v14, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$instances$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, v17

    move-object/from16 v16, p2

    invoke-direct/range {v1 .. v16}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;-><init>(Lcom/multitrack/app/player/ui/wall/WallCamera;FFFFLcom/multitrack/app/player/ui/wall/LatticeGeometry;IFFLcom/multitrack/app/player/ui/wall/WallMetrics;FFLcom/multitrack/app/player/ui/wall/WallInstanceStore;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v17, Lkotlin/coroutines/Continuation;

    return-object v17
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 166
    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    .local v0, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_0

    .end local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .local v2, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;
    move-object/from16 v3, p1

    .line 167
    .local v3, "$result":Ljava/lang/Object;
    new-instance v4, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .local v4, "lastX":Lkotlin/jvm/internal/Ref$FloatRef;
    const/high16 v5, 0x7fc00000    # Float.NaN

    iput v5, v4, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 168
    new-instance v6, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    move-object v15, v6

    .local v15, "lastY":Lkotlin/jvm/internal/Ref$FloatRef;
    iput v5, v15, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 169
    new-instance v5, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$1;

    iget-object v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-direct {v5, v6}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$1;-><init>(Lcom/multitrack/app/player/ui/wall/WallCamera;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-static {v5}, Landroidx/compose/runtime/SnapshotStateKt;->snapshotFlow(Lkotlin/jvm/functions/Function0;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v14

    new-instance v21, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;

    iget v7, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$stepX:F

    iget v9, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$stepY:F

    iget v10, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$vw:F

    iget v11, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$vh:F

    iget-object v12, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v13, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$total:I

    iget v8, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$overscanX:F

    iget v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$overscanY:F

    iget-object v5, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iget v1, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$keepX:F

    .end local v3    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    iget v3, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$keepY:F

    move-object/from16 v22, v0

    iget-object v0, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$store:Lcom/multitrack/app/player/ui/wall/WallInstanceStore;

    move-object/from16 v19, v0

    iget-object v0, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->$instances$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v16, v5

    move-object/from16 v5, v21

    move/from16 v17, v6

    move-object v6, v4

    move/from16 v18, v8

    move-object v8, v15

    move-object/from16 v23, v4

    move-object v4, v14

    .end local v4    # "lastX":Lkotlin/jvm/internal/Ref$FloatRef;
    .local v23, "lastX":Lkotlin/jvm/internal/Ref$FloatRef;
    move/from16 v14, v18

    move-object/from16 v24, v15

    .end local v15    # "lastY":Lkotlin/jvm/internal/Ref$FloatRef;
    .local v24, "lastY":Lkotlin/jvm/internal/Ref$FloatRef;
    move/from16 v15, v17

    move/from16 v17, v1

    move/from16 v18, v3

    move-object/from16 v20, v0

    invoke-direct/range {v5 .. v20}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1$2;-><init>(Lkotlin/jvm/internal/Ref$FloatRef;FLkotlin/jvm/internal/Ref$FloatRef;FFFLcom/multitrack/app/player/ui/wall/LatticeGeometry;IFFLcom/multitrack/app/player/ui/wall/WallMetrics;FFLcom/multitrack/app/player/ui/wall/WallInstanceStore;Landroidx/compose/runtime/MutableState;)V

    move-object/from16 v0, v21

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    move-object v1, v2

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;->label:I

    invoke-interface {v4, v0, v1}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v22

    .end local v23    # "lastX":Lkotlin/jvm/internal/Ref$FloatRef;
    .end local v24    # "lastY":Lkotlin/jvm/internal/Ref$FloatRef;
    if-ne v0, v1, :cond_0

    .line 166
    return-object v1

    .line 169
    :cond_0
    move-object v0, v2

    move-object/from16 v2, p1

    .line 182
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$1;
    .local v2, "$result":Ljava/lang/Object;
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
