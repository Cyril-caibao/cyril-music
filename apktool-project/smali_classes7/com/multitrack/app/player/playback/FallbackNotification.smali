.class public final Lcom/multitrack/app/player/playback/FallbackNotification;
.super Ljava/lang/Object;
.source "FallbackNotification.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFallbackNotification.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FallbackNotification.kt\ncom/multitrack/app/player/playback/FallbackNotification\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,140:1\n1#2:141\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J \u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0006H\u0002J(\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u000b\u001a\u00020\u000cH\u0002J&\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0012\u001a\u00020\u0013J \u0010\u0017\u001a\u00020\u00152\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0018\u001a\u00020\u00062\u0006\u0010\u0019\u001a\u00020\u0013H\u0002R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/FallbackNotification;",
        "",
        "()V",
        "art",
        "Landroid/graphics/Bitmap;",
        "artKey",
        "",
        "mainHandler",
        "Landroid/os/Handler;",
        "build",
        "Landroid/app/Notification;",
        "context",
        "Landroid/content/Context;",
        "session",
        "Landroidx/media3/session/MediaSession;",
        "channelId",
        "loadArtwork",
        "",
        "id",
        "",
        "openApp",
        "Landroid/app/PendingIntent;",
        "post",
        "serviceAction",
        "action",
        "code",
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

.field public static final INSTANCE:Lcom/multitrack/app/player/playback/FallbackNotification;

.field private static art:Landroid/graphics/Bitmap;

.field private static artKey:Ljava/lang/String;

