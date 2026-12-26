.class final Lcom/cyril/app/Backdrop;
.super Ljava/lang/Object;
.source "Backdrop.java"


# static fields
.field static bmp:Landroid/graphics/Bitmap;

.field static gen:I

.field static ox:F

.field static oy:F

.field static scale:F

.field static viewH:I

.field static viewW:I

.field static winX:I

.field static winY:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    const/4 v0, 0x0

    sput v0, Lcom/cyril/app/Backdrop;->gen:I

    .line 17
    const/4 v0, 0x1

    sput v0, Lcom/cyril/app/Backdrop;->viewW:I

    sput v0, Lcom/cyril/app/Backdrop;->viewH:I

    .line 19
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/cyril/app/Backdrop;->scale:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method private static isFinite(F)Z
    .locals 1

    .line 48
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static ready()Z
    .locals 2

    .line 44
    sget-object v0, Lcom/cyril/app/Backdrop;->bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/cyril/app/Backdrop;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/cyril/app/Backdrop;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    sget v0, Lcom/cyril/app/Backdrop;->scale:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static set(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 4

    .line 26
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 27
    :cond_0
    sput-object p1, Lcom/cyril/app/Backdrop;->bmp:Landroid/graphics/Bitmap;

    .line 28
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lcom/cyril/app/Backdrop;->viewW:I

    .line 29
    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lcom/cyril/app/Backdrop;->viewH:I

    .line 30
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 31
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->getLocationInWindow([I)V

    .line 32
    const/4 p0, 0x0

    aget p0, v0, p0

    sput p0, Lcom/cyril/app/Backdrop;->winX:I

    .line 33
    aget p0, v0, v1

    sput p0, Lcom/cyril/app/Backdrop;->winY:I

    .line 34
    sget p0, Lcom/cyril/app/Backdrop;->viewW:I

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p0, v0

    sget v0, Lcom/cyril/app/Backdrop;->viewH:I

    int-to-float v0, v0

    .line 35
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 34
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 36
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_1

    invoke-static {p0}, Lcom/cyril/app/Backdrop;->isFinite(F)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/high16 p0, 0x3f800000    # 1.0f

    .line 37
    :cond_2
    sput p0, Lcom/cyril/app/Backdrop;->scale:F

    .line 38
    sget v0, Lcom/cyril/app/Backdrop;->winX:I

    int-to-float v0, v0

    sget v2, Lcom/cyril/app/Backdrop;->viewW:I

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p0

    sub-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    sput v0, Lcom/cyril/app/Backdrop;->ox:F

    .line 39
    sget v0, Lcom/cyril/app/Backdrop;->winY:I

    int-to-float v0, v0

    sget v2, Lcom/cyril/app/Backdrop;->viewH:I

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p0

    sub-float/2addr v2, p1

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    sput v0, Lcom/cyril/app/Backdrop;->oy:F

    .line 40
    sget p0, Lcom/cyril/app/Backdrop;->gen:I

    add-int/2addr p0, v1

    sput p0, Lcom/cyril/app/Backdrop;->gen:I

    .line 41
    return-void

    .line 26
    :cond_3
    :goto_0
    return-void
.end method
