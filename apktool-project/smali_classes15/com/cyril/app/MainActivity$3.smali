.class Lcom/cyril/app/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cyril/app/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private dragging:Z

.field final synthetic this$0:Lcom/cyril/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/cyril/app/MainActivity;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 7

    .line 234
    if-nez p3, :cond_0

    return-void

    .line 235
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->access$600(Lcom/cyril/app/MainActivity;)Z

    move-result p1

    const-string p3, " / "

    const-wide/16 v0, 0x3e8

    const-wide/16 v2, 0x0

    if-eqz p1, :cond_1

    .line 236
    iget-object p1, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->access$700(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/HiFiPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cyril/app/HiFiPlayer;->totalMs()J

    move-result-wide v4

    cmp-long p1, v4, v2

    if-lez p1, :cond_2

    .line 237
    iget-object p1, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->access$500(Lcom/cyril/app/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    int-to-long v3, p2

    iget-object p2, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p2}, Lcom/cyril/app/MainActivity;->access$700(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/HiFiPlayer;

    move-result-object p2

    invoke-virtual {p2}, Lcom/cyril/app/HiFiPlayer;->totalMs()J

    move-result-wide v5

    mul-long/2addr v3, v5

    div-long/2addr v3, v0

    invoke-static {v3, v4}, Lcom/cyril/app/MainActivity;->access$400(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p3}, Lcom/cyril/app/MainActivity;->access$700(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/HiFiPlayer;

    move-result-object p3

    invoke-virtual {p3}, Lcom/cyril/app/HiFiPlayer;->totalMs()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/cyril/app/MainActivity;->access$400(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 239
    :cond_1
    iget-object p1, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->access$800(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/CyPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/cyril/app/CyPlayer;->totalMs()J

    move-result-wide v4

    cmp-long p1, v4, v2

    if-lez p1, :cond_2

    .line 240
    iget-object p1, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->access$500(Lcom/cyril/app/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    int-to-long v3, p2

    iget-object p2, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p2}, Lcom/cyril/app/MainActivity;->access$800(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/CyPlayer;

    move-result-object p2

    invoke-virtual {p2}, Lcom/cyril/app/CyPlayer;->totalMs()J

    move-result-wide v5

    mul-long/2addr v3, v5

    div-long/2addr v3, v0

    invoke-static {v3, v4}, Lcom/cyril/app/MainActivity;->access$400(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p3}, Lcom/cyril/app/MainActivity;->access$800(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/CyPlayer;

    move-result-object p3

    invoke-virtual {p3}, Lcom/cyril/app/CyPlayer;->totalMs()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/cyril/app/MainActivity;->access$400(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    :cond_2
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 246
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/cyril/app/MainActivity$3;->dragging:Z

    .line 247
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 4

    .line 251
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cyril/app/MainActivity$3;->dragging:Z

    .line 252
    iget-object v0, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$600(Lcom/cyril/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$700(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/HiFiPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cyril/app/HiFiPlayer;->totalMs()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$800(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/CyPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cyril/app/CyPlayer;->totalMs()J

    move-result-wide v0

    .line 253
    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    return-void

    .line 254
    :cond_1
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-long v2, p1

    mul-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    long-to-int p1, v2

    .line 255
    iget-object v0, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$600(Lcom/cyril/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$700(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/HiFiPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cyril/app/HiFiPlayer;->seekToMs(I)V

    goto :goto_1

    .line 256
    :cond_2
    iget-object v0, p0, Lcom/cyril/app/MainActivity$3;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$800(Lcom/cyril/app/MainActivity;)Lcom/cyril/app/CyPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cyril/app/CyPlayer;->seekToMs(I)V

    .line 257
    :goto_1
    return-void
.end method
