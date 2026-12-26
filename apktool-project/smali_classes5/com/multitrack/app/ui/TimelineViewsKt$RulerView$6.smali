.class final Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->RulerView(Lcom/multitrack/app/ui/Geom;IFLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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

.field final synthetic $$default:I

.field final synthetic $drawKey:I

.field final synthetic $geom:Lcom/multitrack/app/ui/Geom;

.field final synthetic $onSeek:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onSeekEnd:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onSeekStart:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scrollPx:F


# direct methods
.method constructor <init>(Lcom/multitrack/app/ui/Geom;IFLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/ui/Geom;",
            "IF",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;II)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$geom:Lcom/multitrack/app/ui/Geom;

    iput p2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$drawKey:I

    iput p3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$scrollPx:F

    iput-object p4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$onSeek:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$onSeekStart:Lkotlin/jvm/functions/Function0;

    iput-object p6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$onSeekEnd:Lkotlin/jvm/functions/Function0;

    iput p7, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$$changed:I

    iput p8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$$default:I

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

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 9

    iget-object v0, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$geom:Lcom/multitrack/app/ui/Geom;

    iget v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$drawKey:I

    iget v2, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$scrollPx:F

    iget-object v3, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$onSeek:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$onSeekStart:Lkotlin/jvm/functions/Function0;

    iget-object v5, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$onSeekEnd:Lkotlin/jvm/functions/Function0;

    iget v6, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$$changed:I

    or-int/lit8 v6, v6, 0x1

    invoke-static {v6}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v7

    iget v8, p0, Lcom/multitrack/app/ui/TimelineViewsKt$RulerView$6;->$$default:I

    move-object v6, p1

    invoke-static/range {v0 .. v8}, Lcom/multitrack/app/ui/TimelineViewsKt;->RulerView(Lcom/multitrack/app/ui/Geom;IFLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V

    return-void
.end method
