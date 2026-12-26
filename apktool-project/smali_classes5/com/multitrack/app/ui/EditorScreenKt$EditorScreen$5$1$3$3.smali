.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;
.super Lkotlin/jvm/internal/Lambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $micPermission:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroid/content/Context;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$micPermission:Landroidx/activity/compose/ManagedActivityResultLauncher;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/EditorState;->closeMenu()V

    iget-object v0, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$context:Landroid/content/Context;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v2}, Lcom/multitrack/app/ui/EditorState;->getRecording()Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$micPermission:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-virtual {v2, v1}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$3$3;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-virtual {v1}, Lcom/multitrack/app/ui/EditorState;->toggleRecord()V

    :goto_2
    return-void
.end method
