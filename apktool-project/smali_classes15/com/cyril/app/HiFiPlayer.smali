.class public final Lcom/cyril/app/HiFiPlayer;
.super Ljava/lang/Object;
.source "HiFiPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/app/HiFiPlayer$Listener;
    }
.end annotation


# static fields
.field public static final BUFFERING:I = 0x1

.field public static final ENDED:I = 0x4

.field public static final ERROR:I = 0x5

.field public static final IDLE:I = 0x0

.field public static final PAUSED:I = 0x3

.field public static final PLAYING:I = 0x2


# instance fields
.field private final ctx:Landroid/content/Context;

.field private current:Ljava/io/File;

.field private final dir:Ljava/io/File;

.field private final listener:Lcom/cyril/app/HiFiPlayer$Listener;

.field private mp:Landroid/media/MediaPlayer;

.field private state:I

.field private final tick:Ljava/lang/Runnable;

.field private title:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/io/File;Lcom/cyril/app/HiFiPlayer$Listener;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    .line 33
    const/4 v0, 0x0

    iput v0, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    .line 34
    const-string v0, ""

    iput-object v0, p0, Lcom/cyril/app/HiFiPlayer;->title:Ljava/lang/String;

    .line 36
    new-instance v0, Lcom/cyril/app/HiFiPlayer$1;

    invoke-direct {v0, p0}, Lcom/cyril/app/HiFiPlayer$1;-><init>(Lcom/cyril/app/HiFiPlayer;)V

    iput-object v0, p0, Lcom/cyril/app/HiFiPlayer;->tick:Ljava/lang/Runnable;

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/cyril/app/HiFiPlayer;->ctx:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Lcom/cyril/app/HiFiPlayer;->dir:Ljava/io/File;

    .line 53
    iput-object p3, p0, Lcom/cyril/app/HiFiPlayer;->listener:Lcom/cyril/app/HiFiPlayer$Listener;

    .line 54
    return-void
.end method

