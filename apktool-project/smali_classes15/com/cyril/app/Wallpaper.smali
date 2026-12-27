.class public final Lcom/cyril/app/Wallpaper;
.super Ljava/lang/Object;
.source "Wallpaper.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method public static blur(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 7

    .line 87
    if-eqz p0, :cond_7

    if-gtz p1, :cond_0

    goto :goto_3

    .line 89
    :cond_0
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    move v2, v0

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    .line 90
    :goto_0
    if-ne p1, v1, :cond_3

    const/16 v3, 0x438

    goto :goto_1

    :cond_3
    if-ne p1, v0, :cond_4

    const/16 v3, 0x384

    goto :goto_1

    :cond_4
    const/16 v3, 0x2d0

    .line 91
    :goto_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v3, 0x40

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 92
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    int-to-float v5, v2

    mul-float/2addr v4, v5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 93
    invoke-static {p0, v2, v3, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    # 4.0.96: createScaledBitmap 尺寸相同时返回源不可变位图，boxBlur 的 setPixels 会抛 Bitmap is immutable
    invoke-static {p0}, Lcom/cyril/app/CyrBgFix;->ensureMutable(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 94
    if-ne p1, v1, :cond_5

    const/high16 p1, 0x43e60000    # 460.0f

    goto :goto_2

    :cond_5
    if-ne p1, v0, :cond_6

    const/high16 p1, 0x43820000    # 260.0f

    goto :goto_2

    :cond_6
    const/high16 p1, 0x430c0000    # 140.0f

    :goto_2
    div-float/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 95
    invoke-static {p0, p1}, Lcom/cyril/app/Wallpaper;->boxBlur(Landroid/graphics/Bitmap;I)V

    .line 96
    return-object p0

    .line 87
    :cond_7
    :goto_3
    return-object p0
.end method

.method private static blurH([I[IIII)V
    .locals 15

    .line 112
    move/from16 v0, p2

    move/from16 v1, p4

    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    .line 113
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    move/from16 v5, p3

    if-ge v4, v5, :cond_2

    .line 114
    mul-int v6, v4, v0

    .line 115
    nop

    .line 116
    neg-int v7, v1

    move v8, v3

    move v9, v8

    move v10, v9

    :goto_1
    if-gt v7, v1, :cond_0

    .line 117
    invoke-static {v7, v0}, Lcom/cyril/app/Wallpaper;->clamp(II)I

    move-result v11

    add-int/2addr v11, v6

    aget v11, p0, v11

    .line 118
    shr-int/lit8 v12, v11, 0x10

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v8, v12

    .line 119
    shr-int/lit8 v12, v11, 0x8

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v9, v12

    .line 120
    and-int/lit16 v11, v11, 0xff

    add-int/2addr v10, v11

    .line 116
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 122
    :cond_0
    move v7, v3

    :goto_2
    if-ge v7, v0, :cond_1

    .line 123
    add-int v11, v6, v7

    div-int v12, v8, v2

    shl-int/lit8 v12, v12, 0x10

    const/high16 v13, -0x1000000

    or-int/2addr v12, v13

    div-int v13, v9, v2

    shl-int/lit8 v13, v13, 0x8

    or-int/2addr v12, v13

    div-int v13, v10, v2

    or-int/2addr v12, v13

    aput v12, p1, v11

    .line 124
    add-int v11, v7, v1

    add-int/lit8 v11, v11, 0x1

    invoke-static {v11, v0}, Lcom/cyril/app/Wallpaper;->clamp(II)I

    move-result v11

    add-int/2addr v11, v6

    aget v11, p0, v11

    .line 125
    sub-int v12, v7, v1

    invoke-static {v12, v0}, Lcom/cyril/app/Wallpaper;->clamp(II)I

    move-result v12

    add-int/2addr v12, v6

    aget v12, p0, v12

    .line 126
    shr-int/lit8 v13, v11, 0x10

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v14, v12, 0x10

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    add-int/2addr v8, v13

    .line 127
    shr-int/lit8 v13, v11, 0x8

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v14, v12, 0x8

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    add-int/2addr v9, v13

    .line 128
    and-int/lit16 v11, v11, 0xff

    and-int/lit16 v12, v12, 0xff

    sub-int/2addr v11, v12

    add-int/2addr v10, v11

    .line 122
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 113
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 131
    :cond_2
    return-void
.end method

.method private static blurV([I[IIII)V
    .locals 11

    .line 134
    mul-int/lit8 v0, p4, 0x2

    add-int/lit8 v0, v0, 0x1

    .line 135
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_2

    .line 136
    nop

    .line 137
    neg-int v3, p4

    move v4, v1

    move v5, v4

    move v6, v5

    :goto_1
    if-gt v3, p4, :cond_0

    .line 138
    invoke-static {v3, p3}, Lcom/cyril/app/Wallpaper;->clamp(II)I

    move-result v7

    mul-int/2addr v7, p2

    add-int/2addr v7, v2

    aget v7, p0, v7

    .line 139
    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v4, v8

    .line 140
    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v5, v8

    .line 141
    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    .line 137
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 143
    :cond_0
    move v3, v1

    :goto_2
    if-ge v3, p3, :cond_1

    .line 144
    mul-int v7, v3, p2

    add-int/2addr v7, v2

    div-int v8, v4, v0

    shl-int/lit8 v8, v8, 0x10

    const/high16 v9, -0x1000000

    or-int/2addr v8, v9

    div-int v9, v5, v0

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    div-int v9, v6, v0

    or-int/2addr v8, v9

    aput v8, p1, v7

    .line 145
    add-int v7, v3, p4

    add-int/lit8 v7, v7, 0x1

    invoke-static {v7, p3}, Lcom/cyril/app/Wallpaper;->clamp(II)I

    move-result v7

    mul-int/2addr v7, p2

    add-int/2addr v7, v2

    aget v7, p0, v7

    .line 146
    sub-int v8, v3, p4

    invoke-static {v8, p3}, Lcom/cyril/app/Wallpaper;->clamp(II)I

    move-result v8

    mul-int/2addr v8, p2

    add-int/2addr v8, v2

    aget v8, p0, v8

    .line 147
    shr-int/lit8 v9, v7, 0x10

    and-int/lit16 v9, v9, 0xff

    shr-int/lit8 v10, v8, 0x10

    and-int/lit16 v10, v10, 0xff

    sub-int/2addr v9, v10

    add-int/2addr v4, v9

    .line 148
    shr-int/lit8 v9, v7, 0x8

    and-int/lit16 v9, v9, 0xff

    shr-int/lit8 v10, v8, 0x8

    and-int/lit16 v10, v10, 0xff

    sub-int/2addr v9, v10

    add-int/2addr v5, v9

    .line 149
    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v8, v8, 0xff

    sub-int/2addr v7, v8

    add-int/2addr v6, v7

    .line 143
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 135
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 152
    :cond_2
    return-void
.end method

.method private static boxBlur(Landroid/graphics/Bitmap;I)V
    .locals 12

    .line 100
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 101
    mul-int v0, v8, v9

    new-array v10, v0, [I

    .line 102
    new-array v11, v0, [I

    .line 103
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 104
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    .line 105
    invoke-static {v10, v11, v8, v9, p1}, Lcom/cyril/app/Wallpaper;->blurH([I[IIII)V

    .line 106
    invoke-static {v11, v10, v8, v9, p1}, Lcom/cyril/app/Wallpaper;->blurV([I[IIII)V

    .line 104
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 108
    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 109
    return-void
.end method

.method private static clamp(II)I
    .locals 0

    .line 155
    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    if-lt p0, p1, :cond_1

    add-int/lit8 p0, p1, -0x1

    :cond_1
    :goto_0
    return p0
.end method

.method public static generated(II)Landroid/graphics/Bitmap;
    .locals 20

    .line 35
    move/from16 v0, p0

    move/from16 v1, p1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 36
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 37
    const v3, -0xf7f5ec

    invoke-virtual {v9, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 38
    new-instance v10, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v10, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 39
    invoke-static/range {p0 .. p1}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v11, v3

    .line 41
    new-instance v3, Landroid/graphics/RadialGradient;

    int-to-float v0, v0

    const v4, 0x3e23d70a    # 0.16f

    mul-float v13, v0, v4

    int-to-float v1, v1

    const v4, 0x3dcccccd    # 0.1f

    mul-float v14, v1, v4

    const v19, 0x3f28f5c3    # 0.66f

    mul-float v15, v11, v19

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, -0xdcbf82    # -2.1699903E38f

    move-object v12, v3

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 43
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v9

    move v6, v0

    move v7, v1

    move-object v8, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 45
    new-instance v3, Landroid/graphics/RadialGradient;

    const v4, 0x3f70a3d7    # 0.94f

    mul-float v13, v0, v4

    const v4, 0x3e851eb8    # 0.26f

    mul-float v14, v1, v4

    const v4, 0x3f19999a    # 0.6f

    mul-float v15, v11, v4

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, -0x94d59d

    move-object v12, v3

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 47
    const/4 v4, 0x0

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 49
    new-instance v3, Landroid/graphics/RadialGradient;

    const v4, 0x3ed70a3d    # 0.42f

    mul-float v13, v0, v4

    mul-float v14, v1, v19

    const v4, 0x3f0ccccd    # 0.55f

    mul-float v15, v11, v4

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, -0xe3a38c

    move-object v12, v3

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 51
    const/4 v4, 0x0

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 53
    new-instance v3, Landroid/graphics/RadialGradient;

    mul-float v13, v0, v19

    const v4, 0x3f75c28f    # 0.96f

    mul-float v14, v1, v4

    const v4, 0x3f147ae1    # 0.58f

    mul-float v15, v11, v4

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, -0xf0a3b2

    move-object v12, v3

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 55
    const/4 v4, 0x0

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 57
    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 58
    return-object v2
.end method

.method public static load(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 64
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 65
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 66
    const/4 v3, 0x0

    :try_start_0
    invoke-static {v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 67
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 68
    :cond_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v2, :cond_5

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v2, :cond_5

    .line 69
    nop

    .line 70
    :goto_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr v2, v1

    mul-int/lit8 v4, p2, 0x2

    if-le v2, v4, :cond_1

    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 72
    :cond_1
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 73
    iput v1, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 74
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 75
    :try_start_1
    invoke-static {p0, v3, p2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 76
    if-eqz p1, :cond_3

    .line 77
    nop

    .line 78
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 77
    :cond_2
    return-object p1

    .line 76
    :cond_3
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u89e3\u7801\u5931\u8d25"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 74
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p1

    .line 68
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u770b\u4e0d\u61c2\u8fd9\u5f20\u56fe"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 65
    :catchall_2
    move-exception p0

    if-eqz v2, :cond_6

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_2
    throw p0
.end method

.method public static vivid(FF)Landroid/graphics/ColorMatrixColorFilter;
    .locals 7

    .line 22
    nop

    .line 23
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, v0, p0

    const v2, 0x3e5a1cac    # 0.213f

    mul-float/2addr v2, v1

    const v3, 0x3f370a3d    # 0.715f

    mul-float/2addr v3, v1

    const v4, 0x3d9374bc    # 0.072f

    mul-float/2addr v1, v4

    .line 24
    add-float v4, v2, p0

    mul-float/2addr v4, p1

    mul-float v5, v3, p1

    mul-float v6, v1, p1

    mul-float/2addr v2, p1

    add-float/2addr v3, p0

    mul-float/2addr v3, p1

    add-float/2addr v1, p0

    mul-float/2addr v1, p1

    const/16 p0, 0x14

    new-array p0, p0, [F

    const/4 p1, 0x0

    aput v4, p0, p1

    const/4 p1, 0x1

    aput v5, p0, p1

    const/4 p1, 0x2

    aput v6, p0, p1

    const/4 p1, 0x3

    const/4 v4, 0x0

    aput v4, p0, p1

    const/4 p1, 0x4

    aput v4, p0, p1

    const/4 p1, 0x5

    aput v2, p0, p1

    const/4 p1, 0x6

    aput v3, p0, p1

    const/4 p1, 0x7

    aput v6, p0, p1

    const/16 p1, 0x8

    aput v4, p0, p1

    const/16 p1, 0x9

    aput v4, p0, p1

    const/16 p1, 0xa

    aput v2, p0, p1

    const/16 p1, 0xb

    aput v5, p0, p1

    const/16 p1, 0xc

    aput v1, p0, p1

    const/16 p1, 0xd

    aput v4, p0, p1

    const/16 p1, 0xe

    aput v4, p0, p1

    const/16 p1, 0xf

    aput v4, p0, p1

    const/16 p1, 0x10

    aput v4, p0, p1

    const/16 p1, 0x11

    aput v4, p0, p1

    const/16 p1, 0x12

    aput v0, p0, p1

    const/16 p1, 0x13

    aput v4, p0, p1

    .line 30
    new-instance p1, Landroid/graphics/ColorMatrixColorFilter;

    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0, p0}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-direct {p1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    return-object p1
.end method
