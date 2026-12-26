.class final Lcom/cyril/app/MainActivity$CyrAdapter;
.super Landroid/widget/BaseAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CyrAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cyril/app/MainActivity;


# direct methods
.method private constructor <init>(Lcom/cyril/app/MainActivity;)V
    .locals 0

    .line 1582
    iput-object p1, p0, Lcom/cyril/app/MainActivity$CyrAdapter;->this$0:Lcom/cyril/app/MainActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cyril/app/MainActivity;Lcom/cyril/app/MainActivity$1;)V
    .locals 0

    .line 1582
    invoke-direct {p0, p1}, Lcom/cyril/app/MainActivity$CyrAdapter;-><init>(Lcom/cyril/app/MainActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 1585
    iget-object v0, p0, Lcom/cyril/app/MainActivity$CyrAdapter;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$900(Lcom/cyril/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 1590
    iget-object v0, p0, Lcom/cyril/app/MainActivity$CyrAdapter;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0}, Lcom/cyril/app/MainActivity;->access$900(Lcom/cyril/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 1595
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 1600
    nop

    .line 1601
    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/cyril/app/MainActivity$CyrAdapter;->this$0:Lcom/cyril/app/MainActivity;

    invoke-virtual {p2}, Lcom/cyril/app/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0a0027

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 1602
    :cond_0
    iget-object p3, p0, Lcom/cyril/app/MainActivity$CyrAdapter;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {p3}, Lcom/cyril/app/MainActivity;->access$900(Lcom/cyril/app/MainActivity;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/cyril/codec/CyrScanner$Item;

    .line 1604
    const p3, 0x7f0800bf

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iget-object v0, p1, Lcom/cyril/codec/CyrScanner$Item;->name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1605
    const p3, 0x7f0800be

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/cyril/app/MainActivity$CyrAdapter;->this$0:Lcom/cyril/app/MainActivity;

    invoke-static {v0, p1}, Lcom/cyril/app/MainActivity;->access$1000(Lcom/cyril/app/MainActivity;Lcom/cyril/codec/CyrScanner$Item;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1607
    const/high16 p1, 0x41500000    # 13.0f

    const/16 p3, 0x1a

    invoke-static {p2, p1, p3}, Lcom/cyril/app/Glass;->pane(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1608
    invoke-static {p2}, Lcom/cyril/app/Glass;->touch(Landroid/view/View;)V

    .line 1609
    return-object p2
.end method
