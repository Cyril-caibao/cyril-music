.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;
.super Lkotlin/jvm/internal/Lambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "fmt",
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
.field final synthetic $exportFormat$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/multitrack/app/ui/EditorState;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/EditorState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/EditorState;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->$state:Lcom/multitrack/app/ui/EditorState;

    iput-object p2, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->$exportFormat$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->invoke(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 4

    const-string v0, "fmt"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->$exportFormat$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, p1}, Lcom/multitrack/app/ui/EditorScreenKt;->access$EditorScreen$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->$state:Lcom/multitrack/app/ui/EditorState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/multitrack/app/ui/EditorState;->toggleExport(Z)V

    iget-object v0, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "mix.wav"

    sparse-switch v1, :sswitch_data_0

    :cond_0
    :goto_0
    goto :goto_1

    :sswitch_0
    const-string v1, "flac"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "mix.flac"

    goto :goto_2

    :sswitch_1
    const-string v1, "wav"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :sswitch_2
    const-string v1, "m4a"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const-string v2, "mix.m4a"

    goto :goto_2

    :goto_1
    nop

    :goto_2
    invoke-static {p1}, Lcom/cyril/app/DawExport;->isCylFormat(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/multitrack/app/ui/EditorScreenKt$EditorScreen$5$1$9$1;->$state:Lcom/multitrack/app/ui/EditorState;

    invoke-static {v3, p1}, Lcom/cyril/app/DawExport;->startDirect(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-virtual {v0, v2}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x19fda -> :sswitch_2
        0x1caec -> :sswitch_1
        0x2fff68 -> :sswitch_0
    .end sparse-switch
.end method
