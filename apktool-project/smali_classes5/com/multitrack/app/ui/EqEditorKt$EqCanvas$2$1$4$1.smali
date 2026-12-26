.class final Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "EqEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4;->invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/multitrack/app/audio/EqBand;",
        "Lcom/multitrack/app/audio/EqBand;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Lcom/multitrack/app/audio/EqBand;",
        "it",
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
.field final synthetic $nq:F


# direct methods
.method constructor <init>(F)V
    .locals 1

    iput p1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$1;->$nq:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/multitrack/app/audio/EqBand;)Lcom/multitrack/app/audio/EqBand;
    .locals 10

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v6, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$1;->$nq:F

    const/16 v8, 0x2f

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v9}, Lcom/multitrack/app/audio/EqBand;->copy$default(Lcom/multitrack/app/audio/EqBand;ILcom/multitrack/app/audio/EqType;FFFZILjava/lang/Object;)Lcom/multitrack/app/audio/EqBand;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Lcom/multitrack/app/audio/EqBand;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$2$1$4$1;->invoke(Lcom/multitrack/app/audio/EqBand;)Lcom/multitrack/app/audio/EqBand;

    move-result-object v0

    return-object v0
.end method
