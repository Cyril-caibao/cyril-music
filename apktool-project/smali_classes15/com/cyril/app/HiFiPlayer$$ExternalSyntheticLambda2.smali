.class public final synthetic Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/HiFiPlayer;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/HiFiPlayer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda2;->f$0:Lcom/cyril/app/HiFiPlayer;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda2;->f$0:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/cyril/app/HiFiPlayer;->lambda$open$2$com-cyril-app-HiFiPlayer(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
