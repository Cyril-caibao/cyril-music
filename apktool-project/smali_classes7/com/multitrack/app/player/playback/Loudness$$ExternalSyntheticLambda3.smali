.class public final synthetic Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Lcom/multitrack/app/player/data/SongEntity;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroid/content/Context;Lcom/multitrack/app/player/data/SongEntity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$2:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$4:Lcom/multitrack/app/player/data/SongEntity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$2:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lcom/multitrack/app/player/playback/Loudness$$ExternalSyntheticLambda3;->f$4:Lcom/multitrack/app/player/data/SongEntity;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/multitrack/app/player/playback/Loudness;->$r8$lambda$_Kw3HlMtesHvFGHqBnlJKAYtv8s(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroid/content/Context;Lcom/multitrack/app/player/data/SongEntity;)V

    return-void
.end method
