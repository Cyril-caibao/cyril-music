.class public final Lcom/cyril/app/DawSwitch;
.super Ljava/lang/Object;
.source "DawSwitch.java"


# static fields
.field private static volatile pending:I
.field private static volatile routeState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    const/4 v0, 0x0

    sput v0, Lcom/cyril/app/DawSwitch;->pending:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initialEditing()I
    .locals 2

    .line 19
    sget v0, Lcom/cyril/app/DawSwitch;->pending:I

    .line 20
    const/4 v1, 0x0

    sput v1, Lcom/cyril/app/DawSwitch;->pending:I

    .line 21
    return v0
.end method

.method private static launch(Landroid/content/Context;Z)V
    .locals 3

    .line 46
    if-nez p0, :cond_0

    return-void

    .line 47
    :cond_0
    invoke-static {p1}, Lcom/cyril/app/DawSwitch;->setNextEditing(Z)V

    # 4.1.3: 保存目标路由（false=播放页，true=多轨编辑页），供复用 MainActivity 时 onNewIntent 切换
    move v2, p1

    .line 49
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 50
    const-string v0, "com.multitrack.app"

    const-string v1, "com.multitrack.app.MainActivity"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "com.cyril.app.extra.EDITING"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 51
    # 4.1.2: 从 CYR/CYL 界面回到播放页时复用已有 MainActivity（CLEAR_TOP|SINGLE_TOP），
    # 避免 NEW_TASK 在栈顶新建第二个 MainActivity 重置/中断正在播放的歌曲。
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_nav_not_activity

    const/high16 v0, 0x24000000

    goto :goto_nav_flags

    :cond_nav_not_activity
    const/high16 v0, 0x34000000

    :goto_nav_flags
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 52
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    goto :goto_0

    .line 53
    :catchall_0
    move-exception p1

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6253\u4e0d\u5f00 CyrilMusic\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 56
    :goto_0
    return-void
.end method

.method public static onFab(Ljava/lang/Object;)V
    .locals 4

    .line 27
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getValue"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 28
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 29
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    .line 30
    :goto_0
    if-nez v1, :cond_1

    # 4.2.0：进入多轨编辑页前记录主播放器当前是否在播放
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->rememberPlayingState()V

    .line 31
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setValue"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 32
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    return-void

    .line 35
    :cond_1
    invoke-static {}, Lcom/cyril/app/AppCtxProvider;->app()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/cyril/app/DawSwitch;->openCyr(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    goto :goto_1

    .line 36
    :catchall_0
    move-exception p0

    .line 37
    invoke-static {}, Lcom/cyril/app/AppCtxProvider;->app()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5207\u6362\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 39
    :goto_1
    return-void
.end method

.method public static openCyr(Landroid/content/Context;)V
    .locals 3

    .line 60
    if-nez p0, :cond_0

    return-void

    # 4.2.0：打开 CYR Studio 前记录播放状态并标记离开主界面（兼容系统返回键返回）
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onOpenCyr()V

    .line 62
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.cyril.app.MainActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 64
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 65
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    goto :goto_0

    .line 66
    :catchall_0
    move-exception v0

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u4e0d\u5f00 CYR \u754c\u9762\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 69
    :goto_0
    return-void
.end method

.method public static openDaw(Landroid/content/Context;)V
    .locals 1

    .line 42
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/cyril/app/DawSwitch;->launch(Landroid/content/Context;Z)V

    return-void
.end method

.method public static openPlayer(Landroid/content/Context;)V
    .locals 1
    # 4.2.0：返回主播放页前标记
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->markReturnToPlayer()V

    .line 43
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/cyril/app/DawSwitch;->launch(Landroid/content/Context;Z)V

    return-void
.end method

.method public static setNextEditing(Z)V
    .locals 0

    .line 15
    sput p0, Lcom/cyril/app/DawSwitch;->pending:I

    return-void
.end method

.method public static registerRouteState(Ljava/lang/Object;)V
    .locals 1

    sput-object p0, Lcom/cyril/app/DawSwitch;->routeState:Ljava/lang/Object;

    return-void
.end method

.method public static applyRouteState(Z)V
    .locals 7

    # 4.2.0：从 CYR/CYL 返回播放页（editing=false）时启动播放状态保护
    if-nez p0, :cond_cyr_route_no_mark

    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->markReturnToPlayer()V

    :cond_cyr_route_no_mark
    sget-object v0, Lcom/cyril/app/DawSwitch;->routeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setValue"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/Object;

    aput-object v6, v4, v5

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
