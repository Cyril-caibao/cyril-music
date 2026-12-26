.class final Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;
.super Lkotlin/jvm/internal/Lambda;
.source "CoverWallScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/CoverWallScreenKt;->CoverWallScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $tapMode$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/WallTapMode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/WallTapMode;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;->$tapMode$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;->$tapMode$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;->$tapMode$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$13(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/ui/WallTapMode;

    move-result-object v1

    sget-object v2, Lcom/multitrack/app/player/ui/WallTapMode;->Lyrics:Lcom/multitrack/app/player/ui/WallTapMode;

    if-ne v1, v2, :cond_0

    sget-object v1, Lcom/multitrack/app/player/ui/WallTapMode;->Player:Lcom/multitrack/app/player/ui/WallTapMode;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/multitrack/app/player/ui/WallTapMode;->Lyrics:Lcom/multitrack/app/player/ui/WallTapMode;

    :goto_0
    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$14(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/ui/WallTapMode;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;->$container:Lcom/multitrack/app/player/AppContainer;

    invoke-virtual {v0}, Lcom/multitrack/app/player/AppContainer;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/player/ui/CoverWallScreenKt$CoverWallScreen$3$9;->$tapMode$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/CoverWallScreenKt;->access$CoverWallScreen$lambda$13(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/ui/WallTapMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/WallTapMode;->getPref()Ljava/lang/String;

    move-result-object v1

    const-string v2, "wall_tap_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
