.class public final Lcom/multitrack/app/MainActivity;
.super Landroidx/activity/ComponentActivity;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/multitrack/app/MainActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,100:1\n1#2:101\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0002J\u0012\u0010\u000c\u001a\u00020\t2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0014J\u0010\u0010\u000f\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0014J\u0008\u0010\u0010\u001a\u00020\tH\u0014J\u0010\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0012\u001a\u00020\u0007H\u0002J\u0010\u0010\u0013\u001a\u00020\t2\u0006\u0010\u0014\u001a\u00020\u0005H\u0002R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/multitrack/app/MainActivity;",
        "Landroidx/activity/ComponentActivity;",
        "()V",
        "audioPerm",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "",
        "pendingView",
        "Landroid/net/Uri;",
        "handleView",
        "",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onNewIntent",
        "onPause",
        "play",
        "uri",
        "toast",
        "msg",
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
.field public static final $stable:I


# instance fields
.field private final audioPerm:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pendingView:Landroid/net/Uri;


# direct methods
.method public static synthetic $r8$lambda$StqvwwHpUQ-HOsYmQGYA-I-uA08(Lcom/multitrack/app/MainActivity;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/multitrack/app/MainActivity;->onCreate$lambda$2(Lcom/multitrack/app/MainActivity;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XiMJMEx75Jw9lqcAN2VSdbmn2rk(Lcom/multitrack/app/MainActivity;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/MainActivity;->audioPerm$lambda$0(Lcom/multitrack/app/MainActivity;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/MainActivity;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 25
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 30
    nop

    .line 31
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 30
    new-instance v1, Lcom/multitrack/app/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/multitrack/app/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/multitrack/app/MainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/multitrack/app/MainActivity;->audioPerm:Landroidx/activity/result/ActivityResultLauncher;

    .line 25
    return-void
.end method

.method public static final synthetic access$toast(Lcom/multitrack/app/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/MainActivity;
    .param p1, "msg"    # Ljava/lang/String;

    .line 25
    invoke-direct {p0, p1}, Lcom/multitrack/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private static final audioPerm$lambda$0(Lcom/multitrack/app/MainActivity;Z)V
    .locals 2
    .param p0, "this$0"    # Lcom/multitrack/app/MainActivity;
    .param p1, "granted"    # Z

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    iget-object v0, p0, Lcom/multitrack/app/MainActivity;->pendingView:Landroid/net/Uri;

    .line 34
    .local v0, "uri":Landroid/net/Uri;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/multitrack/app/MainActivity;->pendingView:Landroid/net/Uri;

    .line 35
    nop

    .line 36
    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/multitrack/app/MainActivity;->play(Landroid/net/Uri;)V

    goto :goto_0

    .line 37
    :cond_0
    if-eqz v0, :cond_1

    const-string v1, "\u9700\u8981\u8bfb\u53d6\u97f3\u4e50\u7684\u6743\u9650\uff0c\u624d\u80fd\u6253\u5f00\u8fd9\u4e2a\u6587\u4ef6"

    invoke-direct {p0, v1}, Lcom/multitrack/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 39
    :cond_1
    :goto_0
    return-void
.end method

.method private final handleView(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 74
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "android.intent.action.VIEW"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 75
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 76
    .local v0, "uri":Landroid/net/Uri;
    :cond_2
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-static {}, Lcom/multitrack/app/player/CyrilAppKt;->audioPermission()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 78
    .local v1, "granted":Z
    :goto_1
    if-eqz v1, :cond_4

    invoke-direct {p0, v0}, Lcom/multitrack/app/MainActivity;->play(Landroid/net/Uri;)V

    goto :goto_2

    .line 79
    :cond_4
    iput-object v0, p0, Lcom/multitrack/app/MainActivity;->pendingView:Landroid/net/Uri;

    .line 80
    iget-object v2, p0, Lcom/multitrack/app/MainActivity;->audioPerm:Landroidx/activity/result/ActivityResultLauncher;

    invoke-static {}, Lcom/multitrack/app/player/CyrilAppKt;->audioPermission()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 82
    :goto_2
    return-void
.end method

.method private static final onCreate$lambda$2(Lcom/multitrack/app/MainActivity;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 11
    .param p0, "this$0"    # Lcom/multitrack/app/MainActivity;
    .param p1, "$prev"    # Ljava/lang/Thread$UncaughtExceptionHandler;
    .param p2, "t"    # Ljava/lang/Thread;
    .param p3, "e"    # Ljava/lang/Throwable;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    .local v0, "$this$onCreate_u24lambda_u242_u24lambda_u241":Lcom/multitrack/app/MainActivity;
    const/4 v1, 0x0

    .line 52
    .local v1, "$i$a$-runCatching-MainActivity$onCreate$1$1":I
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Lcom/multitrack/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "crash_last.txt"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    .local v2, "f":Ljava/io/File;
    nop

    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v5

    .line 55
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p3}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "time="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nthread="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 53
    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4, v5}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    const/4 v8, 0x0

    invoke-virtual {v0, v8}, Lcom/multitrack/app/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_0

    new-instance v9, Ljava/io/File;

    const-string v10, "crash_last.txt"

    invoke-direct {v9, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v9, v3, v5, v4, v5}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 57
    :cond_0
    nop

    .end local v0    # "$this$onCreate_u24lambda_u242_u24lambda_u241":Lcom/multitrack/app/MainActivity;
    .end local v1    # "$i$a$-runCatching-MainActivity$onCreate$1$1":I
    .end local v2    # "f":Ljava/io/File;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 51
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :goto_0
    if-eqz p1, :cond_1

    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 59
    :cond_1
    return-void
.end method

.method private final play(Landroid/net/Uri;)V
    .locals 8
    .param p1, "uri"    # Landroid/net/Uri;

    .line 85
    invoke-virtual {p0}, Lcom/multitrack/app/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.multitrack.app.player.CyrilApp"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/multitrack/app/player/CyrilApp;

    invoke-virtual {v0}, Lcom/multitrack/app/player/CyrilApp;->getContainer()Lcom/multitrack/app/player/AppContainer;

    move-result-object v0

    .line 86
    .local v0, "container":Lcom/multitrack/app/player/AppContainer;
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/multitrack/app/MainActivity$play$1;

    const/4 v3, 0x0

    invoke-direct {v1, v0, p1, p0, v3}, Lcom/multitrack/app/MainActivity$play$1;-><init>(Lcom/multitrack/app/player/AppContainer;Landroid/net/Uri;Lcom/multitrack/app/MainActivity;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 91
    return-void
.end method

.method private final toast(Ljava/lang/String;)V
    .locals 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 93
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 42
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    # 启动即申请音乐读取/所有文件访问，授权后重扫并恢复上次队列
    invoke-static {p0}, Lcom/cyril/app/CyrPerm;->requestStartup(Landroid/app/Activity;)V

    .line 45
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    .line 46
    sget-object v1, Landroidx/activity/SystemBarStyle;->Companion:Landroidx/activity/SystemBarStyle$Companion;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/activity/SystemBarStyle$Companion;->dark(I)Landroidx/activity/SystemBarStyle;

    move-result-object v1

    .line 47
    sget-object v3, Landroidx/activity/SystemBarStyle;->Companion:Landroidx/activity/SystemBarStyle$Companion;

    invoke-virtual {v3, v2}, Landroidx/activity/SystemBarStyle$Companion;->dark(I)Landroidx/activity/SystemBarStyle;

    move-result-object v2

    .line 45
    invoke-static {v0, v1, v2}, Landroidx/activity/EdgeToEdge;->enable(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;)V

    .line 49
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 50
    .local v0, "prev":Ljava/lang/Thread$UncaughtExceptionHandler;
    new-instance v1, Lcom/multitrack/app/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/multitrack/app/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/multitrack/app/MainActivity;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 60
    move-object v1, p0

    check-cast v1, Landroidx/activity/ComponentActivity;

    new-instance v2, Lcom/multitrack/app/MainActivity$onCreate$2;

    invoke-direct {v2, p0}, Lcom/multitrack/app/MainActivity$onCreate$2;-><init>(Lcom/multitrack/app/MainActivity;)V

    const v3, 0x79137af0

    const/4 v4, 0x1

    invoke-static {v3, v4, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function2;

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v4, v3}, Landroidx/activity/compose/ComponentActivityKt;->setContent$default(Landroidx/activity/ComponentActivity;Landroidx/compose/runtime/CompositionContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V

    .line 63
    invoke-virtual {p0}, Lcom/multitrack/app/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/multitrack/app/MainActivity;->handleView(Landroid/content/Intent;)V

    .line 64
    return-void
.end method

.method public onRequestPermissionsResult(ILjava/lang/String;[I)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    invoke-super {p0, p1, p2, p3}, Landroidx/activity/ComponentActivity;->onRequestPermissionsResult(ILjava/lang/String;[I)V

    invoke-static {p0, p1, p3}, Lcom/cyril/app/CyrPerm;->onRequestResult(Landroid/app/Activity;I[I)V

    return-void
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onResume()V

    invoke-static {p0}, Lcom/cyril/app/CyrPerm;->onResume(Landroid/app/Activity;)V

    # 4.1.7：回前台立即恢复完整 AI 天音与 AutoEQ 自适应
    const/4 v0, 0x1
    invoke-static {v0}, Lcom/cyril/app/CyrPlaybackPerf;->setForeground(Z)V

    # 4.2.0：返回播放页后的播放状态保护
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onMainResume()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 68
    invoke-virtual {p0, p1}, Lcom/multitrack/app/MainActivity;->setIntent(Landroid/content/Intent;)V

    # 4.1.3: 从 CYR/CYL 再次进入已存在的 MainActivity 时，按目标路由切换播放页/多轨编辑页
    const-string v0, "com.cyril.app.extra.EDITING"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_route_done

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v1}, Lcom/cyril/app/DawSwitch;->applyRouteState(Z)V

    :cond_route_done
    .line 69
    invoke-direct {p0, p1}, Lcom/multitrack/app/MainActivity;->handleView(Landroid/content/Intent;)V

    .line 70
    return-void
.end method

.method protected onPause()V
    .locals 4

    .line 96
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onPause()V

    .line 97
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/MainActivity;

    .line 101
    .local v0, "$this$onPause_u24lambda_u243":Lcom/multitrack/app/MainActivity;
    const/4 v1, 0x0

    .line 97
    .local v1, "$i$a$-runCatching-MainActivity$onPause$1":I
    invoke-virtual {v0}, Lcom/multitrack/app/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.multitrack.app.player.CyrilApp"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/multitrack/app/player/CyrilApp;

    invoke-virtual {v2}, Lcom/multitrack/app/player/CyrilApp;->getContainer()Lcom/multitrack/app/player/AppContainer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/player/AppContainer;->getPlayback()Lcom/multitrack/app/player/playback/PlaybackManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/PlaybackManager;->onAppBackground()V

    .end local v0    # "$this$onPause_u24lambda_u243":Lcom/multitrack/app/MainActivity;
    .end local v1    # "$i$a$-runCatching-MainActivity$onPause$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :goto_0
    # 4.2.0：记录离开主界面时是否正在播放
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onMainPause()V

    # 4.1.7：退后台启用后台抗卡顿策略（AutoEQ 冻结自适应 / 电平表降频 / AI 过载自适应直通）
    const/4 v0, 0x0
    invoke-static {v0}, Lcom/cyril/app/CyrPlaybackPerf;->setForeground(Z)V

    return-void
.end method
