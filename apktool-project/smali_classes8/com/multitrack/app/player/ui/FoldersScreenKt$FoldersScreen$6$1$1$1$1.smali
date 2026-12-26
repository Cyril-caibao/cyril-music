.class final Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FoldersScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1;->invoke()V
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
    value = "SMAP\nFoldersScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FoldersScreen.kt\ncom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,321:1\n1559#2:322\n1590#2,4:323\n*S KotlinDebug\n*F\n+ 1 FoldersScreen.kt\ncom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1\n*L\n274#1:322\n274#1:323,4\n*E\n"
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
    c = "com.multitrack.app.player.ui.FoldersScreenKt$FoldersScreen$6$1$1$1$1"
    f = "FoldersScreen.kt"
    i = {
        0x0
    }
    l = {
        0x110,
        0x111
    }
    m = "invokeSuspend"
    n = {
        "dao"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $p:Lcom/multitrack/app/player/data/PlaylistEntity;

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $selecting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/PlaylistEntity;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v6, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/PlaylistEntity;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/multitrack/app/player/data/PlaylistDao;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v3

    goto :goto_0

    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v4}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v4

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/PlayerDb;->playlistDao()Lcom/multitrack/app/player/data/PlaylistDao;

    move-result-object v4

    iget-object v5, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/PlaylistEntity;->getId()J

    move-result-wide v5

    move-object v7, v2

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v4, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->L$0:Ljava/lang/Object;

    const/4 v8, 0x1

    iput v8, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->label:I

    invoke-interface {v4, v5, v6, v7}, Lcom/multitrack/app/player/data/PlaylistDao;->items(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_0

    return-object v0

    :cond_0
    :goto_0
    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    nop

    iget-object v6, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v6}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$9(Landroidx/compose/runtime/MutableState;)Ljava/util/Set;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    iget-object v7, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    const/4 v8, 0x0

    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v6, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v13, v11, 0x1

    if-gez v11, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v14, v6

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v25

    const/4 v14, 0x0

    new-instance v15, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/PlaylistEntity;->getId()J

    move-result-wide v18

    add-int v22, v5, v11

    const/16 v23, 0x1

    const/16 v24, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 p1, v15

    move-wide/from16 v20, v25

    invoke-direct/range {v15 .. v24}, Lcom/multitrack/app/player/data/PlaylistItemEntity;-><init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v11, p1

    invoke-interface {v9, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v11, v13

    goto :goto_1

    :cond_2
    nop

    move-object v5, v9

    check-cast v5, Ljava/util/List;

    nop

    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v7, 0x0

    iput-object v7, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v2, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->label:I

    invoke-interface {v4, v5, v6}, Lcom/multitrack/app/player/data/PlaylistDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    return-object v0

    :cond_3
    move-object v0, v2

    move-object v2, v3

    :goto_2
    iget-object v3, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$selecting$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$7(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v3, v0, Lcom/multitrack/app/player/ui/FoldersScreenKt$FoldersScreen$6$1$1$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/multitrack/app/player/ui/FoldersScreenKt;->access$FoldersScreen$lambda$10(Landroidx/compose/runtime/MutableState;Ljava/util/Set;)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
