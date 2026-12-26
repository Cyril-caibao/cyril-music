.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:Lcom/cyril/codec/CyrScanner$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda43;->f$0:Lcom/cyril/app/MainActivity;

    iput-object p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda43;->f$1:Lcom/cyril/codec/CyrScanner$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda43;->f$0:Lcom/cyril/app/MainActivity;

    iget-object v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda43;->f$1:Lcom/cyril/codec/CyrScanner$Item;

    invoke-virtual {v0, v1}, Lcom/cyril/app/MainActivity;->lambda$askSaveCyrOf$47$com-cyril-app-MainActivity(Lcom/cyril/codec/CyrScanner$Item;)V

    return-void
.end method
