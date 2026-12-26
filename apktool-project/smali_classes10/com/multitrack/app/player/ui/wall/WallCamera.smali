.class final Lcom/multitrack/app/player/ui/wall/WallCamera;
.super Ljava/lang/Object;
.source "WallView.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWallView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallCamera\n+ 2 SnapshotFloatState.kt\nandroidx/compose/runtime/PrimitiveSnapshotStateKt__SnapshotFloatStateKt\n*L\n1#1,953:1\n76#2:954\n109#2,2:955\n76#2:957\n109#2,2:958\n*S KotlinDebug\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallCamera\n*L\n430#1:954\n430#1:955,2\n432#1:957\n432#1:958,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000c\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u0006J\u0016\u0010\u0018\u001a\u00020\u00132\u0006\u0010\u0019\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u0006J,\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u001c\u001a\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u00062\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u001fJ\u0016\u0010 \u001a\u00020\u00132\u0006\u0010!\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u0006J\u0006\u0010#\u001a\u00020\u0013R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u000c\u0010\r\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR+\u0010\u000e\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0011\u0010\r\u001a\u0004\u0008\u000f\u0010\t\"\u0004\u0008\u0010\u0010\u000b\u00a8\u0006$"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/wall/WallCamera;",
        "",
        "()V",
        "job",
        "Lkotlinx/coroutines/Job;",
        "<set-?>",
        "",
        "x",
        "getX",
        "()F",
        "setX",
        "(F)V",
        "x$delegate",
        "Landroidx/compose/runtime/MutableFloatState;",
        "y",
        "getY",
        "setY",
        "y$delegate",
        "fling",
        "",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "vx",
        "vy",
        "move",
        "dx",
        "dy",
        "panTo",
        "tx",
        "ty",
        "spec",
        "Landroidx/compose/animation/core/AnimationSpec;",
        "set",
        "nx",
        "ny",
        "stop",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private job:Lkotlinx/coroutines/Job;

.field private final x$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final y$delegate:Landroidx/compose/runtime/MutableFloatState;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 430
    const/4 v0, 0x0

    invoke-static {v0}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object v1

    iput-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->x$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 432
    invoke-static {v0}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object v0

    iput-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->y$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 429
    return-void
.end method

.method public static final synthetic access$setX(Lcom/multitrack/app/player/ui/wall/WallCamera;F)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/ui/wall/WallCamera;
    .param p1, "<set-?>"    # F

    .line 429
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/ui/wall/WallCamera;->setX(F)V

    return-void
.end method

.method public static final synthetic access$setY(Lcom/multitrack/app/player/ui/wall/WallCamera;F)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/ui/wall/WallCamera;
    .param p1, "<set-?>"    # F

    .line 429
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/ui/wall/WallCamera;->setY(F)V

    return-void
.end method

.method private final setX(F)V
    .locals 3
    .param p1, "<set-?>"    # F

    .line 430
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->x$delegate:Landroidx/compose/runtime/MutableFloatState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableFloatState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 955
    .local v2, "$i$f$setValue":I
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    .line 956
    nop

    .line 430
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableFloatState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$setValue":I
    return-void
.end method

.method private final setY(F)V
    .locals 3
    .param p1, "<set-?>"    # F

    .line 432
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->y$delegate:Landroidx/compose/runtime/MutableFloatState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableFloatState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 958
    .local v2, "$i$f$setValue":I
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    .line 959
    nop

    .line 432
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableFloatState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$setValue":I
    return-void
.end method


# virtual methods
.method public final fling(Lkotlinx/coroutines/CoroutineScope;FF)V
    .locals 8
    .param p1, "scope"    # Lkotlinx/coroutines/CoroutineScope;
    .param p2, "vx"    # F
    .param p3, "vy"    # F

    const-string v0, "scope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 470
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->stop()V

    .line 471
    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p3, p0, v1}, Lcom/multitrack/app/player/ui/wall/WallCamera$fling$1;-><init>(FFLcom/multitrack/app/player/ui/wall/WallCamera;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->job:Lkotlinx/coroutines/Job;

    .line 487
    return-void
.end method

.method public final getX()F
    .locals 3

    .line 430
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->x$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast v0, Landroidx/compose/runtime/FloatState;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/FloatState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 954
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result v0

    .line 430
    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/FloatState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    return v0
.end method

.method public final getY()F
    .locals 3

    .line 432
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->y$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast v0, Landroidx/compose/runtime/FloatState;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/FloatState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 957
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result v0

    .line 432
    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/FloatState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    return v0
.end method

.method public final move(FF)V
    .locals 1
    .param p1, "dx"    # F
    .param p2, "dy"    # F

    .line 448
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getX()F

    move-result v0

    add-float/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->setX(F)V

    .line 449
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getY()F

    move-result v0

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->setY(F)V

    .line 450
    return-void
.end method

.method public final panTo(Lkotlinx/coroutines/CoroutineScope;FFLandroidx/compose/animation/core/AnimationSpec;)V
    .locals 11
    .param p1, "scope"    # Lkotlinx/coroutines/CoroutineScope;
    .param p2, "tx"    # F
    .param p3, "ty"    # F
    .param p4, "spec"    # Landroidx/compose/animation/core/AnimationSpec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "FF",
            "Landroidx/compose/animation/core/AnimationSpec<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spec"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 453
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->stop()V

    .line 454
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getX()F

    move-result v0

    .line 455
    .local v0, "sx":F
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->getY()F

    move-result v9

    .line 456
    .local v9, "sy":F
    new-instance v10, Lcom/multitrack/app/player/ui/wall/WallCamera$panTo$1;

    const/4 v8, 0x0

    move-object v1, v10

    move-object v2, p4

    move-object v3, p0

    move v4, v0

    move v5, p2

    move v6, v9

    move v7, p3

    invoke-direct/range {v1 .. v8}, Lcom/multitrack/app/player/ui/wall/WallCamera$panTo$1;-><init>(Landroidx/compose/animation/core/AnimationSpec;Lcom/multitrack/app/player/ui/wall/WallCamera;FFFFLkotlin/coroutines/Continuation;)V

    move-object v4, v10

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->job:Lkotlinx/coroutines/Job;

    .line 462
    return-void
.end method

.method public final set(FF)V
    .locals 0
    .param p1, "nx"    # F
    .param p2, "ny"    # F

    .line 442
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallCamera;->stop()V

    .line 443
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/ui/wall/WallCamera;->setX(F)V

    .line 444
    invoke-direct {p0, p2}, Lcom/multitrack/app/player/ui/wall/WallCamera;->setY(F)V

    .line 445
    return-void
.end method

.method public final stop()V
    .locals 3

    .line 437
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->job:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 438
    :cond_0
    iput-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallCamera;->job:Lkotlinx/coroutines/Job;

    .line 439
    return-void
.end method
