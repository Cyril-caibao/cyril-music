.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/RingView;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/RingView;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda47;->f$0:Lcom/cyril/app/RingView;

    iput p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda47;->f$1:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda47;->f$0:Lcom/cyril/app/RingView;

    iget v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda47;->f$1:F

    invoke-static {v0, v1}, Lcom/cyril/app/MainActivity;->lambda$onCreate$2(Lcom/cyril/app/RingView;F)V

    return-void
.end method
