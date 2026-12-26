.class public final Lcom/cyril/app/CyPlayer;
.super Ljava/lang/Object;
.source "CyPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/app/CyPlayer$LevelSink;,
        Lcom/cyril/app/CyPlayer$Listener;
    }
.end annotation


# static fields
.field public static final BUFFERING:I = 0x1

.field public static final ENDED:I = 0x4

.field private static final EOF:[S

.field public static final ERROR:I = 0x5

.field public static final IDLE:I = 0x0

.field public static final PAUSED:I = 0x3

.field public static final PLAYING:I = 0x2

.field private static final READ_CHUNK:I = 0x10000

.field private static final WRITE_SLICE:I = 0x1000


# instance fields
.field private final cache:Lcom/cyril/app/PcmCache;

.field private channels:I

.field private codebooksRef:I

.field private codesRRef:[I

.field private codesRef:[I

.field private consumer:Ljava/lang/Thread;

.field private final ctx:Landroid/content/Context;

.field private framesRef:I

.field private gainRef:F

.field private gatedRef:[I

.field private volatile gen:I

.field private headerRef:Lcom/cyril/codec/NeuralContainer$Header;

.field private key:Ljava/lang/String;

.field private lastLevelAt:J

.field private lastPost:J

.field private levelSink:Lcom/cyril/app/CyPlayer$LevelSink;

.field private final listener:Lcom/cyril/app/CyPlayer$Listener;

.field private final neural:Lcom/cyril/codec/NeuralCodec;

.field private parsedRef:Lcom/cyril/codec/NeuralContainer$Parsed;

.field private volatile paused:Z

.field private volatile posSamples:J

.field private producer:Ljava/lang/Thread;

.field private queue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "[S>;"
        }
    .end annotation
.end field

.field private volatile rate:I

.field private resGain:F

.field private resPcm:[F

.field private volatile startSample:J

.field private volatile state:I

.field private title:Ljava/lang/String;

.field private volatile totalSamples:J

.field private volatile track:Landroid/media/AudioTrack;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const/4 v0, 0x0

    new-array v0, v0, [S

    sput-object v0, Lcom/cyril/app/CyPlayer;->EOF:[S

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/cyril/codec/NeuralCodec;Lcom/cyril/app/PcmCache;Lcom/cyril/app/CyPlayer$Listener;)V
    .locals 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/cyril/app/CyPlayer;->ui:Landroid/os/Handler;

    .line 64
    const/4 v0, 0x0

    iput v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    .line 69
    const/16 v0, 0x5dc0

    iput v0, p0, Lcom/cyril/app/CyPlayer;->rate:I

    .line 74
    const-string v0, ""

    iput-object v0, p0, Lcom/cyril/app/CyPlayer;->title:Ljava/lang/String;

    .line 75
    const/4 v0, 0x1

    iput v0, p0, Lcom/cyril/app/CyPlayer;->channels:I

    .line 78
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/cyril/app/CyPlayer;->resGain:F

    .line 84
    iput v0, p0, Lcom/cyril/app/CyPlayer;->gainRef:F

    .line 98
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->ctx:Landroid/content/Context;

    .line 99
    iput-object p2, p0, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    .line 100
    iput-object p3, p0, Lcom/cyril/app/CyPlayer;->cache:Lcom/cyril/app/PcmCache;

    .line 101
    iput-object p4, p0, Lcom/cyril/app/CyPlayer;->listener:Lcom/cyril/app/CyPlayer$Listener;

    .line 102
    return-void
.end method

.method private static clip(F)S
    .locals 2

    .line 696
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_0

    move p0, v0

    .line 697
    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_1

    move p0, v0

    .line 698
    :cond_1
    const v0, 0x46fffe00    # 32767.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method private consume(I)V
    .locals 12

    .line 505
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 507
    :goto_0
    :try_start_0
    iget v1, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v1, :cond_7

    .line 508
    iget-object v1, p0, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [S

    .line 509
    sget-object v2, Lcom/cyril/app/CyPlayer;->EOF:[S

    if-ne v1, v2, :cond_0

    goto/16 :goto_4

    .line 510
    :cond_0
    iget-object v2, p0, Lcom/cyril/app/CyPlayer;->levelSink:Lcom/cyril/app/CyPlayer$LevelSink;

    .line 511
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 512
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_2

    iget-wide v7, p0, Lcom/cyril/app/CyPlayer;->lastLevelAt:J

    sub-long v7, v3, v7

    const-wide/16 v9, 0x3c

    cmp-long v7, v7, v9

    if-lez v7, :cond_2

    .line 513
    iput-wide v3, p0, Lcom/cyril/app/CyPlayer;->lastLevelAt:J

    .line 514
    nop

    .line 515
    const-wide/16 v3, 0x0

    move v7, v6

    :goto_1
    array-length v8, v1

    if-ge v7, v8, :cond_1

    .line 516
    aget-short v8, v1, v7

    int-to-double v8, v8

    const-wide/high16 v10, 0x40e0000000000000L    # 32768.0

    div-double/2addr v8, v10

    .line 517
    mul-double/2addr v8, v8

    add-double/2addr v3, v8

    .line 515
    add-int/lit8 v7, v7, 0x8

    goto :goto_1

    .line 519
    :cond_1
    array-length v7, v1

    div-int/lit8 v7, v7, 0x8

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-double v7, v7

    div-double/2addr v3, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-interface {v2, v3}, Lcom/cyril/app/CyPlayer$LevelSink;->onLevel(F)V

    .line 521
    :cond_2
    move v2, v6

    .line 522
    :goto_2
    array-length v3, v1

    if-ge v2, v3, :cond_6

    iget v3, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v3, :cond_6

    .line 523
    iget-boolean v3, p0, Lcom/cyril/app/CyPlayer;->paused:Z

    if-eqz v3, :cond_3

    .line 524
    const-wide/16 v3, 0x1e

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 525
    goto :goto_2

    .line 527
    :cond_3
    array-length v3, v1

    sub-int/2addr v3, v2

    const/16 v4, 0x1000

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioTrack;->write([SII)I

    move-result v3

    .line 528
    if-gez v3, :cond_4

    goto :goto_3

    .line 529
    :cond_4
    if-nez v3, :cond_5

    .line 530
    const-wide/16 v3, 0xa

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 531
    goto :goto_2

    .line 533
    :cond_5
    add-int/2addr v2, v3

    .line 534
    iget-wide v7, p0, Lcom/cyril/app/CyPlayer;->posSamples:J

    iget v4, p0, Lcom/cyril/app/CyPlayer;->channels:I

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    div-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v7, v3

    iput-wide v7, p0, Lcom/cyril/app/CyPlayer;->posSamples:J

    .line 535
    invoke-direct {p0, p1, v6}, Lcom/cyril/app/CyPlayer;->postProgress(IZ)V

    .line 536
    goto :goto_2

    .line 537
    :cond_6
    :goto_3
    goto/16 :goto_0

    .line 538
    :cond_7
    :goto_4
    iget v1, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v1, :cond_a

    .line 540
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x5dc

    add-long/2addr v1, v3

    .line 541
    :goto_5
    iget v3, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v3, :cond_9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v3, v3, v1

    if-gez v3, :cond_9

    .line 542
    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v3

    int-to-long v3, v3

    iget-wide v5, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    cmp-long v3, v3, v5

    if-ltz v3, :cond_8

    goto :goto_6

    .line 543
    :cond_8
    const-wide/16 v3, 0x28

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_5

    .line 545
    :cond_9
    :goto_6
    const-string v0, "\u64ad\u653e\u5b8c\u6bd5"

    const/4 v1, 0x4

    invoke-direct {p0, v1, v0}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    .line 548
    :catchall_0
    move-exception v0

    .line 549
    iget v1, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v1, :cond_b

    iget p1, p0, Lcom/cyril/app/CyPlayer;->state:I

    if-eqz p1, :cond_b

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u64ad\u653e\u5931\u8d25\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Lcom/cyril/app/CyPlayer;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x5

    invoke-direct {p0, v0, p1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    goto :goto_8

    .line 547
    :catch_0
    move-exception p1

    .line 550
    :cond_a
    :goto_7
    nop

    .line 551
    :cond_b
    :goto_8
    return-void
.end method

.method private createTrack()V
    .locals 7

    .line 277
    iget v0, p0, Lcom/cyril/app/CyPlayer;->channels:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/16 v0, 0xc

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 278
    :goto_0
    iget v2, p0, Lcom/cyril/app/CyPlayer;->rate:I

    invoke-static {v2, v0, v1}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v2

    .line 279
    new-instance v3, Landroid/media/AudioTrack$Builder;

    invoke-direct {v3}, Landroid/media/AudioTrack$Builder;-><init>()V

    new-instance v4, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v4}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 281
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    .line 282
    invoke-virtual {v4, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v4

    .line 280
    invoke-virtual {v3, v4}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v3

    new-instance v4, Landroid/media/AudioFormat$Builder;

    invoke-direct {v4}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 284
    invoke-virtual {v4, v1}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v4

    iget v6, p0, Lcom/cyril/app/CyPlayer;->rate:I

    .line 285
    invoke-virtual {v4, v6}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v4

    .line 286
    invoke-virtual {v4, v0}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    .line 283
    invoke-virtual {v3, v0}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    mul-int/2addr v2, v1

    .line 287
    const/high16 v1, 0x10000

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    .line 288
    invoke-virtual {v0, v5}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    .line 289
    invoke-virtual {v0}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v0

    .line 290
    iput-object v0, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 292
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 294
    goto :goto_1

    .line 293
    :catch_0
    move-exception v0

    .line 295
    :goto_1
    return-void
.end method

.method private decodeResidual([BI)[F
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 676
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cyril/app/CyPlayer;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "resid"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 678
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 679
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "r_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".m4a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 680
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 681
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 682
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 683
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->ctx:Landroid/content/Context;

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    const/16 v1, 0x5dc0

    const-string v2, "residual.m4a"

    invoke-static {p1, v0, v1, v2}, Lcom/cyril/codec/AudioImport;->decode(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lcom/cyril/codec/AudioImport$Result;

    move-result-object p1

    .line 684
    iget-object p1, p1, Lcom/cyril/codec/AudioImport$Result;->pcm:[F

    .line 687
    if-lez p2, :cond_0

    if-eqz p1, :cond_0

    array-length v0, p1

    if-le v0, p2, :cond_0

    .line 688
    array-length v0, p1

    sub-int/2addr v0, p2

    new-array v1, v0, [F

    .line 689
    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 690
    move-object p1, v1

    .line 692
    :cond_0
    return-object p1

    .line 680
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method private static msg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    .line 748
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 749
    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private postProgress(IZ)V
    .locals 9

    .line 642
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 643
    if-nez p2, :cond_0

    iget-wide v2, p0, Lcom/cyril/app/CyPlayer;->lastPost:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x78

    cmp-long p2, v2, v4

    if-gez p2, :cond_0

    return-void

    .line 644
    :cond_0
    iput-wide v0, p0, Lcom/cyril/app/CyPlayer;->lastPost:J

    .line 645
    iget-wide v5, p0, Lcom/cyril/app/CyPlayer;->posSamples:J

    .line 646
    iget-wide v7, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    .line 647
    iget-object p2, p0, Lcom/cyril/app/CyPlayer;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda1;

    move-object v2, v0

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v2 .. v8}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda1;-><init>(Lcom/cyril/app/CyPlayer;IJJ)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 651
    return-void
.end method

.method private produceNeural(ILcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;ZJ)V
    .locals 41

    .line 300
    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v0, p2

    move-object/from16 v9, p3

    move-wide/from16 v1, p5

    .line 301
    nop

    .line 302
    iget v3, v9, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v3, :cond_0

    move v3, v10

    goto :goto_0

    :cond_0
    iget v3, v9, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    :goto_0
    div-float v11, v10, v3

    .line 304
    nop

    .line 305
    const/high16 v3, 0x10000

    const/4 v12, 0x2

    const/4 v13, 0x0

    const-wide/16 v5, 0x0

    if-eqz p4, :cond_7

    .line 306
    :try_start_0
    iget-object v0, v7, Lcom/cyril/app/CyPlayer;->cache:Lcom/cyril/app/PcmCache;

    iget-object v4, v7, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/cyril/app/PcmCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 307
    new-instance v4, Ljava/io/DataInputStream;

    new-instance v9, Ljava/io/BufferedInputStream;

    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v9, v10, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v4, v9}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 309
    const/16 v0, 0x18

    :try_start_1
    invoke-virtual {v4, v0}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 310
    const-wide/16 v9, 0x2

    mul-long/2addr v9, v1

    iget v0, v7, Lcom/cyril/app/CyPlayer;->channels:I

    int-to-long v14, v0

    mul-long/2addr v9, v14

    .line 311
    :goto_1
    cmp-long v0, v9, v5

    if-lez v0, :cond_2

    .line 312
    invoke-virtual {v4, v9, v10}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide v14

    .line 313
    cmp-long v0, v14, v5

    if-gtz v0, :cond_1

    goto :goto_2

    .line 314
    :cond_1
    sub-long/2addr v9, v14

    .line 315
    goto :goto_1

    .line 316
    :cond_2
    :goto_2
    iput-wide v1, v7, Lcom/cyril/app/CyPlayer;->posSamples:J

    move v0, v13

    .line 317
    :goto_3
    iget v1, v7, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne v8, v1, :cond_6

    .line 318
    new-array v1, v3, [S

    .line 319
    invoke-static {v4, v1}, Lcom/cyril/app/CyPlayer;->readShorts(Ljava/io/DataInputStream;[S)I

    move-result v2

    .line 320
    if-gtz v2, :cond_3

    goto :goto_4

    .line 321
    :cond_3
    if-ge v2, v3, :cond_4

    .line 322
    new-array v5, v2, [S

    .line 323
    invoke-static {v1, v13, v5, v13, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 324
    move-object v1, v5

    .line 326
    :cond_4
    iget-object v2, v7, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2, v1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V

    .line 327
    if-nez v0, :cond_5

    .line 328
    nop

    .line 329
    const-string v0, "\u64ad\u653e\u4e2d\uff08\u7f13\u5b58\uff09"

    invoke-direct {v7, v12, v0}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x1

    .line 331
    :cond_5
    goto :goto_3

    .line 332
    :cond_6
    :goto_4
    :try_start_2
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 333
    const/4 v15, 0x0

    goto/16 :goto_25

    .line 307
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_3
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v1

    .line 492
    :catchall_2
    move-exception v0

    move v4, v8

    :goto_6
    const/4 v15, 0x0

    goto/16 :goto_29

    .line 491
    :catch_0
    move-exception v0

    const/4 v15, 0x0

    goto/16 :goto_2e

    .line 334
    :cond_7
    cmp-long v14, v1, v5

    if-nez v14, :cond_8

    const/4 v14, 0x1

    goto :goto_7

    :cond_8
    move v14, v13

    .line 335
    :goto_7
    if-eqz v14, :cond_9

    iget-object v15, v7, Lcom/cyril/app/CyPlayer;->cache:Lcom/cyril/app/PcmCache;

    iget-object v10, v7, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    invoke-virtual {v15, v10}, Lcom/cyril/app/PcmCache;->tmp(Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    goto :goto_8

    :cond_9
    const/4 v10, 0x0

    .line 336
    :goto_8
    if-eqz v14, :cond_a

    .line 337
    new-instance v15, Ljava/io/DataOutputStream;

    new-instance v13, Ljava/io/BufferedOutputStream;

    new-instance v12, Ljava/io/FileOutputStream;

    invoke-direct {v12, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v13, v12, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {v15, v13}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 338
    :try_start_5
    iget v3, v7, Lcom/cyril/app/CyPlayer;->rate:I

    iget v10, v7, Lcom/cyril/app/CyPlayer;->channels:I

    invoke-static {v15, v3, v10}, Lcom/cyril/app/PcmCache;->writeHeader(Ljava/io/DataOutputStream;II)V

    goto :goto_9

    .line 336
    :cond_a
    const/4 v15, 0x0

    .line 341
    :goto_9
    iget v10, v9, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    .line 342
    iget-object v3, v7, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    iget v12, v9, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    invoke-virtual {v3, v12}, Lcom/cyril/codec/NeuralCodec;->windowCount(I)I

    move-result v12

    .line 346
    invoke-static {}, Lcom/cyril/codec/NeuralCodec;->windowStep()I

    move-result v3
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 347
    add-int/lit8 v13, v12, -0x1

    int-to-long v4, v13

    move/from16 p4, v14

    move-object/from16 v20, v15

    int-to-long v14, v3

    move/from16 v21, v11

    move/from16 v22, v12

    :try_start_6
    div-long v11, v1, v14
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    const-wide/16 v8, 0x0

    :try_start_7
    invoke-static {v8, v9, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    invoke-static {v4, v5, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v11, v3

    .line 348
    int-to-long v3, v11

    mul-long/2addr v3, v14

    sub-long v3, v1, v3

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v12, v3

    .line 349
    iget v3, v7, Lcom/cyril/app/CyPlayer;->resGain:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_b

    const/high16 v17, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_b
    iget v3, v7, Lcom/cyril/app/CyPlayer;->resGain:F

    move/from16 v17, v3

    .line 352
    :goto_a
    iget-object v3, v7, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    invoke-virtual {v3}, Lcom/cyril/codec/NeuralCodec;->parallelWindows()I

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 353
    new-instance v5, Ljava/util/ArrayDeque;

    invoke-direct {v5}, Ljava/util/ArrayDeque;-><init>()V

    .line 355
    if-le v6, v4, :cond_c

    .line 356
    invoke-static {v6}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    move-object v4, v3

    goto :goto_b

    :cond_c
    const/4 v4, 0x0

    .line 358
    :goto_b
    nop

    .line 359
    nop

    .line 360
    iput-wide v1, v7, Lcom/cyril/app/CyPlayer;->posSamples:J

    .line 361
    invoke-static {}, Lcom/cyril/codec/NeuralCodec;->overlapSamples()I

    move-result v3

    .line 362
    nop

    .line 365
    if-lez v11, :cond_d

    .line 366
    iget-object v1, v7, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object v2, v0, Lcom/cyril/codec/NeuralContainer$Parsed;->codes:[I

    move-object/from16 v8, p3

    iget v9, v8, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    move/from16 v23, v12

    add-int/lit8 v12, v11, -0x1

    invoke-virtual {v1, v2, v10, v9, v12}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object v1

    .line 367
    if-eqz v1, :cond_e

    array-length v2, v1

    if-lt v2, v3, :cond_e

    .line 368
    new-array v2, v3, [F

    .line 369
    array-length v9, v1

    sub-int/2addr v9, v3

    const/4 v12, 0x0

    invoke-static {v1, v9, v2, v12, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_c

    .line 365
    :cond_d
    move-object/from16 v8, p3

    move/from16 v23, v12

    .line 373
    :cond_e
    const/4 v2, 0x0

    :goto_c
    move-object v9, v2

    move v12, v11

    move/from16 v24, v12

    const/16 p5, 0x0

    const-wide/16 v1, 0x0

    const/16 v25, 0x0

    :goto_d
    move/from16 v26, v11

    move/from16 v11, v22

    if-ge v12, v11, :cond_32

    move-wide/from16 v27, v1

    iget v1, v7, Lcom/cyril/app/CyPlayer;->gen:I

    move/from16 v2, p1

    if-ne v2, v1, :cond_31

    .line 375
    nop

    .line 376
    if-eqz v4, :cond_10

    move/from16 v1, v24

    .line 377
    :goto_e
    invoke-virtual {v5}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    if-ge v2, v6, :cond_f

    if-ge v1, v11, :cond_f

    .line 378
    add-int/lit8 v22, v1, 0x1

    .line 379
    new-instance v2, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;

    move/from16 v24, v1

    move-wide/from16 v29, v27

    move-object v1, v2

    move/from16 v27, v11

    move-object v11, v2

    move-object/from16 v2, p0

    move/from16 v28, v13

    move v13, v3

    move-object/from16 v3, p2

    move/from16 p6, v13

    move-object v13, v4

    move v4, v10

    move-object/from16 v31, v9

    const-wide/16 v18, 0x0

    move-object v9, v5

    move-object/from16 v5, p3

    move/from16 v32, v6

    move/from16 v6, v24

    invoke-direct/range {v1 .. v6}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda4;-><init>(Lcom/cyril/app/CyPlayer;Lcom/cyril/codec/NeuralContainer$Parsed;ILcom/cyril/codec/NeuralContainer$Header;I)V

    invoke-interface {v13, v11}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 385
    move/from16 v2, p1

    move/from16 v3, p6

    move-object v5, v9

    move-object v4, v13

    move/from16 v1, v22

    move/from16 v11, v27

    move/from16 v13, v28

    move-wide/from16 v27, v29

    move-object/from16 v9, v31

    move/from16 v6, v32

    goto :goto_e

    .line 377
    :cond_f
    move/from16 v24, v1

    move/from16 p6, v3

    move/from16 v32, v6

    move-object/from16 v31, v9

    move-wide/from16 v29, v27

    const-wide/16 v18, 0x0

    move-object v9, v5

    move/from16 v27, v11

    move/from16 v28, v13

    move-object v13, v4

    .line 386
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/Future;

    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    .line 387
    const/4 v2, 0x0

    aget-object v3, v1, v2

    .line 388
    const/4 v2, 0x1

    aget-object v1, v1, v2

    .line 389
    goto :goto_f

    .line 390
    :cond_10
    move/from16 p6, v3

    move/from16 v32, v6

    move-object/from16 v31, v9

    move-wide/from16 v29, v27

    const-wide/16 v18, 0x0

    move-object v9, v5

    move/from16 v27, v11

    move/from16 v28, v13

    move-object v13, v4

    iget-object v1, v7, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object v2, v0, Lcom/cyril/codec/NeuralContainer$Parsed;->codes:[I

    iget v3, v8, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    invoke-virtual {v1, v2, v10, v3, v12}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object v3

    .line 391
    iget v1, v7, Lcom/cyril/app/CyPlayer;->channels:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_11

    iget-object v1, v0, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    if-eqz v1, :cond_11

    .line 392
    iget-object v1, v7, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object v2, v0, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    iget v4, v8, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    invoke-virtual {v1, v2, v10, v4, v12}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object v1

    goto :goto_f

    .line 394
    :cond_11
    const/4 v1, 0x0

    :goto_f
    if-eqz v3, :cond_30

    array-length v2, v3

    if-nez v2, :cond_12

    move/from16 v4, p1

    move/from16 v0, p6

    move-object/from16 v33, v9

    move/from16 v22, v10

    move-wide/from16 v34, v14

    move-object/from16 v15, v20

    move/from16 v1, v26

    move/from16 v8, v27

    move-wide/from16 v10, v29

    const/4 v3, 0x2

    const/4 v6, 0x1

    const/4 v9, 0x0

    goto/16 :goto_21

    .line 396
    :cond_12
    array-length v2, v3

    .line 397
    if-eqz v1, :cond_13

    array-length v4, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 398
    :cond_13
    if-gtz v2, :cond_14

    move/from16 v4, p1

    move/from16 v0, p6

    move-object/from16 v33, v9

    move/from16 v22, v10

    move-wide/from16 v34, v14

    move-object/from16 v15, v20

    move/from16 v1, v26

    move/from16 v8, v27

    move-wide/from16 v10, v29

    const/4 v3, 0x2

    const/4 v6, 0x1

    const/4 v9, 0x0

    goto/16 :goto_21

    .line 399
    :cond_14
    int-to-long v4, v12

    mul-long/2addr v4, v14

    .line 401
    iget-object v6, v7, Lcom/cyril/app/CyPlayer;->gatedRef:[I

    if-eqz v6, :cond_15

    if-nez v1, :cond_15

    const/4 v6, 0x1

    goto :goto_10

    :cond_15
    const/4 v6, 0x0

    .line 403
    :goto_10
    iget-object v11, v7, Lcom/cyril/app/CyPlayer;->resPcm:[F

    if-eqz v11, :cond_18

    if-nez v1, :cond_18

    if-nez v6, :cond_18

    .line 404
    const/4 v11, 0x0

    :goto_11
    if-ge v11, v2, :cond_17

    .line 405
    move-object/from16 v33, v9

    move/from16 v22, v10

    int-to-long v9, v11

    add-long/2addr v9, v4

    .line 406
    iget-object v0, v7, Lcom/cyril/app/CyPlayer;->resPcm:[F

    array-length v0, v0

    move-wide/from16 v34, v14

    int-to-long v14, v0

    cmp-long v0, v9, v14

    if-gez v0, :cond_16

    aget v0, v3, v11

    iget-object v14, v7, Lcom/cyril/app/CyPlayer;->resPcm:[F

    long-to-int v9, v9

    aget v9, v14, v9

    div-float v9, v9, v17

    add-float/2addr v0, v9

    aput v0, v3, v11

    .line 404
    :cond_16
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p2

    move/from16 v10, v22

    move-object/from16 v9, v33

    move-wide/from16 v14, v34

    goto :goto_11

    :cond_17
    move-object/from16 v33, v9

    move/from16 v22, v10

    move-wide/from16 v34, v14

    goto :goto_12

    .line 403
    :cond_18
    move-object/from16 v33, v9

    move/from16 v22, v10

    move-wide/from16 v34, v14

    .line 411
    :goto_12
    if-eqz v31, :cond_1b

    move/from16 v0, p6

    if-lt v2, v0, :cond_1c

    .line 412
    const/4 v9, 0x0

    :goto_13
    if-ge v9, v0, :cond_1a

    .line 413
    add-int/lit8 v10, v9, 0x1

    int-to-float v11, v10

    int-to-float v14, v0

    div-float/2addr v11, v14

    .line 414
    aget v14, v31, v9

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v16, v15, v11

    mul-float v14, v14, v16

    aget v36, v3, v9

    mul-float v36, v36, v11

    add-float v14, v14, v36

    aput v14, v3, v9

    .line 415
    if-eqz v1, :cond_19

    if-eqz v25, :cond_19

    .line 416
    aget v14, v25, v9

    mul-float v14, v14, v16

    aget v16, v1, v9

    mul-float v16, v16, v11

    add-float v14, v14, v16

    aput v14, v1, v9

    .line 412
    :cond_19
    move v9, v10

    goto :goto_13

    :cond_1a
    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_14

    .line 411
    :cond_1b
    move/from16 v0, p6

    :cond_1c
    const/high16 v15, 0x3f800000    # 1.0f

    .line 420
    :goto_14
    move/from16 v9, v28

    if-ne v12, v9, :cond_1d

    const/4 v10, 0x1

    goto :goto_15

    :cond_1d
    const/4 v10, 0x0

    .line 421
    :goto_15
    if-eqz v10, :cond_1e

    move v11, v2

    goto :goto_16

    :cond_1e
    sub-int v11, v2, v0

    const/4 v14, 0x0

    invoke-static {v14, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 422
    :goto_16
    iget v14, v8, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    if-lez v14, :cond_20

    .line 423
    iget v14, v8, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    move/from16 v28, v9

    int-to-long v8, v14

    sub-long/2addr v8, v4

    .line 424
    cmp-long v14, v8, v18

    if-gtz v14, :cond_1f

    move/from16 v4, p1

    move-object/from16 v15, v20

    move-wide/from16 v10, v29

    goto/16 :goto_23

    .line 425
    :cond_1f
    int-to-long v14, v11

    cmp-long v14, v14, v8

    if-lez v14, :cond_21

    long-to-int v11, v8

    goto :goto_17

    .line 422
    :cond_20
    move/from16 v28, v9

    .line 429
    :cond_21
    :goto_17
    if-eqz v1, :cond_22

    .line 430
    mul-int/lit8 v4, v11, 0x2

    new-array v4, v4, [S

    .line 431
    const/4 v5, 0x0

    :goto_18
    if-ge v5, v11, :cond_28

    .line 432
    mul-int/lit8 v6, v5, 0x2

    aget v8, v3, v5

    mul-float v8, v8, v21

    invoke-static {v8}, Lcom/cyril/app/CyPlayer;->clip(F)S

    move-result v8

    aput-short v8, v4, v6

    .line 433
    add-int/lit8 v6, v6, 0x1

    aget v8, v1, v5

    mul-float v8, v8, v21

    invoke-static {v8}, Lcom/cyril/app/CyPlayer;->clip(F)S

    move-result v8

    aput-short v8, v4, v6

    .line 431
    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    .line 435
    :cond_22
    if-eqz v6, :cond_27

    .line 437
    new-array v6, v11, [S

    .line 438
    const/4 v8, 0x0

    :goto_19
    if-ge v8, v11, :cond_26

    .line 439
    aget v9, v3, v8

    mul-float v9, v9, v21

    const/high16 v14, 0x47000000    # 32768.0f

    mul-float/2addr v9, v14

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 440
    int-to-long v14, v8

    add-long/2addr v14, v4

    .line 441
    move-wide/from16 v36, v4

    iget-object v4, v7, Lcom/cyril/app/CyPlayer;->gatedRef:[I

    array-length v4, v4

    int-to-long v4, v4

    cmp-long v4, v14, v4

    if-gez v4, :cond_23

    iget-object v4, v7, Lcom/cyril/app/CyPlayer;->gatedRef:[I

    long-to-int v5, v14

    aget v4, v4, v5

    goto :goto_1a

    :cond_23
    const/4 v4, 0x0

    .line 442
    :goto_1a
    add-int/2addr v9, v4

    .line 443
    const/16 v4, 0x7fff

    if-le v9, v4, :cond_24

    move v9, v4

    goto :goto_1b

    .line 444
    :cond_24
    const/16 v4, -0x8000

    if-ge v9, v4, :cond_25

    move v9, v4

    .line 445
    :cond_25
    :goto_1b
    int-to-short v4, v9

    aput-short v4, v6, v8

    .line 438
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v4, v36

    goto :goto_19

    :cond_26
    move-object v4, v6

    goto :goto_1d

    .line 448
    :cond_27
    new-array v4, v11, [S

    .line 449
    const/4 v5, 0x0

    :goto_1c
    if-ge v5, v11, :cond_28

    aget v6, v3, v5

    mul-float v6, v6, v21

    invoke-static {v6}, Lcom/cyril/app/CyPlayer;->clip(F)S

    move-result v6

    aput-short v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    .line 452
    :cond_28
    :goto_1d
    nop

    .line 453
    nop

    .line 454
    if-nez v10, :cond_2a

    if-lt v2, v0, :cond_2a

    .line 455
    new-array v5, v0, [F

    .line 456
    sub-int/2addr v2, v0

    const/4 v6, 0x0

    invoke-static {v3, v2, v5, v6, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 457
    if-eqz v1, :cond_29

    .line 458
    new-array v3, v0, [F

    .line 459
    invoke-static {v1, v2, v3, v6, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v25, v3

    goto :goto_1e

    .line 457
    :cond_29
    const/16 v25, 0x0

    goto :goto_1e

    .line 463
    :cond_2a
    const/4 v5, 0x0

    const/16 v25, 0x0

    :goto_1e
    move/from16 v1, v26

    if-ne v12, v1, :cond_2c

    if-lez v23, :cond_2c

    .line 464
    array-length v2, v4

    iget v3, v7, Lcom/cyril/app/CyPlayer;->channels:I

    const/4 v6, 0x1

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    mul-int v3, v3, v23

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 465
    if-lez v2, :cond_2b

    .line 466
    array-length v3, v4

    sub-int/2addr v3, v2

    new-array v8, v3, [S

    .line 467
    const/4 v9, 0x0

    invoke-static {v4, v2, v8, v9, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 468
    move-object v4, v8

    goto :goto_1f

    .line 465
    :cond_2b
    const/4 v9, 0x0

    goto :goto_1f

    .line 463
    :cond_2c
    const/4 v6, 0x1

    const/4 v9, 0x0

    .line 471
    :goto_1f
    if-eqz p4, :cond_2d

    if-eqz v20, :cond_2d

    .line 472
    move-object/from16 v15, v20

    :try_start_8
    invoke-static {v15, v4}, Lcom/cyril/app/CyPlayer;->writeShorts(Ljava/io/DataOutputStream;[S)V

    .line 473
    array-length v2, v4

    int-to-long v2, v2

    move-wide/from16 v10, v29

    add-long/2addr v2, v10

    move-wide v10, v2

    goto :goto_20

    .line 471
    :cond_2d
    move-object/from16 v15, v20

    move-wide/from16 v10, v29

    .line 475
    :goto_20
    array-length v2, v4

    if-lez v2, :cond_2e

    iget-object v2, v7, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2, v4}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V

    .line 476
    :cond_2e
    if-nez p5, :cond_2f

    .line 477
    nop

    .line 478
    const-string v2, "\u64ad\u653e\u4e2d\uff08\u8fb9\u89e3\u8fb9\u653e\uff09"

    const/4 v3, 0x2

    invoke-direct {v7, v3, v2}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move/from16 v4, p1

    move v2, v6

    move/from16 v8, v27

    goto :goto_22

    .line 480
    :cond_2f
    const/4 v3, 0x2

    add-int/lit8 v2, v12, 0x1

    move/from16 v4, p1

    move/from16 v8, v27

    :try_start_9
    invoke-direct {v7, v4, v2, v8}, Lcom/cyril/app/CyPlayer;->progress(III)V

    move/from16 v2, p5

    goto :goto_22

    .line 492
    :catchall_3
    move-exception v0

    move/from16 v4, p1

    goto/16 :goto_29

    .line 394
    :cond_30
    move/from16 v4, p1

    move/from16 v0, p6

    move-object/from16 v33, v9

    move/from16 v22, v10

    move-wide/from16 v34, v14

    move-object/from16 v15, v20

    move/from16 v1, v26

    move/from16 v8, v27

    move-wide/from16 v10, v29

    const/4 v3, 0x2

    const/4 v6, 0x1

    const/4 v9, 0x0

    .line 373
    :goto_21
    move/from16 v2, p5

    move-object/from16 v5, v31

    :goto_22
    add-int/lit8 v12, v12, 0x1

    move v3, v0

    move/from16 p5, v2

    move-object v9, v5

    move-object v4, v13

    move-object/from16 v20, v15

    move/from16 v13, v28

    move/from16 v6, v32

    move-object/from16 v5, v33

    move-wide/from16 v14, v34

    move-object/from16 v0, p2

    move/from16 v38, v8

    move-object/from16 v8, p3

    move-wide/from16 v39, v10

    move v11, v1

    move-wide/from16 v1, v39

    move/from16 v10, v22

    move/from16 v22, v38

    goto/16 :goto_d

    :cond_31
    move-object v13, v4

    move-object/from16 v15, v20

    move-wide/from16 v10, v27

    move v4, v2

    goto :goto_23

    :cond_32
    move-wide v10, v1

    move-object v13, v4

    move-object/from16 v15, v20

    move/from16 v4, p1

    .line 483
    :goto_23
    if-eqz v13, :cond_33

    invoke-interface {v13}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    goto :goto_24

    .line 492
    :catchall_4
    move-exception v0

    goto :goto_29

    .line 484
    :cond_33
    :goto_24
    if-eqz v15, :cond_35

    .line 485
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->flush()V

    .line 486
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->close()V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_5
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 487
    nop

    .line 488
    :try_start_a
    iget v0, v7, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne v4, v0, :cond_34

    if-eqz p4, :cond_34

    iget-object v0, v7, Lcom/cyril/app/CyPlayer;->cache:Lcom/cyril/app/PcmCache;

    iget-object v1, v7, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    invoke-virtual {v0, v1, v10, v11}, Lcom/cyril/app/PcmCache;->commit(Ljava/lang/String;J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 496
    :cond_34
    const/4 v15, 0x0

    goto :goto_25

    .line 492
    :catchall_5
    move-exception v0

    goto/16 :goto_6

    .line 496
    :cond_35
    :goto_25
    if-eqz v15, :cond_36

    :try_start_b
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->close()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    goto :goto_26

    .line 497
    :catch_1
    move-exception v0

    goto :goto_27

    .line 498
    :cond_36
    :goto_26
    nop

    .line 499
    :goto_27
    iget-object v0, v7, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    sget-object v1, Lcom/cyril/app/CyPlayer;->EOF:[S

    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    goto/16 :goto_31

    .line 492
    :catchall_6
    move-exception v0

    move/from16 v4, p1

    goto :goto_28

    :catchall_7
    move-exception v0

    move v4, v8

    :goto_28
    move-object/from16 v15, v20

    goto :goto_29

    .line 491
    :catch_2
    move-exception v0

    move-object/from16 v15, v20

    goto :goto_2e

    .line 492
    :catchall_8
    move-exception v0

    move v4, v8

    .line 493
    :goto_29
    :try_start_c
    iget v1, v7, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne v4, v1, :cond_37

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u89e3\u7801\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/cyril/app/CyPlayer;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    invoke-direct {v7, v1, v0}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 496
    :cond_37
    if-eqz v15, :cond_38

    :try_start_d
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->close()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3

    goto :goto_2a

    .line 497
    :catch_3
    move-exception v0

    goto :goto_2b

    .line 498
    :cond_38
    :goto_2a
    nop

    .line 499
    :goto_2b
    iget-object v0, v7, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    sget-object v1, Lcom/cyril/app/CyPlayer;->EOF:[S

    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_31

    .line 495
    :catchall_9
    move-exception v0

    move-object v1, v0

    .line 496
    if-eqz v15, :cond_39

    :try_start_e
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->close()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_4

    goto :goto_2c

    .line 497
    :catch_4
    move-exception v0

    goto :goto_2d

    .line 498
    :cond_39
    :goto_2c
    nop

    .line 499
    :goto_2d
    iget-object v0, v7, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    sget-object v2, Lcom/cyril/app/CyPlayer;->EOF:[S

    invoke-interface {v0, v2}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 500
    throw v1

    .line 491
    :catch_5
    move-exception v0

    .line 496
    :goto_2e
    if-eqz v15, :cond_3a

    :try_start_f
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->close()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_6

    goto :goto_2f

    .line 497
    :catch_6
    move-exception v0

    goto :goto_30

    .line 498
    :cond_3a
    :goto_2f
    nop

    .line 499
    :goto_30
    iget-object v0, v7, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    sget-object v1, Lcom/cyril/app/CyPlayer;->EOF:[S

    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 500
    :goto_31
    nop

    .line 501
    return-void
.end method

.method private progress(III)V
    .locals 2

    .line 654
    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    if-ge p2, p3, :cond_0

    .line 655
    nop

    .line 656
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda0;-><init>(Lcom/cyril/app/CyPlayer;III)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 661
    :cond_0
    return-void
.end method

.method private readAll(Landroid/net/Uri;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 737
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 738
    if-eqz p1, :cond_2

    .line 739
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/high16 v1, 0x100000

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 740
    const/high16 v1, 0x10000

    new-array v1, v1, [B

    .line 742
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 743
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 744
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 743
    :cond_1
    return-object v0

    .line 737
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 738
    :cond_2
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u6253\u4e0d\u5f00\u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 737
    :goto_1
    if-eqz p1, :cond_3

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v0
.end method

.method private static readShorts(Ljava/io/DataInputStream;[S)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 720
    array-length v0, p1

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    new-array v2, v0, [B

    .line 721
    const/4 v3, 0x0

    move v4, v3

    .line 722
    :goto_0
    if-ge v4, v0, :cond_1

    .line 723
    sub-int v5, v0, v4

    invoke-virtual {p0, v2, v4, v5}, Ljava/io/DataInputStream;->read([BII)I

    move-result v5

    .line 724
    if-gtz v5, :cond_0

    goto :goto_1

    .line 725
    :cond_0
    add-int/2addr v4, v5

    .line 726
    goto :goto_0

    .line 727
    :cond_1
    :goto_1
    if-ge v4, v1, :cond_2

    return v3

    .line 728
    :cond_2
    and-int/lit8 p0, v4, 0x1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_3

    add-int/lit8 v4, v4, -0x1

    .line 729
    :cond_3
    div-int/2addr v4, v1

    .line 730
    nop

    :goto_2
    if-ge v3, v4, :cond_4

    .line 731
    mul-int/lit8 p0, v3, 0x2

    aget-byte v1, v2, p0

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr p0, v0

    aget-byte p0, v2, p0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v1

    int-to-short p0, p0

    aput-short p0, p1, v3

    .line 730
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 733
    :cond_4
    return v4
.end method

.method private setState(ILjava/lang/String;)V
    .locals 3

    .line 664
    iput p1, p0, Lcom/cyril/app/CyPlayer;->state:I

    .line 665
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    .line 666
    nop

    .line 667
    nop

    .line 668
    iget-object v1, p0, Lcom/cyril/app/CyPlayer;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda6;-><init>(Lcom/cyril/app/CyPlayer;IILjava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 672
    return-void
.end method

.method private startMemory([S)V
    .locals 4

    .line 251
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    .line 252
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/cyril/app/CyPlayer;->paused:Z

    .line 253
    new-instance v2, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v2, p0, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    .line 254
    invoke-direct {p0}, Lcom/cyril/app/CyPlayer;->createTrack()V

    .line 255
    const-string v2, "\u64ad\u653e\u2026"

    invoke-direct {p0, v1, v2}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 256
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, p1}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda2;-><init>(Lcom/cyril/app/CyPlayer;I[S)V

    const-string p1, "cyr-mem"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    .line 271
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 272
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda3;-><init>(Lcom/cyril/app/CyPlayer;I)V

    const-string v0, "cyr-write"

    invoke-direct {p1, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    .line 273
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 274
    return-void
.end method

.method private startNeural(Lcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;J)V
    .locals 11

    .line 233
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    .line 234
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/cyril/app/CyPlayer;->paused:Z

    .line 235
    iput-wide p3, p0, Lcom/cyril/app/CyPlayer;->startSample:J

    .line 236
    new-instance v2, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v2, p0, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    .line 238
    iget-object v2, p0, Lcom/cyril/app/CyPlayer;->cache:Lcom/cyril/app/PcmCache;

    iget-object v3, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/cyril/app/PcmCache;->has(Ljava/lang/String;)Z

    move-result v7

    .line 239
    invoke-direct {p0}, Lcom/cyril/app/CyPlayer;->createTrack()V

    .line 240
    if-eqz v7, :cond_0

    const-string v2, "\u8bfb\u7f13\u5b58\u2026"

    goto :goto_0

    :cond_0
    const-string v2, "\u89e3\u7801\u4e2d\u2026"

    :goto_0
    invoke-direct {p0, v1, v2}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 242
    new-instance v1, Ljava/lang/Thread;

    new-instance v10, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;

    move-object v2, v10

    move-object v3, p0

    move v4, v0

    move-object v5, p1

    move-object v6, p2

    move-wide v8, p3

    invoke-direct/range {v2 .. v9}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda7;-><init>(Lcom/cyril/app/CyPlayer;ILcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;ZJ)V

    const-string p1, "cyr-decode"

    invoke-direct {v1, v10, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    .line 243
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setPriority(I)V

    .line 244
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 246
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0, v0}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda8;-><init>(Lcom/cyril/app/CyPlayer;I)V

    const-string p3, "cyr-write"

    invoke-direct {p1, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    .line 247
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 248
    return-void
.end method

.method private static toShort([F)[S
    .locals 4

    .line 702
    array-length v0, p0

    new-array v0, v0, [S

    .line 703
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 704
    const/high16 v2, 0x3f800000    # 1.0f

    aget v3, p0, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, -0x40800000    # -1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 705
    const v3, 0x46fffe00    # 32767.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-short v2, v2

    aput-short v2, v0, v1

    .line 703
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 707
    :cond_0
    return-object v0
.end method

.method private static writeShorts(Ljava/io/DataOutputStream;[S)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 711
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    .line 712
    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 713
    mul-int/lit8 v2, v1, 0x2

    aget-short v3, p1, v1

    shr-int/lit8 v3, v3, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 714
    add-int/lit8 v2, v2, 0x1

    aget-short v3, p1, v1

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 712
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 716
    :cond_0
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 717
    return-void
.end method


# virtual methods
.method public channels()I
    .locals 1

    .line 141
    iget v0, p0, Lcom/cyril/app/CyPlayer;->channels:I

    return v0
.end method

.method public codebooks()I
    .locals 1

    .line 158
    iget v0, p0, Lcom/cyril/app/CyPlayer;->codebooksRef:I

    return v0
.end method

.method public codes()[I
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->codesRef:[I

    return-object v0
.end method

.method public codesRight()[I
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->codesRRef:[I

    return-object v0
.end method

.method public describe()Ljava/lang/String;
    .locals 7

    .line 753
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v1, p0, Lcom/cyril/app/CyPlayer;->title:Ljava/lang/String;

    iget v2, p0, Lcom/cyril/app/CyPlayer;->rate:I

    .line 754
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Lcom/cyril/app/CyPlayer;->totalMs()J

    move-result-wide v3

    long-to-double v3, v3

    const-wide v5, 0x408f400000000000L    # 1000.0

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {p0}, Lcom/cyril/app/CyPlayer;->hasCache()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, " \u00b7 \u5df2\u7f13\u5b58"

    goto :goto_0

    :cond_0
    const-string v4, ""

    :goto_0
    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 753
    const-string v2, "%s \u00b7 %d Hz \u00b7 %.1f s%s"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public frames()I
    .locals 1

    .line 162
    iget v0, p0, Lcom/cyril/app/CyPlayer;->framesRef:I

    return v0
.end method

.method public gain()F
    .locals 1

    .line 166
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gainRef:F

    return v0
.end method

.method public gatedResidual()[I
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->gatedRef:[I

    return-object v0
.end method

.method public hasCache()Z
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->cache:Lcom/cyril/app/PcmCache;

    iget-object v1, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/cyril/app/PcmCache;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isBusy()Z
    .locals 3

    .line 170
    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public isGated()Z
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->gatedRef:[I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public key()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    return-object v0
.end method

.method synthetic lambda$open$0$com-cyril-app-CyPlayer(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 11

    .line 180
    const/4 v0, 0x5

    :try_start_0
    invoke-direct {p0, p1}, Lcom/cyril/app/CyPlayer;->readAll(Landroid/net/Uri;)[B

    move-result-object p1

    .line 181
    array-length v1, p1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_0

    const/4 v1, 0x4

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    aget-byte v3, p1, v0

    and-int/lit16 v3, v3, 0xff

    shl-int/2addr v3, v2

    or-int/2addr v1, v3

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 182
    :goto_0
    iput-object p2, p0, Lcom/cyril/app/CyPlayer;->title:Ljava/lang/String;

    .line 184
    const/4 v3, 0x2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v1, v3, :cond_6

    .line 185
    invoke-static {p1}, Lcom/cyril/codec/NeuralContainer;->read([B)Lcom/cyril/codec/NeuralContainer$Parsed;

    move-result-object v1

    .line 186
    iget-object v8, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->header:Lcom/cyril/codec/NeuralContainer$Header;

    .line 187
    iget v9, v8, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    iput v9, p0, Lcom/cyril/app/CyPlayer;->rate:I

    .line 188
    iget v9, v8, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    int-to-long v9, v9

    iput-wide v9, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    .line 189
    array-length p1, p1

    int-to-long v9, p1

    iget p1, v8, Lcom/cyril/codec/NeuralContainer$Header;->crc32:I

    invoke-static {p2, v9, v10, p1}, Lcom/cyril/app/PcmCache;->key(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    .line 190
    iget-object p1, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->codes:[I

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->codesRef:[I

    .line 191
    iget p1, v8, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    iput p1, p0, Lcom/cyril/app/CyPlayer;->codebooksRef:I

    .line 192
    iget p1, v8, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    iput p1, p0, Lcom/cyril/app/CyPlayer;->framesRef:I

    .line 193
    iget p1, v8, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    const/high16 v9, 0x3f800000    # 1.0f

    if-nez p1, :cond_1

    move p1, v9

    goto :goto_1

    :cond_1
    iget p1, v8, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    :goto_1
    iput p1, p0, Lcom/cyril/app/CyPlayer;->gainRef:F

    .line 194
    iget-object p1, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v7

    :goto_2
    iput v3, p0, Lcom/cyril/app/CyPlayer;->channels:I

    .line 195
    iget-object p1, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->codesRRef:[I

    .line 196
    iput-object v6, p0, Lcom/cyril/app/CyPlayer;->resPcm:[F

    .line 197
    iget p1, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->resGain:F

    cmpl-float p1, p1, p2

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    iget v9, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->resGain:F

    :goto_3
    iput v9, p0, Lcom/cyril/app/CyPlayer;->resGain:F

    .line 198
    iput-object v6, p0, Lcom/cyril/app/CyPlayer;->gatedRef:[I

    .line 199
    iget-object p1, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->residual:[B

    if-eqz p1, :cond_5

    .line 200
    iget p1, v8, Lcom/cyril/codec/NeuralContainer$Header;->flags:I

    and-int/2addr p1, v2

    if-eqz p1, :cond_4

    .line 201
    const-string p1, "\u89e3\u5f00\u53ef\u542c\u4fee\u6b63\u5c42\u2026"

    invoke-direct {p0, v7, p1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 202
    iget-object p1, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->residual:[B

    iget p2, v8, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    invoke-static {p1, p2}, Lcom/cyril/codec/Gated;->decode([BI)[I

    move-result-object p1

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->gatedRef:[I

    goto :goto_4

    .line 204
    :cond_4
    const-string p1, "\u89e3\u5f00\u7ec6\u8282\u5c42\u2026"

    invoke-direct {p0, v7, p1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 205
    iget-object p1, v1, Lcom/cyril/codec/NeuralContainer$Parsed;->residual:[B

    iget p2, v8, Lcom/cyril/codec/NeuralContainer$Header;->resDelay:I

    invoke-direct {p0, p1, p2}, Lcom/cyril/app/CyPlayer;->decodeResidual([BI)[F

    move-result-object p1

    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->resPcm:[F

    .line 208
    :cond_5
    :goto_4
    iput-wide v4, p0, Lcom/cyril/app/CyPlayer;->posSamples:J

    .line 209
    iput-object v1, p0, Lcom/cyril/app/CyPlayer;->parsedRef:Lcom/cyril/codec/NeuralContainer$Parsed;

    .line 210
    iput-object v8, p0, Lcom/cyril/app/CyPlayer;->headerRef:Lcom/cyril/codec/NeuralContainer$Header;

    .line 211
    invoke-direct {p0, v1, v8, v4, v5}, Lcom/cyril/app/CyPlayer;->startNeural(Lcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;J)V

    .line 212
    goto :goto_5

    .line 214
    :cond_6
    const-string p2, "\u89e3\u7801\u7ecf\u5178\u683c\u5f0f\u2026"

    invoke-direct {p0, v7, p2}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 215
    invoke-static {p1}, Lcom/cyril/codec/Container;->peek([B)Lcom/cyril/codec/Container$Header;

    move-result-object p2

    .line 216
    iget p2, p2, Lcom/cyril/codec/Container$Header;->sampleRate:I

    iput p2, p0, Lcom/cyril/app/CyPlayer;->rate:I

    .line 217
    invoke-static {p1, v6}, Lcom/cyril/codec/Codec;->decode([BLcom/cyril/codec/Codec$Progress;)Lcom/cyril/codec/Codec$Decoded;

    move-result-object p1

    .line 218
    iget-object p2, p1, Lcom/cyril/codec/Codec$Decoded;->pcm:[S

    array-length p2, p2

    int-to-long v1, p2

    iput-wide v1, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    .line 219
    iput-object v6, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    .line 220
    iput-wide v4, p0, Lcom/cyril/app/CyPlayer;->posSamples:J

    .line 221
    iget-object p1, p1, Lcom/cyril/codec/Codec$Decoded;->pcm:[S

    invoke-direct {p0, p1}, Lcom/cyril/app/CyPlayer;->startMemory([S)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    :goto_5
    goto :goto_6

    .line 223
    :catchall_0
    move-exception p1

    .line 224
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u89e3\u7801\u5931\u8d25\uff1a"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/cyril/app/CyPlayer;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 226
    :goto_6
    return-void
.end method

.method synthetic lambda$postProgress$6$com-cyril-app-CyPlayer(IJJ)V
    .locals 6

    .line 648
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->listener:Lcom/cyril/app/CyPlayer$Listener;

    if-nez p1, :cond_0

    goto :goto_0

    .line 649
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->listener:Lcom/cyril/app/CyPlayer$Listener;

    const-wide/16 v0, 0x3e8

    mul-long/2addr p2, v0

    iget v2, p0, Lcom/cyril/app/CyPlayer;->rate:I

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-long v4, v2

    div-long/2addr p2, v4

    mul-long/2addr p4, v0

    iget v0, p0, Lcom/cyril/app/CyPlayer;->rate:I

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v0, v0

    div-long/2addr p4, v0

    invoke-interface {p1, p2, p3, p4, p5}, Lcom/cyril/app/CyPlayer$Listener;->onProgress(JJ)V

    .line 650
    return-void

    .line 648
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$produceNeural$5$com-cyril-app-CyPlayer(Lcom/cyril/codec/NeuralContainer$Parsed;ILcom/cyril/codec/NeuralContainer$Header;I)[[F
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 380
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->codes:[I

    iget v2, p3, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    invoke-virtual {v0, v1, p2, v2, p4}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object v0

    .line 381
    iget v1, p0, Lcom/cyril/app/CyPlayer;->channels:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-object v1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    if-eqz v1, :cond_0

    .line 382
    iget-object v1, p0, Lcom/cyril/app/CyPlayer;->neural:Lcom/cyril/codec/NeuralCodec;

    iget-object p1, p1, Lcom/cyril/codec/NeuralContainer$Parsed;->codesR:[I

    iget p3, p3, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 383
    :goto_0
    filled-new-array {v0, p1}, [[F

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$progress$7$com-cyril-app-CyPlayer(III)V
    .locals 3

    .line 657
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->listener:Lcom/cyril/app/CyPlayer$Listener;

    if-nez p1, :cond_0

    goto :goto_0

    .line 658
    :cond_0
    iget p1, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->listener:Lcom/cyril/app/CyPlayer$Listener;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u64ad\u653e\u4e2d \u00b7 \u5df2\u89e3 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u7a97"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Lcom/cyril/app/CyPlayer$Listener;->onState(ILjava/lang/String;)V

    .line 659
    :cond_1
    return-void

    .line 657
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$setState$8$com-cyril-app-CyPlayer(IILjava/lang/String;)V
    .locals 1

    .line 669
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-eq p1, v0, :cond_0

    return-void

    .line 670
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->listener:Lcom/cyril/app/CyPlayer$Listener;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->listener:Lcom/cyril/app/CyPlayer$Listener;

    invoke-interface {p1, p2, p3}, Lcom/cyril/app/CyPlayer$Listener;->onState(ILjava/lang/String;)V

    .line 671
    :cond_1
    return-void
.end method

.method synthetic lambda$startMemory$3$com-cyril-app-CyPlayer(I[S)V
    .locals 4

    .line 258
    const/4 v0, 0x0

    move v1, v0

    .line 259
    :goto_0
    :try_start_0
    iget v2, p0, Lcom/cyril/app/CyPlayer;->gen:I

    if-ne p1, v2, :cond_0

    array-length v2, p2

    if-ge v1, v2, :cond_0

    .line 260
    array-length v2, p2

    sub-int/2addr v2, v1

    const/high16 v3, 0x10000

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 261
    new-array v3, v2, [S

    .line 262
    invoke-static {p2, v1, v3, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 263
    add-int/2addr v1, v2

    .line 264
    iget-object v2, p0, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2, v3}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    goto :goto_0

    .line 268
    :cond_0
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    sget-object p2, Lcom/cyril/app/CyPlayer;->EOF:[S

    invoke-interface {p1, p2}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    sget-object v0, Lcom/cyril/app/CyPlayer;->EOF:[S

    invoke-interface {p2, v0}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 269
    throw p1

    .line 266
    :catch_0
    move-exception p1

    .line 268
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->queue:Ljava/util/concurrent/BlockingQueue;

    sget-object p2, Lcom/cyril/app/CyPlayer;->EOF:[S

    invoke-interface {p1, p2}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 269
    :goto_1
    nop

    .line 270
    return-void
.end method

.method synthetic lambda$startMemory$4$com-cyril-app-CyPlayer(I)V
    .locals 0

    .line 272
    invoke-direct {p0, p1}, Lcom/cyril/app/CyPlayer;->consume(I)V

    return-void
.end method

.method synthetic lambda$startNeural$1$com-cyril-app-CyPlayer(ILcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;ZJ)V
    .locals 0

    .line 242
    invoke-direct/range {p0 .. p6}, Lcom/cyril/app/CyPlayer;->produceNeural(ILcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;ZJ)V

    return-void
.end method

.method synthetic lambda$startNeural$2$com-cyril-app-CyPlayer(I)V
    .locals 0

    .line 246
    invoke-direct {p0, p1}, Lcom/cyril/app/CyPlayer;->consume(I)V

    return-void
.end method

.method public open(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 2

    .line 176
    invoke-virtual {p0}, Lcom/cyril/app/CyPlayer;->stop()V

    .line 177
    const/4 v0, 0x1

    const-string v1, "\u8bfb\u53d6 .cyr\u2026"

    invoke-direct {p0, v0, v1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 178
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/cyril/app/CyPlayer$$ExternalSyntheticLambda5;-><init>(Lcom/cyril/app/CyPlayer;Landroid/net/Uri;Ljava/lang/String;)V

    const-string p1, "cyr-open"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 226
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 227
    return-void
.end method

.method public pause()V
    .locals 2

    .line 590
    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    .line 591
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cyril/app/CyPlayer;->paused:Z

    .line 592
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 593
    if-eqz v0, :cond_1

    .line 595
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 597
    goto :goto_0

    .line 596
    :catch_0
    move-exception v0

    .line 599
    :cond_1
    :goto_0
    const/4 v0, 0x3

    const-string v1, "\u5df2\u6682\u505c"

    invoke-direct {p0, v0, v1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 600
    return-void
.end method

.method public positionMs()J
    .locals 4

    .line 586
    iget-wide v0, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/cyril/app/CyPlayer;->posSamples:J

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/cyril/app/CyPlayer;->rate:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-long v2, v2

    div-long v2, v0, v2

    :goto_0
    return-wide v2
.end method

.method public release()V
    .locals 0

    .line 636
    invoke-virtual {p0}, Lcom/cyril/app/CyPlayer;->stop()V

    .line 637
    return-void
.end method

.method public residualGain()F
    .locals 1

    .line 137
    iget v0, p0, Lcom/cyril/app/CyPlayer;->resGain:F

    return v0
.end method

.method public residualPcm()[F
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->resPcm:[F

    return-object v0
.end method

.method public resume()V
    .locals 2

    .line 603
    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    return-void

    .line 604
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cyril/app/CyPlayer;->paused:Z

    .line 605
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 606
    if-eqz v0, :cond_1

    .line 608
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 610
    goto :goto_0

    .line 609
    :catch_0
    move-exception v0

    .line 612
    :cond_1
    :goto_0
    const/4 v0, 0x2

    const-string v1, "\u64ad\u653e\u4e2d"

    invoke-direct {p0, v0, v1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 613
    return-void
.end method

.method public sampleRate()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/cyril/app/CyPlayer;->rate:I

    return v0
.end method

.method public seekToMs(I)V
    .locals 8

    .line 562
    invoke-virtual {p0}, Lcom/cyril/app/CyPlayer;->isBusy()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-wide v0, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_6

    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->parsedRef:Lcom/cyril/codec/NeuralContainer$Parsed;

    if-nez v0, :cond_0

    goto :goto_1

    .line 563
    :cond_0
    int-to-long v0, p1

    iget p1, p0, Lcom/cyril/app/CyPlayer;->rate:I

    int-to-long v4, p1

    mul-long/2addr v0, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    .line 564
    cmp-long p1, v0, v2

    if-gez p1, :cond_1

    move-wide v0, v2

    .line 565
    :cond_1
    iget-wide v4, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    cmp-long p1, v0, v4

    if-lez p1, :cond_2

    iget-wide v0, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    sub-long/2addr v0, v6

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 567
    :cond_2
    iget p1, p0, Lcom/cyril/app/CyPlayer;->gen:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/cyril/app/CyPlayer;->gen:I

    .line 568
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 569
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 570
    if-eqz p1, :cond_3

    .line 572
    :try_start_0
    invoke-virtual {p1}, Landroid/media/AudioTrack;->pause()V

    .line 573
    invoke-virtual {p1}, Landroid/media/AudioTrack;->flush()V

    .line 574
    invoke-virtual {p1}, Landroid/media/AudioTrack;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 576
    goto :goto_0

    .line 575
    :catch_0
    move-exception p1

    .line 578
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 579
    :cond_4
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 580
    :cond_5
    iput-object v2, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    iput-object v2, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    .line 581
    iput-wide v0, p0, Lcom/cyril/app/CyPlayer;->posSamples:J

    .line 582
    iget-object p1, p0, Lcom/cyril/app/CyPlayer;->parsedRef:Lcom/cyril/codec/NeuralContainer$Parsed;

    iget-object v2, p0, Lcom/cyril/app/CyPlayer;->headerRef:Lcom/cyril/codec/NeuralContainer$Header;

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/cyril/app/CyPlayer;->startNeural(Lcom/cyril/codec/NeuralContainer$Parsed;Lcom/cyril/codec/NeuralContainer$Header;J)V

    .line 583
    return-void

    .line 562
    :cond_6
    :goto_1
    return-void
.end method

.method public setLevelSink(Lcom/cyril/app/CyPlayer$LevelSink;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/cyril/app/CyPlayer;->levelSink:Lcom/cyril/app/CyPlayer$LevelSink;

    .line 95
    return-void
.end method

.method public state()I
    .locals 1

    .line 105
    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    return v0
.end method

.method public stop()V
    .locals 2

    .line 616
    iget v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cyril/app/CyPlayer;->gen:I

    .line 617
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 618
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cyril/app/CyPlayer;->track:Landroid/media/AudioTrack;

    .line 619
    if-eqz v0, :cond_0

    .line 621
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    .line 622
    invoke-virtual {v0}, Landroid/media/AudioTrack;->flush()V

    .line 623
    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 625
    goto :goto_0

    .line 624
    :catch_0
    move-exception v0

    .line 627
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 628
    :cond_1
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 629
    :cond_2
    iput-object v1, p0, Lcom/cyril/app/CyPlayer;->consumer:Ljava/lang/Thread;

    iput-object v1, p0, Lcom/cyril/app/CyPlayer;->producer:Ljava/lang/Thread;

    .line 630
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->cache:Lcom/cyril/app/PcmCache;

    iget-object v1, p0, Lcom/cyril/app/CyPlayer;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/cyril/app/PcmCache;->abort(Ljava/lang/String;)V

    .line 631
    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cyril/app/CyPlayer;->paused:Z

    .line 632
    iget v1, p0, Lcom/cyril/app/CyPlayer;->state:I

    if-eqz v1, :cond_4

    const-string v1, "\u5df2\u505c\u6b62"

    invoke-direct {p0, v0, v1}, Lcom/cyril/app/CyPlayer;->setState(ILjava/lang/String;)V

    .line 633
    :cond_4
    return-void
.end method

.method public title()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/cyril/app/CyPlayer;->title:Ljava/lang/String;

    return-object v0
.end method

.method public toggle()V
    .locals 2

    .line 556
    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/cyril/app/CyPlayer;->pause()V

    goto :goto_0

    .line 557
    :cond_0
    iget v0, p0, Lcom/cyril/app/CyPlayer;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/cyril/app/CyPlayer;->resume()V

    .line 558
    :cond_1
    :goto_0
    return-void
.end method

.method public totalMs()J
    .locals 4

    .line 758
    iget v0, p0, Lcom/cyril/app/CyPlayer;->rate:I

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iget v2, p0, Lcom/cyril/app/CyPlayer;->rate:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public totalSamples()J
    .locals 2

    .line 121
    iget-wide v0, p0, Lcom/cyril/app/CyPlayer;->totalSamples:J

    return-wide v0
.end method
