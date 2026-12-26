.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt;->WallPoster(Lcom/multitrack/app/player/ui/wall/WallInstance;ILcom/multitrack/app/player/ui/wall/WallRect;Lcom/multitrack/app/player/data/SongEntity;Lcom/multitrack/app/player/data/ArtRepository;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/State;ZZZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nWallView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,953:1\n1#2:954\n*E\n"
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
    c = "com.multitrack.app.player.ui.wall.WallViewKt$WallPoster$1"
    f = "WallView.kt"
    i = {}
    l = {
        0x20a,
        0x20c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $art:Lcom/multitrack/app/player/data/ArtRepository;

.field final synthetic $cover$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/graphics/ImageBitmap;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ArtRepository;Lcom/multitrack/app/player/data/SongEntity;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ArtRepository;",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/graphics/ImageBitmap;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$art:Lcom/multitrack/app/player/data/ArtRepository;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$cover$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$art:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$cover$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;-><init>(Lcom/multitrack/app/player/data/ArtRepository;Lcom/multitrack/app/player/data/SongEntity;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 521
    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .local p1, "$result":Ljava/lang/Object;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p1

    goto/16 :goto_3

    .end local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object v1, p0

    .local v1, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "$i$a$-runCatching-WallViewKt$WallPoster$1$file$1":I
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v3, v2

    move-object v2, v1

    move-object v1, p1

    goto :goto_0

    .end local v1    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .end local v2    # "$i$a$-runCatching-WallViewKt$WallPoster$1$file$1":I
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .restart local v1    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 522
    .local v2, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v3, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$art:Lcom/multitrack/app/player/data/ArtRepository;

    iget-object v4, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    .end local v2    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 954
    const/4 v2, 0x0

    .line 522
    .local v2, "$i$a$-runCatching-WallViewKt$WallPoster$1$file$1":I
    const/4 v5, 0x1

    iput v5, v1, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->label:I

    invoke-virtual {v3, v4, v1}, Lcom/multitrack/app/player/data/ArtRepository;->artFor(Lcom/multitrack/app/player/data/SongEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v3, v0, :cond_0

    .line 521
    return-object v0

    .line 522
    :cond_0
    move-object v7, v1

    move-object v1, p1

    move-object p1, v3

    move v3, v2

    move-object v2, v7

    .end local p1    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    .local v2, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .local v3, "$i$a$-runCatching-WallViewKt$WallPoster$1$file$1":I
    :goto_0
    :try_start_2
    check-cast p1, Ljava/io/File;

    .end local v3    # "$i$a$-runCatching-WallViewKt$WallPoster$1$file$1":I
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v7, v2

    move-object v2, p1

    move-object p1, v1

    move-object v1, v7

    goto :goto_1

    .end local v2    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .local v1, "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_1
    move-exception v2

    :goto_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v1

    move-object v1, p1

    move-object p1, v2

    move-object v2, v7

    .end local p1    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    .restart local v2    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    :goto_2
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    move-object p1, v4

    :cond_1
    check-cast p1, Ljava/io/File;

    if-nez p1, :cond_2

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 524
    .local p1, "file":Ljava/io/File;
    :cond_2
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1$loaded$1;

    iget-object v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-direct {v5, v6, p1, v4}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1$loaded$1;-><init>(Lcom/multitrack/app/player/data/SongEntity;Ljava/io/File;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v4, v2

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v6, 0x2

    iput v6, v2, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->label:I

    invoke-static {v3, v5, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local p1    # "file":Ljava/io/File;
    if-ne p1, v0, :cond_3

    .line 521
    return-object v0

    .line 524
    :cond_3
    move-object v0, v2

    .line 521
    .end local v2    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    .restart local v0    # "this":Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;
    :goto_3
    check-cast p1, Landroidx/compose/ui/graphics/ImageBitmap;

    .line 525
    .local p1, "loaded":Landroidx/compose/ui/graphics/ImageBitmap;
    if-eqz p1, :cond_4

    iget-object v2, v0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallPoster$1;->$cover$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2, p1}, Lcom/multitrack/app/player/ui/wall/WallViewKt;->access$WallPoster$lambda$6(Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/graphics/ImageBitmap;)V

    .line 526
    .end local p1    # "loaded":Landroidx/compose/ui/graphics/ImageBitmap;
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
