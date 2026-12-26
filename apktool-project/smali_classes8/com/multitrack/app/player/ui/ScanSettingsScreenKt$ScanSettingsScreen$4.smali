.class final Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;
.super Lkotlin/jvm/internal/Lambda;
.source "ScanSettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "sec",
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

.field final synthetic $minDurOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $opts$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/ScanSettingsStore$Options;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $store:Lcom/multitrack/app/player/data/ScanSettingsStore;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ScanSettingsStore;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ScanSettingsStore;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/ScanSettingsStore$Options;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$opts$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$minDurOpen$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    invoke-virtual {v0, p1}, Lcom/multitrack/app/player/data/ScanSettingsStore;->saveMinDurationSec(I)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$opts$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/ScanSettingsStore;->load()Lcom/multitrack/app/player/data/ScanSettingsStore$Options;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$ScanSettingsScreen$applyAndRescan(Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/ScanSettingsStore$Options;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$4;->$minDurOpen$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$ScanSettingsScreen$lambda$9(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method
