.class public final Lcom/multitrack/app/player/playback/PlaybackService;
.super Landroidx/media3/session/MediaSessionService;
.source "PlaybackService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/playback/PlaybackService$Companion;,
        Lcom/multitrack/app/player/playback/PlaybackService$FxRenderersFactory;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlaybackService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaybackService.kt\ncom/multitrack/app/player/playback/PlaybackService\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,225:1\n12474#2,2:226\n1#3:228\n*S KotlinDebug\n*F\n+ 1 PlaybackService.kt\ncom/multitrack/app/player/playback/PlaybackService\n*L\n79#1:226,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\t\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 \u001d2\u00020\u0001:\u0002\u001d\u001eB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\t\u001a\u00020\nH\u0002J\u0008\u0010\u000b\u001a\u00020\u000cH\u0002J\u0008\u0010\r\u001a\u00020\nH\u0016J\u0008\u0010\u000e\u001a\u00020\nH\u0016J\u0012\u0010\u000f\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\"\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u0013H\u0016J\u0012\u0010\u0018\u001a\u00020\n2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0015H\u0016J\u0010\u0010\u001a\u001a\u00020\n2\u0006\u0010\u001b\u001a\u00020\u001cH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/PlaybackService;",
        "Landroidx/media3/session/MediaSessionService;",
        "()V",
        "handler",
        "Landroid/os/Handler;",
        "session",
        "Landroidx/media3/session/MediaSession;",
        "verifyNotification",
        "Ljava/lang/Runnable;",
        "ensureChannel",
        "",
        "isNotificationVisible",
        "",
        "onCreate",
        "onDestroy",
        "onGetSession",
        "controllerInfo",
        "Landroidx/media3/session/MediaSession$ControllerInfo;",
        "onStartCommand",
        "",
        "intent",
        "Landroid/content/Intent;",
        "flags",
        "startId",
        "onTaskRemoved",
        "rootIntent",
        "scheduleVerify",
        "delayMs",
        "",
        "Companion",
        "FxRenderersFactory",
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

.field public static final ACTION_NEXT:Ljava/lang/String; = "com.multitrack.app.action.NOTIF_NEXT"

.field public static final ACTION_PREV:Ljava/lang/String; = "com.multitrack.app.action.NOTIF_PREV"

.field public static final ACTION_REPOST:Ljava/lang/String; = "com.multitrack.app.action.REPOST_NOTIFICATION"

.field public static final ACTION_TOGGLE:Ljava/lang/String; = "com.multitrack.app.action.NOTIF_TOGGLE"

.field public static final CHANNEL_ID:Ljava/lang/String; = "cyril_playback_v2"

.field public static final Companion:Lcom/multitrack/app/player/playback/PlaybackService$Companion;

.field public static final NOTIFICATION_ID:I = 0x3e9


# instance fields
.field private final handler:Landroid/os/Handler;

.field private session:Landroidx/media3/session/MediaSession;

