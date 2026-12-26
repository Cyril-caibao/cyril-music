.class final Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;
.super Lkotlin/jvm/internal/Lambda;
.source "EditorScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EditorScreenKt;->EditorMenuPanel(Ljava/lang/String;Lcom/multitrack/app/ui/EditorState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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


# static fields
.field public static final INSTANCE:Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;

    invoke-direct {v0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;-><init>()V

    sput-object v0, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;->INSTANCE:Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/ui/EditorScreenKt$EditorMenuPanel$entries$13;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    sget-object v0, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v0}, Lcom/multitrack/app/model/Project;->getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/multitrack/app/model/Track;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/multitrack/app/model/Track;->setSolo(Z)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method
