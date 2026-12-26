.class final Lcom/cyril/app/Nav;
.super Ljava/lang/Object;
.source "Nav.java"


# static fields
.field static final CYL:I = 0x1

.field static final CYR:I = 0x2

.field static final PLAY:I = 0x0

.field static final PLAYER_CLS:Ljava/lang/String; = "com.multitrack.app.MainActivity"

.field static final PLAYER_PKG:Ljava/lang/String; = "com.multitrack.app"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static choose(Landroid/content/Context;I)V
    .locals 2

    .line 54
    const-string p1, "\u591a\u8f68 DAW\uff08\u539f\u7248\uff09"

    const-string v0, "CYR \u4e3b\u754c\u9762"

    const-string v1, "\u64ad\u653e\u754c\u9762"

    filled-new-array {v1, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    .line 55
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 56
    const-string v1, "\u53bb\u54ea\u4e2a\u754c\u9762"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/cyril/app/Nav$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/cyril/app/Nav$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    .line 57
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 63
    return-void
.end method

.method static hasPlayer(Landroid/content/Context;)Z
    .locals 4

    .line 25
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.multitrack.app"

    const-string v3, "com.multitrack.app.MainActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    const/4 p0, 0x1

    return p0

    .line 27
    :catchall_0
    move-exception p0

    .line 28
    return v0
.end method

.method static synthetic lambda$choose$0(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 58
    if-nez p2, :cond_0

    invoke-static {p0}, Lcom/cyril/app/Nav;->openPlayer(Landroid/content/Context;)V

    goto :goto_0

    .line 59
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    invoke-static {p0}, Lcom/cyril/app/Nav;->openDaw(Landroid/content/Context;)V

    goto :goto_0

    .line 60
    :cond_1
    invoke-static {p0}, Lcom/cyril/app/Nav;->openCyr(Landroid/content/Context;)V

    .line 61
    :goto_0
    return-void
.end method

.method static mark(ILandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V
    .locals 3

    .line 67
    nop

    .line 68
    const v0, -0xd0801

    const v1, -0x705c48

    if-eqz p1, :cond_1

    if-nez p0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 69
    :cond_1
    if-eqz p2, :cond_3

    const/4 v2, 0x1

    if-ne p0, v2, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    invoke-virtual {p2, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 70
    :cond_3
    if-eqz p3, :cond_5

    const/4 p2, 0x2

    if-ne p0, p2, :cond_4

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    invoke-virtual {p3, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 71
    :cond_5
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/cyril/app/Nav;->hasPlayer(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_6

    const p0, 0x3ecccccd    # 0.4f

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setAlpha(F)V

    .line 72
    :cond_6
    return-void
.end method

.method static openCyr(Landroid/content/Context;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/cyril/app/DawSwitch;->openCyr(Landroid/content/Context;)V

    return-void
.end method

.method static openDaw(Landroid/content/Context;)V
    .locals 2

    .line 42
    invoke-static {p0}, Lcom/cyril/app/Nav;->hasPlayer(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 43
    const-string v0, "\u5f53\u524d\u662f\u72ec\u7acb\u7248\uff0c\u591a\u8f68\u754c\u9762\u5728 CyrilMusic \u91cc"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 44
    return-void

    .line 46
    :cond_0
    invoke-static {p0}, Lcom/cyril/app/DawSwitch;->openDaw(Landroid/content/Context;)V

    .line 47
    return-void
.end method

.method static openPlayer(Landroid/content/Context;)V
    .locals 2

    .line 33
    invoke-static {p0}, Lcom/cyril/app/Nav;->hasPlayer(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 34
    const-string v0, "\u5f53\u524d\u662f\u72ec\u7acb\u7248\uff0c\u64ad\u653e\u754c\u9762\u5728 CyrilMusic \u91cc"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 35
    return-void

    .line 37
    :cond_0
    invoke-static {p0}, Lcom/cyril/app/DawSwitch;->openPlayer(Landroid/content/Context;)V

    .line 38
    return-void
.end method
