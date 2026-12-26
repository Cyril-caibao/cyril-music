.class final Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;
.super Lkotlin/jvm/internal/Lambda;
.source "PlaylistsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $exporting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $menu$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $p:Lcom/multitrack/app/player/data/PlaylistEntity;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/PlaylistEntity;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/PlaylistEntity;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 8

    iget-object v0, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2;->access$invoke$lambda$7$lambda$6$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/PlaylistsScreenKt;->access$PlaylistsScreen$lambda$9(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/PlaylistEntity;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/PlaylistsScreenKt$PlaylistsScreen$1$2$2$1$2$3$2;->$p:Lcom/multitrack/app/player/data/PlaylistEntity;

    invoke-virtual {v1}, Lcom/multitrack/app/player/data/PlaylistEntity;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/16 v3, 0x2f

    const/16 v4, 0x5f

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".m3u"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method
