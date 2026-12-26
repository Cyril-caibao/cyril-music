.class public final Lcom/cyril/app/GlassDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "GlassDrawable.java"


# instance fields
.field private bodyGrad:Landroid/graphics/LinearGradient;

.field private ch:I

.field private cw:I

.field private final density:F

.field private glassBroken:Z

.field private host:Landroid/view/View;

.field private final loc:[I

.field private final mtx:Landroid/graphics/Matrix;

.field private final p:Landroid/graphics/Paint;

.field private pressed:Z

.field private final r:Landroid/graphics/RectF;

.field private final radius:F

.field private rimGrad:Landroid/graphics/LinearGradient;

.field private shader:Landroid/graphics/RuntimeShader;

.field private sheenGrad:Landroid/graphics/LinearGradient;

.field private specGrad:Landroid/graphics/RadialGradient;

.field private src:Landroid/graphics/BitmapShader;

.field private srcGen:I

.field private final tint:I


# direct methods
.method public constructor <init>(FIF)V
    .locals 1

    .line 53
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/cyril/app/GlassDrawable;-><init>(FIFLandroid/view/View;)V

    .line 54
    return-void
.end method

.method public constructor <init>(FIFLandroid/view/View;)V
    .locals 2

    .line 56
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    .line 36
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/cyril/app/GlassDrawable;->mtx:Landroid/graphics/Matrix;

    .line 41
    const/4 v0, -0x1

    iput v0, p0, Lcom/cyril/app/GlassDrawable;->cw:I

    iput v0, p0, Lcom/cyril/app/GlassDrawable;->ch:I

    .line 48
    iput v0, p0, Lcom/cyril/app/GlassDrawable;->srcGen:I

    .line 50
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cyril/app/GlassDrawable;->loc:[I

    .line 57
    iput-object p4, p0, Lcom/cyril/app/GlassDrawable;->host:Landroid/view/View;

    .line 58
    iput p1, p0, Lcom/cyril/app/GlassDrawable;->radius:F

    .line 59
    invoke-static {p2}, Lcom/cyril/app/GlassDrawable;->clamp(I)I

    move-result p1

    iput p1, p0, Lcom/cyril/app/GlassDrawable;->tint:I

    .line 60
    const/4 p1, 0x0

    cmpg-float p1, p3, p1

    if-gtz p1, :cond_0

    const/high16 p3, 0x3f800000    # 1.0f

    :cond_0
    iput p3, p0, Lcom/cyril/app/GlassDrawable;->density:F

    .line 61
    iget-object p1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 62
    return-void
.end method

.method private static a(II)I
    .locals 1

    .line 69
    invoke-static {p0}, Lcom/cyril/app/GlassDrawable;->clamp(I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x18

    const v0, 0xffffff

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static clamp(I)I
    .locals 1

    .line 65
    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    move p0, v0

    :cond_1
    :goto_0
    return p0
.end method

.method private dp(F)F
    .locals 1

    .line 172
    iget v0, p0, Lcom/cyril/app/GlassDrawable;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawFallback(Landroid/graphics/Canvas;F)V
    .locals 7

    .line 148
    invoke-direct {p0}, Lcom/cyril/app/GlassDrawable;->ensure()V

    .line 149
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 151
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->bodyGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 152
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 154
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->sheenGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 155
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 157
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->specGrad:Landroid/graphics/RadialGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 158
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 161
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 162
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    const v1, 0x3f8ccccd    # 1.1f

    invoke-direct {p0, v1}, Lcom/cyril/app/GlassDrawable;->dp(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 163
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->rimGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 164
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    div-float/2addr v4, v3

    add-float/2addr v2, v4

    iget-object v4, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    .line 165
    invoke-virtual {v5}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v5

    div-float/2addr v5, v3

    sub-float/2addr v4, v5

    iget-object v5, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v6

    div-float/2addr v6, v3

    sub-float/2addr v5, v6

    invoke-direct {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    .line 166
    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    div-float/2addr v1, v3

    sub-float v1, p2, v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v4, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    div-float/2addr v4, v3

    sub-float/2addr p2, v4

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget-object v2, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    .line 164
    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 167
    iget-object p1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 168
    iget-object p1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 169
    return-void
.end method

.method private drawRefraction(Landroid/graphics/Canvas;Landroid/graphics/Rect;F)Z
    .locals 11

    .line 86
    iget-boolean v0, p0, Lcom/cyril/app/GlassDrawable;->glassBroken:Z

    const/4 v1, 0x0

    if-nez v0, :cond_b

    invoke-static {}, Lcom/cyril/app/GlassShader;->supported()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/cyril/app/Backdrop;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->host:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->host:Landroid/view/View;

    goto :goto_0

    .line 88
    :cond_1
    invoke-virtual {p0}, Lcom/cyril/app/GlassDrawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/cyril/app/GlassDrawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object v0, v2

    .line 89
    :goto_0
    if-nez v0, :cond_3

    return v1

    .line 91
    :cond_3
    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const/4 v4, 0x1

    if-nez v3, :cond_4

    .line 92
    invoke-static {}, Lcom/cyril/app/GlassShader;->create()Landroid/graphics/RuntimeShader;

    move-result-object v3

    iput-object v3, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    .line 93
    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    if-nez v3, :cond_4

    .line 94
    iput-boolean v4, p0, Lcom/cyril/app/GlassDrawable;->glassBroken:Z

    .line 95
    return v1

    .line 98
    :cond_4
    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->src:Landroid/graphics/BitmapShader;

    if-eqz v3, :cond_5

    iget v3, p0, Lcom/cyril/app/GlassDrawable;->srcGen:I

    sget v5, Lcom/cyril/app/Backdrop;->gen:I

    if-eq v3, v5, :cond_6

    .line 100
    :cond_5
    :try_start_0
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v5, Lcom/cyril/app/Backdrop;->bmp:Landroid/graphics/Bitmap;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v5, v6, v7}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v3, p0, Lcom/cyril/app/GlassDrawable;->src:Landroid/graphics/BitmapShader;

    .line 101
    sget v3, Lcom/cyril/app/Backdrop;->gen:I

    iput v3, p0, Lcom/cyril/app/GlassDrawable;->srcGen:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 105
    nop

    .line 108
    :cond_6
    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->loc:[I

    invoke-virtual {v0, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 110
    sget v0, Lcom/cyril/app/Backdrop;->scale:F

    .line 111
    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-gtz v3, :cond_7

    return v1

    .line 113
    :cond_7
    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->mtx:Landroid/graphics/Matrix;

    const/high16 v5, 0x3f800000    # 1.0f

    div-float v6, v5, v0

    invoke-virtual {v3, v6, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 114
    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->mtx:Landroid/graphics/Matrix;

    iget-object v6, p0, Lcom/cyril/app/GlassDrawable;->loc:[I

    aget v6, v6, v1

    int-to-float v6, v6

    sget v7, Lcom/cyril/app/Backdrop;->ox:F

    sub-float/2addr v6, v7

    div-float/2addr v6, v0

    iget-object v7, p0, Lcom/cyril/app/GlassDrawable;->loc:[I

    aget v7, v7, v4

    int-to-float v7, v7

    sget v8, Lcom/cyril/app/Backdrop;->oy:F

    sub-float/2addr v7, v8

    div-float/2addr v7, v0

    invoke-virtual {v3, v6, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 115
    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->src:Landroid/graphics/BitmapShader;

    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->mtx:Landroid/graphics/Matrix;

    invoke-virtual {v0, v3}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 117
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    .line 118
    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {p0, v6}, Lcom/cyril/app/GlassDrawable;->dp(F)F

    move-result v6

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const v8, 0x3e851eb8    # 0.26f

    mul-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 119
    iget v7, p0, Lcom/cyril/app/GlassDrawable;->tint:I

    int-to-float v7, v7

    const/high16 v8, 0x437f0000    # 255.0f

    div-float/2addr v7, v8

    .line 122
    :try_start_1
    iget-object v8, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v9, "uSrc"

    iget-object v10, p0, Lcom/cyril/app/GlassDrawable;->src:Landroid/graphics/BitmapShader;

    invoke-virtual {v8, v9, v10}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 123
    iget-object v8, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v9, "uOrigin"

    iget v10, p2, Landroid/graphics/Rect;->left:I

    int-to-float v10, v10

    iget p2, p2, Landroid/graphics/Rect;->top:I

    int-to-float p2, p2

    invoke-virtual {v8, v9, v10, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 124
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v8, "uSize"

    invoke-virtual {p2, v8, v0, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 125
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uRadius"

    invoke-virtual {p2, v0, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 126
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uBezel"

    invoke-virtual {p2, v0, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 127
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uTint"

    invoke-virtual {p2, v0, v5, v5, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    .line 128
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uTintA"

    iget-boolean v3, p0, Lcom/cyril/app/GlassDrawable;->pressed:Z

    if-eqz v3, :cond_8

    const v3, 0x3fd9999a    # 1.7f

    goto :goto_1

    :cond_8
    move v3, v5

    :goto_1
    mul-float/2addr v7, v3

    const v3, 0x3f866666    # 1.05f

    mul-float/2addr v7, v3

    invoke-virtual {p2, v0, v7}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 129
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uLight"

    const v3, -0x4128f5c3    # -0.42f

    const v6, -0x40970a3d    # -0.91f

    invoke-virtual {p2, v0, v3, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 130
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uSpec"

    iget-boolean v3, p0, Lcom/cyril/app/GlassDrawable;->pressed:Z

    if-eqz v3, :cond_9

    const v3, 0x3f733333    # 0.95f

    goto :goto_2

    :cond_9
    const v3, 0x3e99999a    # 0.3f

    :goto_2
    invoke-virtual {p2, v0, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 131
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uFrost"

    iget-boolean v3, p0, Lcom/cyril/app/GlassDrawable;->pressed:Z

    if-eqz v3, :cond_a

    move v3, v5

    goto :goto_3

    :cond_a
    const v3, 0x3e800000    # 0.25f

    :goto_3
    invoke-virtual {p2, v0, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 132
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uDisp"

    invoke-virtual {p2, v0, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 133
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    const-string v0, "uChroma"

    const v3, 0x3c03126f    # 0.008f

    invoke-virtual {p2, v0, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    nop

    .line 139
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->shader:Landroid/graphics/RuntimeShader;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 140
    iget-object p2, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 141
    iget-object p1, p0, Lcom/cyril/app/GlassDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 142
    return v4

    .line 134
    :catchall_0
    move-exception p1

    .line 135
    iput-boolean v4, p0, Lcom/cyril/app/GlassDrawable;->glassBroken:Z

    .line 136
    return v1

    .line 102
    :catchall_1
    move-exception p1

    .line 103
    iput-boolean v4, p0, Lcom/cyril/app/GlassDrawable;->glassBroken:Z

    .line 104
    return v1

    .line 86
    :cond_b
    :goto_4
    return v1
.end method

.method private ensure()V
    .locals 29

    .line 176
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 177
    iget-object v3, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    float-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 178
    iget v3, v0, Lcom/cyril/app/GlassDrawable;->cw:I

    if-ne v1, v3, :cond_0

    iget v3, v0, Lcom/cyril/app/GlassDrawable;->ch:I

    if-ne v2, v3, :cond_0

    iget-object v3, v0, Lcom/cyril/app/GlassDrawable;->bodyGrad:Landroid/graphics/LinearGradient;

    if-eqz v3, :cond_0

    return-void

    .line 179
    :cond_0
    iput v1, v0, Lcom/cyril/app/GlassDrawable;->cw:I

    .line 180
    iput v2, v0, Lcom/cyril/app/GlassDrawable;->ch:I

    .line 182
    new-instance v3, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v5, v4, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v6, v4, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    int-to-float v12, v1

    const v7, 0x3e23d70a    # 0.16f

    mul-float/2addr v7, v12

    add-float/2addr v7, v4

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v8, v4, Landroid/graphics/RectF;->bottom:F

    iget v4, v0, Lcom/cyril/app/GlassDrawable;->tint:I

    .line 183
    const v13, 0xffffff

    invoke-static {v4, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v9

    iget v4, v0, Lcom/cyril/app/GlassDrawable;->tint:I

    int-to-float v4, v4

    const v10, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v10

    float-to-int v4, v4

    invoke-static {v4, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v10

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Lcom/cyril/app/GlassDrawable;->bodyGrad:Landroid/graphics/LinearGradient;

    .line 185
    new-instance v3, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v15, v4, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    iget-object v6, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    .line 186
    const/16 v7, 0x9

    invoke-static {v7, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v7

    const/4 v8, 0x4

    invoke-static {v8, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v9

    const/4 v10, 0x0

    invoke-static {v10, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v11

    filled-new-array {v7, v9, v11}, [I

    move-result-object v19

    const/4 v7, 0x3

    new-array v7, v7, [F

    fill-array-data v7, :array_0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v14, v3

    move/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    move-object/from16 v20, v7

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Lcom/cyril/app/GlassDrawable;->sheenGrad:Landroid/graphics/LinearGradient;

    .line 189
    new-instance v3, Landroid/graphics/RadialGradient;

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const v5, 0x3e851eb8    # 0.26f

    mul-float/2addr v12, v5

    add-float v23, v4, v12

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    int-to-float v5, v2

    const v6, 0x3c23d70a    # 0.01f

    mul-float/2addr v5, v6

    add-float v24, v4, v5

    .line 190
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f3851ec    # 0.72f

    mul-float v25, v1, v2

    .line 191
    const/16 v1, 0x11

    invoke-static {v1, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v26

    invoke-static {v10, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v27

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v22, v3

    invoke-direct/range {v22 .. v28}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Lcom/cyril/app/GlassDrawable;->specGrad:Landroid/graphics/RadialGradient;

    .line 193
    new-instance v1, Landroid/graphics/LinearGradient;

    iget-object v2, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v15, v2, Landroid/graphics/RectF;->left:F

    iget-object v2, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, v0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    .line 194
    const/16 v5, 0x2e

    invoke-static {v5, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v5

    const/16 v6, 0xa

    invoke-static {v6, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v6

    invoke-static {v10, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v7

    invoke-static {v10, v13}, Lcom/cyril/app/GlassDrawable;->a(II)I

    move-result v9

    filled-new-array {v5, v6, v7, v9}, [I

    move-result-object v19

    new-array v5, v8, [F

    fill-array-data v5, :array_1

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v14, v1

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v20, v5

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/cyril/app/GlassDrawable;->rimGrad:Landroid/graphics/LinearGradient;

    .line 196
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ed70a3d    # 0.42f
        0x3f47ae14    # 0.78f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 74
    invoke-virtual {p0}, Lcom/cyril/app/GlassDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    iget-object v1, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 77
    iget v1, p0, Lcom/cyril/app/GlassDrawable;->radius:F

    iget-object v2, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, p0, Lcom/cyril/app/GlassDrawable;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 79
    invoke-direct {p0, p1, v0, v1}, Lcom/cyril/app/GlassDrawable;->drawRefraction(Landroid/graphics/Canvas;Landroid/graphics/Rect;F)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 80
    :cond_1
    invoke-direct {p0, p1, v1}, Lcom/cyril/app/GlassDrawable;->drawFallback(Landroid/graphics/Canvas;F)V

    .line 81
    return-void

    .line 75
    :cond_2
    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 224
    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    .line 211
    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 6

    .line 200
    nop

    .line 201
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v1, v0, :cond_1

    aget v4, p1, v1

    const v5, 0x10100a7

    if-ne v4, v5, :cond_0

    move v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 202
    :cond_1
    iget-boolean p1, p0, Lcom/cyril/app/GlassDrawable;->pressed:Z

    if-eq v2, p1, :cond_2

    .line 203
    iput-boolean v2, p0, Lcom/cyril/app/GlassDrawable;->pressed:Z

    .line 204
    invoke-virtual {p0}, Lcom/cyril/app/GlassDrawable;->invalidateSelf()V

    .line 206
    :cond_2
    return v3
.end method

.method public setAlpha(I)V
    .locals 0

    .line 216
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 220
    return-void
.end method
