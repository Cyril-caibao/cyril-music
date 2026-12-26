.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:Lcom/cyril/codec/CyrScanner$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/cyril/app/MainActivity;

    iput-object p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda1;->f$1:Lcom/cyril/codec/CyrScanner$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/cyril/app/MainActivity;

    iget-object v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda1;->f$1:Lcom/cyril/codec/CyrScanner$Item;

    invoke-virtual {v0, v1, p1, p2}, Lcom/cyril/app/MainActivity;->lambda$onCreate$4$com-cyril-app-MainActivity(Lcom/cyril/codec/CyrScanner$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
