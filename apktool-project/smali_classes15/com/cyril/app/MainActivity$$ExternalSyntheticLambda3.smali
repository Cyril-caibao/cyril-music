.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lcom/cyril/codec/CyrScanner$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;Landroid/widget/EditText;Ljava/io/File;Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$0:Lcom/cyril/app/MainActivity;

    iput-object p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$3:Lcom/cyril/codec/CyrScanner$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$0:Lcom/cyril/app/MainActivity;

    iget-object v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda3;->f$3:Lcom/cyril/codec/CyrScanner$Item;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/cyril/app/MainActivity;->lambda$renameItem$48$com-cyril-app-MainActivity(Landroid/widget/EditText;Ljava/io/File;Lcom/cyril/codec/CyrScanner$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
