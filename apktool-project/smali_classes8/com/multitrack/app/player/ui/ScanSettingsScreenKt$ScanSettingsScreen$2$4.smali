.class final Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;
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
        "Ljava/util/Set<",
        "+",
        "Ljava/lang/String;",
        ">;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "dirs",
        "",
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

.field final synthetic $store:Lcom/multitrack/app/player/data/ScanSettingsStore;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/ScanSettingsStore;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/ScanSettingsStore;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/data/ScanSettingsStore$Options;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->$opts$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/util/Set;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->invoke(Ljava/util/Set;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "dirs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    invoke-virtual {v0, p1}, Lcom/multitrack/app/player/data/ScanSettingsStore;->saveExcludes(Ljava/util/Set;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->$opts$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$ScanSettingsScreen$2$4;->$store:Lcom/multitrack/app/player/data/ScanSettingsStore;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/ScanSettingsStore;->load()Lcom/multitrack/app/player/data/ScanSettingsStore$Options;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$ScanSettingsScreen$applyAndRescan(Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Lcom/multitrack/app/player/data/ScanSettingsStore$Options;)V

    return-void
.end method
