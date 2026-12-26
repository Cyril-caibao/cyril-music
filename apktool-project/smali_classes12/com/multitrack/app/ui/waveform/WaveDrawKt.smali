.class public final Lcom/multitrack/app/ui/waveform/WaveDrawKt;
.super Ljava/lang/Object;
.source "WaveDraw.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u001a\u0010\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0002\u001a\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0003H\u0002\u001a\"\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0003H\u0002\u00f8\u0001\u0000\u00a2\u0006\u0004\u0008\u000b\u0010\u000c\u001a4\u0010\r\u001a\u00020\u000e*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0003\u001a4\u0010\u0015\u001a\u00020\u000e*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0003\u001a|\u0010\u0017\u001a\u00020\u000e*\u00020\u000f2\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u001c\u001a\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u00032\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u00032\n\u0008\u0002\u0010!\u001a\u0004\u0018\u00010\u00192\u0008\u0008\u0002\u0010\"\u001a\u00020\u001f\u00f8\u0001\u0000\u00a2\u0006\u0004\u0008#\u0010$\u0082\u0002\u0007\n\u0005\u0008\u00a1\u001e0\u0001\u00a8\u0006%"
    }
    d2 = {
        "fmt",
        "",
        "sec",
        "",
        "niceStep",
        "pps",
        "textPaint",
        "Landroid/graphics/Paint;",
        "color",
        "Landroidx/compose/ui/graphics/Color;",
        "size",
        "textPaint-DxMtmZc",
        "(JF)Landroid/graphics/Paint;",
        "drawRuler",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "cWidth",
        "cHeight",
        "pxPerSecond",
        "totalSeconds",
        "density",
        "drawRulerWindow",
        "startSec",
        "drawWaveform",
        "peaks",
        "",
        "totalFrames",
        "",
        "fadeInPx",
        "fadeOutPx",
        "selected",
        "",
        "name",
        "peaksRight",
        "stacked",
        "drawWaveform-Yod850M",
        "(Landroidx/compose/ui/graphics/drawscope/DrawScope;[FIFFJFFZLjava/lang/String;F[FZ)V",
        "app_debug"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final drawRuler(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFF)V
    .locals 16
    .param p0, "$this$drawRuler"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;
    .param p1, "cWidth"    # F
    .param p2, "cHeight"    # F
    .param p3, "pxPerSecond"    # F
    .param p4, "totalSeconds"    # F
    .param p5, "density"    # F

    const-string v0, "<this>"

    move-object/from16 v14, p0

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    sget-object v0, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/theme/Palette;->getLane-0d7_KjU()J

    move-result-wide v2

    invoke-static/range {p1 .. p2}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v6

    const/16 v12, 0x7a

    const/4 v13, 0x0

    const-wide/16 v4, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 141
    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-lez v0, :cond_2

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 142
    :cond_0
    invoke-static/range {p3 .. p3}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->niceStep(F)F

    move-result v0

    .line 143
    .local v0, "step":F
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    move-object v1, v6

    .local v1, "$this$drawRuler_u24lambda_u243":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 144
    .local v2, "$i$a$-apply-WaveDrawKt$drawRuler$linePaint$1":I
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 145
    const-wide v4, 0xff3a3f4bL

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 146
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 147
    nop

    .line 143
    .end local v1    # "$this$drawRuler_u24lambda_u243":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-WaveDrawKt$drawRuler$linePaint$1":I
    nop

    .line 148
    .local v6, "linePaint":Landroid/graphics/Paint;
    const-wide v1, 0xff9aa0adL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    const/high16 v4, 0x41200000    # 10.0f

    mul-float v4, v4, p5

    invoke-static {v1, v2, v4}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->textPaint-DxMtmZc(JF)Landroid/graphics/Paint;

    move-result-object v7

    .line 149
    .local v7, "labelPaint":Landroid/graphics/Paint;
    invoke-interface/range {p0 .. p0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v1

    invoke-static {v1}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v15

    .line 152
    .local v15, "nc":Landroid/graphics/Canvas;
    int-to-float v13, v3

    sub-float v3, p2, v13

    sub-float v5, p2, v13

    const/4 v2, 0x0

    move-object v1, v15

    move/from16 v4, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 154
    const/4 v1, 0x0

    .line 155
    .local v1, "s":F
    :goto_0
    nop

    .line 156
    mul-float v2, v1, p3

    invoke-static {v2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    .line 157
    .local v2, "x":F
    cmpl-float v3, v2, p1

    if-gtz v3, :cond_1

    .line 158
    const/16 v3, 0xa

    int-to-float v3, v3

    sub-float v10, p2, v3

    sub-float v12, p2, v13

    move-object v8, v15

    move v9, v2

    move v11, v2

    move v3, v13

    move-object v13, v6

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 159
    invoke-static {v1}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->fmt(F)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    int-to-float v5, v5

    add-float/2addr v5, v2

    const/high16 v8, 0x41400000    # 12.0f

    mul-float v8, v8, p5

    invoke-virtual {v15, v4, v5, v8, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 160
    add-float/2addr v1, v0

    move v13, v3

    .end local v2    # "x":F
    goto :goto_0

    .line 162
    :cond_1
    return-void

    .line 141
    .end local v0    # "step":F
    .end local v1    # "s":F
    .end local v6    # "linePaint":Landroid/graphics/Paint;
    .end local v7    # "labelPaint":Landroid/graphics/Paint;
    .end local v15    # "nc":Landroid/graphics/Canvas;
    :cond_2
    :goto_1
    return-void
.end method

.method public static synthetic drawRuler$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFFILjava/lang/Object;)V
    .locals 6

    .line 133
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 138
    const/high16 p5, 0x3f800000    # 1.0f

    move v5, p5

    goto :goto_0

    .line 133
    :cond_0
    move v5, p5

    :goto_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->drawRuler(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFF)V

    return-void
.end method

.method public static final drawRulerWindow(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFF)V
    .locals 21
    .param p0, "$this$drawRulerWindow"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;
    .param p1, "cWidth"    # F
    .param p2, "cHeight"    # F
    .param p3, "pxPerSecond"    # F
    .param p4, "startSec"    # F
    .param p5, "density"    # F

    const-string v0, "<this>"

    move-object/from16 v14, p0

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    sget-object v0, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/theme/Palette;->getLane-0d7_KjU()J

    move-result-wide v2

    invoke-static/range {p1 .. p2}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v6

    const/16 v12, 0x7a

    const/4 v13, 0x0

    const-wide/16 v4, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 173
    const/4 v0, 0x0

    cmpg-float v1, p3, v0

    if-lez v1, :cond_4

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 174
    :cond_0
    invoke-static/range {p3 .. p3}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->niceStep(F)F

    move-result v1

    .line 175
    .local v1, "step":F
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    move-object v2, v7

    .local v2, "$this$drawRulerWindow_u24lambda_u244":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 176
    .local v3, "$i$a$-apply-WaveDrawKt$drawRulerWindow$linePaint$1":I
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 177
    const-wide v5, 0xff3a3f4bL

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 179
    nop

    .line 175
    .end local v2    # "$this$drawRulerWindow_u24lambda_u244":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-WaveDrawKt$drawRulerWindow$linePaint$1":I
    nop

    .line 180
    .local v7, "linePaint":Landroid/graphics/Paint;
    const-wide v2, 0xff9aa0adL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, p5

    invoke-static {v2, v3, v5}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->textPaint-DxMtmZc(JF)Landroid/graphics/Paint;

    move-result-object v8

    .line 181
    .local v8, "labelPaint":Landroid/graphics/Paint;
    invoke-interface/range {p0 .. p0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v9

    .line 183
    .local v9, "nc":Landroid/graphics/Canvas;
    int-to-float v10, v4

    sub-float v4, p2, v10

    sub-float v6, p2, v10

    const/4 v3, 0x0

    move-object v2, v9

    move/from16 v5, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 185
    div-float v2, p4, v1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v1

    .line 186
    .local v2, "s":F
    cmpg-float v0, v2, v0

    if-gez v0, :cond_1

    const/4 v2, 0x0

    .line 187
    :cond_1
    :goto_0
    nop

    .line 188
    sub-float v0, v2, p4

    mul-float v0, v0, p3

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v0, v3

    .line 189
    .local v0, "x":F
    cmpl-float v3, v0, p1

    if-gtz v3, :cond_3

    .line 190
    const/high16 v3, -0x3de00000    # -40.0f

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_2

    .line 191
    const/16 v3, 0xa

    int-to-float v3, v3

    sub-float v17, p2, v3

    sub-float v19, p2, v10

    move-object v15, v9

    move/from16 v16, v0

    move/from16 v18, v0

    move-object/from16 v20, v7

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 192
    invoke-static {v2}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->fmt(F)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    int-to-float v4, v4

    add-float/2addr v4, v0

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, p5

    invoke-virtual {v9, v3, v4, v5, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 194
    :cond_2
    add-float/2addr v2, v1

    .end local v0    # "x":F
    goto :goto_0

    .line 196
    :cond_3
    return-void

    .line 173
    .end local v1    # "step":F
    .end local v2    # "s":F
    .end local v7    # "linePaint":Landroid/graphics/Paint;
    .end local v8    # "labelPaint":Landroid/graphics/Paint;
    .end local v9    # "nc":Landroid/graphics/Canvas;
    :cond_4
    :goto_1
    return-void
.end method

.method public static synthetic drawRulerWindow$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFFILjava/lang/Object;)V
    .locals 6

    .line 165
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 170
    const/high16 p5, 0x3f800000    # 1.0f

    move v5, p5

    goto :goto_0

    .line 165
    :cond_0
    move v5, p5

    :goto_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->drawRulerWindow(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFFFF)V

    return-void
.end method

.method public static final drawWaveform-Yod850M(Landroidx/compose/ui/graphics/drawscope/DrawScope;[FIFFJFFZLjava/lang/String;F[FZ)V
    .locals 48
    .param p0, "$this$drawWaveform_u2dYod850M"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;
    .param p1, "peaks"    # [F
    .param p2, "totalFrames"    # I
    .param p3, "cWidth"    # F
    .param p4, "cHeight"    # F
    .param p5, "color"    # J
    .param p7, "fadeInPx"    # F
    .param p8, "fadeOutPx"    # F
    .param p9, "selected"    # Z
    .param p10, "name"    # Ljava/lang/String;
    .param p11, "density"    # F
    .param p12, "peaksRight"    # [F
    .param p13, "stacked"    # Z

    invoke-static/range {p0 .. p13}, Lcom/cyril/app/CyrSpectrogram;->drawForPeaks(Landroidx/compose/ui/graphics/drawscope/DrawScope;[FIFFJFFZLjava/lang/String;F[FZ)Z
    move-result v0
    if-eqz v0, :cyr_spec_continue
    return-void
    :cyr_spec_continue

    move-object/from16 v6, p1

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v11, p10

    move-object/from16 v12, p12

    const-string v0, "$this$drawWaveform"

    move-object/from16 v5, p0

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "peaks"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    sget-object v0, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/theme/Palette;->getWaveBg-0d7_KjU()J

    move-result-wide v14

    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v18

    const/16 v24, 0x7a

    const/16 v25, 0x0

    const-wide/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v13, p0

    invoke-static/range {v13 .. v25}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 47
    nop

    .line 48
    if-eqz p9, :cond_0

    const-wide v0, 0xffff5252L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/multitrack/app/ui/theme/Palette;->INSTANCE:Lcom/multitrack/app/ui/theme/Palette;

    invoke-virtual {v0}, Lcom/multitrack/app/ui/theme/Palette;->getBorder-0d7_KjU()J

    move-result-wide v0

    :goto_0
    move-wide v14, v0

    .line 47
    nop

    .line 49
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/geometry/SizeKt;->Size(FF)J

    move-result-wide v18

    .line 47
    nop

    .line 50
    new-instance v0, Landroidx/compose/ui/graphics/drawscope/Stroke;

    if-eqz p9, :cond_1

    const/high16 v1, 0x40400000    # 3.0f

    goto :goto_1

    :cond_1
    const/high16 v1, 0x3fc00000    # 1.5f

    :goto_1
    move/from16 v21, v1

    const/16 v26, 0x1e

    const/16 v27, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v20, v0

    invoke-direct/range {v20 .. v27}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v21, v0

    check-cast v21, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    .line 47
    const/16 v24, 0x6a

    const-wide/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    move-object/from16 v13, p0

    invoke-static/range {v13 .. v25}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 53
    const/4 v14, 0x0

    const/4 v15, 0x2

    if-lez p2, :cond_5

    cmpl-float v0, v7, v14

    if-lez v0, :cond_5

    array-length v0, v6

    const/4 v13, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_2

    move v0, v4

    goto :goto_2

    :cond_2
    move v0, v13

    :goto_2
    xor-int/2addr v0, v4

    if-eqz v0, :cond_5

    .line 54
    float-to-double v0, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float v0, v0

    float-to-int v0, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 55
    .local v3, "pxCount":I
    sget-object v0, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    const/16 v16, 0x0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v43, v3

    .end local v3    # "pxCount":I
    .local v43, "pxCount":I
    move/from16 v3, v16

    move v14, v4

    move/from16 v4, p2

    move/from16 v5, v43

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/PeakExtractor;->aggregatePeaks([FIIII)[F

    move-result-object v44

    .line 56
    .local v44, "agg":[F
    move-wide/from16 v29, p5

    .line 58
    .local v29, "waveColor":J
    const/high16 v45, 0x3f000000    # 0.5f

    if-eqz p13, :cond_4

    if-eqz v12, :cond_4

    array-length v0, v12

    if-nez v0, :cond_3

    move v13, v14

    :cond_3
    xor-int/lit8 v0, v13, 0x1

    if-eqz v0, :cond_4

    .line 60
    sget-object v0, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    const/4 v3, 0x0

    move-object/from16 v1, p12

    move/from16 v2, p2

    move/from16 v4, p2

    move/from16 v5, v43

    invoke-virtual/range {v0 .. v5}, Lcom/multitrack/app/audio/PeakExtractor;->aggregatePeaks([FIIII)[F

    move-result-object v0

    .line 61
    .local v0, "aggR":[F
    int-to-float v1, v15

    div-float v2, v8, v1

    .line 62
    .local v2, "laneH":F
    nop

    .line 63
    const v3, 0x33ffffff

    invoke-static {v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v3

    .line 64
    const/4 v5, 0x0

    invoke-static {v5, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v16

    invoke-static {v7, v2}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v18

    .line 62
    const/16 v26, 0x1f0

    const/16 v27, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v13, p0

    move v5, v14

    move-wide v14, v3

    invoke-static/range {v13 .. v27}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 66
    const/4 v3, 0x0

    .local v3, "px":I
    :goto_3
    move/from16 v4, v43

    .end local v43    # "pxCount":I
    .local v4, "pxCount":I
    if-ge v3, v4, :cond_5

    .line 67
    int-to-float v13, v3

    add-float v14, v13, v45

    .line 68
    .local v14, "x":F
    div-float v43, v2, v1

    .line 69
    .local v43, "midL":F
    div-float v13, v2, v1

    add-float v46, v2, v13

    .line 70
    .local v46, "midR":F
    div-float v13, v2, v1

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v47, v13, v15

    .line 71
    .local v47, "half":F
    mul-int/lit8 v13, v3, 0x2

    add-int/2addr v13, v5

    aget v13, v44, v13

    mul-float v13, v13, v47

    sub-float v13, v43, v13

    invoke-static {v14, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v31

    .line 72
    mul-int/lit8 v13, v3, 0x2

    aget v13, v44, v13

    mul-float v13, v13, v47

    sub-float v13, v43, v13

    mul-int/lit8 v15, v3, 0x2

    add-int/2addr v15, v5

    aget v15, v44, v15

    mul-float v15, v15, v47

    sub-float v15, v43, v15

    invoke-static {v13, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v13

    invoke-static {v14, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v33

    .line 71
    const/16 v41, 0x1f0

    const/16 v42, 0x0

    const/high16 v35, 0x3f800000    # 1.0f

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-object/from16 v28, p0

    invoke-static/range {v28 .. v42}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 73
    const/16 v21, 0xe

    const/16 v22, 0x0

    const/high16 v17, 0x3f400000    # 0.75f

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-wide/from16 v15, v29

    invoke-static/range {v15 .. v22}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v15

    mul-int/lit8 v13, v3, 0x2

    add-int/2addr v13, v5

    aget v13, v0, v13

    mul-float v13, v13, v47

    sub-float v13, v46, v13

    invoke-static {v14, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v17

    .line 74
    mul-int/lit8 v13, v3, 0x2

    aget v13, v0, v13

    mul-float v13, v13, v47

    sub-float v13, v46, v13

    mul-int/lit8 v19, v3, 0x2

    add-int/lit8 v19, v19, 0x1

    aget v19, v0, v19

    mul-float v19, v19, v47

    sub-float v5, v46, v19

    invoke-static {v13, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v5

    invoke-static {v14, v5}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v19

    .line 73
    const/16 v26, 0x1f0

    const/16 v27, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v13, p0

    move/from16 v31, v14

    .end local v14    # "x":F
    .local v31, "x":F
    move-wide v14, v15

    move-wide/from16 v16, v17

    move-wide/from16 v18, v19

    move/from16 v20, v5

    invoke-static/range {v13 .. v27}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 66
    .end local v31    # "x":F
    .end local v43    # "midL":F
    .end local v46    # "midR":F
    .end local v47    # "half":F
    add-int/lit8 v3, v3, 0x1

    move/from16 v43, v4

    const/4 v5, 0x1

    goto/16 :goto_3

    .line 58
    .end local v0    # "aggR":[F
    .end local v2    # "laneH":F
    .end local v3    # "px":I
    .end local v4    # "pxCount":I
    .local v43, "pxCount":I
    :cond_4
    move/from16 v4, v43

    .line 77
    .end local v43    # "pxCount":I
    .restart local v4    # "pxCount":I
    const/4 v0, 0x2

    int-to-float v1, v0

    div-float v0, v8, v1

    .line 78
    .local v0, "yMid":F
    div-float v1, v8, v1

    const/4 v2, 0x1

    int-to-float v3, v2

    sub-float/2addr v1, v3

    .line 79
    .local v1, "half":F
    const/4 v2, 0x0

    .local v2, "px":I
    :goto_4
    if-ge v2, v4, :cond_5

    .line 80
    mul-int/lit8 v3, v2, 0x2

    aget v3, v44, v3

    .line 81
    .local v3, "mn":F
    mul-int/lit8 v5, v2, 0x2

    const/16 v28, 0x1

    add-int/lit8 v5, v5, 0x1

    aget v5, v44, v5

    .line 82
    .local v5, "mx":F
    int-to-float v13, v2

    add-float v14, v13, v45

    .line 83
    .restart local v14    # "x":F
    mul-float v13, v5, v1

    sub-float v15, v0, v13

    .line 84
    .local v15, "yTop":F
    mul-float v13, v3, v1

    sub-float v13, v0, v13

    invoke-static {v13, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v13

    .line 85
    .local v13, "yBot":F
    invoke-static {v14, v15}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v16

    invoke-static {v14, v13}, Landroidx/compose/ui/geometry/OffsetKt;->Offset(FF)J

    move-result-wide v18

    const/16 v26, 0x1f0

    const/16 v27, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move/from16 v31, v13

    .end local v13    # "yBot":F
    .local v31, "yBot":F
    move-object/from16 v13, p0

    move/from16 v32, v14

    move/from16 v33, v15

    .end local v14    # "x":F
    .end local v15    # "yTop":F
    .local v32, "x":F
    .local v33, "yTop":F
    move-wide/from16 v14, v29

    invoke-static/range {v13 .. v27}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 79
    .end local v3    # "mn":F
    .end local v5    # "mx":F
    .end local v31    # "yBot":F
    .end local v32    # "x":F
    .end local v33    # "yTop":F
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 91
    .end local v0    # "yMid":F
    .end local v1    # "half":F
    .end local v2    # "px":I
    .end local v4    # "pxCount":I
    .end local v29    # "waveColor":J
    .end local v44    # "agg":[F
    :cond_5
    const v0, 0x59ffffff

    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v0

    .line 92
    .local v0, "fadePaint":J
    const/4 v2, 0x0

    cmpl-float v3, v9, v2

    if-lez v3, :cond_6

    .line 93
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v14

    move-object v3, v14

    .local v3, "$this$drawWaveform_Yod850M_u24lambda_u241":Landroidx/compose/ui/graphics/Path;
    const/4 v4, 0x0

    .line 94
    .local v4, "$i$a$-apply-WaveDrawKt$drawWaveform$p$1":I
    const/4 v5, 0x2

    int-to-float v13, v5

    div-float v5, v8, v13

    invoke-interface {v3, v2, v5}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    .line 95
    invoke-static {v9, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v5

    invoke-interface {v3, v5, v2}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 96
    invoke-static {v9, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v2

    invoke-interface {v3, v2, v8}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 97
    invoke-interface {v3}, Landroidx/compose/ui/graphics/Path;->close()V

    .line 98
    nop

    .line 93
    .end local v3    # "$this$drawWaveform_Yod850M_u24lambda_u241":Landroidx/compose/ui/graphics/Path;
    .end local v4    # "$i$a$-apply-WaveDrawKt$drawWaveform$p$1":I
    nop

    .line 99
    .local v14, "p":Landroidx/compose/ui/graphics/Path;
    const/16 v21, 0x3c

    const/16 v22, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v13, p0

    move-wide v15, v0

    invoke-static/range {v13 .. v22}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 101
    .end local v14    # "p":Landroidx/compose/ui/graphics/Path;
    :cond_6
    const/4 v2, 0x0

    cmpl-float v3, v10, v2

    if-lez v3, :cond_7

    .line 102
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v14

    move-object v2, v14

    .local v2, "$this$drawWaveform_Yod850M_u24lambda_u242":Landroidx/compose/ui/graphics/Path;
    const/4 v3, 0x0

    .line 103
    .local v3, "$i$a$-apply-WaveDrawKt$drawWaveform$p$2":I
    const/4 v4, 0x2

    int-to-float v4, v4

    div-float v4, v8, v4

    invoke-interface {v2, v7, v4}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    .line 104
    invoke-static {v10, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v4

    sub-float v4, v7, v4

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 105
    invoke-static {v10, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v4

    sub-float v4, v7, v4

    invoke-interface {v2, v4, v8}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 106
    invoke-interface {v2}, Landroidx/compose/ui/graphics/Path;->close()V

    .line 107
    nop

    .line 102
    .end local v2    # "$this$drawWaveform_Yod850M_u24lambda_u242":Landroidx/compose/ui/graphics/Path;
    .end local v3    # "$i$a$-apply-WaveDrawKt$drawWaveform$p$2":I
    nop

    .line 108
    .restart local v14    # "p":Landroidx/compose/ui/graphics/Path;
    const/16 v21, 0x3c

    const/16 v22, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v13, p0

    move-wide v15, v0

    invoke-static/range {v13 .. v22}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 112
    .end local v14    # "p":Landroidx/compose/ui/graphics/Path;
    :cond_7
    invoke-interface/range {p0 .. p0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    .line 113
    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v3, v3, p11

    const/high16 v4, 0x41600000    # 14.0f

    mul-float v4, v4, p11

    .line 114
    const-wide v13, 0xffe6e8eeL

    invoke-static {v13, v14}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v13

    const/high16 v5, 0x41300000    # 11.0f

    mul-float v5, v5, p11

    invoke-static {v13, v14, v5}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->textPaint-DxMtmZc(JF)Landroid/graphics/Paint;

    move-result-object v5

    .line 112
    invoke-virtual {v2, v11, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 116
    return-void
.end method

.method public static synthetic drawWaveform-Yod850M$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;[FIFFJFFZLjava/lang/String;F[FZILjava/lang/Object;)V
    .locals 16

    .line 30
    move/from16 v0, p14

    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_0

    .line 40
    const/high16 v1, 0x3f800000    # 1.0f

    move v13, v1

    goto :goto_0

    .line 30
    :cond_0
    move/from16 v13, p11

    :goto_0
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_1

    .line 41
    const/4 v1, 0x0

    move-object v14, v1

    goto :goto_1

    .line 30
    :cond_1
    move-object/from16 v14, p12

    :goto_1
    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_2

    .line 42
    const/4 v0, 0x0

    move v15, v0

    goto :goto_2

    .line 30
    :cond_2
    move/from16 v15, p13

    :goto_2
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p10

    invoke-static/range {v2 .. v15}, Lcom/multitrack/app/ui/waveform/WaveDrawKt;->drawWaveform-Yod850M(Landroidx/compose/ui/graphics/drawscope/DrawScope;[FIFFJFFZLjava/lang/String;F[FZ)V

    return-void
.end method

.method private static final fmt(F)Ljava/lang/String;
    .locals 5
    .param p0, "sec"    # F

    .line 127
    const/16 v0, 0x3c

    int-to-float v0, v0

    div-float v1, p0, v0

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v1, v1

    .line 128
    .local v1, "m":I
    rem-float v0, p0, v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-float v0, v2

    float-to-int v0, v0

    .line 129
    .local v0, "s":I
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    const/16 v4, 0x30

    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static final niceStep(F)F
    .locals 6
    .param p0, "pps"    # F

    .line 120
    const/high16 v0, 0x42a00000    # 80.0f

    div-float/2addr v0, p0

    .line 121
    .local v0, "raw":F
    const/16 v1, 0xc

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    .line 122
    .local v1, "steps":[F
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget v4, v1, v3

    .local v4, "s":F
    cmpl-float v5, v4, v0

    if-ltz v5, :cond_0

    return v4

    .end local v4    # "s":F
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 123
    :cond_1
    const/high16 v2, 0x44160000    # 600.0f

    return v2

    nop

    :array_0
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x40000000    # 2.0f
        0x40a00000    # 5.0f
        0x41200000    # 10.0f
        0x41700000    # 15.0f
        0x41f00000    # 30.0f
        0x42700000    # 60.0f
        0x42f00000    # 120.0f
        0x43960000    # 300.0f
    .end array-data
.end method

.method private static final textPaint-DxMtmZc(JF)Landroid/graphics/Paint;
    .locals 4
    .param p0, "color"    # J
    .param p2, "size"    # F

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    move-object v1, v0

    .local v1, "$this$textPaint_DxMtmZc_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 24
    .local v2, "$i$a$-apply-WaveDrawKt$textPaint$1":I
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 25
    invoke-static {p0, p1}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 26
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 27
    nop

    .line 23
    .end local v1    # "$this$textPaint_DxMtmZc_u24lambda_u240":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-WaveDrawKt$textPaint$1":I
    nop

    .line 27
    return-object v0
.end method