.field private static final mainHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$-lSN2ORoiuRRTtp0iVfK4MK0B2U(Landroid/content/Context;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/multitrack/app/player/playback/FallbackNotification;->loadArtwork$lambda$9$lambda$8(Landroid/content/Context;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UxvXYTPewIJsLj_HAVblYjjtkDM(Landroid/content/Context;Landroid/net/Uri;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/multitrack/app/player/playback/FallbackNotification;->loadArtwork$lambda$9(Landroid/content/Context;Landroid/net/Uri;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/playback/FallbackNotification;

    invoke-direct {v0}, Lcom/multitrack/app/player/playback/FallbackNotification;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/playback/FallbackNotification;->INSTANCE:Lcom/multitrack/app/player/playback/FallbackNotification;

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/multitrack/app/player/playback/FallbackNotification;->mainHandler:Landroid/os/Handler;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/FallbackNotification;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final build(Landroid/content/Context;Landroidx/media3/session/MediaSession;Ljava/lang/String;)Landroid/app/Notification;
    .locals 19
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "session"    # Landroidx/media3/session/MediaSession;
    .param p3, "channelId"    # Ljava/lang/String;

    .line 45
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p2 .. p2}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v2

    const-string v3, "getPlayer(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .local v2, "player":Landroidx/media3/common/Player;
    invoke-interface {v2}, Landroidx/media3/common/Player;->getMediaMetadata()Landroidx/media3/common/MediaMetadata;

    move-result-object v3

    const-string v4, "getMediaMetadata(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    .local v3, "metadata":Landroidx/media3/common/MediaMetadata;
    iget-object v4, v3, Landroidx/media3/common/MediaMetadata;->title:Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    move-object v7, v4

    .line 141
    .local v7, "it":Ljava/lang/String;
    const/4 v8, 0x0

    .line 47
    .local v8, "$i$a$-takeIf-FallbackNotification$build$title$1":I
    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    xor-int/2addr v9, v6

    .end local v7    # "it":Ljava/lang/String;
    .end local v8    # "$i$a$-takeIf-FallbackNotification$build$title$1":I
    if-eqz v9, :cond_0

    goto :goto_0

    :cond_0
    move-object v4, v5

    :goto_0
    if-nez v4, :cond_2

    .line 48
    :cond_1
    sget v4, Lcom/multitrack/app/R$string;->app_name:I

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v7, "getString(...)"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    :cond_2
    nop

    .line 49
    .local v4, "title":Ljava/lang/String;
    iget-object v7, v3, Landroidx/media3/common/MediaMetadata;->artist:Ljava/lang/CharSequence;

    if-nez v7, :cond_3

    iget-object v7, v3, Landroidx/media3/common/MediaMetadata;->albumTitle:Ljava/lang/CharSequence;

    :cond_3
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    move-object v8, v7

    .line 141
    .local v8, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 49
    .local v9, "$i$a$-takeIf-FallbackNotification$build$subtitle$1":I
    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    xor-int/2addr v10, v6

    .end local v8    # "it":Ljava/lang/String;
    .end local v9    # "$i$a$-takeIf-FallbackNotification$build$subtitle$1":I
    if-eqz v10, :cond_4

    move-object v5, v7

    .line 50
    .local v5, "subtitle":Ljava/lang/String;
    :cond_4
    invoke-interface {v2}, Landroidx/media3/common/Player;->getPlayWhenReady()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_5

    invoke-interface {v2}, Landroidx/media3/common/Player;->getPlaybackState()I

    move-result v7

    const/4 v9, 0x4

    if-eq v7, v9, :cond_5

    .line 51
    invoke-interface {v2}, Landroidx/media3/common/Player;->getPlaybackState()I

    move-result v7

    if-eq v7, v6, :cond_5

    move v7, v6

    goto :goto_1

    :cond_5
    move v7, v8

    .line 50
    :goto_1
    nop

    .line 53
    .local v7, "playing":Z
    new-instance v9, Landroidx/core/app/NotificationCompat$Builder;

    move-object/from16 v10, p3

    invoke-direct {v9, v1, v10}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 54
    sget v11, Lcom/multitrack/app/R$drawable;->ic_stat_music:I

    invoke-virtual {v9, v11}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 55
    move-object v11, v4

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v9, v11}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 56
    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v9, v11}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 57
    sget-object v11, Lcom/multitrack/app/player/playback/FallbackNotification;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v9, v11}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 58
    invoke-direct/range {p0 .. p1}, Lcom/multitrack/app/player/playback/FallbackNotification;->openApp(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 59
    invoke-virtual {v9, v6}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 60
    invoke-virtual {v9, v8}, Landroidx/core/app/NotificationCompat$Builder;->setShowWhen(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 61
    invoke-virtual {v9, v7}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 62
    invoke-virtual {v9, v6}, Landroidx/core/app/NotificationCompat$Builder;->setSilent(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 63
    const-string v11, "transport"

    invoke-virtual {v9, v11}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 64
    invoke-virtual {v9, v6}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 66
    sget v11, Lcom/multitrack/app/R$drawable;->ic_prev:I

    const-string v12, "\u4e0a\u4e00\u9996"

    check-cast v12, Ljava/lang/CharSequence;

    .line 67
    const-string v13, "com.multitrack.app.action.NOTIF_PREV"

    invoke-direct {v0, v1, v13, v6}, Lcom/multitrack/app/player/playback/FallbackNotification;->serviceAction(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v13

    .line 65
    invoke-virtual {v9, v11, v12, v13}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 70
    if-eqz v7, :cond_6

    sget v11, Lcom/multitrack/app/R$drawable;->ic_pause:I

    goto :goto_2

    :cond_6
    sget v11, Lcom/multitrack/app/R$drawable;->ic_play:I

    .line 71
    :goto_2
    if-eqz v7, :cond_7

    const-string v12, "\u6682\u505c"

    goto :goto_3

    :cond_7
    const-string v12, "\u64ad\u653e"

    :goto_3
    check-cast v12, Ljava/lang/CharSequence;

    .line 72
    const-string v13, "com.multitrack.app.action.NOTIF_TOGGLE"

    const/4 v14, 0x2

    invoke-direct {v0, v1, v13, v14}, Lcom/multitrack/app/player/playback/FallbackNotification;->serviceAction(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v13

    .line 69
    invoke-virtual {v9, v11, v12, v13}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 75
    sget v11, Lcom/multitrack/app/R$drawable;->ic_next:I

    const-string v12, "\u4e0b\u4e00\u9996"

    check-cast v12, Ljava/lang/CharSequence;

    .line 76
    const-string v13, "com.multitrack.app.action.NOTIF_NEXT"

    const/4 v15, 0x3

    invoke-direct {v0, v1, v13, v15}, Lcom/multitrack/app/player/playback/FallbackNotification;->serviceAction(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v13

    .line 74
    invoke-virtual {v9, v11, v12, v13}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v9

    .line 79
    new-instance v11, Landroidx/media/app/NotificationCompat$MediaStyle;

    invoke-direct {v11}, Landroidx/media/app/NotificationCompat$MediaStyle;-><init>()V

    .line 80
    invoke-virtual/range {p2 .. p2}, Landroidx/media3/session/MediaSession;->getSessionCompatToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroidx/media/app/NotificationCompat$MediaStyle;->setMediaSession(Landroid/support/v4/media/session/MediaSessionCompat$Token;)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v11

    .line 81
    filled-new-array {v8, v6, v14}, [I

    move-result-object v6

    invoke-virtual {v11, v6}, Landroidx/media/app/NotificationCompat$MediaStyle;->setShowActionsInCompactView([I)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v6

    check-cast v6, Landroidx/core/app/NotificationCompat$Style;

    .line 78
    invoke-virtual {v9, v6}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v6

    const-string v9, "setStyle(...)"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    nop

    .line 84
    .local v6, "builder":Landroidx/core/app/NotificationCompat$Builder;
    invoke-interface {v2}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v17

    .line 85
    .local v17, "duration":J
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v9, v17, v11

    if-eqz v9, :cond_8

    const-wide/16 v11, 0x0

    cmp-long v9, v17, v11

    if-lez v9, :cond_8

    .line 86
    invoke-interface {v2}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    move-wide/from16 v15, v17

    invoke-static/range {v11 .. v16}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v11

    .line 87
    .local v11, "position":J
    const/16 v9, 0x3e8

    int-to-long v13, v9

    mul-long/2addr v13, v11

    div-long v13, v13, v17

    long-to-int v13, v13

    invoke-virtual {v6, v9, v13, v8}, Landroidx/core/app/NotificationCompat$Builder;->setProgress(IIZ)Landroidx/core/app/NotificationCompat$Builder;

    .line 89
    .end local v11    # "position":J
    :cond_8
    invoke-virtual {v6}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v8

    const-string v9, "build(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v8
.end method

.method private final loadArtwork(Landroid/content/Context;Landroidx/media3/session/MediaSession;Ljava/lang/String;I)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "session"    # Landroidx/media3/session/MediaSession;
    .param p3, "channelId"    # Ljava/lang/String;
    .param p4, "id"    # I

    .line 111
    invoke-virtual {p2}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/common/Player;->getMediaMetadata()Landroidx/media3/common/MediaMetadata;

    move-result-object v0

    iget-object v3, v0, Landroidx/media3/common/MediaMetadata;->artworkUri:Landroid/net/Uri;

    if-nez v3, :cond_0

    return-void

    .line 112
    .local v3, "uri":Landroid/net/Uri;
    :cond_0
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    .local v0, "key":Ljava/lang/String;
    sget-object v1, Lcom/multitrack/app/player/playback/FallbackNotification;->artKey:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 114
    :cond_1
    sput-object v0, Lcom/multitrack/app/player/playback/FallbackNotification;->artKey:Ljava/lang/String;

    .line 115
    new-instance v7, Ljava/lang/Thread;

    .line 137
    new-instance v8, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;

    move-object v1, v8

    move-object v2, p1

    move v4, p4

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/net/Uri;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V

    .line 115
    invoke-direct {v7, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 137
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 138
    return-void
.end method

.method private static final loadArtwork$lambda$9(Landroid/content/Context;Landroid/net/Uri;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V
    .locals 16
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "$uri"    # Landroid/net/Uri;
    .param p2, "$id"    # I
    .param p3, "$session"    # Landroidx/media3/session/MediaSession;
    .param p4, "$channelId"    # Ljava/lang/String;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const-string v0, "$context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$uri"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$session"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$channelId"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    sget-object v0, Lcom/multitrack/app/player/playback/FallbackNotification;->INSTANCE:Lcom/multitrack/app/player/playback/FallbackNotification;

    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, v0

    .local v6, "$this$loadArtwork_u24lambda_u249_u24lambda_u246":Lcom/multitrack/app/player/playback/FallbackNotification;
    const/4 v7, 0x0

    .line 117
    .local v7, "$i$a$-runCatching-FallbackNotification$loadArtwork$1$bitmap$1":I
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    move-object v0, v8

    check-cast v0, Ljava/io/InputStream;

    .local v0, "input":Ljava/io/InputStream;
    const/4 v9, 0x0

    .line 118
    .local v9, "$i$a$-use-FallbackNotification$loadArtwork$1$bitmap$1$1":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v10, :cond_1

    :try_start_2
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .local v10, "decode":Landroid/graphics/Bitmap;
    const/4 v11, 0x0

    .line 119
    .local v11, "$i$a$-let-FallbackNotification$loadArtwork$1$bitmap$1$1$1":I
    const/16 v12, 0x200

    .line 120
    .local v12, "side":I
    int-to-float v13, v12

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v14

    const/4 v15, 0x1

    invoke-static {v14, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v13, v14

    .line 121
    .local v13, "scale":F
    const/high16 v14, 0x3f800000    # 1.0f

    cmpl-float v14, v13, v14

    if-ltz v14, :cond_0

    goto :goto_0

    .line 122
    :cond_0
    nop

    .line 123
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v13

    float-to-int v14, v14

    invoke-static {v14, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v14

    .line 124
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v13

    float-to-int v5, v5

    invoke-static {v5, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 125
    nop

    .line 121
    invoke-static {v10, v14, v5, v15}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    const-string v14, "createScaledBitmap(...)"

    invoke-static {v5, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v10, v5

    .line 118
    .end local v10    # "decode":Landroid/graphics/Bitmap;
    .end local v11    # "$i$a$-let-FallbackNotification$loadArtwork$1$bitmap$1$1$1":I
    .end local v12    # "side":I
    .end local v13    # "scale":F
    :goto_0
    goto :goto_1

    .line 117
    .end local v0    # "input":Ljava/io/InputStream;
    .end local v9    # "$i$a$-use-FallbackNotification$loadArtwork$1$bitmap$1$1":I
    :catchall_0
    move-exception v0

    move-object v9, v0

    const/4 v5, 0x0

    goto :goto_2

    .line 118
    .restart local v0    # "input":Ljava/io/InputStream;
    .restart local v9    # "$i$a$-use-FallbackNotification$loadArtwork$1$bitmap$1$1":I
    :cond_1
    const/4 v10, 0x0

    .line 117
    .end local v0    # "input":Ljava/io/InputStream;
    .end local v9    # "$i$a$-use-FallbackNotification$loadArtwork$1$bitmap$1$1":I
    :goto_1
    const/4 v5, 0x0

    :try_start_3
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_1
    move-exception v0

    const/4 v5, 0x0

    move-object v9, v0

    .end local v6    # "$this$loadArtwork_u24lambda_u249_u24lambda_u246":Lcom/multitrack/app/player/playback/FallbackNotification;
    .end local v7    # "$i$a$-runCatching-FallbackNotification$loadArtwork$1$bitmap$1":I
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$uri":Landroid/net/Uri;
    .end local p2    # "$id":I
    .end local p3    # "$session":Landroidx/media3/session/MediaSession;
    .end local p4    # "$channelId":Ljava/lang/String;
    :goto_2
    :try_start_4
    throw v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .restart local v6    # "$this$loadArtwork_u24lambda_u249_u24lambda_u246":Lcom/multitrack/app/player/playback/FallbackNotification;
    .restart local v7    # "$i$a$-runCatching-FallbackNotification$loadArtwork$1$bitmap$1":I
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$uri":Landroid/net/Uri;
    .restart local p2    # "$id":I
    .restart local p3    # "$session":Landroidx/media3/session/MediaSession;
    .restart local p4    # "$channelId":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v10, v0

    :try_start_5
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$uri":Landroid/net/Uri;
    .end local p2    # "$id":I
    .end local p3    # "$session":Landroidx/media3/session/MediaSession;
    .end local p4    # "$channelId":Ljava/lang/String;
    throw v10

    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$uri":Landroid/net/Uri;
    .restart local p2    # "$id":I
    .restart local p3    # "$session":Landroidx/media3/session/MediaSession;
    .restart local p4    # "$channelId":Ljava/lang/String;
    :cond_2
    const/4 v5, 0x0

    move-object v10, v5

    .line 116
    .end local v6    # "$this$loadArtwork_u24lambda_u249_u24lambda_u246":Lcom/multitrack/app/player/playback/FallbackNotification;
    .end local v7    # "$i$a$-runCatching-FallbackNotification$loadArtwork$1$bitmap$1":I
    :goto_3
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    goto :goto_4

    :catchall_4
    move-exception v0

    const/4 v5, 0x0

    :goto_4
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 129
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_6

    :cond_3
    move-object v5, v0

    :goto_6
    check-cast v5, Landroid/graphics/Bitmap;

    .line 116
    if-nez v5, :cond_4

    .line 129
    return-void

    .line 116
    :cond_4
    move-object v0, v5

    .line 130
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    sput-object v0, Lcom/multitrack/app/player/playback/FallbackNotification;->art:Landroid/graphics/Bitmap;

    .line 132
    sget-object v5, Lcom/multitrack/app/player/playback/FallbackNotification;->mainHandler:Landroid/os/Handler;

    new-instance v6, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda1;

    move/from16 v7, p2

    invoke-direct {v6, v1, v7, v3, v4}, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 137
    return-void
.end method

.method private static final loadArtwork$lambda$9$lambda$8(Landroid/content/Context;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V
    .locals 4
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "$id"    # I
    .param p2, "$session"    # Landroidx/media3/session/MediaSession;
    .param p3, "$channelId"    # Ljava/lang/String;

    const-string v0, "$context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$session"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$channelId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    sget-object v0, Lcom/multitrack/app/player/playback/FallbackNotification;->INSTANCE:Lcom/multitrack/app/player/playback/FallbackNotification;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .local v0, "$this$loadArtwork_u24lambda_u249_u24lambda_u248_u24lambda_u247":Lcom/multitrack/app/player/playback/FallbackNotification;
    const/4 v1, 0x0

    .line 134
    .local v1, "$i$a$-runCatching-FallbackNotification$loadArtwork$1$1$1":I
    invoke-static {p0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v2

    invoke-direct {v0, p0, p2, p3}, Lcom/multitrack/app/player/playback/FallbackNotification;->build(Landroid/content/Context;Landroidx/media3/session/MediaSession;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V

    .line 135
    nop

    .end local v0    # "$this$loadArtwork_u24lambda_u249_u24lambda_u248_u24lambda_u247":Lcom/multitrack/app/player/playback/FallbackNotification;
    .end local v1    # "$i$a$-runCatching-FallbackNotification$loadArtwork$1$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 133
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

    .line 136
    :goto_0
    return-void
.end method

.method private final openApp(Landroid/content/Context;)Landroid/app/PendingIntent;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .line 93
    nop

    .line 94
    nop

    .line 95
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/multitrack/app/MainActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v1, v0

    .local v1, "$this$openApp_u24lambda_u243":Landroid/content/Intent;
    const/4 v2, 0x0

    .line 96
    .local v2, "$i$a$-apply-FallbackNotification$openApp$1":I
    const/high16 v3, 0x24000000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 97
    nop

    .end local v1    # "$this$openApp_u24lambda_u243":Landroid/content/Intent;
    .end local v2    # "$i$a$-apply-FallbackNotification$openApp$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 95
    nop

    .line 98
    nop

    .line 92
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p1, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const-string v1, "getActivity(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    return-object v0
.end method

.method private final serviceAction(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "action"    # Ljava/lang/String;
    .param p3, "code"    # I

    .line 103
    nop

    .line 104
    nop

    .line 105
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/multitrack/app/player/playback/PlaybackService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 106
    nop

    .line 102
    const/high16 v1, 0xc000000

    invoke-static {p1, p3, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const-string v1, "getService(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    return-object v0
.end method


# virtual methods
.method public final post(Landroid/content/Context;Landroidx/media3/session/MediaSession;Ljava/lang/String;I)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "session"    # Landroidx/media3/session/MediaSession;
    .param p3, "channelId"    # Ljava/lang/String;
    .param p4, "id"    # I

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "session"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/player/playback/FallbackNotification;

    .local v0, "$this$post_u24lambda_u240":Lcom/multitrack/app/player/playback/FallbackNotification;
    const/4 v1, 0x0

    .line 36
    .local v1, "$i$a$-runCatching-FallbackNotification$post$1":I
    invoke-virtual {p2}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v2

    const-string v3, "getPlayer(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    .local v2, "player":Landroidx/media3/common/Player;
    invoke-interface {v2}, Landroidx/media3/common/Player;->getMediaItemCount()I

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 38
    :cond_0
    invoke-static {p1}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v3

    .line 39
    invoke-direct {v0, p1, p2, p3}, Lcom/multitrack/app/player/playback/FallbackNotification;->build(Landroid/content/Context;Landroidx/media3/session/MediaSession;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v4

    invoke-virtual {v3, p4, v4}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V

    .line 40
    invoke-direct {v0, p1, p2, p3, p4}, Lcom/multitrack/app/player/playback/FallbackNotification;->loadArtwork(Landroid/content/Context;Landroidx/media3/session/MediaSession;Ljava/lang/String;I)V

    .line 41
    nop

    .end local v0    # "$this$post_u24lambda_u240":Lcom/multitrack/app/player/playback/FallbackNotification;
    .end local v1    # "$i$a$-runCatching-FallbackNotification$post$1":I
    .end local v2    # "player":Landroidx/media3/common/Player;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 35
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

    .line 42
    :goto_0
    return-void
.end method
