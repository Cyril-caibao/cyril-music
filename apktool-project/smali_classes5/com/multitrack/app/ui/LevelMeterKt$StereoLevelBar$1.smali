.class final Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;
.super Lkotlin/jvm/internal/Lambda;
.source "LevelMeter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/LevelMeterKt;->StereoLevelBar(FFFFLandroid/graphics/Paint;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLevelMeter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LevelMeter.kt\ncom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,353:1\n154#2:354\n164#2:355\n*S KotlinDebug\n*F\n+ 1 LevelMeter.kt\ncom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1\n*L\n242#1:354\n243#1:355\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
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
.field final synthetic $dbL:F

.field final synthetic $dbR:F

.field final synthetic $peakDbL:F

.field final synthetic $peakDbR:F

.field final synthetic $tickPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(FFLandroid/graphics/Paint;FF)V
    .locals 1

    iput p1, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$dbL:F

    iput p2, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$peakDbL:F

    iput-object p3, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$tickPaint:Landroid/graphics/Paint;

    iput p4, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$dbR:F

    iput p5, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$peakDbR:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$top(FFI)F
    .locals 1

    if-nez p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    add-float v0, p0, p1

    :goto_0
    return v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 9

    const-string v0, "$this$Canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x8

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v0

    const-wide/high16 v1, 0x4004000000000000L    # 2.5

    const/4 v3, 0x0

    double-to-float v4, v1

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-interface {p1, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    iget v2, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$dbL:F

    iget v3, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$peakDbL:F

    const/4 v1, 0x0

    invoke-static {v0, v8, v1}, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->invoke$top(FFI)F

    move-result v4

    iget-object v6, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$tickPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    move-object v1, p1

    move v5, v0

    invoke-static/range {v1 .. v7}, Lcom/multitrack/app/ui/LevelMeterKt;->access$drawBar(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFLandroid/graphics/Paint;Z)V

    iget v2, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$dbR:F

    iget v3, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$peakDbR:F

    const/4 v1, 0x1

    invoke-static {v0, v8, v1}, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->invoke$top(FFI)F

    move-result v4

    iget-object v6, p0, Lcom/multitrack/app/ui/LevelMeterKt$StereoLevelBar$1;->$tickPaint:Landroid/graphics/Paint;

    const/4 v7, 0x1

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lcom/multitrack/app/ui/LevelMeterKt;->access$drawBar(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFLandroid/graphics/Paint;Z)V

    return-void
.end method
