.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;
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
    value = "SMAP\nWallView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,953:1\n350#2,7:954\n*S KotlinDebug\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2\n*L\n190#1:954,7\n*E\n"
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
    c = "com.multitrack.app.player.ui.wall.WallViewKt$LatticeWall$2$2"
    f = "WallView.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

.field final synthetic $currentSongId:J

.field final synthetic $geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

.field final synthetic $metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

.field final synthetic $seeded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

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

.field final synthetic $vh:F

.field final synthetic $vw:F

.field label:I


# direct methods
.method constructor <init>(JLjava/util/List;Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IFLcom/multitrack/app/player/ui/wall/WallCamera;FLcom/multitrack/app/player/ui/wall/WallMetrics;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "IF",
            "Lcom/multitrack/app/player/ui/wall/WallCamera;",
            "F",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;",
            ">;)V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$currentSongId:J

    iput-object p3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$songs:Ljava/util/List;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iput p5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$total:I

    iput p6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vw:F

    iput-object p7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iput p8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vh:F

    iput-object p9, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iput-object p10, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$seeded$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v12, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;

    iget-wide v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$currentSongId:J

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$songs:Ljava/util/List;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v5, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$total:I

    iget v6, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vw:F

    iget-object v7, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    iget v8, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vh:F

    iget-object v9, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    iget-object v10, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$seeded$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v12

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;-><init>(JLjava/util/List;Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IFLcom/multitrack/app/player/ui/wall/WallCamera;FLcom/multitrack/app/player/ui/wall/WallMetrics;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v12, Lkotlin/coroutines/Continuation;

    return-object v12
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 186
    iget v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    .line 187
    .local v0, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$seeded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2;->access$invoke$lambda$8(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 188
    :cond_0
    iget-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$seeded$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2;->access$invoke$lambda$9(Landroidx/compose/runtime/MutableState;Z)V

    .line 189
    iget-wide v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$currentSongId:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_1

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 190
    :cond_1
    iget-object v1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$songs:Ljava/util/List;

    .local v1, "$this$indexOfFirst$iv":Ljava/util/List;
    iget-wide v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$currentSongId:J

    const/4 v5, 0x0

    .line 954
    .local v5, "$i$f$indexOfFirst":I
    const/4 v6, 0x0

    .line 955
    .local v6, "index$iv":I
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v1    # "$this$indexOfFirst$iv":Ljava/util/List;
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 956
    .local v1, "item$iv":Ljava/lang/Object;
    check-cast v1, Lcom/multitrack/app/player/data/SongEntity;

    .local v1, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v8, 0x0

    .line 190
    .local v8, "$i$a$-indexOfFirst-WallViewKt$LatticeWall$2$2$index$1":I
    invoke-virtual {v1}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v9

    cmp-long v9, v9, v3

    if-nez v9, :cond_2

    move v1, v2

    goto :goto_1

    .end local v1    # "it":Lcom/multitrack/app/player/data/SongEntity;
    :cond_2
    const/4 v1, 0x0

    .line 956
    .end local v8    # "$i$a$-indexOfFirst-WallViewKt$LatticeWall$2$2$index$1":I
    :goto_1
    if-eqz v1, :cond_3

    .line 957
    goto :goto_2

    .line 958
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 960
    :cond_4
    const/4 v1, -0x1

    move v6, v1

    .line 190
    .end local v5    # "$i$f$indexOfFirst":I
    .end local v6    # "index$iv":I
    :goto_2
    move v1, v6

    .line 191
    .local v1, "index":I
    if-gez v1, :cond_5

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    .line 192
    :cond_5
    nop

    .line 193
    iget-object v7, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$geometry:Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    iget v8, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$total:I

    .line 194
    iget v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vw:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getX()F

    move-result v4

    sub-float v10, v2, v4

    iget v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vh:F

    div-float/2addr v2, v3

    iget-object v3, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v3}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getY()F

    move-result v3

    sub-float v11, v2, v3

    iget-object v12, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$metrics:Lcom/multitrack/app/player/ui/wall/WallMetrics;

    .line 192
    move v9, v1

    invoke-static/range {v7 .. v12}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->locateNearestInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIFFLcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v2

    if-nez v2, :cond_6

    .line 195
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    .line 196
    .local v2, "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    :cond_6
    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRect()Lcom/multitrack/app/player/ui/wall/WallRect;

    move-result-object v3

    iget v4, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vw:F

    iget v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$vh:F

    invoke-static {v3, v4, v5}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->cameraToCenter(Lcom/multitrack/app/player/ui/wall/WallRect;FF)Lkotlin/Pair;

    move-result-object v3

    invoke-virtual {v3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .local v4, "tx":F
    invoke-virtual {v3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .line 197
    .local v3, "ty":F
    iget-object v5, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$LatticeWall$2$2;->$camera:Lcom/multitrack/app/player/ui/wall/WallCamera;

    invoke-virtual {v5, v4, v3}, Lcom/multitrack/app/player/ui/wall/WallCamera;->set(FF)V

    .line 198
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
