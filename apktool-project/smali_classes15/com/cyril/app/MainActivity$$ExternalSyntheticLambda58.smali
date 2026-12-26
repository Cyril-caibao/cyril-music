.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/cyril/codec/CyrScanner$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;ILcom/cyril/codec/CyrScanner$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;->f$0:Lcom/cyril/app/MainActivity;

    iput p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;->f$1:I

    iput-object p3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;->f$2:Lcom/cyril/codec/CyrScanner$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;->f$0:Lcom/cyril/app/MainActivity;

    iget v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;->f$1:I

    iget-object v2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda58;->f$2:Lcom/cyril/codec/CyrScanner$Item;

    invoke-virtual {v0, v1, v2}, Lcom/cyril/app/MainActivity;->lambda$push$37$com-cyril-app-MainActivity(ILcom/cyril/codec/CyrScanner$Item;)V

    return-void
.end method
