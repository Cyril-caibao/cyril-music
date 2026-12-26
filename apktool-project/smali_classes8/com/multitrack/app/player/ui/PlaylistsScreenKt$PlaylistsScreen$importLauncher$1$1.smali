.class final Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlaylistsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1;->invoke(Landroid/net/Uri;)V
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
    value = "SMAP\nPlaylistsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,223:1\n1559#2:224\n1590#2,4:225\n*S KotlinDebug\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1\n*L\n87#1:224\n87#1:225,4\n*E\n"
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
    c = "com.multitrack.app.player.ui.PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1"
    f = "PlaylistsScreen.kt"
    i = {
        0x2,
        0x2,
        0x2,
        0x3,
        0x3
    }
    l = {
        0x4f,
        0x50,
        0x56,
        0x57
    }
    m = "invokeSuspend"
    n = {
        "matched",
        "dao",
        "n",
        "matched",
        "n"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $uri:Landroid/net/Uri;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$uri:Landroid/net/Uri;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v6, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$uri:Landroid/net/Uri;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    iget-object v3, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$1:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/PlaylistDao;

    iget-object v6, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$0:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v3

    goto/16 :goto_2

    :pswitch_2
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    goto :goto_1

    :pswitch_3
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    goto :goto_0

    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v4}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v4

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/PlayerDb;->songDao()Lcom/multitrack/app/player/data/SongDao;

    move-result-object v4

    move-object v5, v2

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v6, 0x1

    iput v6, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->label:I

    invoke-interface {v4, v5}, Lcom/multitrack/app/player/data/SongDao;->allOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_0

    return-object v0

    :cond_0
    move-object/from16 v30, v4

    move-object v4, v3

    move-object/from16 v3, v30

    :goto_0
    check-cast v3, Ljava/util/List;

    sget-object v5, Lcom/multitrack/app/player/data/PlaylistM3u;->INSTANCE:Lcom/multitrack/app/player/data/PlaylistM3u;

    iget-object v6, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$context:Landroid/content/Context;

    iget-object v7, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$uri:Landroid/net/Uri;

    move-object v8, v2

    check-cast v8, Lkotlin/coroutines/Continuation;

    const/4 v9, 0x2

    iput v9, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->label:I

    invoke-virtual {v5, v6, v7, v3, v8}, Lcom/multitrack/app/player/data/PlaylistM3u;->import(Landroid/content/Context;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_1

    return-object v0

    :cond_1
    :goto_1
    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v0, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const-string v5, "M3U \u91cc\u6ca1\u6709\u5339\u914d\u5230\u5e93\u5185\u7684\u6b4c\u66f2"

    invoke-static {v0, v5}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$18(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_2
    iget-object v5, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v5}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v5

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/PlayerDb;->playlistDao()Lcom/multitrack/app/player/data/PlaylistDao;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const v8, 0x186a0

    int-to-long v8, v8

    rem-long/2addr v6, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5bfc\u5165 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v15, Lcom/multitrack/app/player/data/PlaylistEntity;

    const/4 v13, 0x5

    const/4 v14, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v11, 0x0

    move-object v7, v15

    move-object v10, v6

    invoke-direct/range {v7 .. v14}, Lcom/multitrack/app/player/data/PlaylistEntity;-><init>(JLjava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v7, v2

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v3, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$0:Ljava/lang/Object;

    iput-object v5, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$1:Ljava/lang/Object;

    iput-object v6, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$2:Ljava/lang/Object;

    const/4 v8, 0x3

    iput v8, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->label:I

    invoke-interface {v5, v15, v7}, Lcom/multitrack/app/player/data/PlaylistDao;->insert(Lcom/multitrack/app/player/data/PlaylistEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_3

    return-object v0

    :cond_3
    move-object/from16 v30, v6

    move-object v6, v3

    move-object v3, v4

    move-object/from16 v4, v30

    :goto_2
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v18

    move-object v7, v6

    check-cast v7, Ljava/lang/Iterable;

    const/16 v20, 0x0

    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v7, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    move-object v13, v8

    check-cast v13, Ljava/util/Collection;

    const/16 v21, 0x0

    const/4 v8, 0x0

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    move v15, v8

    :goto_3
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v23, v15, 0x1

    if-gez v15, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_4
    move-object/from16 v24, v7

    check-cast v24, Lcom/multitrack/app/player/data/SongEntity;

    const/16 v25, 0x0

    new-instance v14, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    invoke-virtual/range {v24 .. v24}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v16

    const/16 v26, 0x1

    const/16 v27, 0x0

    const-wide/16 v9, 0x0

    move-object v8, v14

    move-wide/from16 v11, v18

    move-object/from16 v28, v13

    move-object/from16 v29, v14

    move-wide/from16 v13, v16

    move/from16 v16, v26

    move-object/from16 v17, v27

    invoke-direct/range {v8 .. v17}, Lcom/multitrack/app/player/data/PlaylistItemEntity;-><init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v8, v28

    move-object/from16 v9, v29

    invoke-interface {v8, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v13, v8

    move/from16 v15, v23

    goto :goto_3

    :cond_5
    move-object v8, v13

    nop

    move-object v7, v8

    check-cast v7, Ljava/util/List;

    nop

    move-object v8, v2

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v6, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$0:Ljava/lang/Object;

    iput-object v4, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$1:Ljava/lang/Object;

    const/4 v9, 0x0

    iput-object v9, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->L$2:Ljava/lang/Object;

    const/4 v9, 0x4

    iput v9, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->label:I

    invoke-interface {v5, v7, v8}, Lcom/multitrack/app/player/data/PlaylistDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_6

    return-object v0

    :cond_6
    move-object v0, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v6

    :goto_4
    iget-object v5, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$importLauncher$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u5df2\u5bfc\u5165 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u9996\u5230\u300c"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\u300d"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$18(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    move-object v4, v2

    move-object v2, v0

    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
