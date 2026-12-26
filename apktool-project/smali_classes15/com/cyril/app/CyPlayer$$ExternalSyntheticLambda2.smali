.class public final synthetic Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/CyPlayer;

.field public final synthetic f$1:I

.field public final synthetic f$2:[S


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/CyPlayer;I[S)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;->f$0:Lcom/cyril/app/CyPlayer;

    iput p2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;->f$1:I

    iput-object p3, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;->f$2:[S

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;->f$0:Lcom/cyril/app/CyPlayer;

    iget v1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;->f$1:I

    iget-object v2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;->f$2:[S

    invoke-virtual {v0, v1, v2}, Lcom/cyril/app/CyPlayer;->lambda$startMemory$3$com-cyril-app-CyPlayer(I[S)V

    return-void
.end method
