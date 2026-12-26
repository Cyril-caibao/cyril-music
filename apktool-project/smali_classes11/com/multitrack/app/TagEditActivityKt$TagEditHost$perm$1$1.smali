.class final Lcom/multitrack/app/TagEditActivityKt$TagEditHost$perm$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TagEditActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/TagEditActivityKt;->TagEditHost(Lcom/multitrack/app/player/AppContainer;Landroid/net/Uri;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
        "granted",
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
.field final synthetic $attempt$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $error$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$perm$1$1;->$attempt$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p2, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$perm$1$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 84
    move-object v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$perm$1$1;->invoke(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Z)V
    .locals 2
    .param p1, "granted"    # Z

    .line 85
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$perm$1$1;->$attempt$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost$lambda$7(Landroidx/compose/runtime/MutableIntState;)I

    move-result v0

    iget-object v1, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$perm$1$1;->$attempt$delegate:Landroidx/compose/runtime/MutableIntState;

    add-int/lit8 v0, v0, 0x1

    invoke-static {v1, v0}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost$lambda$8(Landroidx/compose/runtime/MutableIntState;I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/TagEditActivityKt$TagEditHost$perm$1$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    const-string v1, "\u9700\u8981\u8bfb\u53d6\u97f3\u4e50\u7684\u6743\u9650\uff0c\u624d\u80fd\u7f16\u8f91\u8fd9\u4e2a\u6587\u4ef6\u7684\u6807\u7b7e"

    invoke-static {v0, v1}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 86
    :goto_0
    return-void
.end method
