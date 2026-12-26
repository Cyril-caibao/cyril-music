.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cyril/codec/CyrScanner$OnFound;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda69;->f$0:Lcom/cyril/app/MainActivity;

    iput p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda69;->f$1:I

    return-void
.end method


# virtual methods
.method public final onFound(Lcom/cyril/codec/CyrScanner$Item;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda69;->f$0:Lcom/cyril/app/MainActivity;

    iget v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda69;->f$1:I

    invoke-virtual {v0, v1, p1}, Lcom/cyril/app/MainActivity;->lambda$startTreeScan$28$com-cyril-app-MainActivity(ILcom/cyril/codec/CyrScanner$Item;)V

    return-void
.end method
