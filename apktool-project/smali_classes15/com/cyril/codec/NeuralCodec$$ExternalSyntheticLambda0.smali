.class public final synthetic Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/codec/NeuralCodec;

.field public final synthetic f$1:[[F

.field public final synthetic f$2:I

.field public final synthetic f$3:[I

.field public final synthetic f$4:I

.field public final synthetic f$5:I

.field public final synthetic f$6:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$7:Lcom/cyril/codec/NeuralCodec$Progress;

.field public final synthetic f$8:I

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/codec/NeuralCodec;[[FI[IIILjava/util/concurrent/atomic/AtomicInteger;Lcom/cyril/codec/NeuralCodec$Progress;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$0:Lcom/cyril/codec/NeuralCodec;

    iput-object p2, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$1:[[F

    iput p3, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$3:[I

    iput p5, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$4:I

    iput p6, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$5:I

    iput-object p7, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$6:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p8, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$7:Lcom/cyril/codec/NeuralCodec$Progress;

    iput p9, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$8:I

    iput p10, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$9:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 10

    .line 0
    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$0:Lcom/cyril/codec/NeuralCodec;

    iget-object v1, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$1:[[F

    iget v2, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$3:[I

    iget v4, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$4:I

    iget v5, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$5:I

    iget-object v6, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$6:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v7, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$7:Lcom/cyril/codec/NeuralCodec$Progress;

    iget v8, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$8:I

    iget v9, p0, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;->f$9:I

    invoke-virtual/range {v0 .. v9}, Lcom/cyril/codec/NeuralCodec;->lambda$decode$1$com-cyril-codec-NeuralCodec([[FI[IIILjava/util/concurrent/atomic/AtomicInteger;Lcom/cyril/codec/NeuralCodec$Progress;II)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
