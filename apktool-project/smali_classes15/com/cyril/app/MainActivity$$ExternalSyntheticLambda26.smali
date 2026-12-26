.class public final synthetic Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/cyril/codec/NeuralCodec$Progress;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda26;->f$0:Lcom/cyril/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onProgress(Ljava/lang/String;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cyril/app/MainActivity$$ExternalSyntheticLambda26;->f$0:Lcom/cyril/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/cyril/app/MainActivity;->lambda$exportWav$60$com-cyril-app-MainActivity(Ljava/lang/String;)V

    return-void
.end method
