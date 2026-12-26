.class public final synthetic Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function2;IILjava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function2;

    iput p2, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$3:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function2;

    iget v1, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/multitrack/app/audio/DspKt$$ExternalSyntheticLambda0;->f$3:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, v1, v2, v3}, Lcom/multitrack/app/audio/DspKt;->$r8$lambda$P63ozpx5zizfER1anKodsyPv3Q0(Lkotlin/jvm/functions/Function2;IILjava/util/concurrent/CountDownLatch;)V

    return-void
.end method
