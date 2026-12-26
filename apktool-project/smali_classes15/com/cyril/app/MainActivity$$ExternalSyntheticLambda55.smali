.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:[B


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$0:Lcom/cyril/app/MainActivity;

    iput-object p2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$3:Ljava/io/File;

    iput-object p5, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$4:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$0:Lcom/cyril/app/MainActivity;

    iget-object v1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$3:Ljava/io/File;

    iget-object v4, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda55;->f$4:[B

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cyril/app/MainActivity;->lambda$finishEncode$45$com-cyril-app-MainActivity(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[B)V

    return-void
.end method
