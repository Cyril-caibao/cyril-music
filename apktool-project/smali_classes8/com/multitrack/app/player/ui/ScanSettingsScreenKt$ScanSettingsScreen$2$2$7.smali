.class final Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;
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
        "Ljava/lang/Boolean;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "on",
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

.field final synthetic $opts$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/ScanSettingsStore$Options;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $store:Lcom/multitrack/app/player/data/ScanSettingsStore;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ScanSettingsStore;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/AppContainer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ScanSettingsStore;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/ScanSettingsStore$Options;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$opts$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->invoke(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Z)V
    .locals 8

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    invoke-virtual {v0, p1}, Lcom/multitrack/app/player/data/ScanSettingsStore;->saveFolderCovers(Z)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$opts$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    invoke-virtual {v1}, Lcom/multitrack/app/player/data/ScanSettingsStore;->load()Lcom/multitrack/app/player/data/ScanSettingsStore$Options;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$ScanSettingsScreen$lambda$3(Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/ScanSettingsStore$Options;)V

    iget-object v2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7$1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7;->$container:Lcom/multitrack/app/player/AppContainer;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$2$7$1;-><init>(Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
