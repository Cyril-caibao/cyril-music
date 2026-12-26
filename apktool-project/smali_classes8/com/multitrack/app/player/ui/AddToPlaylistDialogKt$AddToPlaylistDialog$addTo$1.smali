.class final Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddToPlaylistDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt;->AddToPlaylistDialog$addTo(Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroid/content/Context;JLjava/lang/String;)V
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
    value = "SMAP\nAddToPlaylistDialog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddToPlaylistDialog.kt\ncom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,185:1\n1559#2:186\n1590#2,4:187\n*S KotlinDebug\n*F\n+ 1 AddToPlaylistDialog.kt\ncom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1\n*L\n77#1:186\n77#1:187,4\n*E\n"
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
    c = "com.multitrack.app.player.ui.AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1"
    f = "AddToPlaylistDialog.kt"
    i = {
        0x0
    }
    l = {
        0x4b,
        0x4c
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

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $onDismiss:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playlistId:J

.field final synthetic $playlistName:Ljava/lang/String;

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;JLjava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "J",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-wide p2, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistId:J

    iput-object p4, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$songs:Ljava/util/List;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistName:Ljava/lang/String;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$context:Landroid/content/Context;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v9, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-wide v2, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistId:J

    iget-object v4, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$songs:Ljava/util/List;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistName:Ljava/lang/String;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    iget-object v7, p0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$context:Landroid/content/Context;

    move-object v0, v9

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;-><init>(Lcom/multitrack/app/player/AppContainer;JLjava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/coroutines/Continuation;

    return-object v9
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, p0

    iget v2, v1, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->label:I

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_1
    move-object/from16 v2, p0

    move-object/from16 v4, p1

    iget-object v5, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/PlaylistDao;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v4

    goto :goto_0

    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    move-object/from16 v4, p1

    iget-object v5, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v5}, Lcom/multitrack/app/player/AppContainer;->getDb()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v5

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/PlayerDb;->playlistDao()Lcom/multitrack/app/player/data/PlaylistDao;

    move-result-object v5

    iget-wide v6, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistId:J

    move-object v8, v2

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v5, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->L$0:Ljava/lang/Object;

    iput v3, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->label:I

    invoke-interface {v5, v6, v7, v8}, Lcom/multitrack/app/player/data/PlaylistDao;->maxOrder(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_0

    return-object v0

    :cond_0
    :goto_0
    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_1

    :cond_1
    const/4 v6, -0x1

    :goto_1
    add-int/2addr v6, v3

    nop

    iget-object v7, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$songs:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    iget-wide v13, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistId:J

    const/16 v18, 0x0

    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v7, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    move-object v15, v8

    const/16 v19, 0x0

    const/4 v8, 0x0

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_2
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v21, v8, 0x1

    if-gez v8, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_2
    move-object/from16 v22, v7

    check-cast v22, Lcom/multitrack/app/player/data/SongEntity;

    move/from16 v23, v8

    const/16 v24, 0x0

    new-instance v11, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    invoke-virtual/range {v22 .. v22}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v16

    add-int v25, v6, v23

    const/16 v26, 0x1

    const/16 v27, 0x0

    const-wide/16 v9, 0x0

    move-object v8, v11

    move-object v3, v11

    move-wide v11, v13

    move-wide/from16 v28, v13

    move-wide/from16 v13, v16

    move-object/from16 v30, v15

    move/from16 v15, v25

    move/from16 v16, v26

    move-object/from16 v17, v27

    invoke-direct/range {v8 .. v17}, Lcom/multitrack/app/player/data/PlaylistItemEntity;-><init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v9, v30

    invoke-interface {v9, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v15, v9

    move/from16 v8, v21

    move-wide/from16 v13, v28

    const/4 v3, 0x1

    goto :goto_2

    :cond_3
    move-object v9, v15

    nop

    move-object v3, v9

    check-cast v3, Ljava/util/List;

    nop

    move-object v6, v2

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v7, 0x0

    iput-object v7, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v2, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->label:I

    invoke-interface {v5, v3, v6}, Lcom/multitrack/app/player/data/PlaylistDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_4

    return-object v0

    :cond_4
    move-object v0, v2

    move-object v2, v4

    :goto_3
    iget-object v3, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$songs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "\u300d"

    const/4 v5, 0x1

    if-ne v3, v5, :cond_5

    iget-object v3, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistName:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5df2\u52a0\u5165\u300c"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    goto :goto_4

    :cond_5
    iget-object v3, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$songs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v5, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$playlistName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u5df2\u52a0\u5165 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " \u9996\u5230\u300c"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    :goto_4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$context:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt;->access$AddToPlaylistDialog$toast(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v4, v0, Lcom/multitrack/app/player/ui/AddToPlaylistDialogKt$AddToPlaylistDialog$addTo$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    invoke-interface {v4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
