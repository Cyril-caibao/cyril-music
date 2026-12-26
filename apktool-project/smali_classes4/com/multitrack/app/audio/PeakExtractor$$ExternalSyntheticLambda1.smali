.class public final synthetic Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/multitrack/app/audio/PcmBuffer;

.field public final synthetic f$3:[F

.field public final synthetic f$4:[F

.field public final synthetic f$5:[F

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(IILcom/multitrack/app/audio/PcmBuffer;[F[F[FI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$0:I

    iput p2, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$2:Lcom/multitrack/app/audio/PcmBuffer;

    iput-object p4, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$3:[F

    iput-object p5, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$4:[F

    iput-object p6, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$5:[F

    iput p7, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$6:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget v0, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$0:I

    iget v1, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$2:Lcom/multitrack/app/audio/PcmBuffer;

    iget-object v3, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$3:[F

    iget-object v4, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$4:[F

    iget-object v5, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$5:[F

    iget v6, p0, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;->f$6:I

    invoke-static/range {v0 .. v6}, Lcom/multitrack/app/audio/PeakExtractor;->$r8$lambda$MdwBieA9O8tnYRwzm1fYGPSR_94(IILcom/multitrack/app/audio/PcmBuffer;[F[F[FI)V

    return-void
.end method
