.class final Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "EqEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EqEditorKt;->EqControls(Lcom/multitrack/app/audio/EqBand;ZLandroidx/compose/runtime/Composer;I)V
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
.field final synthetic $selected:Lcom/multitrack/app/audio/EqBand;

.field final synthetic $t:Lcom/multitrack/app/audio/EqType;


# direct methods
.method constructor <init>(Lcom/multitrack/app/audio/EqBand;Lcom/multitrack/app/audio/EqType;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1;->$selected:Lcom/multitrack/app/audio/EqBand;

    iput-object p2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1;->$t:Lcom/multitrack/app/audio/EqType;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    iget-object v0, p0, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1;->$selected:Lcom/multitrack/app/audio/EqBand;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    iget-object v1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1;->$selected:Lcom/multitrack/app/audio/EqBand;

    invoke-virtual {v1}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v1

    new-instance v2, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1$1;

    iget-object v3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1;->$t:Lcom/multitrack/app/audio/EqType;

    invoke-direct {v2, v3}, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$1$1$1$1;-><init>(Lcom/multitrack/app/audio/EqType;)V

    check-cast v2, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1, v2}, Lcom/multitrack/app/audio/ProQ;->update(ILkotlin/jvm/functions/Function1;)V

    :cond_0
    return-void
.end method
