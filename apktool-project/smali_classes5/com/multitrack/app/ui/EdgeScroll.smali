.class public final Lcom/multitrack/app/ui/EdgeScroll;
.super Ljava/lang/Object;
.source "EdgeScroll.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\r\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J&\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\u0004J&\u0010\r\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/multitrack/app/ui/EdgeScroll;",
        "",
        "()V",
        "GAIN",
        "",
        "MAX_STEP_H",
        "MAX_STEP_V",
        "MIN_STEP",
        "horizontal",
        "localX",
        "viewportW",
        "edge",
        "dirX",
        "vertical",
        "localY",
        "viewportH",
        "dirY",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x0

.field private static final GAIN:F = 0.5f

.field public static final INSTANCE:Lcom/multitrack/app/ui/EdgeScroll;

.field public static final MAX_STEP_H:F = 22.0f

.field public static final MAX_STEP_V:F = 18.0f

.field private static final MIN_STEP:F = 2.0f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/ui/EdgeScroll;

    invoke-direct {v0}, Lcom/multitrack/app/ui/EdgeScroll;-><init>()V

    sput-object v0, Lcom/multitrack/app/ui/EdgeScroll;->INSTANCE:Lcom/multitrack/app/ui/EdgeScroll;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final horizontal(FFFF)F
    .locals 7

    invoke-static {p2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/4 v3, 0x0

    if-eqz v0, :cond_5

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-eqz v1, :cond_5

    cmpg-float v0, p2, v3

    if-lez v0, :cond_5

    cmpg-float v0, p3, v3

    if-gtz v0, :cond_2

    goto :goto_3

    :cond_2
    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p2, v0

    invoke-static {p3, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v1

    sub-float v2, p2, v1

    nop

    cmpl-float v4, p1, v2

    const/high16 v5, 0x41b00000    # 22.0f

    const/high16 v6, 0x3f000000    # 0.5f

    if-lez v4, :cond_3

    cmpl-float v4, p4, v3

    if-ltz v4, :cond_3

    sub-float v3, p1, v2

    mul-float/2addr v3, v6

    add-float/2addr v3, v0

    invoke-static {v3, v0, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    goto :goto_2

    :cond_3
    cmpg-float v4, p1, v1

    if-gez v4, :cond_4

    cmpg-float v4, p4, v3

    if-gtz v4, :cond_4

    sub-float v3, v1, p1

    mul-float/2addr v3, v6

    add-float/2addr v3, v0

    invoke-static {v3, v0, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    neg-float v3, v0

    goto :goto_2

    :cond_4
    nop

    :goto_2
    return v3

    :cond_5
    :goto_3
    return v3
.end method

.method public final vertical(FFFF)F
    .locals 7

    invoke-static {p2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/4 v3, 0x0

    if-eqz v0, :cond_5

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-eqz v1, :cond_5

    cmpg-float v0, p2, v3

    if-lez v0, :cond_5

    cmpg-float v0, p3, v3

    if-gtz v0, :cond_2

    goto :goto_3

    :cond_2
    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p2, v0

    invoke-static {p3, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v1

    sub-float v2, p2, v1

    nop

    cmpl-float v4, p1, v2

    const/high16 v5, 0x41900000    # 18.0f

    const/high16 v6, 0x3f000000    # 0.5f

    if-lez v4, :cond_3

    cmpl-float v4, p4, v3

    if-ltz v4, :cond_3

    sub-float v3, p1, v2

    mul-float/2addr v3, v6

    add-float/2addr v3, v0

    invoke-static {v3, v0, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    goto :goto_2

    :cond_3
    cmpg-float v4, p1, v1

    if-gez v4, :cond_4

    cmpg-float v4, p4, v3

    if-gtz v4, :cond_4

    sub-float v3, v1, p1

    mul-float/2addr v3, v6

    add-float/2addr v3, v0

    invoke-static {v3, v0, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    neg-float v3, v0

    goto :goto_2

    :cond_4
    nop

    :goto_2
    return v3

    :cond_5
    :goto_3
    return v3
.end method
