.class public final synthetic Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/CyPlayer;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/cyril/codec/NeuralContainer$Parsed;

.field public final synthetic f$3:Lcom/cyril/codec/NeuralContainer$Header;

.field public final synthetic f$4:Z

.field public final synthetic f$5:J


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/CyPlayer;ILcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;ZJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$0:Lcom/cyril/app/CyPlayer;

    iput p2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$2:Lcom/cyril/codec/NeuralContainer$Parsed;

    iput-object p4, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$3:Lcom/cyril/codec/NeuralContainer$Header;

    iput-boolean p5, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$4:Z

    iput-wide p6, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$5:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$0:Lcom/cyril/app/CyPlayer;

    iget v1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$2:Lcom/cyril/codec/NeuralContainer$Parsed;

    iget-object v3, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$3:Lcom/cyril/codec/NeuralContainer$Header;

    iget-boolean v4, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$4:Z

    iget-wide v5, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;->f$5:J

    invoke-virtual/range {v0 .. v6}, Lcom/cyril/app/CyPlayer;->lambda$startNeural$1$com-cyril-app-CyPlayer(ILcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;ZJ)V

    return-void
.end method
