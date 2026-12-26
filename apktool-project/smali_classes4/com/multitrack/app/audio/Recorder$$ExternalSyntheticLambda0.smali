.class public final synthetic Lcom/multitrack/app/audio/Recorder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/multitrack/app/audio/Recorder;

.field public final synthetic f$1:Landroid/media/AudioRecord;


# direct methods
.method public synthetic constructor <init>(Lcom/multitrack/app/audio/Recorder;Landroid/media/AudioRecord;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/audio/Recorder$$ExternalSyntheticLambda0;->f$0:Lcom/multitrack/app/audio/Recorder;

    iput-object p2, p0, Lcom/multitrack/app/audio/Recorder$$ExternalSyntheticLambda0;->f$1:Landroid/media/AudioRecord;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/audio/Recorder$$ExternalSyntheticLambda0;->f$0:Lcom/multitrack/app/audio/Recorder;

    iget-object v1, p0, Lcom/multitrack/app/audio/Recorder$$ExternalSyntheticLambda0;->f$1:Landroid/media/AudioRecord;

    invoke-static {v0, v1}, Lcom/multitrack/app/audio/Recorder;->$r8$lambda$uv2UBC4bl_u5-P_5j2QNl1plBbI(Lcom/multitrack/app/audio/Recorder;Landroid/media/AudioRecord;)V

    return-void
.end method
