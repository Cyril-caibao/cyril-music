.class Lcom/cyril/app/HiFiPlayer$1;
.super Ljava/lang/Object;
.source "HiFiPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/app/HiFiPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cyril/app/HiFiPlayer;


# direct methods
.method constructor <init>(Lcom/cyril/app/HiFiPlayer;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/cyril/app/HiFiPlayer$1;->this$0:Lcom/cyril/app/HiFiPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 39
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer$1;->this$0:Lcom/cyril/app/HiFiPlayer;

    invoke-static {v0}, Lcom/cyril/app/HiFiPlayer;->access$000(Lcom/cyril/app/HiFiPlayer;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer$1;->this$0:Lcom/cyril/app/HiFiPlayer;

    invoke-static {v0}, Lcom/cyril/app/HiFiPlayer;->access$100(Lcom/cyril/app/HiFiPlayer;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 42
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer$1;->this$0:Lcom/cyril/app/HiFiPlayer;

    invoke-static {v0}, Lcom/cyril/app/HiFiPlayer;->access$200(Lcom/cyril/app/HiFiPlayer;)Lcom/cyril/app/HiFiPlayer$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/cyril/app/HiFiPlayer$1;->this$0:Lcom/cyril/app/HiFiPlayer;

    invoke-static {v1}, Lcom/cyril/app/HiFiPlayer;->access$000(Lcom/cyril/app/HiFiPlayer;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    int-to-long v1, v1

    iget-object v3, p0, Lcom/cyril/app/HiFiPlayer$1;->this$0:Lcom/cyril/app/HiFiPlayer;

    invoke-static {v3}, Lcom/cyril/app/HiFiPlayer;->access$000(Lcom/cyril/app/HiFiPlayer;)Landroid/media/MediaPlayer;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v3

    int-to-long v3, v3

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/cyril/app/HiFiPlayer$Listener;->onProgress(JJ)V

    .line 43
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer$1;->this$0:Lcom/cyril/app/HiFiPlayer;

    invoke-static {v0}, Lcom/cyril/app/HiFiPlayer;->access$300(Lcom/cyril/app/HiFiPlayer;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    :cond_1
    goto :goto_0

    .line 45
    :catch_0
    move-exception v0

    .line 47
    :goto_0
    return-void
.end method
