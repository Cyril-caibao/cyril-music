.class public final synthetic Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/multitrack/app/audio/PcmBuffer;

.field public final synthetic f$4:[F

.field public final synthetic f$5:[F

.field public final synthetic f$6:[F

.field public final synthetic f$7:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(IIILcom/multitrack/app/audio/PcmBuffer;[F[F[FLjava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$0:I

    iput p2, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$3:Lcom/multitrack/app/audio/PcmBuffer;

    iput-object p5, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$4:[F

    iput-object p6, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$5:[F

    iput-object p7, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$6:[F

    iput-object p8, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$7:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget v0, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$0:I

    iget v1, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$3:Lcom/multitrack/app/audio/PcmBuffer;

    iget-object v4, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$4:[F

    iget-object v5, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$5:[F

    iget-object v6, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$6:[F

    iget-object v7, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;->f$7:Ljava/util/concurrent/CountDownLatch;

    invoke-static/range {v0 .. v7}, Lcom/multitrack/app/audio/PeakExtractor;->$r8$lambda$1I6EAYXvOEtYCzwuDoTHx1ZP9Uo(IIILcom/multitrack/app/audio/PcmBuffer;[F[F[FLjava/util/concurrent/CountDownLatch;)V

    return-void
.end method
