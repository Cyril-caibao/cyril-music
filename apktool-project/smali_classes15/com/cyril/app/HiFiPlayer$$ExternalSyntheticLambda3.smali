.class public final synthetic Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lcom/cyril/app/HiFiPlayer;


# direct methods
.method public synthetic constructor <init>(Lcom/cyril/app/HiFiPlayer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda3;->f$0:Lcom/cyril/app/HiFiPlayer;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/cyril/app/HiFiPlayer$$ExternalSyntheticLambda3;->f$0:Lcom/cyril/app/HiFiPlayer;

    invoke-virtual {v0, p1}, Lcom/cyril/app/HiFiPlayer;->lambda$open$3$com-cyril-app-HiFiPlayer(Landroid/media/MediaPlayer;)V

    return-void
.end method
