.class final Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$3$2;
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


# static fields
.field public static final INSTANCE:Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$3$2;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$3$2;

    invoke-direct {v0}, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$3$2;-><init>()V

    sput-object v0, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$3$2;->INSTANCE:Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$3$2;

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

    invoke-virtual {p0}, Lcom/multitrack/app/ui/EqEditorKt$EqControls$1$3$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    sget-object v0, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    sget-object v1, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v1}, Lcom/multitrack/app/audio/ProQ;->getOutputGainDb()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    const/high16 v2, -0x3e400000    # -24.0f

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/ProQ;->setOutputGainDb(F)V

    return-void
.end method
