.class public final synthetic Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroidx/media3/session/MediaSession;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/net/Uri;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$3:Landroidx/media3/session/MediaSession;

    iput-object p5, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget v2, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$3:Landroidx/media3/session/MediaSession;

    iget-object v4, p0, Lcom/multitrack/app/player/playback/FallbackNotification$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/multitrack/app/player/playback/FallbackNotification;->$r8$lambda$UxvXYTPewIJsLj_HAVblYjjtkDM(Landroid/content/Context;Landroid/net/Uri;ILandroidx/media3/session/MediaSession;Ljava/lang/String;)V

    return-void
.end method
