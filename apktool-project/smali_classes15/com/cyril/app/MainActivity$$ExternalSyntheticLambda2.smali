.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:[B

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;Landroid/net/Uri;[BZLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/cyril/app/MainActivity;

    iput-object p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$2:[B

    iput-boolean p4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$3:Z

    iput-object p5, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/cyril/app/MainActivity;

    iget-object v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$2:[B

    iget-boolean v3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$3:Z

    iget-object v4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cyril/app/MainActivity;->lambda$writeOut$56$com-cyril-app-MainActivity(Landroid/net/Uri;[BZLjava/lang/String;)V

    return-void
.end method
