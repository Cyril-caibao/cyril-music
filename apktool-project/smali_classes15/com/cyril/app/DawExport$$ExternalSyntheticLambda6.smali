.class public final synthetic Lcom/cyril/app/DawExport$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cyril/codec/NeuralCodec$Progress;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>([ILjava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda6;->f$0:[I

    iput-object p2, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda6;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onProgress(Ljava/lang/String;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda6;->f$0:[I

    iget-object v1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda6;->f$1:Ljava/lang/Object;

    invoke-static {v0, v1, p1}, Lcom/cyril/app/DawExport;->lambda$exportCyrDirect$2([ILjava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
