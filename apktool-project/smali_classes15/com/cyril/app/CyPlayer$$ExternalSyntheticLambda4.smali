.class public final synthetic Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/CyPlayer;

.field public final synthetic f$1:Lcom/cyril/codec/NeuralContainer$Parsed;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/cyril/codec/NeuralContainer$Header;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/CyPlayer;Lcom/cyril/codec/NeuralContainer$Parsed;ILcom/cyril/codec/NeuralContainer$Header;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$0:Lcom/cyril/app/CyPlayer;

    iput-object p2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$1:Lcom/cyril/codec/NeuralContainer$Parsed;

    iput p3, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$3:Lcom/cyril/codec/NeuralContainer$Header;

    iput p5, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$4:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$0:Lcom/cyril/app/CyPlayer;

    iget-object v1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$1:Lcom/cyril/codec/NeuralContainer$Parsed;

    iget v2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$2:I

    iget-object v3, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$3:Lcom/cyril/codec/NeuralContainer$Header;

    iget v4, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cyril/app/CyPlayer;->lambda$produceNeural$5$com-cyril-app-CyPlayer(Lcom/cyril/codec/NeuralContainer$Parsed;ILcom/cyril/codec/NeuralContainer$Header;I)[[F

    move-result-object v0

    return-object v0
.end method
