.class final Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Bars.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Float;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0007\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "v",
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
.field final synthetic $p:Lcom/multitrack/app/ui/FxParamSpec;


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/FxParamSpec;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1$1$2$1;->$p:Lcom/multitrack/app/ui/FxParamSpec;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1$1$2$1;->invoke(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(F)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1$1$2$1;->$p:Lcom/multitrack/app/ui/FxParamSpec;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/FxParamSpec;->getDecimals()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    iget-object v1, p0, Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1$1$2$1;->$p:Lcom/multitrack/app/ui/FxParamSpec;

    invoke-virtual {v1}, Lcom/multitrack/app/ui/FxParamSpec;->getUnit()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1$1$2$1;->$p:Lcom/multitrack/app/ui/FxParamSpec;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/FxParamSpec;->getDecimals()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "%."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "f%s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p0, Lcom/multitrack/app/ui/BarsKt$EffectDialogWindow$1$1$2$1;->$p:Lcom/multitrack/app/ui/FxParamSpec;

    invoke-virtual {v2}, Lcom/multitrack/app/ui/FxParamSpec;->getUnit()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method
