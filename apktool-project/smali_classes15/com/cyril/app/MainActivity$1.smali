.class Lcom/cyril/app/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/cyril/app/CyPlayer$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cyril/app/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cyril/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/cyril/app/MainActivity;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/cyril/app/MainActivity$1;->this$0:Lcom/cyril/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(JJ)V
    .locals 5

    .line 204
    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-gtz v0, :cond_0

    return-void

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$1;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$300(Lcom/cyril/app/MainActivity;)Landroid/widget/SeekBar;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    mul-long v3, p1, v1

    div-long/2addr v3, p3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 206
    iget-object v0, p0, Lcom/cyril/app/MainActivity$1;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$500(Lcom/cyril/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1, p2}, Lcom/cyril/app/MainActivity;->access$400(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " / "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p3, p4}, Lcom/cyril/app/MainActivity;->access$400(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    return-void
.end method

.method public onState(ILjava/lang/String;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/cyril/app/MainActivity$1;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/cyril/app/MainActivity;->access$100(Lcom/cyril/app/MainActivity;ILjava/lang/String;)V

    .line 199
    const/4 p2, 0x4

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/cyril/app/MainActivity$1;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p1}, Lcom/cyril/app/MainActivity;->access$200(Lcom/cyril/app/MainActivity;)V

    .line 200
    :cond_0
    return-void
.end method
