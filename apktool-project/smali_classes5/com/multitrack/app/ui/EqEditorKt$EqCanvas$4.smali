.class final Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;
.super Lkotlin/jvm/internal/Lambda;
.source "EqEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/EqEditorKt;->EqCanvas([FFFLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $$changed:I

.field final synthetic $levelDbL:F

.field final synthetic $levelDbR:F

.field final synthetic $modifier:Landroidx/compose/ui/Modifier;

.field final synthetic $spectrum:[F


# direct methods
.method constructor <init>([FFFLandroidx/compose/ui/Modifier;I)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$spectrum:[F

    iput p2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$levelDbL:F

    iput p3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$levelDbR:F

    iput-object p4, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$modifier:Landroidx/compose/ui/Modifier;

    iput p5, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$$changed:I

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 6

    iget-object v0, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$spectrum:[F

    iget v1, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$levelDbL:F

    iget v2, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$levelDbR:F

    iget-object v3, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$modifier:Landroidx/compose/ui/Modifier;

    iget v4, p0, Lcom/multitrack/app/ui/EqEditorKt$EqCanvas$4;->$$changed:I

    or-int/lit8 v4, v4, 0x1

    invoke-static {v4}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v5

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/ui/EqEditorKt;->access$EqCanvas([FFFLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
