.class final Lcom/multitrack/app/ui/BarsKt$EffectMenuWindow$2$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Bars.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/BarsKt;->EffectMenuWindow(Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $item:Lcom/multitrack/app/ui/AuItem;

.field final synthetic $onClose:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function0;Lcom/multitrack/app/ui/AuItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/multitrack/app/ui/AuItem;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/BarsKt$EffectMenuWindow$2$2$1$1;->$onClose:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/multitrack/app/ui/BarsKt$EffectMenuWindow$2$2$1$1;->$item:Lcom/multitrack/app/ui/AuItem;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/ui/BarsKt$EffectMenuWindow$2$2$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$EffectMenuWindow$2$2$1$1;->$onClose:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$EffectMenuWindow$2$2$1$1;->$item:Lcom/multitrack/app/ui/AuItem;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/AuItem;->getAction()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/cyril/app/CyrCrashGuard;->report(Ljava/lang/Throwable;)V

    return-void
.end method
