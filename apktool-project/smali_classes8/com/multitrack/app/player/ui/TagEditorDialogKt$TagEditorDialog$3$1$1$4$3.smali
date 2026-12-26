.class final Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TagEditorDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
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

.field final synthetic $context:Landroid/content/Context;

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

.field final synthetic $writeAuth:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Landroidx/activity/result/IntentSenderRequest;",
            "Landroidx/activity/result/ActivityResult;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $writePerm:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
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
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/Context;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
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
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Landroidx/activity/result/IntentSenderRequest;",
            "Landroidx/activity/result/ActivityResult;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$context:Landroid/content/Context;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$writePerm:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$message$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$title$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$artist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$album$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$albumArtist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$genre$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$year$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$track$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$disc$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$coverUri$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$lyricsText$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$songs:Ljava/util/List;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$onDismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$progress$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$writeAuth:Landroidx/activity/compose/ManagedActivityResultLauncher;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/TagEditorDialogKt;->access$TagEditorDialog$lambda$31(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v2, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$context:Landroid/content/Context;

    iget-object v3, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$writePerm:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v4, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$message$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$title$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$artist$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$album$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$albumArtist$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$genre$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$year$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$track$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$disc$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$coverUri$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$lyricsText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$songs:Ljava/util/List;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$onDismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$progress$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v20, v1

    iget-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1$1$4$3;->$writeAuth:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object/from16 v21, v1

    invoke-static/range {v2 .. v21}, Lcom/multitrack/app/player/ui/TagEditorDialogKt;->access$TagEditorDialog$save(Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;)V

    :cond_0
    return-void
.end method
