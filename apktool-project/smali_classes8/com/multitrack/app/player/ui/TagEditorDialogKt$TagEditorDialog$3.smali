.class final Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TagEditorDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTagEditorDialog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TagEditorDialog.kt\ncom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,316:1\n154#2:317\n*S KotlinDebug\n*F\n+ 1 TagEditorDialog.kt\ncom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3\n*L\n198#1:317\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001H\u000b\u00a2\u0006\u0004\u0008\u0002\u0010\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke",
        "(Landroidx/compose/runtime/Composer;I)V"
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

.field final synthetic $currentCover:Ljava/io/File;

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

.field final synthetic $pickCover:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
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

.field final synthetic $single:Z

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
.method constructor <init>(ZLjava/util/List;Ljava/io/File;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Landroidx/activity/compose/ManagedActivityResultLauncher;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Ljava/io/File;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/net/Uri;",
            ">;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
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
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Landroidx/activity/result/IntentSenderRequest;",
            "Landroidx/activity/result/ActivityResult;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    iput-boolean v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$single:Z

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$songs:Ljava/util/List;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$currentCover:Ljava/io/File;

    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$coverUri$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$pickCover:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$title$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$artist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$album$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$albumArtist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$genre$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$lyricsText$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$year$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$track$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$disc$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$message$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$onDismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$progress$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$context:Landroid/content/Context;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$writePerm:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$writeAuth:Landroidx/activity/compose/ManagedActivityResultLauncher;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 40

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    const-string v1, "C197@8065L5517:TagEditorDialog.kt#e73xl1"

    invoke-static {v14, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v15, 0xb

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.multitrack.app.player.ui.TagEditorDialog.<anonymous> (TagEditorDialog.kt:197)"

    const v3, -0x339715e8    # -6.105712E7f

    invoke-static {v3, v15, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/PColors;->getSurface-0d7_KjU()J

    move-result-wide v3

    const/16 v1, 0xe

    const/4 v2, 0x0

    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-static {v1}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v1

    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static {v2, v5, v7, v6}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    move-object v5, v1

    check-cast v5, Landroidx/compose/ui/graphics/Shape;

    new-instance v1, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1;

    move-object/from16 v16, v1

    iget-boolean v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$single:Z

    move/from16 v17, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$songs:Ljava/util/List;

    move-object/from16 v18, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$currentCover:Ljava/io/File;

    move-object/from16 v19, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$coverUri$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v20, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$pickCover:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object/from16 v21, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$title$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v22, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$artist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v23, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$album$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v24, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$albumArtist$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v25, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$genre$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v26, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$lyricsText$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v27, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$year$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v28, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$track$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v29, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$disc$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v30, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$message$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v31, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$onDismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v32, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v33, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$progress$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v34, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$context:Landroid/content/Context;

    move-object/from16 v35, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$writePerm:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object/from16 v36, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v37, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$container:Lcom/multitrack/app/player/AppContainer;

    move-object/from16 v38, v6

    iget-object v6, v0, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3;->$writeAuth:Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-object/from16 v39, v6

    invoke-direct/range {v16 .. v39}, Lcom/multitrack/app/player/ui/TagEditorDialogKt$TagEditorDialog$3$1;-><init>(ZLjava/util/List;Ljava/io/File;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Landroidx/activity/compose/ManagedActivityResultLauncher;)V

    const v6, 0x786d20b3

    invoke-static {v14, v6, v7, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambda(Landroidx/compose/runtime/Composer;IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const v12, 0xc00186

    const/16 v13, 0x78

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v1, v2

    move-object v2, v5

    move-wide v5, v6

    move v7, v8

    move v8, v9

    move-object v9, v11

    move-object/from16 v11, p1

    invoke-static/range {v1 .. v13}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
