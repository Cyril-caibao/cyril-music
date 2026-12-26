.class final Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TagEditorDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/TagEditorDialogKt;->TagEditorDialog(Lcom/multitrack/app/player/AppContainer;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/activity/result/ActivityResult;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "result",
        "Landroidx/activity/result/ActivityResult;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $album$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $albumArtist$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $artist$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $busy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $coverUri$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $disc$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $genre$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $lyricsText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onDismiss:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $progress$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $title$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $track$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $year$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/net/Uri;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$title$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$artist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$album$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$albumArtist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$genre$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$year$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$track$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$disc$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$coverUri$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$lyricsText$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$songs:Ljava/util/List;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$progress$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/activity/result/ActivityResult;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->invoke(Landroidx/activity/result/ActivityResult;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/activity/result/ActivityResult;)V
    .locals 21

    move-object/from16 v0, p0

    const-string v1, "result"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroidx/activity/result/ActivityResult;->getResultCode()I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    iget-object v4, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$title$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$artist$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$album$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$albumArtist$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$genre$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$year$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$track$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$disc$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$coverUri$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$lyricsText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$songs:Ljava/util/List;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$progress$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v20, v1

    invoke-static/range {v4 .. v20}, Lcom/multitrack/app/player/ui/TagEditorDialogKt;->access$TagEditorDialog$persist(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$writeAuth$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const-string v3, "\u6ca1\u6709\u83b7\u5f97\u8fd9\u4e9b\u6587\u4ef6\u7684\u5199\u6743\u9650\uff0c\u6807\u7b7e\u672a\u4fee\u6539"

    invoke-static {v1, v3}, Lcom/multitrack/app/player/ui/TagEditorDialogKt;->access$TagEditorDialog$lambda$38(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