.field private final verifyNotification:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$lSpgXRiq9Cbkm5ymvXXMLKKHOvo(Lcom/multitrack/app/player/playback/PlaybackService;)V
    .locals 0

    invoke-static {p0}, Lcom/multitrack/app/player/playback/PlaybackService;->verifyNotification$lambda$0(Lcom/multitrack/app/player/playback/PlaybackService;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/playback/PlaybackService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/playback/PlaybackService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/player/playback/PlaybackService;->Companion:Lcom/multitrack/app/player/playback/PlaybackService$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/PlaybackService;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 39
    invoke-direct {p0}, Landroidx/media3/session/MediaSessionService;-><init>()V

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->handler:Landroid/os/Handler;

    .line 61
    new-instance v0, Lcom/multitrack/app/player/playback/PlaybackService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/multitrack/app/player/playback/PlaybackService$$ExternalSyntheticLambda0;-><init>(Lcom/multitrack/app/player/playback/PlaybackService;)V

    iput-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->verifyNotification:Ljava/lang/Runnable;

    .line 39
    return-void
.end method

.method public static final synthetic access$scheduleVerify(Lcom/multitrack/app/player/playback/PlaybackService;J)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/player/playback/PlaybackService;
    .param p1, "delayMs"    # J

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/multitrack/app/player/playback/PlaybackService;->scheduleVerify(J)V

    return-void
.end method

.method private final ensureChannel()V
    .locals 6

    .line 150
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 151
    :cond_0
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_1

    return-void

    .line 152
    .local v0, "manager":Landroid/app/NotificationManager;
    :cond_1
    const-string v1, "cyril_playback_v2"

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    .line 153
    .local v2, "existing":Landroid/app/NotificationChannel;
    const/4 v3, 0x3

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v4

    if-lt v4, v3, :cond_2

    return-void

    .line 154
    :cond_2
    new-instance v4, Landroid/app/NotificationChannel;

    .line 155
    nop

    .line 156
    sget v5, Lcom/multitrack/app/R$string;->notification_channel_name:I

    invoke-virtual {p0, v5}, Lcom/multitrack/app/player/playback/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    .line 157
    nop

    .line 154
    invoke-direct {v4, v1, v5, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 158
    move-object v1, v4

    .local v1, "$this$ensureChannel_u24lambda_u244":Landroid/app/NotificationChannel;
    const/4 v3, 0x0

    .line 159
    .local v3, "$i$a$-apply-PlaybackService$ensureChannel$channel$1":I
    sget v5, Lcom/multitrack/app/R$string;->notification_channel_desc:I

    invoke-virtual {p0, v5}, Lcom/multitrack/app/player/playback/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 160
    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 161
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 162
    invoke-virtual {v1, v5}, Landroid/app/NotificationChannel;->enableLights(Z)V

    .line 163
    invoke-virtual {v1, v5}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 164
    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 165
    nop

    .line 158
    .end local v1    # "$this$ensureChannel_u24lambda_u244":Landroid/app/NotificationChannel;
    .end local v3    # "$i$a$-apply-PlaybackService$ensureChannel$channel$1":I
    nop

    .line 154
    nop

    .line 166
    .local v1, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 167
    return-void
.end method

.method private final isNotificationVisible()Z
    .locals 14

    .line 77
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackService;

    .local v1, "$this$isNotificationVisible_u24lambda_u242":Lcom/multitrack/app/player/playback/PlaybackService;
    const/4 v2, 0x0

    .line 78
    .local v2, "$i$a$-runCatching-PlaybackService$isNotificationVisible$1":I
    const-class v3, Landroid/app/NotificationManager;

    invoke-virtual {v1, v3}, Lcom/multitrack/app/player/playback/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    .line 79
    .local v3, "manager":Landroid/app/NotificationManager;
    invoke-virtual {v3}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v4

    const-string v5, "getActiveNotifications(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, [Ljava/lang/Object;

    .local v4, "$this$any$iv":[Ljava/lang/Object;
    const/4 v5, 0x0

    .line 226
    .local v5, "$i$f$any":I
    array-length v6, v4

    move v7, v0

    :goto_0
    if-ge v7, v6, :cond_2

    aget-object v8, v4, v7

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Landroid/service/notification/StatusBarNotification;

    .local v9, "it":Landroid/service/notification/StatusBarNotification;
    const/4 v10, 0x0

    .line 79
    .local v10, "$i$a$-any-PlaybackService$isNotificationVisible$1$1":I
    invoke-virtual {v9}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v11

    const/16 v12, 0x3e9

    const/4 v13, 0x1

    if-ne v11, v12, :cond_0

    move v9, v13

    goto :goto_1

    :cond_0
    move v9, v0

    .line 226
    .end local v9    # "it":Landroid/service/notification/StatusBarNotification;
    .end local v10    # "$i$a$-any-PlaybackService$isNotificationVisible$1$1":I
    :goto_1
    if-eqz v9, :cond_1

    goto :goto_2

    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 227
    :cond_2
    move v13, v0

    .line 79
    .end local v4    # "$this$any$iv":[Ljava/lang/Object;
    .end local v5    # "$i$f$any":I
    :goto_2
    nop

    .end local v1    # "$this$isNotificationVisible_u24lambda_u242":Lcom/multitrack/app/player/playback/PlaybackService;
    .end local v2    # "$i$a$-runCatching-PlaybackService$isNotificationVisible$1":I
    .end local v3    # "manager":Landroid/app/NotificationManager;
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 77
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 80
    :goto_3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v1, v0

    :cond_3
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final scheduleVerify(J)V
    .locals 2
    .param p1, "delayMs"    # J

    .line 73
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackService;->verifyNotification:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 74
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackService;->verifyNotification:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    return-void
.end method

.method private static final verifyNotification$lambda$0(Lcom/multitrack/app/player/playback/PlaybackService;)V
    .locals 6
    .param p0, "this$0"    # Lcom/multitrack/app/player/playback/PlaybackService;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    if-nez v0, :cond_0

    return-void

    .line 64
    .local v0, "s":Landroidx/media3/session/MediaSession;
    :cond_0
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/PlaybackService;->ensureChannel()V

    .line 65
    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v1

    const-string v2, "getPlayer(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    .local v1, "player":Landroidx/media3/common/Player;
    invoke-interface {v1}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-interface {v1}, Landroidx/media3/common/Player;->getPlayWhenReady()Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 67
    :cond_1
    sget-object v2, Lcom/multitrack/app/player/NotificationCheck;->INSTANCE:Lcom/multitrack/app/player/NotificationCheck;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/multitrack/app/player/NotificationCheck;->enabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    .line 68
    :cond_2
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/PlaybackService;->isNotificationVisible()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 69
    :cond_3
    sget-object v2, Lcom/multitrack/app/player/playback/FallbackNotification;->INSTANCE:Lcom/multitrack/app/player/playback/FallbackNotification;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    const-string v4, "cyril_playback_v2"

    const/16 v5, 0x3e9

    invoke-virtual {v2, v3, v0, v4, v5}, Lcom/multitrack/app/player/playback/FallbackNotification;->post(Landroid/content/Context;Landroidx/media3/session/MediaSession;Ljava/lang/String;I)V

    .line 70
    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 7

    .line 83
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onCreate()V

    .line 85
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/PlaybackService;->ensureChannel()V

    .line 87
    new-instance v0, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 89
    new-instance v1, Lcom/multitrack/app/player/playback/PlaybackService$FxRenderersFactory;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/multitrack/app/player/playback/PlaybackService$FxRenderersFactory;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroidx/media3/exoplayer/RenderersFactory;

    invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setRenderersFactory(Landroidx/media3/exoplayer/RenderersFactory;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 93
    new-instance v1, Landroidx/media3/common/AudioAttributes$Builder;

    invoke-direct {v1}, Landroidx/media3/common/AudioAttributes$Builder;-><init>()V

    .line 94
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/media3/common/AudioAttributes$Builder;->setUsage(I)Landroidx/media3/common/AudioAttributes$Builder;

    move-result-object v1

    .line 95
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroidx/media3/common/AudioAttributes$Builder;->setContentType(I)Landroidx/media3/common/AudioAttributes$Builder;

    move-result-object v1

    .line 96
    invoke-virtual {v1}, Landroidx/media3/common/AudioAttributes$Builder;->build()Landroidx/media3/common/AudioAttributes;

    move-result-object v1

    .line 97
    nop

    # 4.0.67: 禁用 ExoPlayer 自动音频焦点/becoming-noisy 暂停，修掉系统焦点波动、蓝牙/路由广播导致的“莫名暂停”。
    # setAudioAttributes 第二参 handleAudioFocus=false；setHandleAudioBecomingNoisy=false。
    const/4 v2, 0x0

    .line 92
    invoke-virtual {v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setAudioAttributes(Landroidx/media3/common/AudioAttributes;Z)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 100
    invoke-virtual {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setHandleAudioBecomingNoisy(Z)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    # 4.1.2: 后台/息屏播放启用本地唤醒锁，避免 CPU 休眠导致音频欠载与断续
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setWakeMode(I)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 101
    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setSeekBackIncrementMs(J)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 102
    invoke-virtual {v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setSeekForwardIncrementMs(J)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    nop

    .line 105
    .local v0, "player":Landroidx/media3/exoplayer/ExoPlayer;
    sget-object v2, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/multitrack/app/player/playback/AudioFx;->bindContext(Landroid/content/Context;)V

    .line 106
    sget-object v2, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getAudioSessionId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/multitrack/app/player/playback/AudioFx;->attach(I)V

    .line 107
    new-instance v2, Lcom/multitrack/app/player/playback/PlaybackService$onCreate$1;

    invoke-direct {v2, p0}, Lcom/multitrack/app/player/playback/PlaybackService$onCreate$1;-><init>(Lcom/multitrack/app/player/playback/PlaybackService;)V

    check-cast v2, Landroidx/media3/common/Player$Listener;

    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 119
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    .line 120
    nop

    .line 121
    new-instance v3, Landroid/content/Intent;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    const-class v5, Lcom/multitrack/app/MainActivity;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v4, v3

    .local v4, "$this$onCreate_u24lambda_u243":Landroid/content/Intent;
    const/4 v5, 0x0

    .line 122
    .local v5, "$i$a$-apply-PlaybackService$onCreate$contentIntent$1":I
    const/high16 v6, 0x24000000

    invoke-virtual {v4, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 123
    nop

    .end local v4    # "$this$onCreate_u24lambda_u243":Landroid/content/Intent;
    .end local v5    # "$i$a$-apply-PlaybackService$onCreate$contentIntent$1":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 121
    nop

    .line 124
    nop

    .line 118
    const/4 v4, 0x0

    const/high16 v5, 0xc000000

    invoke-static {v2, v4, v3, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 127
    .local v2, "contentIntent":Landroid/app/PendingIntent;
    new-instance v3, Landroidx/media3/session/MediaSession$Builder;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    move-object v5, v0

    check-cast v5, Landroidx/media3/common/Player;

    invoke-direct {v3, v4, v5}, Landroidx/media3/session/MediaSession$Builder;-><init>(Landroid/content/Context;Landroidx/media3/common/Player;)V

    .line 128
    invoke-virtual {v3, v2}, Landroidx/media3/session/MediaSession$Builder;->setSessionActivity(Landroid/app/PendingIntent;)Landroidx/media3/session/MediaSession$Builder;

    move-result-object v3

    .line 129
    invoke-virtual {v3}, Landroidx/media3/session/MediaSession$Builder;->build()Landroidx/media3/session/MediaSession;

    move-result-object v3

    .line 127
    iput-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    .line 132
    new-instance v3, Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4}, Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;-><init>(Landroid/content/Context;)V

    .line 133
    const-string v4, "cyril_playback_v2"

    invoke-virtual {v3, v4}, Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;->setChannelId(Ljava/lang/String;)Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;

    move-result-object v3

    .line 134
    sget v4, Lcom/multitrack/app/R$string;->notification_channel_name:I

    invoke-virtual {v3, v4}, Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;->setChannelName(I)Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;

    move-result-object v3

    .line 135
    const/16 v4, 0x3e9

    invoke-virtual {v3, v4}, Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;->setNotificationId(I)Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;

    move-result-object v3

    .line 136
    invoke-virtual {v3}, Landroidx/media3/session/DefaultMediaNotificationProvider$Builder;->build()Landroidx/media3/session/DefaultMediaNotificationProvider;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    move-object v1, v3

    .line 137
    .local v1, "provider":Landroidx/media3/session/DefaultMediaNotificationProvider;
    sget v3, Lcom/multitrack/app/R$drawable;->ic_stat_music:I

    invoke-virtual {v1, v3}, Landroidx/media3/session/DefaultMediaNotificationProvider;->setSmallIcon(I)V

    .line 138
    move-object v3, v1

    check-cast v3, Landroidx/media3/session/MediaNotification$Provider;

    invoke-virtual {p0, v3}, Lcom/multitrack/app/player/playback/PlaybackService;->setMediaNotificationProvider(Landroidx/media3/session/MediaNotification$Provider;)V

    .line 140
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/PlaybackService;->ensureChannel()V

    .line 141
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .line 216
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 217
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_0

    .local v0, "$this$onDestroy_u24lambda_u2411":Landroidx/media3/session/MediaSession;
    const/4 v2, 0x0

    .line 218
    .local v2, "$i$a$-run-PlaybackService$onDestroy$1":I
    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v3

    invoke-interface {v3}, Landroidx/media3/common/Player;->release()V

    .line 219
    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->release()V

    .line 220
    nop

    .line 217
    .end local v0    # "$this$onDestroy_u24lambda_u2411":Landroidx/media3/session/MediaSession;
    .end local v2    # "$i$a$-run-PlaybackService$onDestroy$1":I
    nop

    .line 221
    :cond_0
    iput-object v1, p0, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    .line 222
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onDestroy()V

    .line 223
    return-void
.end method

.method public onGetSession(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/MediaSession;
    .locals 1
    .param p1, "controllerInfo"    # Landroidx/media3/session/MediaSession$ControllerInfo;

    const-string v0, "controllerInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 169
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    return-object v0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 172
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_3

    :sswitch_0
    const-string v2, "com.multitrack.app.action.NOTIF_TOGGLE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 180
    :cond_1
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackService;

    .line 228
    .local v1, "$this$onStartCommand_u24lambda_u249":Lcom/multitrack/app/player/playback/PlaybackService;
    const/4 v2, 0x0

    .line 180
    .local v2, "$i$a$-runCatching-PlaybackService$onStartCommand$3":I
    iget-object v3, v1, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v3

    if-eqz v3, :cond_3

    move-object v0, v3

    .line 228
    .local v0, "it":Landroidx/media3/common/Player;
    const/4 v3, 0x0

    .line 180
    .local v3, "$i$a$-let-PlaybackService$onStartCommand$3$1":I
    invoke-interface {v0}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v4

    if-eqz v4, :cond_2

    # 4.2.0：通知栏暂停标记为用户主动暂停
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->onUserPause()V

    invoke-interface {v0}, Landroidx/media3/common/Player;->pause()V

    goto :goto_1

    :cond_2
    invoke-interface {v0}, Landroidx/media3/common/Player;->play()V

    .end local v0    # "it":Landroidx/media3/common/Player;
    .end local v3    # "$i$a$-let-PlaybackService$onStartCommand$3$1":I
    :goto_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v1    # "$this$onStartCommand_u24lambda_u249":Lcom/multitrack/app/player/playback/PlaybackService;
    .end local v2    # "$i$a$-runCatching-PlaybackService$onStartCommand$3":I
    :cond_3
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_3

    .line 172
    :sswitch_1
    const-string v2, "com.multitrack.app.action.NOTIF_PREV"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_3

    .line 179
    :cond_4
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackService;

    .line 228
    .local v1, "$this$onStartCommand_u24lambda_u247":Lcom/multitrack/app/player/playback/PlaybackService;
    const/4 v2, 0x0

    .line 179
    .local v2, "$i$a$-runCatching-PlaybackService$onStartCommand$2":I
    iget-object v3, v1, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-interface {v3}, Landroidx/media3/common/Player;->seekToPrevious()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v1    # "$this$onStartCommand_u24lambda_u247":Lcom/multitrack/app/player/playback/PlaybackService;
    .end local v2    # "$i$a$-runCatching-PlaybackService$onStartCommand$2":I
    :cond_5
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 172
    :sswitch_2
    const-string v2, "com.multitrack.app.action.NOTIF_NEXT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_3

    .line 181
    :cond_6
    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackService;

    .line 228
    .local v1, "$this$onStartCommand_u24lambda_u2410":Lcom/multitrack/app/player/playback/PlaybackService;
    const/4 v2, 0x0

    .line 181
    .local v2, "$i$a$-runCatching-PlaybackService$onStartCommand$4":I
    iget-object v3, v1, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-interface {v3}, Landroidx/media3/common/Player;->seekToNext()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v1    # "$this$onStartCommand_u24lambda_u2410":Lcom/multitrack/app/player/playback/PlaybackService;
    .end local v2    # "$i$a$-runCatching-PlaybackService$onStartCommand$4":I
    :cond_7
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 172
    :sswitch_3
    const-string v2, "com.multitrack.app.action.REPOST_NOTIFICATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_3

    .line 175
    :cond_8
    const/4 v1, 0x1

    :try_start_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/multitrack/app/player/playback/PlaybackService;

    .line 228
    .local v2, "$this$onStartCommand_u24lambda_u246":Lcom/multitrack/app/player/playback/PlaybackService;
    const/4 v3, 0x0

    .line 175
    .local v3, "$i$a$-runCatching-PlaybackService$onStartCommand$1":I
    iget-object v4, v2, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v4, :cond_9

    move-object v0, v4

    .line 228
    .local v0, "it":Landroidx/media3/session/MediaSession;
    const/4 v4, 0x0

    .line 175
    .local v4, "$i$a$-let-PlaybackService$onStartCommand$1$1":I
    invoke-virtual {v2, v0, v1}, Lcom/multitrack/app/player/playback/PlaybackService;->onUpdateNotification(Landroidx/media3/session/MediaSession;Z)V

    .end local v0    # "it":Landroidx/media3/session/MediaSession;
    .end local v4    # "$i$a$-let-PlaybackService$onStartCommand$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v2    # "$this$onStartCommand_u24lambda_u246":Lcom/multitrack/app/player/playback/PlaybackService;
    .end local v3    # "$i$a$-runCatching-PlaybackService$onStartCommand$1":I
    :cond_9
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    :goto_2
    const-wide/16 v2, 0x3e8

    invoke-direct {p0, v2, v3}, Lcom/multitrack/app/player/playback/PlaybackService;->scheduleVerify(J)V

    .line 177
    return v1

    .line 183
    :cond_a
    :goto_3
    invoke-super {p0, p1, p2, p3}, Landroidx/media3/session/MediaSessionService;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x36b5bde5 -> :sswitch_3
        -0x169eaf82 -> :sswitch_2
        -0x169d9842 -> :sswitch_1
        0x2111461f -> :sswitch_0
    .end sparse-switch
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 2
    .param p1, "rootIntent"    # Landroid/content/Intent;

    # 4.2.3：用户划掉最近任务时保存当前歌曲进度（部分系统此时不走 Activity.onPause）
    invoke-static {}, Lcom/cyril/app/CyrPlaybackGuard;->persistProgressNow()V

    .line 187
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 188
    .local v0, "player":Landroidx/media3/common/Player;
    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroidx/media3/common/Player;->getPlayWhenReady()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Landroidx/media3/common/Player;->getMediaItemCount()I

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/PlaybackService;->stopSelf()V

    .line 189
    :cond_2
    return-void
.end method
