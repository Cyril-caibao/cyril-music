.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWallView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,953:1\n350#2,7:954\n*S KotlinDebug\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4\n*L\n218#1:954,7\n*E\n"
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
    c = "com.multitrack.app.player.ui.wall.WallViewKt$LatticeWall$2$4"
    f = "WallView.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $active:Lcom/multitrack/app/player/ui/wall/WallInstance;

.field final synthetic $currentSongId:J

.field final synthetic $follow:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

.field final synthetic $metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $total:I

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/ui/wall/WallInstance;JLjava/util/List;Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallMetrics;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "J",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "I",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lkotlin/Unit;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    iput-wide p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$currentSongId:J

    iput-object p4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$songs:Ljava/util/List;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iput p6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$total:I

    iput-object p7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iput-object p8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$follow:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v10, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    iget-wide v2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$currentSongId:J

    iget-object v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$songs:Ljava/util/List;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$total:I

    iget-object v7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iget-object v8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$follow:Landroidx/compose/runtime/State;

    move-object v0, v10

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;-><init>(Lcom/multitrack/app/player/ui/wall/WallInstance;JLjava/util/List;Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallMetrics;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v10, Lkotlin/coroutines/Continuation;

    return-object v10
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 215
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    .line 216
    .local v0, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$active:Lcom/multitrack/app/player/ui/wall/WallInstance;

    if-nez v1, :cond_0

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 217
    .local v1, "current":Lcom/multitrack/app/player/ui/wall/WallInstance;
    :cond_0
    iget-wide v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$currentSongId:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    .line 218
    :cond_1
    iget-object v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$songs:Ljava/util/List;

    .local v2, "$this$indexOfFirst$iv":Ljava/util/List;
    iget-wide v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$currentSongId:J

    const/4 v5, 0x0

    .line 954
    .local v5, "$i$f$indexOfFirst":I
    const/4 v6, 0x0

    .line 955
    .local v6, "index$iv":I
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v2    # "$this$indexOfFirst$iv":Ljava/util/List;
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 956
    .local v2, "item$iv":Ljava/lang/Object;
    check-cast v2, Lcom/multitrack/app/player/data/SongEntity;

    .local v2, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v8, 0x0

    .line 218
    .local v8, "$i$a$-indexOfFirst-WallViewKt$LatticeWall$2$4$index$1":I
    invoke-virtual {v2}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v9

    cmp-long v9, v9, v3

    if-nez v9, :cond_2

    const/4 v9, 0x1

    goto :goto_1

    .end local v2    # "it":Lcom/multitrack/app/player/data/SongEntity;
    :cond_2
    const/4 v9, 0x0

    .line 956
    .end local v8    # "$i$a$-indexOfFirst-WallViewKt$LatticeWall$2$4$index$1":I
    :goto_1
    if-eqz v9, :cond_3

    .line 957
    goto :goto_2

    .line 958
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 960
    :cond_4
    const/4 v2, -0x1

    move v6, v2

    .line 218
    .end local v5    # "$i$f$indexOfFirst":I
    .end local v6    # "index$iv":I
    :goto_2
    move v2, v6

    .line 219
    .local v2, "index":I
    if-ltz v2, :cond_9

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getQueueIndex()I

    move-result v3

    if-ne v2, v3, :cond_5

    goto :goto_3

    .line 220
    :cond_5
    iget-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$total:I

    iget-object v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    invoke-static {v3, v4, v1, v5}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->layoutExpandedBlock(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallInstance;Lcom/multitrack/app/player/ui/wall/WallMetrics;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/multitrack/app/player/ui/wall/WallRect;

    if-nez v3, :cond_6

    .line 221
    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRect()Lcom/multitrack/app/player/ui/wall/WallRect;

    move-result-object v3

    .line 220
    :cond_6
    nop

    .line 222
    .local v3, "rect":Lcom/multitrack/app/player/ui/wall/WallRect;
    iget-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$total:I

    iget-object v6, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    invoke-static {v4, v5, v2, v3, v6}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->followInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IILcom/multitrack/app/player/ui/wall/WallRect;Lcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v2

    .end local v2    # "index":I
    .end local v3    # "rect":Lcom/multitrack/app/player/ui/wall/WallRect;
    if-nez v2, :cond_7

    .end local v1    # "current":Lcom/multitrack/app/player/ui/wall/WallInstance;
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 223
    .restart local v1    # "current":Lcom/multitrack/app/player/ui/wall/WallInstance;
    .local v2, "next":Lcom/multitrack/app/player/ui/wall/WallInstance;
    :cond_7
    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    iget-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$4;->$follow:Landroidx/compose/runtime/State;

    invoke-interface {v3}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/jvm/functions/Function1;

    invoke-interface {v3, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    .end local v1    # "current":Lcom/multitrack/app/player/ui/wall/WallInstance;
    .end local v2    # "next":Lcom/multitrack/app/player/ui/wall/WallInstance;
    :cond_8
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 219
    :cond_9
    :goto_3
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
