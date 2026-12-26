.class final Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ScanSettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1;->invoke(Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $min$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onSave:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $sec$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;->$onSave:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;->$min$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;->$sec$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;->$onSave:Lkotlin/jvm/functions/Function1;

    sget-object v1, Lcom/multitrack/app/player/data/ScanFilter;->INSTANCE:Lcom/multitrack/app/player/data/ScanFilter;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;->$min$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$MinDurationDialog$lambda$48(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$MinDurationDialog$1$1$1;->$sec$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$MinDurationDialog$lambda$51(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/multitrack/app/player/data/ScanFilter;->parseDurationSec(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
