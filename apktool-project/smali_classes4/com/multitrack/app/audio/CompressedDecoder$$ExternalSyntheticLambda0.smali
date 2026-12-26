.class public final synthetic Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:[F

.field public final synthetic f$5:[F

.field public final synthetic f$6:Ljava/util/concurrent/CountDownLatch;

.field public final synthetic f$7:I

.field public final synthetic f$8:I

.field public final synthetic f$9:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/net/Uri;II[F[FLjava/util/concurrent/CountDownLatch;IILkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$4:[F

    iput-object p6, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$5:[F

    iput-object p7, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$6:Ljava/util/concurrent/CountDownLatch;

    iput p8, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$7:I

    iput p9, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$8:I

    iput-object p10, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$9:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget v2, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$4:[F

    iget-object v5, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$5:[F

    iget-object v6, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$6:Ljava/util/concurrent/CountDownLatch;

    iget v7, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$7:I

    iget v8, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$8:I

    iget-object v9, p0, Lcom/multitrack/app/audio/CompressedDecoder$$ExternalSyntheticLambda0;->f$9:Lkotlin/jvm/functions/Function1;

    invoke-static/range {v0 .. v9}, Lcom/multitrack/app/audio/CompressedDecoder;->$r8$lambda$vGLvvaYlmvCw-DGj7DJcjYpx5kU(Landroid/content/Context;Landroid/net/Uri;II[F[FLjava/util/concurrent/CountDownLatch;IILkotlin/jvm/functions/Function1;)V

    return-void
.end method
