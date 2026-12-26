.class public final synthetic Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/CyPlayer;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/CyPlayer;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;->f$0:Lcom/cyril/app/CyPlayer;

    iput-object p2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;->f$0:Lcom/cyril/app/CyPlayer;

    iget-object v1, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/cyril/app/CyPlayer;->lambda$open$0$com-cyril-app-CyPlayer(Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method
