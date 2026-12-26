.class final Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlaylistsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1;->invoke(Landroid/net/Uri;)V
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
    value = "SMAP\nPlaylistsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,223:1\n1603#2,9:224\n1855#2:233\n1856#2:235\n1612#2:236\n1#3:234\n*S KotlinDebug\n*F\n+ 1 PlaylistsScreen.kt\ncom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1\n*L\n68#1:224,9\n68#1:233\n68#1:235\n68#1:236\n68#1:234\n*E\n"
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
    c = "com.multitrack.app.player.ui.PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1"
    f = "PlaylistsScreen.kt"
    i = {
        0x1,
        0x2
    }
    l = {
        0x43,
        0x44,
        0x45
    }
    m = "invokeSuspend"
    n = {
        "destination$iv$iv",
        "songs"
    }
    s = {
        "L$1",
        "L$0"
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

.field final synthetic $p:Lcom/multitrack/app/player/data/PlaylistEntity;

.field final synthetic $uri:Landroid/net/Uri;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/PlaylistEntity;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$uri:Landroid/net/Uri;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$context:Landroid/content/Context;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$uri:Landroid/net/Uri;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;-><init>(Lcom/multitrack/app/player/AppContainer;Lcom/multitrack/app/player/data/PlaylistEntity;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    iget-object v3, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$0:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v2

    goto/16 :goto_3

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/util/Collection;

    iget-object v11, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/multitrack/app/player/AppContainer;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, v9

    move v9, v6

    move v6, v4

    move-object v4, v3

    move-object/from16 v16, v2

    move-object v2, v0

    move-object/from16 v0, v16

    goto/16 :goto_2

    :pswitch_2
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    goto :goto_0

    :pswitch_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v4, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v4}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v4

    invoke-virtual {v4}, Lcom/multitrack/app/player/data/PlayerDb;->playlistDao()Lcom/multitrack/app/player/data/PlaylistDao;

    move-result-object v4

    iget-object v5, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/PlaylistEntity;->getId()J

    move-result-wide v5

    move-object v7, v2

    check-cast v7, Lkotlin/coroutines/Continuation;

    const/4 v8, 0x1

    iput v8, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->label:I

    invoke-interface {v4, v5, v6, v7}, Lcom/multitrack/app/player/data/PlaylistDao;->items(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_0

    return-object v0

    :cond_0
    move-object/from16 v16, v4

    move-object v4, v3

    move-object/from16 v3, v16

    :goto_0
    check-cast v3, Ljava/lang/Iterable;

    iget-object v5, v2, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v6, 0x0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    const/4 v8, 0x0

    nop

    const/4 v9, 0x0

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-object v11, v5

    move v5, v8

    move-object/from16 v16, v2

    move-object v2, v0

    move-object/from16 v0, v16

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    const/4 v8, 0x0

    check-cast v3, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    const/4 v12, 0x0

    invoke-virtual {v11}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v13

    invoke-virtual {v13}, Lcom/multitrack/app/player/data/PlayerDb;->songDao()Lcom/multitrack/app/player/data/SongDao;

    move-result-object v13

    invoke-virtual {v3}, Lcom/multitrack/app/player/data/PlaylistItemEntity;->getSongId()J

    move-result-wide v14

    iput-object v11, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$0:Ljava/lang/Object;

    iput-object v7, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$1:Ljava/lang/Object;

    iput-object v10, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$2:Ljava/lang/Object;

    const/4 v1, 0x2

    iput v1, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->label:I

    invoke-interface {v13, v14, v15, v0}, Lcom/multitrack/app/player/data/SongDao;->byId(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_1

    return-object v2

    :cond_1
    move-object v1, v10

    move-object v10, v7

    move v7, v8

    move v8, v12

    :goto_2
    check-cast v3, Lcom/multitrack/app/player/data/SongEntity;

    if-eqz v3, :cond_2

    const/4 v8, 0x0

    invoke-interface {v10, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2
    move-object v7, v10

    move-object v10, v1

    move-object/from16 v1, p0

    goto :goto_1

    :cond_3
    nop

    nop

    move-object v1, v7

    check-cast v1, Ljava/util/List;

    nop

    nop

    move-object v3, v1

    sget-object v1, Lcom/multitrack/app/player/data/PlaylistM3u;->INSTANCE:Lcom/multitrack/app/player/data/PlaylistM3u;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$context:Landroid/content/Context;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$uri:Landroid/net/Uri;

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v3, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$0:Ljava/lang/Object;

    const/4 v8, 0x0

    iput-object v8, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$1:Ljava/lang/Object;

    iput-object v8, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->L$2:Ljava/lang/Object;

    const/4 v8, 0x3

    iput v8, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->label:I

    invoke-virtual {v1, v5, v6, v3, v7}, Lcom/multitrack/app/player/data/PlaylistM3u;->export(Landroid/content/Context;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_4

    return-object v2

    :cond_4
    move-object v2, v1

    :goto_3
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, v0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$exportLauncher$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    if-eqz v1, :cond_5

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u5df2\u5bfc\u51fa "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u9996\u5230 M3U"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_5
    const-string v5, "\u5bfc\u51fa\u5931\u8d25"

    :goto_4
    invoke-static {v2, v5}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$18(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
