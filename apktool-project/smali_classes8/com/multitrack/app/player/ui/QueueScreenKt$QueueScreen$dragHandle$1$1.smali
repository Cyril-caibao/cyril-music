.class final Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "QueueScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroidx/compose/ui/geometry/Offset;",
        "invoke-k-4lQ0M",
        "(J)V"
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
.field final synthetic $dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $index:I

.field final synthetic $itemId:Ljava/lang/Long;

.field final synthetic $localEntries$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $serverEntries$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Ljava/lang/Long;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    iput p1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$index:I

    iput-object p2, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$itemId:Ljava/lang/Long;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 4

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$localEntries$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$serverEntries$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$18(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$21(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$24(Landroidx/compose/runtime/MutableState;Z)V

    iget v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$index:I

    iget-object v1, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$dragIndex$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1, v0}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$30(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/QueueScreenKt$QueueScreen$dragHandle$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/multitrack/app/player/ui/QueueScreenKt;->access$QueueScreen$lambda$33(Landroidx/compose/runtime/MutableFloatState;F)V

    return-void
.end method
