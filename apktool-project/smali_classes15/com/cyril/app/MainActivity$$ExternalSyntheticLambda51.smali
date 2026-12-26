.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cyril/codec/NeuralCodec$Progress;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda51;->f$0:Lcom/cyril/app/MainActivity;

    iput-wide p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda51;->f$1:J

    return-void
.end method


# virtual methods
.method public final onProgress(Ljava/lang/String;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda51;->f$0:Lcom/cyril/app/MainActivity;

    iget-wide v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda51;->f$1:J

    invoke-virtual {v0, v1, v2, p1}, Lcom/cyril/app/MainActivity;->lambda$doEncode$43$com-cyril-app-MainActivity(JLjava/lang/String;)V

    return-void
.end method
