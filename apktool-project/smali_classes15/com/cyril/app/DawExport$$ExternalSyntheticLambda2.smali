.class public final synthetic Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:F

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(FFLjava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;->f$0:F

    iput p2, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;->f$1:F

    iput-object p3, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget v0, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;->f$0:F

    iget v1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;->f$1:F

    iget-object v2, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/cyril/app/DawExport;->lambda$verifyPoller$5(FFLjava/lang/Object;)V

    return-void
.end method