.method static synthetic access$000(Lcom/cyril/app/HiFiPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/cyril/app/HiFiPlayer;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    return p0
.end method

.method static synthetic access$200(Lcom/cyril/app/HiFiPlayer;)Lcom/cyril/app/HiFiPlayer$Listener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/cyril/app/HiFiPlayer;->listener:Lcom/cyril/app/HiFiPlayer$Listener;

    return-object p0
.end method

.method static synthetic access$300(Lcom/cyril/app/HiFiPlayer;)Landroid/os/Handler;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method public static isHiFiFile(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 0

    .line 171
    invoke-static {p0, p1}, Lcom/cyril/codec/HiFi;->isHiFi(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method private setState(ILjava/lang/String;)V
    .locals 2

    .line 73
    iput p1, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    .line 74
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda0;-><init>(Lcom/cyril/app/HiFiPlayer;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 75
    return-void
.end method


# virtual methods
.method public current()Ljava/io/File;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->current:Ljava/io/File;

    return-object v0
.end method

.method public isActive()Z
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$open$1$com-cyril-app-HiFiPlayer(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 90
    const/4 p1, 0x4

    const-string v0, "\u64ad\u653e\u7ed3\u675f"

    invoke-direct {p0, p1, v0}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$open$2$com-cyril-app-HiFiPlayer(Landroid/media/MediaPlayer;II)Z
    .locals 1

    .line 92
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u64ad\u653e\u5931\u8d25 ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x5

    invoke-direct {p0, p2, p1}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 93
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$open$3$com-cyril-app-HiFiPlayer(Landroid/media/MediaPlayer;)V
    .locals 2

    .line 97
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 98
    const-string p1, "\u64ad\u653e\u4e2d"

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 99
    iget-object p1, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 100
    iget-object p1, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    goto :goto_0

    .line 101
    :catch_0
    move-exception p1

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u64ad\u653e\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x5

    invoke-direct {p0, v0, p1}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 104
    :goto_0
    return-void
.end method

.method synthetic lambda$open$4$com-cyril-app-HiFiPlayer(Ljava/io/File;)V
    .locals 3

    .line 84
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 85
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 86
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 87
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 88
    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 85
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 89
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 90
    new-instance p1, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda1;-><init>(Lcom/cyril/app/HiFiPlayer;)V

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 91
    new-instance p1, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda2;-><init>(Lcom/cyril/app/HiFiPlayer;)V

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 95
    new-instance p1, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda3;-><init>(Lcom/cyril/app/HiFiPlayer;)V

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 105
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 106
    iput-object v0, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    goto :goto_0

    .line 107
    :catch_0
    move-exception p1

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6253\u4e0d\u5f00\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x5

    invoke-direct {p0, v0, p1}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 110
    :goto_0
    return-void
.end method

.method synthetic lambda$setState$0$com-cyril-app-HiFiPlayer(ILjava/lang/String;)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->listener:Lcom/cyril/app/HiFiPlayer$Listener;

    invoke-interface {v0, p1, p2}, Lcom/cyril/app/HiFiPlayer$Listener;->onState(ILjava/lang/String;)V

    return-void
.end method

.method public open(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/cyril/app/HiFiPlayer;->stop()V

    .line 79
    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    iput-object p2, p0, Lcom/cyril/app/HiFiPlayer;->title:Ljava/lang/String;

    .line 80
    iput-object p1, p0, Lcom/cyril/app/HiFiPlayer;->current:Ljava/io/File;

    .line 81
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u8f7d\u5165 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->title:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-direct {p0, v0, p2}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 82
    iget-object p2, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda4;-><init>(Lcom/cyril/app/HiFiPlayer;Ljava/io/File;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 111
    return-void
.end method

.method public pause()V
    .locals 2

    .line 150
    iget v0, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/cyril/app/HiFiPlayer;->toggle()V

    .line 151
    :cond_0
    return-void
.end method

.method public release()V
    .locals 2

    .line 165
    invoke-virtual {p0}, Lcom/cyril/app/HiFiPlayer;->stop()V

    .line 166
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 167
    return-void
.end method

.method public seekToMs(I)V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;

    .line 125
    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 126
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 127
    :cond_0
    :goto_0
    nop

    .line 128
    :goto_1
    return-void
.end method

.method public state()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    return v0
.end method

.method public stop()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cyril/app/HiFiPlayer;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 155
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;

    .line 156
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;

    .line 157
    if-eqz v0, :cond_0

    .line 158
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 159
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 161
    :cond_0
    :goto_1
    iget v0, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    const-string v1, "\u5df2\u505c\u6b62"

    invoke-direct {p0, v0, v1}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 162
    :cond_1
    return-void
.end method

.method public title()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->title:Ljava/lang/String;

    return-object v0
.end method

.method public toggle()V
    .locals 5

    .line 131
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;

    .line 132
    if-nez v0, :cond_0

    return-void

    .line 134
    :cond_0
    :try_start_0
    iget v1, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 135
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 136
    const-string v0, "\u5df2\u6682\u505c"

    invoke-direct {p0, v2, v0}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    goto :goto_0

    .line 137
    :cond_1
    iget v1, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    const/4 v4, 0x4

    if-eq v1, v2, :cond_2

    iget v1, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    if-ne v1, v4, :cond_4

    .line 138
    :cond_2
    iget v1, p0, Lcom/cyril/app/HiFiPlayer;->state:I

    if-ne v1, v4, :cond_3

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 139
    :cond_3
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 140
    const-string v0, "\u64ad\u653e\u4e2d"

    invoke-direct {p0, v3, v0}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 141
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cyril/app/HiFiPlayer;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 142
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cyril/app/HiFiPlayer;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 146
    :cond_4
    :goto_0
    goto :goto_1

    .line 144
    :catch_0
    move-exception v0

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u64ad\u653e\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    invoke-direct {p0, v1, v0}, Lcom/cyril/app/HiFiPlayer;->setState(ILjava/lang/String;)V

    .line 147
    :goto_1
    return-void
.end method

.method public totalMs()J
    .locals 3

    .line 114
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer;->mp:Landroid/media/MediaPlayer;

    .line 116
    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v1, v0

    :goto_0
    return-wide v1

    .line 117
    :catchall_0
    move-exception v0

    .line 118
    return-wide v1
.end method
