.class public final synthetic Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/util/List;ILjava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput p3, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget v2, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    invoke-static {v0, v1, v2, v3}, Lcom/cyril/app/DawExport;->lambda$exportCyrDirect$4(Landroid/content/Context;Ljava/util/List;ILjava/lang/Object;)V

    return-void
.end method
