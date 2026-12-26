.class public final synthetic Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/multitrack/app/audio/AudioEngine;

.field public final synthetic f$1:Landroid/media/AudioTrack;


# direct methods
.method public synthetic constructor <init>(Lcom/multitrack/app/audio/AudioEngine;Landroid/media/AudioTrack;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda0;->f$0:Lcom/multitrack/app/audio/AudioEngine;

    iput-object p2, p0, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda0;->f$1:Landroid/media/AudioTrack;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda0;->f$0:Lcom/multitrack/app/audio/AudioEngine;

    iget-object v1, p0, Lcom/multitrack/app/audio/AudioEngine$$ExternalSyntheticLambda0;->f$1:Landroid/media/AudioTrack;

    invoke-static {v0, v1}, Lcom/multitrack/app/audio/AudioEngine;->$r8$lambda$lZ7okaYrw3k1kZ2B2FHuniM0IjA(Lcom/multitrack/app/audio/AudioEngine;Landroid/media/AudioTrack;)V

    return-void
.end method
