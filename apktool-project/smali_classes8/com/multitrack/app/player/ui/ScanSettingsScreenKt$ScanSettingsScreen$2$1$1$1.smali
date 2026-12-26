.class final Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ScanSettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->ScanSettingsScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $onBack:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $page$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/ScanPage;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/ScanPage;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$1$1$1;->$onBack:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$1$1$1;->$page$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$1$1$1;->$page$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$ScanSettingsScreen$lambda$5(Landroidx/compose/runtime/MutableState;)Lcom/multitrack/app/player/ui/ScanPage;

    move-result-object v0

    sget-object v1, Lcom/multitrack/app/player/ui/ScanPage;->MAIN:Lcom/multitrack/app/player/ui/ScanPage;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$1$1$1;->$onBack:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$1$1$1;->$page$delegate:Landroidx/compose/runtime/MutableState;

    sget-object v1, Lcom/multitrack/app/player/ui/ScanPage;->MAIN:Lcom/multitrack/app/player/ui/ScanPage;

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$ScanSettingsScreen$lambda$6(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/ui/ScanPage;)V

    :goto_0
    return-void
.end method
