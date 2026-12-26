.class public final synthetic Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Z

.field public final synthetic f$2:F


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ZF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;->f$0:Ljava/lang/Object;

    iput-boolean p2, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;->f$1:Z

    iput p3, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;->f$2:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;->f$0:Ljava/lang/Object;

    iget-boolean v1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;->f$1:Z

    iget v2, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;->f$2:F

    invoke-static {v0, v1, v2}, Lcom/cyril/app/DawExport;->lambda$busy$7(Ljava/lang/Object;ZF)V

    return-void
.end method
