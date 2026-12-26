.class public final synthetic Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:[F

.field public final synthetic f$3:Ljava/nio/ShortBuffer;

.field public final synthetic f$4:[F

.field public final synthetic f$5:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$6:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(II[FLjava/nio/ShortBuffer;[FLkotlin/jvm/functions/Function2;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$0:I

    iput p2, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$2:[F

    iput-object p4, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$3:Ljava/nio/ShortBuffer;

    iput-object p5, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$4:[F

    iput-object p6, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$5:Lkotlin/jvm/functions/Function2;

    iput-object p7, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$6:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget v0, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$0:I

    iget v1, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$2:[F

    iget-object v3, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$3:Ljava/nio/ShortBuffer;

    iget-object v4, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$4:[F

    iget-object v5, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$5:Lkotlin/jvm/functions/Function2;

    iget-object v6, p0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;->f$6:Ljava/util/concurrent/CountDownLatch;

    invoke-static/range {v0 .. v6}, Lcom/multitrack/app/audio/WavCodec;->$r8$lambda$LhrIBujX_HZ8DuTo8t-Ums6osAM(II[FLjava/nio/ShortBuffer;[FLkotlin/jvm/functions/Function2;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
