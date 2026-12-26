.class public final synthetic Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/multitrack/app/player/data/SongEntity;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Landroid/content/Context;Lcom/multitrack/app/player/data/SongEntity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda1;->f$2:Lcom/multitrack/app/player/data/SongEntity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda1;->f$2:Lcom/multitrack/app/player/data/SongEntity;

    invoke-static {v0, v1, v2}, Lcom/multitrack/app/player/playback/Loudness;->$r8$lambda$2ajI-Act0suYwW5-NdpJ54P76Z4(Lkotlin/jvm/functions/Function1;Landroid/content/Context;Lcom/multitrack/app/player/data/SongEntity;)V

    return-void
.end method
