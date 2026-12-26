.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:[B

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;Z[BLjava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$0:Lcom/cyril/app/MainActivity;

    iput-boolean p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$1:Z

    iput-object p3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$2:[B

    iput-object p4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$4:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$0:Lcom/cyril/app/MainActivity;

    iget-boolean v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$1:Z

    iget-object v2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$2:[B

    iget-object v3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda36;->f$4:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cyril/app/MainActivity;->lambda$writeOut$55$com-cyril-app-MainActivity(Z[BLjava/lang/String;Landroid/net/Uri;)V

    return-void
.end method
