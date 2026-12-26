.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:[I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;[IIILandroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$0:Lcom/cyril/app/MainActivity;

    iput-object p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$2:[I

    iput p4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$3:I

    iput p5, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$4:I

    iput-object p6, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$5:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$0:Lcom/cyril/app/MainActivity;

    iget-object v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$2:[I

    iget v3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$3:I

    iget v4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$4:I

    iget-object v5, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda62;->f$5:Landroid/net/Uri;

    invoke-virtual/range {v0 .. v5}, Lcom/cyril/app/MainActivity;->lambda$exportWav$63$com-cyril-app-MainActivity(Ljava/lang/String;[IIILandroid/net/Uri;)V

    return-void
.end method
