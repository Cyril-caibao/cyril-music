.class public final Lcom/cyril/app/Glass;
.super Ljava/lang/Object;
.source "Glass.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    return-void
.end method

.method public static button(Landroid/widget/TextView;FIFF)V
    .locals 1

    .line 48
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 49
    invoke-static {v0, p1, p2, p0}, Lcom/cyril/app/Glass;->pressable(Landroid/content/Context;FILandroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 50
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 51
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 52
    invoke-static {v0, p3}, Lcom/cyril/app/Glass;->s(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v0, p4}, Lcom/cyril/app/Glass;->s(Landroid/content/Context;F)I

    move-result p2

    invoke-static {v0, p3}, Lcom/cyril/app/Glass;->s(Landroid/content/Context;F)I

    move-result p3

    invoke-static {v0, p4}, Lcom/cyril/app/Glass;->s(Landroid/content/Context;F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 53
    const/high16 p1, 0x42380000    # 46.0f

    invoke-static {v0, p1}, Lcom/cyril/app/Glass;->s(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 54
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 55
    invoke-static {p0}, Lcom/cyril/app/Glass;->touch(Landroid/view/View;)V

    .line 56
    return-void
.end method

.method public static card(Landroid/view/View;FIF)V
    .locals 1

    .line 60
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 61
    invoke-static {p0, p1, p2}, Lcom/cyril/app/Glass;->pane(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 62
    invoke-static {v0, p3}, Lcom/cyril/app/Glass;->s(Landroid/content/Context;F)I

    move-result p1

    .line 63
    invoke-virtual {p0, p1, p1, p1, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 64
    return-void
.end method

.method private static d(Landroid/content/Context;)F
    .locals 0

    .line 83
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    return p0
.end method

.method public static dp(Landroid/content/Context;F)F
    .locals 1

    .line 19
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method static synthetic lambda$touch$0(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 69
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 75
    :pswitch_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x96

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 71
    :pswitch_2
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f78d4fe    # 0.972f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x5a

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 72
    nop

    .line 78
    :goto_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static pane(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;
    .locals 2

    invoke-static {p0}, Lcom/cyril/app/CyrGlasmioUi;->useGlasmio(Landroid/content/Context;)Z
    move-result v0

    if-nez v0, :cond_new

    new-instance v0, Lcom/cyril/app/GlassDrawable;

    invoke-static {p0, p1}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v0, p1, p2, p0}, Lcom/cyril/app/GlassDrawable;-><init>(FIF)V

    return-object v0

    :cond_new
    invoke-static {p0, p1, p2}, Lcom/cyril/app/CyrGlasmioUi;->pane(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public static pane(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;
    .locals 2

    invoke-static {p0}, Lcom/cyril/app/CyrGlasmioUi;->useGlasmio(Landroid/view/View;)Z
    move-result v0

    if-nez v0, :cond_new

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/cyril/app/GlassDrawable;

    invoke-static {v0, p1}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v1, p1, p2, v0, p0}, Lcom/cyril/app/GlassDrawable;-><init>(FIFLandroid/view/View;)V

    return-object v1

    :cond_new
    invoke-static {p0, p1, p2}, Lcom/cyril/app/CyrGlasmioUi;->pane(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public static pressable(Landroid/content/Context;FI)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 35
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/cyril/app/Glass;->pressable(Landroid/content/Context;FILandroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static pressable(Landroid/content/Context;FILandroid/view/View;)Landroid/graphics/drawable/Drawable;
    .locals 6

    invoke-static {p0}, Lcom/cyril/app/CyrGlasmioUi;->useGlasmio(Landroid/content/Context;)Z
    move-result v0

    if-nez v0, :cond_new

    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, 0x10100a7

    filled-new-array {v1}, [I

    move-result-object v1

    new-instance v2, Lcom/cyril/app/GlassDrawable;

    invoke-static {p0, p1}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result v3

    add-int/lit8 v4, p2, 0x3c

    invoke-static {p0}, Lcom/cyril/app/Glass;->d(Landroid/content/Context;)F

    move-result v5

    invoke-direct {v2, v3, v4, v5, p3}, Lcom/cyril/app/GlassDrawable;-><init>(FIFLandroid/view/View;)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    new-array v1, v1, [I

    new-instance v2, Lcom/cyril/app/GlassDrawable;

    invoke-static {p0, p1}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p0}, Lcom/cyril/app/Glass;->d(Landroid/content/Context;)F

    move-result p0

    invoke-direct {v2, p1, p2, p0, p3}, Lcom/cyril/app/GlassDrawable;-><init>(FIFLandroid/view/View;)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0

    :cond_new
    invoke-static {p0, p1, p2, p3}, Lcom/cyril/app/CyrGlasmioUi;->pressable(Landroid/content/Context;FILandroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private static s(Landroid/content/Context;F)I
    .locals 0

    .line 87
    invoke-static {p0, p1}, Lcom/cyril/app/Glass;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static touch(Landroid/view/View;)V
    .locals 1

    .line 68
    new-instance v0, Lcom/cyril/app/Glass$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/cyril/app/Glass$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 80
    return-void
.end method
