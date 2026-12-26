.class public final Lcom/cyril/app/DawExport;
.super Ljava/lang/Object;
.source "DawExport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/app/DawExport$TrackSpec;,
        Lcom/cyril/app/DawExport$Seg;
    }
.end annotation


# static fields
.field private static final UI:Landroid/os/Handler;

.field private static volatile exporting:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/cyril/app/DawExport;->UI:Landroid/os/Handler;

    .line 38
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cyril/app/DawExport;->exporting:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static busy(Ljava/lang/Object;ZF)V
    .locals 2

    .line 533
    if-nez p0, :cond_0

    return-void

    .line 534
    :cond_0
    sget-object v0, Lcom/cyril/app/DawExport;->UI:Landroid/os/Handler;

    new-instance v1, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;ZF)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 542
    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 523
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 524
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 525
    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static clip16(F)S
    .locals 2

    .line 411
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_0

    move p0, v0

    .line 412
    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_1

    move p0, v0

    .line 413
    :cond_1
    const v0, 0x46fffe00    # 32767.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method private static collect(I)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/cyril/app/DawExport$TrackSpec;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 329
    invoke-static {}, Lcom/cyril/app/DawExport;->project()Ljava/lang/Object;

    move-result-object v0

    .line 330
    const-string v1, "com.multitrack.app.audio.AudioBufferStore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 331
    const-string v3, "INSTANCE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 332
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 333
    const-string v4, "get"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 334
    const-string v3, "getTracks"

    invoke-static {v0, v3}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 335
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 336
    nop

    .line 337
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 338
    add-int/lit8 v4, v4, 0x1

    .line 339
    const-string v6, "getMuted"

    invoke-static {v5, v6}, Lcom/cyril/app/DawExport;->tryCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 340
    instance-of v7, v6, Ljava/lang/Boolean;

    if-eqz v7, :cond_0

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_0

    move-object/from16 v17, v0

    move-object/from16 v18, v1

    move-object v15, v2

    move-object v0, v3

    goto/16 :goto_5

    .line 341
    :cond_0
    const-string v6, "getClips"

    invoke-static {v5, v6}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 342
    new-instance v7, Lcom/cyril/app/DawExport$TrackSpec;

    invoke-direct {v7}, Lcom/cyril/app/DawExport$TrackSpec;-><init>()V

    .line 343
    nop

    .line 344
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-wide v8, 0x7fffffffffffffffL

    const-wide/high16 v10, -0x8000000000000000L

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 345
    const-string v13, "getTimelineStart"

    invoke-static {v12, v13}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .line 346
    const-string v15, "getLength"

    invoke-static {v12, v15}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    move-object/from16 p0, v3

    move/from16 v16, v4

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    .line 347
    const-string v15, "getBufferId"

    invoke-static {v12, v15}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v1, v2, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    .line 348
    if-nez v15, :cond_1

    move-object/from16 v17, v0

    move-object/from16 v18, v1

    move-object v15, v2

    goto :goto_2

    .line 349
    :cond_1
    move-object/from16 v17, v0

    new-instance v0, Lcom/cyril/app/DawExport$Seg;

    invoke-direct {v0}, Lcom/cyril/app/DawExport$Seg;-><init>()V

    .line 350
    move-object/from16 v18, v1

    const-string v1, "getLeft"

    invoke-static {v15, v1}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    iput-object v1, v0, Lcom/cyril/app/DawExport$Seg;->l:[F

    .line 351
    const-string v1, "getRight"

    invoke-static {v15, v1}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    iput-object v1, v0, Lcom/cyril/app/DawExport$Seg;->r:[F

    .line 352
    iget-object v1, v0, Lcom/cyril/app/DawExport$Seg;->l:[F

    array-length v1, v1

    move-object v15, v2

    int-to-long v1, v1

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    iput v1, v0, Lcom/cyril/app/DawExport$Seg;->len:I

    .line 353
    iget v1, v0, Lcom/cyril/app/DawExport$Seg;->len:I

    if-gtz v1, :cond_2

    .line 344
    :goto_2
    move-object/from16 v3, p0

    move-object v2, v15

    move/from16 v4, v16

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    goto :goto_1

    .line 354
    :cond_2
    const-string v1, "getGain"

    invoke-static {v12, v1}, Lcom/cyril/app/DawExport;->tryCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 355
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_3

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iput v1, v0, Lcom/cyril/app/DawExport$Seg;->gain:F

    .line 356
    :cond_3
    iput-wide v13, v0, Lcom/cyril/app/DawExport$Seg;->start:J

    .line 357
    iget-object v1, v7, Lcom/cyril/app/DawExport$TrackSpec;->segs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 358
    invoke-static {v8, v9, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 359
    iget v0, v0, Lcom/cyril/app/DawExport$Seg;->len:I

    int-to-long v0, v0

    add-long/2addr v13, v0

    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    .line 360
    move-object/from16 v3, p0

    move-object v2, v15

    move/from16 v4, v16

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    goto/16 :goto_1

    .line 361
    :cond_4
    move-object/from16 v17, v0

    move-object/from16 v18, v1

    move-object v15, v2

    move-object/from16 p0, v3

    move/from16 v16, v4

    iget-object v0, v7, Lcom/cyril/app/DawExport$TrackSpec;->segs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    cmp-long v0, v10, v8

    if-gtz v0, :cond_5

    move-object/from16 v0, p0

    move/from16 v4, v16

    goto :goto_5

    .line 362
    :cond_5
    const-string v0, "getName"

    invoke-static {v5, v0}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 363
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    move/from16 v4, v16

    goto :goto_4

    :cond_7
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8f68 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, v16

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    iput-object v0, v7, Lcom/cyril/app/DawExport$TrackSpec;->name:Ljava/lang/String;

    .line 364
    iput-wide v8, v7, Lcom/cyril/app/DawExport$TrackSpec;->start:J

    .line 365
    sub-long/2addr v10, v8

    iput-wide v10, v7, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    .line 366
    move-object/from16 v0, p0

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 367
    goto :goto_5

    .line 361
    :cond_8
    move-object/from16 v0, p0

    move/from16 v4, v16

    .line 337
    :goto_5
    move-object v3, v0

    move-object v2, v15

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    goto/16 :goto_0

    .line 368
    :cond_9
    move-object v0, v3

    return-object v0
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 471
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 473
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 474
    :cond_0
    return-void
.end method

.method private static copyProgress(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/Object;JFF)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 455
    const/high16 v0, 0x100000

    new-array v0, v0, [B

    .line 456
    const-wide/16 v1, 0x0

    const/4 v3, -0x1

    .line 458
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    .line 459
    const/4 v5, 0x0

    invoke-virtual {p1, v0, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 460
    int-to-long v4, v4

    add-long/2addr v1, v4

    .line 461
    const-wide/16 v4, 0x64

    mul-long/2addr v4, v1

    div-long/2addr v4, p3

    long-to-int v4, v4

    .line 462
    div-int/lit8 v5, v4, 0x5

    div-int/lit8 v6, v3, 0x5

    if-eq v5, v6, :cond_0

    .line 463
    nop

    .line 464
    sub-float v3, p6, p5

    long-to-float v5, v1

    long-to-float v6, p3

    div-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float/2addr v3, v5

    add-float/2addr v3, p5

    const/4 v5, 0x1

    invoke-static {p2, v5, v3}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    move v3, v4

    .line 466
    :cond_0
    goto :goto_0

    .line 467
    :cond_1
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 468
    return-void
.end method

.method public static exportCyl(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    .line 515
    invoke-static {p2}, Lcom/cyril/app/DawExport;->isCylFormat(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    instance-of p1, p1, Landroid/net/Uri;

    if-nez p1, :cond_0

    goto :goto_0

    .line 516
    :cond_0
    invoke-static {p0, p2}, Lcom/cyril/app/DawExport;->startDirect(Ljava/lang/Object;Ljava/lang/String;)V

    .line 517
    const/4 p0, 0x1

    return p0

    .line 515
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static exportCylDirect(Ljava/lang/Object;Landroid/content/Context;I)V
    .locals 8

    .line 66
    :try_start_0
    invoke-static {}, Lcom/cyril/app/DawExport;->projectRate()I

    move-result v3

    .line 67
    invoke-static {v3}, Lcom/cyril/app/DawExport;->collect(I)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    nop

    .line 72
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    const-string p1, "\u5de5\u7a0b\u662f\u7a7a\u7684\uff0c\u5148\u5bfc\u5165\u6216\u52a0\u8f68\u518d\u5bfc\u51fa"

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    return-void

    .line 76
    :cond_0
    invoke-static {v2}, Lcom/cyril/app/DawExport;->normalize(Ljava/util/List;)V

    .line 78
    const/4 v0, 0x1

    sput-boolean v0, Lcom/cyril/app/DawExport;->exporting:Z

    .line 79
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 80
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda3;

    move-object v0, v7

    move-object v1, p1

    move-object v4, p0

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Ljava/util/List;ILjava/lang/Object;I)V

    const-string p0, "cyl-export"

    invoke-direct {v6, v7, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 152
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 153
    return-void

    .line 68
    :catchall_0
    move-exception p1

    .line 69
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/cyril/app/DawExport;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    return-void
.end method

.method private static exportCyrDirect(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 4

    .line 161
    :try_start_0
    invoke-static {}, Lcom/cyril/app/DawExport;->projectRate()I

    move-result v0

    .line 162
    invoke-static {v0}, Lcom/cyril/app/DawExport;->collect(I)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    nop

    .line 167
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 168
    const-string p1, "\u5de5\u7a0b\u662f\u7a7a\u7684\uff0c\u5148\u5bfc\u5165\u6216\u52a0\u8f68\u518d\u5bfc\u51fa"

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 169
    return-void

    .line 171
    :cond_0
    invoke-static {v1}, Lcom/cyril/app/DawExport;->normalize(Ljava/util/List;)V

    .line 173
    const/4 v2, 0x1

    sput-boolean v2, Lcom/cyril/app/DawExport;->exporting:Z

    .line 174
    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 175
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;

    invoke-direct {v3, p1, v1, v0, p0}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/util/List;ILjava/lang/Object;)V

    const-string p0, "cyr-export"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 244
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 245
    return-void

    .line 163
    :catchall_0
    move-exception p1

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/cyril/app/DawExport;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    return-void
.end method

.method public static isCylFormat(Ljava/lang/String;)Z
    .locals 1

    .line 49
    const-string v0, "cyl"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cyl6"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cyr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$busy$7(Ljava/lang/Object;ZF)V
    .locals 3

    .line 536
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setImporting"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 537
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "setImportProgress"

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 539
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 540
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 541
    return-void
.end method

.method static synthetic lambda$exportCylDirect$0(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;IJZLjava/lang/String;)V
    .locals 2

    .line 146
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cyril/app/DawExport;->exporting:Z

    .line 147
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 148
    if-eqz p1, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5bfc\u51fa CYL \u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 149
    :cond_0
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 150
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    long-to-double p4, p4

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    div-double/2addr p4, v0

    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p4

    if-eqz p6, :cond_1

    const-string p5, "\uff08\u5355\u7ebf\u7a0b\u4fdd\u5e95\uff09"

    goto :goto_0

    :cond_1
    const-string p5, ""

    :goto_0
    filled-new-array {p2, p3, p4, p5, p7}, [Ljava/lang/Object;

    move-result-object p2

    .line 149
    const-string p3, "\u2714 \u5df2\u5bfc\u51fa .cyl\uff1a%d \u8f68 \u00b7 p%d \u00b7 %.1f MB \u00b7 MD5 \u6821\u9a8c\u901a\u8fc7%s\n%s"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    :goto_1
    return-void
.end method

.method static synthetic lambda$exportCylDirect$1(Landroid/content/Context;Ljava/util/List;ILjava/lang/Object;I)V

    invoke-static {}, Lcom/cyril/app/CyrPerm;->refreshLibrary()V
    .locals 25

    .line 81
    move-object/from16 v2, p3

    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "export-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".cyl"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 83
    nop

    .line 84
    nop

    .line 85
    nop

    .line 86
    nop

    .line 87
    nop

    .line 89
    :try_start_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 90
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v9

    new-array v15, v9, [Ljava/lang/String;

    .line 91
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v9

    new-array v14, v9, [J

    .line 92
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v9

    new-array v13, v9, [J

    .line 93
    const/4 v9, 0x0

    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    if-ge v9, v10, :cond_0

    .line 94
    move-object/from16 v12, p1

    :try_start_1
    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cyril/app/DawExport$TrackSpec;

    .line 95
    new-instance v11, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ex-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move/from16 v16, v9

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "-"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move/from16 v8, v16

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, ".wav"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v11, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    move/from16 v5, p2

    invoke-static {v11, v10, v5}, Lcom/cyril/app/DawExport;->writeWav(Ljava/io/File;Lcom/cyril/app/DawExport$TrackSpec;I)V

    .line 98
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v8

    .line 99
    iget-object v6, v10, Lcom/cyril/app/DawExport$TrackSpec;->name:Ljava/lang/String;

    aput-object v6, v15, v8

    .line 100
    move/from16 v16, v8

    iget-wide v7, v10, Lcom/cyril/app/DawExport$TrackSpec;->start:J

    aput-wide v7, v14, v16

    .line 101
    iget-wide v7, v10, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    aput-wide v7, v13, v16
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 93
    add-int/lit8 v9, v16, 0x1

    goto :goto_0

    .line 135
    :catchall_0
    move-exception v0

    const/4 v4, 0x0

    :goto_1
    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    goto/16 :goto_7

    .line 103
    :cond_0
    move-object/from16 v12, p1

    move/from16 v5, p2

    const v7, 0x3ca3d70a    # 0.02f

    const/4 v8, 0x1

    :try_start_2
    invoke-static {v2, v8, v7}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 105
    invoke-static/range {p3 .. p3}, Lcom/cyril/app/DawExport;->progressPoller(Ljava/lang/Object;)Ljava/lang/Thread;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 106
    :try_start_3
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v16, 0x10

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v10, v0

    move-object v11, v15

    move-object v12, v14

    move-object/from16 v22, v13

    move-object/from16 v23, v14

    move/from16 v14, p2

    move-object/from16 v24, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, p4

    invoke-static/range {v9 .. v21}, Lcom/cyril/codec/CylCodec;->nativeEncode(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[J[JIIII[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[F)I

    move-result v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 108
    if-eqz v7, :cond_1

    :try_start_4
    invoke-virtual {v7}, Ljava/lang/Thread;->interrupt()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v7, 0x0

    goto :goto_2

    .line 135
    :catchall_1
    move-exception v0

    move-object v4, v7

    goto :goto_1

    .line 109
    :cond_1
    :goto_2
    const-string v15, ")\uff1a"

    const-string v14, "\u7f16\u7801\u5931\u8d25("

    if-nez v9, :cond_a

    .line 111
    const v13, 0x3f6b851f    # 0.92f

    :try_start_5
    invoke-static {v2, v8, v13}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 112
    const-string v9, "\u7f16\u7801\u5b8c\u6210\uff0c\u6b63\u5728\u6821\u9a8c\u6587\u4ef6\u2026"

    invoke-static {v2, v9}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    const v12, 0x3f747ae1    # 0.955f

    invoke-static {v2, v13, v12}, Lcom/cyril/app/DawExport;->verifyPoller(Ljava/lang/Object;FF)Ljava/lang/Thread;

    move-result-object v9

    .line 114
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/cyril/codec/CylCodec;->nativeVerify(Ljava/lang/String;)I

    move-result v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 115
    if-eqz v9, :cond_2

    :try_start_6
    invoke-virtual {v9}, Ljava/lang/Thread;->interrupt()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 116
    :cond_2
    if-eqz v10, :cond_6

    .line 118
    :try_start_7
    invoke-static {v8}, Lcom/cyril/codec/CylCodec;->nativeSetThreads(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 119
    nop

    .line 120
    :try_start_8
    invoke-static/range {p3 .. p3}, Lcom/cyril/app/DawExport;->progressPoller(Ljava/lang/Object;)Ljava/lang/Thread;

    move-result-object v7

    .line 121
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v16, 0x10

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v10, v0

    move-object/from16 v11, v24

    move v0, v12

    move-object/from16 v12, v23

    move v6, v13

    move-object/from16 v13, v22

    move-object v8, v14

    move/from16 v14, p2

    move-object v5, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, p4

    invoke-static/range {v9 .. v21}, Lcom/cyril/codec/CylCodec;->nativeEncode(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[J[JIIII[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[F)I

    move-result v9

    .line 123
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/Thread;->interrupt()V

    const/4 v7, 0x0

    .line 124
    :cond_3
    const/4 v11, 0x0

    invoke-static {v11}, Lcom/cyril/codec/CylCodec;->nativeSetThreads(I)V

    .line 125
    if-nez v9, :cond_5

    .line 126
    invoke-static {v2, v6, v0}, Lcom/cyril/app/DawExport;->verifyPoller(Ljava/lang/Object;FF)Ljava/lang/Thread;

    move-result-object v0

    .line 127
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/cyril/codec/CylCodec;->nativeVerify(Ljava/lang/String;)I

    move-result v10

    .line 128
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 130
    :cond_4
    const/4 v8, 0x1

    goto :goto_3

    .line 125
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/cyril/codec/CylCodec;->lastError()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 135
    :catchall_2
    move-exception v0

    move-object v4, v7

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    goto/16 :goto_7

    .line 116
    :cond_6
    const/4 v11, 0x0

    move v8, v11

    .line 130
    :goto_3
    if-nez v10, :cond_9

    .line 131
    const v0, 0x3f75c28f    # 0.96f

    const/4 v5, 0x1

    :try_start_9
    invoke-static {v2, v5, v0}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 132
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 133
    :try_start_a
    const-string v0, "\u6821\u9a8c\u901a\u8fc7\uff0c\u6b63\u5728\u5199\u5165\u4e0b\u8f7d\u76ee\u5f55\u2026"

    invoke-static {v2, v0}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/cyril/app/DawExport;->stamp()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v4, p0

    invoke-static {v4, v1, v0, v2}, Lcom/cyril/app/DawExport;->saveToDownloads(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 138
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Ljava/lang/Thread;->interrupt()V

    .line 139
    :cond_7
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto :goto_4

    .line 140
    :cond_8
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 141
    move-object v9, v0

    move-wide v6, v5

    const/4 v3, 0x0

    goto/16 :goto_9

    .line 135
    :catchall_3
    move-exception v0

    move-object v4, v7

    move-wide v6, v5

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object v4, v7

    goto :goto_6

    .line 130
    :cond_9
    :try_start_b
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6821\u9a8c\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/cyril/codec/CylCodec;->lastError()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 109
    :cond_a
    move-object v8, v14

    move-object v5, v15

    const/4 v11, 0x0

    :try_start_c
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/cyril/codec/CylCodec;->lastError()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 135
    :catchall_5
    move-exception v0

    goto :goto_5

    :catchall_6
    move-exception v0

    const/4 v11, 0x0

    :goto_5
    move-object v4, v7

    move v8, v11

    goto :goto_6

    :catchall_7
    move-exception v0

    const/4 v11, 0x0

    move v8, v11

    const/4 v4, 0x0

    :goto_6
    const-wide/16 v6, 0x0

    .line 136
    :goto_7
    :try_start_d
    invoke-static {v0}, Lcom/cyril/app/DawExport;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 138
    if-eqz v4, :cond_b

    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V

    .line 139
    :cond_b
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto :goto_8

    .line 140
    :cond_c
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 141
    move-object v3, v0

    const/4 v9, 0x0

    .line 142
    :goto_9
    nop

    .line 143
    nop

    .line 144
    nop

    .line 145
    sget-object v0, Lcom/cyril/app/DawExport;->UI:Landroid/os/Handler;

    new-instance v10, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda1;

    move-object v1, v10

    move-object/from16 v2, p3

    move-object/from16 v4, p1

    move/from16 v5, p4

    invoke-direct/range {v1 .. v9}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;IJZLjava/lang/String;)V

    invoke-virtual {v0, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 152
    return-void

    .line 138
    :catchall_8
    move-exception v0

    move-object v2, v0

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V

    .line 139
    :cond_d
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_a

    .line 140
    :cond_e
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 141
    throw v2
.end method

.method static synthetic lambda$exportCyrDirect$2([ILjava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 197
    const/4 p2, 0x0

    aget v0, p0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    aput v0, p0, p2

    .line 198
    aget p0, p0, p2

    int-to-float p0, p0

    const p2, 0x3c23d70a    # 0.01f

    mul-float/2addr p0, p2

    const p2, 0x3dcccccd    # 0.1f

    add-float/2addr p0, p2

    const p2, 0x3f733333    # 0.95f

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, v1, p0}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 199
    return-void
.end method

.method static synthetic lambda$exportCyrDirect$3(Ljava/lang/Object;Ljava/lang/String;JLjava/lang/String;)V
    .locals 2

    .line 238
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cyril/app/DawExport;->exporting:Z

    .line 239
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 240
    if-eqz p1, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5bfc\u51fa CYR \u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 241
    :cond_0
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p2, p2

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    div-double/2addr p2, v0

    .line 242
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    filled-new-array {p2, p4}, [Ljava/lang/Object;

    move-result-object p2

    .line 241
    const-string p3, "\u2714 \u5df2\u5bfc\u51fa .cyr\uff1a\u795e\u7ecf\u6863 24 kHz \u7acb\u4f53\u58f0 \u00b7 %.1f MB\n%s"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->toast(Ljava/lang/Object;Ljava/lang/String;)V

    .line 243
    :goto_0
    return-void
.end method

.method static synthetic lambda$exportCyrDirect$4(Landroid/content/Context;Ljava/util/List;ILjava/lang/Object;)V

    invoke-static {}, Lcom/cyril/app/CyrPerm;->refreshLibrary()V
    .locals 16

    .line 176
    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    new-instance v3, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "export-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".cyr"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
    nop

    .line 178
    nop

    .line 180
    nop

    .line 181
    nop

    .line 182
    const/4 v4, 0x0

    :try_start_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v9, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cyril/app/DawExport$TrackSpec;

    iget-wide v12, v11, Lcom/cyril/app/DawExport$TrackSpec;->start:J

    iget-wide v14, v11, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    add-long/2addr v12, v14

    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    goto :goto_0

    .line 183
    :cond_0
    const-wide/16 v11, 0x5dc0

    mul-long/2addr v9, v11

    int-to-long v11, v1

    div-long/2addr v9, v11

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    long-to-int v5, v9

    .line 184
    new-array v9, v5, [F

    new-array v10, v5, [F

    .line 185
    const v11, 0x3ca3d70a    # 0.02f

    const/4 v12, 0x1

    invoke-static {v2, v12, v11}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 186
    const/16 v11, 0x5dc0

    move-object/from16 v13, p1

    invoke-static {v9, v10, v13, v1, v11}, Lcom/cyril/app/DawExport;->mix([F[FLjava/util/List;II)V

    .line 187
    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v2, v12, v1}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 189
    invoke-static {v9}, Lcom/cyril/codec/NeuralCodec;->gainFor([F)F

    move-result v1

    invoke-static {v10}, Lcom/cyril/codec/NeuralCodec;->gainFor([F)F

    move-result v13

    invoke-static {v1, v13}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 190
    const/4 v13, 0x0

    move v14, v13

    :goto_1
    if-ge v14, v5, :cond_1

    aget v15, v9, v14

    mul-float/2addr v15, v1

    aput v15, v9, v14

    aget v15, v10, v14

    mul-float/2addr v15, v1

    aput v15, v10, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 192
    :cond_1
    new-instance v14, Lcom/cyril/codec/NeuralCodec;

    invoke-direct {v14, v0}, Lcom/cyril/codec/NeuralCodec;-><init>(Landroid/content/Context;)V

    .line 193
    invoke-virtual {v14}, Lcom/cyril/codec/NeuralCodec;->isLoaded()Z

    move-result v15

    if-nez v15, :cond_2

    invoke-virtual {v14, v4}, Lcom/cyril/codec/NeuralCodec;->load(Lcom/cyril/codec/NeuralCodec$Progress;)V

    .line 194
    :cond_2
    nop

    .line 195
    filled-new-array {v13}, [I

    move-result-object v15

    .line 196
    new-instance v7, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda6;

    invoke-direct {v7, v15, v2}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda6;-><init>([ILjava/lang/Object;)V

    .line 201
    invoke-virtual {v14, v9, v7}, Lcom/cyril/codec/NeuralCodec;->encode([FLcom/cyril/codec/NeuralCodec$Progress;)[[I

    move-result-object v8

    .line 202
    invoke-virtual {v14, v10, v7}, Lcom/cyril/codec/NeuralCodec;->encode([FLcom/cyril/codec/NeuralCodec$Progress;)[[I

    move-result-object v7

    .line 203
    aget-object v9, v8, v13

    array-length v9, v9

    .line 204
    array-length v10, v8

    const/16 v14, 0x20

    invoke-static {v14, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 205
    mul-int v14, v10, v9

    new-array v15, v14, [I

    .line 206
    new-array v14, v14, [I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 207
    move v4, v13

    :goto_2
    if-ge v4, v10, :cond_3

    .line 208
    :try_start_1
    aget-object v12, v8, v4

    mul-int v11, v4, v9

    invoke-static {v12, v13, v15, v11, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 209
    aget-object v12, v7, v4

    invoke-static {v12, v13, v14, v11, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 207
    add-int/lit8 v4, v4, 0x1

    const/16 v11, 0x5dc0

    const/4 v12, 0x1

    goto :goto_2

    .line 212
    :cond_3
    new-instance v4, Lcom/cyril/codec/NeuralContainer$Header;

    invoke-direct {v4}, Lcom/cyril/codec/NeuralContainer$Header;-><init>()V

    .line 213
    iput v13, v4, Lcom/cyril/codec/NeuralContainer$Header;->preset:I

    .line 214
    const/16 v7, 0x5dc0

    iput v7, v4, Lcom/cyril/codec/NeuralContainer$Header;->sampleRate:I

    .line 215
    const/4 v7, 0x2

    iput v7, v4, Lcom/cyril/codec/NeuralContainer$Header;->channels:I

    .line 216
    const/16 v7, 0x140

    iput v7, v4, Lcom/cyril/codec/NeuralContainer$Header;->hop:I

    .line 217
    iput v10, v4, Lcom/cyril/codec/NeuralContainer$Header;->codebooks:I

    .line 218
    const/16 v7, 0x400

    iput v7, v4, Lcom/cyril/codec/NeuralContainer$Header;->codebookSize:I

    .line 219
    iput v9, v4, Lcom/cyril/codec/NeuralContainer$Header;->frameCount:I

    .line 220
    iput v5, v4, Lcom/cyril/codec/NeuralContainer$Header;->pcmSamples:I

    .line 221
    const/4 v5, 0x1

    iput v5, v4, Lcom/cyril/codec/NeuralContainer$Header;->modelId:I

    .line 222
    iput v1, v4, Lcom/cyril/codec/NeuralContainer$Header;->gain:F

    .line 223
    iput-boolean v13, v4, Lcom/cyril/codec/NeuralContainer$Header;->gated:Z

    .line 224
    const v1, 0x3f6b851f    # 0.92f

    invoke-static {v2, v5, v1}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 225
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    :try_start_2
    invoke-static {v4, v15, v14, v5, v1}, Lcom/cyril/codec/NeuralContainer;->write(Lcom/cyril/codec/NeuralContainer$Header;[I[I[BF)[B

    move-result-object v1

    .line 226
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    invoke-virtual {v4, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 227
    const v1, 0x3f75c28f    # 0.96f

    const/4 v4, 0x1

    invoke-static {v2, v4, v1}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 228
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 229
    :try_start_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/cyril/app/DawExport;->stamp()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v3, v1, v2}, Lcom/cyril/app/DawExport;->saveToDownloads(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 233
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 234
    move-object v6, v0

    move-wide v3, v7

    goto :goto_6

    .line 230
    :catchall_0
    move-exception v0

    goto :goto_5

    .line 226
    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_6
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v4, v0

    :try_start_7
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 230
    :catchall_3
    move-exception v0

    goto :goto_4

    :catchall_4
    move-exception v0

    const/4 v5, 0x0

    goto :goto_4

    :catchall_5
    move-exception v0

    move-object v5, v4

    :goto_4
    const-wide/16 v7, 0x0

    .line 231
    :goto_5
    :try_start_8
    invoke-static {v0}, Lcom/cyril/app/DawExport;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 233
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 234
    move-object v6, v5

    move-wide v3, v7

    move-object v5, v0

    .line 235
    :goto_6
    nop

    .line 236
    nop

    .line 237
    sget-object v7, Lcom/cyril/app/DawExport;->UI:Landroid/os/Handler;

    new-instance v8, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda7;

    move-object v0, v8

    move-object/from16 v1, p3

    move-object v2, v5

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Object;Ljava/lang/String;JLjava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 244
    return-void

    .line 233
    :catchall_6
    move-exception v0

    move-object v1, v0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 234
    throw v1
.end method

.method static synthetic lambda$progressPoller$6(Ljava/lang/Object;)V
    .locals 7

    .line 498
    const/high16 v0, -0x40800000    # -1.0f

    .line 499
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_1

    .line 500
    invoke-static {}, Lcom/cyril/codec/CylCodec;->nativeEncodeProgress()[J

    move-result-object v1

    .line 501
    if-eqz v1, :cond_0

    array-length v2, v1

    const/4 v3, 0x2

    if-lt v2, v3, :cond_0

    const/4 v2, 0x1

    aget-wide v3, v1, v2

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 502
    const/4 v3, 0x0

    aget-wide v3, v1, v3

    long-to-float v3, v3

    aget-wide v4, v1, v2

    long-to-float v1, v4

    div-float/2addr v3, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v3, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v3

    const v3, 0x3ca3d70a    # 0.02f

    add-float/2addr v1, v3

    .line 503
    sub-float v3, v1, v0

    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    invoke-static {p0, v2, v1}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    move v0, v1

    .line 505
    :cond_0
    const-wide/16 v1, 0xfa

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 506
    goto :goto_0

    .line 505
    :catch_0
    move-exception p0

    return-void

    .line 507
    :cond_1
    return-void
.end method

.method static synthetic lambda$verifyPoller$5(FFLjava/lang/Object;)V
    .locals 6

    .line 482
    nop

    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    .line 483
    invoke-static {}, Lcom/cyril/codec/CylCodec;->nativeVerifyProgress()[J

    move-result-object v0

    .line 484
    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    const/4 v1, 0x1

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 485
    sub-float v2, p1, p0

    const/4 v3, 0x0

    aget-wide v3, v0, v3

    long-to-float v3, v3

    aget-wide v4, v0, v1

    long-to-float v0, v4

    div-float/2addr v3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v2, v0

    add-float/2addr v2, p0

    .line 486
    invoke-static {p2, v1, v2}, Lcom/cyril/app/DawExport;->busy(Ljava/lang/Object;ZF)V

    .line 488
    :cond_0
    const-wide/16 v0, 0xc8

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 489
    goto :goto_0

    .line 488
    :catch_0
    move-exception p0

    return-void

    .line 490
    :cond_1
    return-void
.end method

.method private static le32([BII)V
    .locals 2

    .line 421
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 422
    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 423
    return-void
.end method

.method private static le32([BILjava/lang/String;)V
    .locals 3

    .line 417
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int v1, p1, v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 418
    :cond_0
    return-void
.end method

.method private static mix([F[FLjava/util/List;II)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[F",
            "Ljava/util/List<",
            "Lcom/cyril/app/DawExport$TrackSpec;",
            ">;II)V"
        }
    .end annotation

    .line 249
    move-object/from16 v0, p0

    array-length v1, v0

    .line 250
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cyril/app/DawExport$TrackSpec;

    .line 251
    iget-wide v4, v3, Lcom/cyril/app/DawExport$TrackSpec;->start:J

    long-to-double v4, v4

    move/from16 v6, p4

    int-to-double v7, v6

    mul-double/2addr v4, v7

    move/from16 v9, p3

    int-to-double v10, v9

    div-double/2addr v4, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    .line 252
    const/4 v12, 0x0

    long-to-int v4, v4

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_1
    if-ge v4, v1, :cond_3

    .line 253
    int-to-double v12, v4

    mul-double/2addr v12, v10

    div-double/2addr v12, v7

    iget-wide v14, v3, Lcom/cyril/app/DawExport$TrackSpec;->start:J

    long-to-double v14, v14

    sub-double/2addr v12, v14

    .line 254
    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-long v14, v14

    .line 255
    const-wide/16 v16, 0x0

    cmp-long v5, v14, v16

    if-gez v5, :cond_0

    move v15, v1

    move-object/from16 p2, v2

    goto :goto_3

    .line 256
    :cond_0
    move v5, v1

    move-object/from16 p2, v2

    iget-wide v1, v3, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    cmp-long v1, v14, v1

    if-ltz v1, :cond_1

    move v15, v5

    goto :goto_4

    .line 257
    :cond_1
    long-to-int v1, v14

    .line 258
    int-to-double v14, v1

    sub-double/2addr v12, v14

    double-to-float v2, v12

    .line 260
    add-int/lit8 v12, v1, 0x1

    int-to-long v13, v12

    move v15, v5

    iget-wide v5, v3, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    cmp-long v5, v13, v5

    if-gez v5, :cond_2

    .line 261
    invoke-virtual {v3, v1}, Lcom/cyril/app/DawExport$TrackSpec;->sampleL(I)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v6, v2

    mul-float/2addr v5, v6

    invoke-virtual {v3, v12}, Lcom/cyril/app/DawExport$TrackSpec;->sampleL(I)F

    move-result v13

    mul-float/2addr v13, v2

    add-float/2addr v5, v13

    .line 262
    invoke-virtual {v3, v1}, Lcom/cyril/app/DawExport$TrackSpec;->sampleR(I)F

    move-result v1

    mul-float/2addr v1, v6

    invoke-virtual {v3, v12}, Lcom/cyril/app/DawExport$TrackSpec;->sampleR(I)F

    move-result v6

    mul-float/2addr v6, v2

    add-float/2addr v1, v6

    goto :goto_2

    .line 264
    :cond_2
    invoke-virtual {v3, v1}, Lcom/cyril/app/DawExport$TrackSpec;->sampleL(I)F

    move-result v5

    .line 265
    invoke-virtual {v3, v1}, Lcom/cyril/app/DawExport$TrackSpec;->sampleR(I)F

    move-result v1

    .line 267
    :goto_2
    aget v2, v0, v4

    add-float/2addr v2, v5

    aput v2, v0, v4

    .line 268
    aget v2, p1, v4

    add-float/2addr v2, v1

    aput v2, p1, v4

    .line 252
    :goto_3
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, p2

    move/from16 v6, p4

    move v1, v15

    goto :goto_1

    :cond_3
    move v15, v1

    move-object/from16 p2, v2

    .line 270
    :goto_4
    move-object/from16 v2, p2

    move v1, v15

    goto/16 :goto_0

    .line 271
    :cond_4
    return-void
.end method

.method private static msg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 553
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 554
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private static normalize(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/cyril/app/DawExport$TrackSpec;",
            ">;)V"
        }
    .end annotation

    .line 310
    nop

    .line 311
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cyril/app/DawExport$TrackSpec;

    iget-wide v4, v3, Lcom/cyril/app/DawExport$TrackSpec;->start:J

    iget-wide v6, v3, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    add-long/2addr v4, v6

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_0

    .line 312
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cyril/app/DawExport$TrackSpec;

    .line 313
    iget-wide v3, v0, Lcom/cyril/app/DawExport$TrackSpec;->start:J

    iput-wide v3, v0, Lcom/cyril/app/DawExport$TrackSpec;->base:J

    .line 314
    # 4.0.19: 不再把每条轨延长到工程总长；保留 collect() 算出的真实结束点，
    # 否则 CYL 元数据里所有轨道的 length 都会变成“到工程末尾”，读回时丢失起止时间。
    .line 315
    goto :goto_1

    .line 316
    :cond_1
    return-void
.end method

.method private static progressPoller(Ljava/lang/Object;)Ljava/lang/Thread;
    .locals 2

    .line 497
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Object;)V

    const-string p0, "cyl-progress"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 508
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 509
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 510
    return-object v0
.end method

.method private static project()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 324
    const-string v0, "com.multitrack.app.model.Project"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "INSTANCE"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static projectRate()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 319
    invoke-static {}, Lcom/cyril/app/DawExport;->project()Ljava/lang/Object;

    move-result-object v0

    .line 320
    const-string v1, "getSampleRate"

    invoke-static {v0, v1}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private static saveToDownloads(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    const-wide/16 v0, 0x1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 429
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_4

    .line 430
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 431
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    const-string v1, "mime_type"

    const-string v2, "application/octet-stream"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    const-string v1, "relative_path"

    const-string v2, "Download/CyrilMusic"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 435
    sget-object v1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    .line 436
    if-eqz v0, :cond_3

    .line 437
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 438
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 439
    if-eqz p0, :cond_1

    .line 440
    const v9, 0x3f75c28f    # 0.96f

    const v10, 0x3f7eb852    # 0.995f

    move-object v4, v1

    move-object v5, p0

    move-object v6, p3

    :try_start_1
    invoke-static/range {v4 .. v10}, Lcom/cyril/app/DawExport;->copyProgress(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/Object;JFF)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 441
    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 442
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u4e0b\u8f7d/CyrilMusic/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 437
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 439
    :cond_1
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u5199\u5165\u5931\u8d25"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 437
    :goto_0
    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    .line 436
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u65e0\u6cd5\u5728\u4e0b\u8f7d\u76ee\u5f55\u5efa\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 444
    :cond_4
    new-instance p0, Ljava/io/File;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "CyrilMusic"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 446
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 447
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 448
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_7
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 449
    const v9, 0x3f75c28f    # 0.96f

    const v10, 0x3f7eb852    # 0.995f

    move-object v4, p0

    move-object v5, p1

    move-object v6, p3

    :try_start_8
    invoke-static/range {v4 .. v10}, Lcom/cyril/app/DawExport;->copyProgress(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/Object;JFF)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 450
    :try_start_9
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 451
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 448
    :catchall_4
    move-exception p2

    :try_start_a
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception p1

    :try_start_b
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :catchall_6
    move-exception p1

    :try_start_c
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    goto :goto_4

    :catchall_7
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
.end method

.method private static stamp()Ljava/lang/String;
    .locals 4

    .line 477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CyrilMusic-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd-HHmmss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static startDirect(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 54
    invoke-static {}, Lcom/cyril/app/AppCtxProvider;->app()Landroid/content/Context;

    move-result-object v0

    .line 55
    if-nez v0, :cond_0

    return-void

    .line 56
    :cond_0
    const-string v1, "cyr"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, v0}, Lcom/cyril/app/DawExport;->exportCyrDirect(Ljava/lang/Object;Landroid/content/Context;)V

    goto :goto_1

    .line 57
    :cond_1
    const-string v1, "cyl6"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x6

    goto :goto_0

    :cond_2
    const/4 p1, 0x4

    :goto_0
    invoke-static {p0, v0, p1}, Lcom/cyril/app/DawExport;->exportCylDirect(Ljava/lang/Object;Landroid/content/Context;I)V

    .line 58
    :goto_1
    return-void
.end method

.method public static statusPrefix()Ljava/lang/String;
    .locals 1

    .line 44
    sget-boolean v0, Lcom/cyril/app/DawExport;->exporting:Z

    if-eqz v0, :cond_0

    const-string v0, "\u5bfc\u51fa\u4e2d "

    goto :goto_0

    :cond_0
    const-string v0, "\u5bfc\u5165\u4e2d "

    :goto_0
    return-object v0
.end method

.method private static toast(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    .line 545
    if-nez p0, :cond_0

    return-void

    .line 547
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "showToast"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 548
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 549
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 550
    return-void
.end method

.method private static tryCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 529
    :try_start_0
    invoke-static {p0, p1}, Lcom/cyril/app/DawExport;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static verifyPoller(Ljava/lang/Object;FF)Ljava/lang/Thread;
    .locals 2

    .line 481
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p2, p0}, Lcom/cyril/app/DawExport$$ExternalSyntheticLambda2;-><init>(FFLjava/lang/Object;)V

    const-string p0, "cyl-verify"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 491
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 492
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 493
    return-object v0
.end method

.method private static writeWav(Ljava/io/File;Lcom/cyril/app/DawExport$TrackSpec;I)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 372
    move-object/from16 v0, p1

    move/from16 v1, p2

    iget-wide v2, v0, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    const-wide/16 v4, 0x2

    mul-long/2addr v2, v4

    mul-long/2addr v2, v4

    .line 373
    new-instance v4, Ljava/io/FileOutputStream;

    move-object/from16 v5, p0

    invoke-direct {v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 374
    const/16 v5, 0x2c

    :try_start_0
    new-array v5, v5, [B

    .line 375
    const-string v6, "RIFF"

    const/4 v7, 0x0

    invoke-static {v5, v7, v6}, Lcom/cyril/app/DawExport;->le32([BILjava/lang/String;)V

    const-wide/16 v8, 0x24

    add-long/2addr v8, v2

    long-to-int v6, v8

    const/4 v8, 0x4

    invoke-static {v5, v8, v6}, Lcom/cyril/app/DawExport;->le32([BII)V

    const-string v6, "WAVE"

    const/16 v9, 0x8

    invoke-static {v5, v9, v6}, Lcom/cyril/app/DawExport;->le32([BILjava/lang/String;)V

    .line 376
    const-string v6, "fmt "

    const/16 v10, 0xc

    invoke-static {v5, v10, v6}, Lcom/cyril/app/DawExport;->le32([BILjava/lang/String;)V

    const/16 v6, 0x10

    invoke-static {v5, v6, v6}, Lcom/cyril/app/DawExport;->le32([BII)V

    const/16 v10, 0x14

    const/4 v11, 0x1

    aput-byte v11, v5, v10

    const/16 v10, 0x15

    aput-byte v7, v5, v10

    .line 377
    const/16 v10, 0x16

    const/4 v11, 0x2

    aput-byte v11, v5, v10

    const/16 v10, 0x17

    aput-byte v7, v5, v10

    const/16 v10, 0x18

    invoke-static {v5, v10, v1}, Lcom/cyril/app/DawExport;->le32([BII)V

    const/16 v10, 0x1c

    mul-int/2addr v1, v8

    invoke-static {v5, v10, v1}, Lcom/cyril/app/DawExport;->le32([BII)V

    .line 378
    const/16 v1, 0x20

    aput-byte v8, v5, v1

    const/16 v1, 0x21

    aput-byte v7, v5, v1

    const/16 v1, 0x22

    aput-byte v6, v5, v1

    const/16 v1, 0x23

    aput-byte v7, v5, v1

    .line 379
    const-string v1, "data"

    const/16 v6, 0x24

    invoke-static {v5, v6, v1}, Lcom/cyril/app/DawExport;->le32([BILjava/lang/String;)V

    const/16 v1, 0x28

    long-to-int v2, v2

    invoke-static {v5, v1, v2}, Lcom/cyril/app/DawExport;->le32([BII)V

    .line 380
    invoke-virtual {v4, v5}, Ljava/io/FileOutputStream;->write([B)V

    .line 383
    const/16 v1, 0x4000

    new-array v1, v1, [S

    .line 384
    iget-wide v2, v0, Lcom/cyril/app/DawExport$TrackSpec;->frames:J

    .line 385
    const-wide/16 v5, 0x0

    :goto_0
    cmp-long v8, v5, v2

    if-gez v8, :cond_3

    .line 386
    sub-long v12, v2, v5

    const-wide/16 v14, 0x2000

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v8, v12

    .line 387
    mul-int/lit8 v10, v8, 0x2

    invoke-static {v1, v7, v10, v7}, Ljava/util/Arrays;->fill([SIIS)V

    .line 388
    iget-object v12, v0, Lcom/cyril/app/DawExport$TrackSpec;->segs:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cyril/app/DawExport$Seg;

    .line 389
    iget-wide v14, v13, Lcom/cyril/app/DawExport$Seg;->start:J

    move/from16 p2, v10

    iget-wide v9, v0, Lcom/cyril/app/DawExport$TrackSpec;->base:J

    sub-long/2addr v14, v9

    .line 390
    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 391
    move-object/from16 v16, v12

    int-to-long v11, v8

    add-long/2addr v11, v5

    iget v7, v13, Lcom/cyril/app/DawExport$Seg;->len:I

    move-wide/from16 v17, v2

    int-to-long v2, v7

    add-long/2addr v2, v14

    invoke-static {v11, v12, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 392
    nop

    :goto_2
    cmp-long v7, v9, v2

    if-gez v7, :cond_0

    .line 393
    sub-long v11, v9, v5

    long-to-int v7, v11

    .line 394
    sub-long v11, v9, v14

    long-to-int v11, v11

    .line 395
    iget-object v12, v13, Lcom/cyril/app/DawExport$Seg;->l:[F

    aget v12, v12, v11

    iget v0, v13, Lcom/cyril/app/DawExport$Seg;->gain:F

    mul-float/2addr v12, v0

    iget-object v0, v13, Lcom/cyril/app/DawExport$Seg;->r:[F

    aget v0, v0, v11

    iget v11, v13, Lcom/cyril/app/DawExport$Seg;->gain:F

    mul-float/2addr v0, v11

    .line 396
    const/4 v11, 0x2

    mul-int/2addr v7, v11

    invoke-static {v12}, Lcom/cyril/app/DawExport;->clip16(F)S

    move-result v12

    aput-short v12, v1, v7

    .line 397
    add-int/lit8 v7, v7, 0x1

    invoke-static {v0}, Lcom/cyril/app/DawExport;->clip16(F)S

    move-result v0

    aput-short v0, v1, v7

    .line 392
    const-wide/16 v19, 0x1

    add-long v9, v9, v19

    move-object/from16 v0, p1

    goto :goto_2

    .line 399
    :cond_0
    const/4 v11, 0x2

    move-object/from16 v0, p1

    move/from16 v10, p2

    move-object/from16 v12, v16

    move-wide/from16 v2, v17

    const/4 v7, 0x0

    const/16 v9, 0x8

    const-wide/16 v14, 0x2000

    goto :goto_1

    .line 400
    :cond_1
    move-wide/from16 v17, v2

    move/from16 p2, v10

    mul-int/lit8 v8, v8, 0x4

    new-array v0, v8, [B

    .line 401
    const/4 v2, 0x0

    :goto_3
    move/from16 v8, p2

    if-ge v2, v8, :cond_2

    .line 402
    mul-int/lit8 v3, v2, 0x2

    aget-short v7, v1, v2

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v0, v3

    .line 403
    add-int/lit8 v3, v3, 0x1

    aget-short v7, v1, v2

    const/16 v9, 0x8

    shr-int/2addr v7, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v0, v3

    .line 401
    add-int/lit8 v2, v2, 0x1

    move/from16 p2, v8

    goto :goto_3

    .line 405
    :cond_2
    const/16 v9, 0x8

    invoke-virtual {v4, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    const-wide/16 v2, 0x2000

    add-long/2addr v5, v2

    move-object/from16 v0, p1

    move-wide/from16 v2, v17

    const/4 v7, 0x0

    goto/16 :goto_0

    .line 407
    :cond_3
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 408
    return-void

    .line 373
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_1
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
.end method
