.class public final Lcom/cyril/codec/NeuralCodec;
.super Ljava/lang/Object;
.source "NeuralCodec.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyril/codec/NeuralCodec$Progress;
    }
.end annotation


# static fields
.field public static final BINS:I = 0x400

.field public static final FRAMES_PER_WIN:I = 0x2ee

.field public static final HOP:I = 0x140

.field public static final NQ:I = 0x20

.field private static final OVERLAP:I = 0x2580

.field private static final PAD_CODE:I = 0x8000

.field public static final SR:I = 0x5dc0

.field private static final STEP:I = 0x38400

.field public static final TARGET_RMS:F = 0.1f

.field public static final WIN:I = 0x3a980


# instance fields
.field private final app:Landroid/content/Context;

.field private dec:Lai/onnxruntime/OrtSession;

.field private enc:Lai/onnxruntime/OrtSession;

.field private env:Lai/onnxruntime/OrtEnvironment;

.field private executor:Ljava/lang/String;

.field private lastSilentWindows:I

.field private loaded:Z

.field private par:I

.field private silentCount:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const-string v0, "CPU"

    iput-object v0, p0, Lcom/cyril/codec/NeuralCodec;->executor:Ljava/lang/String;

    .line 58
    const/4 v0, 0x1

    iput v0, p0, Lcom/cyril/codec/NeuralCodec;->par:I

    .line 93
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/cyril/codec/NeuralCodec;->app:Landroid/content/Context;

    .line 94
    return-void
.end method

.method private copyAsset(Ljava/lang/String;Ljava/io/File;Lcom/cyril/codec/NeuralCodec$Progress;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 387
    nop

    .line 388
    const-wide/16 v1, -0x1

    :try_start_0
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 389
    :try_start_1
    invoke-virtual {v3}, Ljava/io/InputStream;->available()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v1, v1

    .line 390
    if-eqz v3, :cond_0

    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 391
    :cond_0
    goto :goto_1

    .line 388
    :catchall_0
    move-exception v4

    if-eqz v3, :cond_1

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v4
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 390
    :catch_0
    move-exception v3

    .line 392
    :goto_1
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    cmp-long v3, v3, v5

    if-lez v3, :cond_2

    return-void

    .line 393
    :cond_2
    if-eqz p3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u9996\u6b21\u8fd0\u884c\uff1a\u89e3\u538b\u6a21\u578b "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p3, v3}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V

    .line 394
    :cond_3
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :try_start_5
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 395
    const/high16 p2, 0x10000

    :try_start_6
    new-array p2, p2, [B

    .line 396
    const-wide/16 v4, 0x0

    move-wide v6, v4

    .line 398
    :cond_4
    :goto_2
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_5

    .line 399
    const/4 v9, 0x0

    invoke-virtual {v3, p2, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V

    .line 400
    int-to-long v8, v8

    add-long/2addr v6, v8

    .line 401
    if-eqz p3, :cond_4

    cmp-long v8, v1, v4

    if-lez v8, :cond_4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u89e3\u538b\u6a21\u578b "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-wide/16 v9, 0x64

    mul-long/2addr v9, v6

    div-long/2addr v9, v1

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p3, v8}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_2

    .line 403
    :cond_5
    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 404
    :cond_6
    return-void

    .line 394
    :catchall_2
    move-exception p1

    :try_start_8
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p2

    :try_start_9
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception p1

    if-eqz v0, :cond_7

    :try_start_a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw p1
.end method

.method private encodeWindow([FII)[[I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 220
    const v0, 0x38400

    mul-int/2addr p2, v0

    .line 221
    sub-int/2addr p3, p2

    const v0, 0x3a980

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v1, 0x0

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 222
    new-array v0, v0, [F

    .line 223
    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 227
    nop

    .line 228
    const/4 p1, 0x0

    move p2, v1

    :goto_0
    if-ge p2, p3, :cond_1

    .line 229
    aget v2, v0, p2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 230
    cmpl-float v3, v2, p1

    if-lez v3, :cond_0

    move p1, v2

    .line 228
    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 232
    :cond_1
    int-to-double p2, p3

    const-wide/high16 v2, 0x4074000000000000L    # 320.0

    div-double/2addr p2, v2

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 233
    const/16 v3, 0x2ee

    if-le v2, v3, :cond_2

    move v2, v3

    .line 234
    :cond_2
    const v3, 0x393cbe62    # 1.8E-4f

    cmpg-float p1, p1, v3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-gez p1, :cond_4

    .line 235
    iget-object p1, p0, Lcom/cyril/codec/NeuralCodec;->silentCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 236
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 237
    :cond_3
    new-array p1, v3, [I

    aput v2, p1, v4

    const/16 p2, 0x20

    aput p2, p1, v1

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p2, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    return-object p1

    .line 240
    :cond_4
    const/4 p1, 0x3

    new-array p1, p1, [J

    fill-array-data p1, :array_0

    .line 241
    iget-object v2, p0, Lcom/cyril/codec/NeuralCodec;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-static {v0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-static {v2, v0, p1}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object p1

    .line 242
    :try_start_0
    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    const-string v2, "wav"

    invoke-static {v2, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v2}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 243
    :try_start_1
    invoke-virtual {v0, v1}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v2

    invoke-interface {v2}, Lai/onnxruntime/OnnxValue;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[[J

    .line 244
    aget-object v5, v2, v1

    array-length v5, v5

    aget-object v6, v2, v1

    aget-object v6, v6, v1

    array-length v6, v6

    .line 247
    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-int p2, p2

    .line 248
    if-le p2, v6, :cond_5

    goto :goto_1

    :cond_5
    move v6, p2

    .line 249
    :goto_1
    new-array p2, v3, [I

    aput v6, p2, v4

    aput v5, p2, v1

    sget-object p3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p3, p2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[I

    .line 250
    move p3, v1

    :goto_2
    if-ge p3, v5, :cond_7

    .line 251
    move v3, v1

    :goto_3
    if-ge v3, v6, :cond_6

    .line 252
    aget-object v4, p2, p3

    aget-object v7, v2, v1

    aget-object v7, v7, p3

    aget-wide v8, v7, v3

    long-to-int v7, v8

    aput v7, v4, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 251
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 250
    :cond_6
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 253
    :cond_7
    nop

    .line 254
    if-eqz v0, :cond_8

    :try_start_2
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_8
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V

    .line 253
    :cond_9
    return-object p2

    .line 241
    :catchall_0
    move-exception p2

    if-eqz v0, :cond_a

    :try_start_3
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p3

    :try_start_4
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_4
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_b

    :try_start_5
    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_5
    throw p2

    :array_0
    .array-data 8
        0x1
        0x1
        0x3a980
    .end array-data
.end method

.method public static framesPerWindow()I
    .locals 1

    .line 70
    const/16 v0, 0x2ee

    return v0
.end method

.method public static gainFor([F)F
    .locals 6

    .line 155
    nop

    .line 156
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    aget v4, p0, v3

    float-to-double v4, v4

    mul-double/2addr v4, v4

    add-double/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 157
    :cond_0
    array-length p0, p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-double v3, p0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 158
    const-wide v2, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double p0, v0, v2

    if-gez p0, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 159
    :cond_1
    const-wide v2, 0x3fb99999a0000000L    # 0.10000000149011612

    div-double/2addr v2, v0

    double-to-float p0, v2

    .line 160
    const/high16 v0, 0x42200000    # 40.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const v0, 0x3d4ccccd    # 0.05f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static hopSamples()I
    .locals 1

    .line 85
    const v0, 0x38400

    return v0
.end method

.method public static overlapSamples()I
    .locals 1

    .line 80
    const/16 v0, 0x2580

    return v0
.end method

.method public static windowSamples()I
    .locals 1

    .line 66
    const v0, 0x3a980

    return v0
.end method

.method public static windowStep()I
    .locals 1

    .line 76
    const v0, 0x38400

    return v0
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 415
    :try_start_0
    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V

    .line 416
    :cond_0
    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec;->dec:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec;->dec:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 418
    :cond_1
    goto :goto_0

    .line 414
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 417
    :catch_0
    move-exception v0

    .line 419
    :goto_0
    const/4 v0, 0x0

    :try_start_1
    iput-object v0, p0, Lcom/cyril/codec/NeuralCodec;->dec:Lai/onnxruntime/OrtSession;

    iput-object v0, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    .line 420
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cyril/codec/NeuralCodec;->loaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 421
    monitor-exit p0

    return-void

    .line 414
    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public decode([IIILcom/cyril/codec/NeuralCodec$Progress;)[F
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 323
    move-object/from16 v12, p0

    move/from16 v0, p3

    move-object/from16 v13, p4

    invoke-virtual {v12, v0}, Lcom/cyril/codec/NeuralCodec;->windowCount(I)I

    move-result v14

    .line 324
    new-array v15, v14, [[F

    .line 325
    invoke-virtual/range {p0 .. p0}, Lcom/cyril/codec/NeuralCodec;->parallelWindows()I

    move-result v1

    invoke-static {v1, v14}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 326
    const/4 v10, 0x0

    if-le v11, v2, :cond_2

    .line 327
    nop

    .line 328
    invoke-static {v11}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v9

    .line 329
    new-instance v8, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v8, v10}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 332
    :try_start_0
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 333
    move v6, v10

    :goto_0
    if-ge v6, v14, :cond_0

    .line 334
    nop

    .line 335
    new-instance v5, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v1, v5

    move-object/from16 v2, p0

    move-object v3, v15

    move v4, v6

    move-object v13, v5

    move-object/from16 v5, p1

    move/from16 v16, v6

    move/from16 v6, p2

    move-object/from16 v17, v15

    move-object v15, v7

    move/from16 v7, p3

    move-object/from16 v18, v8

    move-object v12, v9

    move-object/from16 v9, p4

    move v10, v14

    move/from16 v19, v11

    :try_start_1
    invoke-direct/range {v1 .. v11}, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda0;-><init>(Lcom/cyril/codec/NeuralCodec;[[FI[IIILjava/util/concurrent/atomic/AtomicInteger;Lcom/cyril/codec/NeuralCodec$Progress;II)V

    invoke-interface {v12, v13}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    add-int/lit8 v6, v16, 0x1

    move-object/from16 v13, p4

    move-object v9, v12

    move-object v7, v15

    move-object/from16 v15, v17

    move-object/from16 v8, v18

    move/from16 v11, v19

    const/4 v10, 0x0

    move-object/from16 v12, p0

    goto :goto_0

    .line 342
    :cond_0
    move-object v12, v9

    move-object/from16 v17, v15

    move-object v15, v7

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;

    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 344
    :cond_1
    invoke-interface {v12}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 345
    nop

    .line 346
    move-object/from16 v1, p0

    goto :goto_4

    .line 344
    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v12, v9

    :goto_2
    invoke-interface {v12}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 345
    throw v0

    .line 347
    :cond_2
    move-object/from16 v17, v15

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v14, :cond_4

    .line 348
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    invoke-virtual {v1, v2, v3, v0, v10}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object v4

    aput-object v4, v17, v10

    .line 349
    move-object/from16 v4, p4

    if-eqz v4, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u795e\u7ecf\u89e3\u7801 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v10, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u7a97"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V

    .line 347
    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_4
    move-object/from16 v1, p0

    .line 353
    :goto_4
    mul-int/lit16 v0, v0, 0x140

    .line 354
    new-array v2, v0, [F

    .line 355
    nop

    .line 356
    const/4 v3, 0x0

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v14, :cond_b

    .line 357
    aget-object v4, v17, v10

    .line 358
    if-eqz v4, :cond_9

    array-length v5, v4

    if-nez v5, :cond_5

    const/4 v8, 0x0

    goto :goto_8

    .line 359
    :cond_5
    const v5, 0x38400

    mul-int/2addr v5, v10

    .line 360
    array-length v6, v4

    sub-int v7, v0, v5

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 361
    if-gtz v6, :cond_6

    goto :goto_9

    .line 362
    :cond_6
    const/16 v7, 0x2580

    if-eqz v3, :cond_7

    if-lt v6, v7, :cond_7

    .line 363
    move v9, v8

    :goto_6
    if-ge v9, v7, :cond_7

    .line 364
    add-int/lit8 v11, v9, 0x1

    int-to-float v12, v11

    const/high16 v13, 0x46160000    # 9600.0f

    div-float/2addr v12, v13

    .line 365
    aget v13, v3, v9

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float/2addr v15, v12

    mul-float/2addr v13, v15

    aget v15, v4, v9

    mul-float/2addr v15, v12

    add-float/2addr v13, v15

    aput v13, v4, v9

    .line 363
    move v9, v11

    goto :goto_6

    .line 368
    :cond_7
    add-int/lit8 v9, v14, -0x1

    if-ne v10, v9, :cond_8

    move v11, v6

    goto :goto_7

    :cond_8
    add-int/lit16 v11, v6, -0x2580

    invoke-static {v8, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 369
    :goto_7
    invoke-static {v4, v8, v2, v5, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 370
    if-eq v10, v9, :cond_a

    if-lt v6, v7, :cond_a

    .line 371
    new-array v3, v7, [F

    .line 372
    add-int/lit16 v6, v6, -0x2580

    invoke-static {v4, v6, v3, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_8

    .line 358
    :cond_9
    const/4 v8, 0x0

    .line 356
    :cond_a
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 375
    :cond_b
    :goto_9
    return-object v2
.end method

.method public decode([[IILcom/cyril/codec/NeuralCodec$Progress;)[F
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 379
    const/4 v0, 0x0

    aget-object v1, p1, v0

    array-length v1, v1

    .line 380
    array-length v2, p1

    mul-int/2addr v2, v1

    new-array v2, v2, [I

    .line 381
    move v3, v0

    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_0

    aget-object v4, p1, v3

    mul-int v5, v3, v1

    invoke-static {v4, v0, v2, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 382
    :cond_0
    invoke-virtual {p0, v2, p2, v1, p3}, Lcom/cyril/codec/NeuralCodec;->decode([IIILcom/cyril/codec/NeuralCodec$Progress;)[F

    move-result-object p1

    return-object p1
.end method

.method public decodeWindow([IIII)[F
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 276
    iget-boolean v0, p0, Lcom/cyril/codec/NeuralCodec;->loaded:Z

    if-eqz v0, :cond_b

    .line 277
    nop

    .line 278
    const/16 v0, 0x2ee

    mul-int/2addr p4, v0

    .line 279
    sub-int v1, p3, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 280
    const/4 v1, 0x0

    if-gtz v0, :cond_0

    new-array p1, v1, [F

    return-object p1

    .line 281
    :cond_0
    nop

    .line 284
    nop

    .line 285
    nop

    .line 286
    const/4 v2, 0x1

    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, p2, :cond_3

    if-eqz v2, :cond_3

    .line 287
    move v5, v1

    :goto_1
    if-ge v5, v0, :cond_2

    .line 288
    mul-int v6, v3, p3

    add-int/2addr v6, p4

    add-int/2addr v6, v5

    aget v6, p1, v6

    if-eqz v6, :cond_1

    .line 289
    nop

    .line 290
    move v2, v1

    goto :goto_2

    .line 292
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 287
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 286
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 295
    :cond_3
    const v3, 0x3a980

    if-eqz v2, :cond_4

    if-lez v4, :cond_4

    new-array p1, v3, [F

    return-object p1

    .line 297
    :cond_4
    const/16 v2, 0x5dc0

    new-array v2, v2, [J

    .line 298
    const-wide/32 v4, 0x8000

    invoke-static {v2, v4, v5}, Ljava/util/Arrays;->fill([JJ)V

    .line 299
    const/16 v4, 0x20

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 300
    move v4, v1

    :goto_3
    if-ge v4, p2, :cond_6

    .line 301
    move v5, v1

    :goto_4
    if-ge v5, v0, :cond_5

    mul-int/lit16 v6, v4, 0x2ee

    add-int/2addr v6, v5

    mul-int v7, v4, p3

    add-int/2addr v7, p4

    add-int/2addr v7, v5

    aget v7, p1, v7

    int-to-long v7, v7

    aput-wide v7, v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 300
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 303
    :cond_6
    const/4 p1, 0x3

    new-array p1, p1, [J

    fill-array-data p1, :array_0

    .line 304
    new-array p2, v3, [F

    .line 305
    iget-object p3, p0, Lcom/cyril/codec/NeuralCodec;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-static {v2}, Ljava/nio/LongBuffer;->wrap([J)Ljava/nio/LongBuffer;

    move-result-object p4

    invoke-static {p3, p4, p1}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/LongBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object p1

    .line 306
    :try_start_0
    iget-object p3, p0, Lcom/cyril/codec/NeuralCodec;->dec:Lai/onnxruntime/OrtSession;

    const-string p4, "codes"

    invoke-static {p4, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p4

    invoke-virtual {p3, p4}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 307
    :try_start_1
    invoke-virtual {p3, v1}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object p4

    invoke-interface {p4}, Lai/onnxruntime/OnnxValue;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, [[[F

    aget-object p4, p4, v1

    aget-object p4, p4, v1

    .line 308
    array-length v0, p4

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p4, v1, p2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 309
    if-eqz p3, :cond_7

    :try_start_2
    invoke-virtual {p3}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_7
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V

    .line 310
    :cond_8
    return-object p2

    .line 305
    :catchall_0
    move-exception p2

    if-eqz p3, :cond_9

    :try_start_3
    invoke-virtual {p3}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p3

    :try_start_4
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_5
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_a

    :try_start_5
    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_6
    throw p2

    .line 276
    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u6a21\u578b\u672a\u52a0\u8f7d"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :array_0
    .array-data 8
        0x1
        0x20
        0x2ee
    .end array-data
.end method

.method public decodeWindow([[III)[F
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 315
    const/4 v0, 0x0

    aget-object v1, p1, v0

    array-length v1, v1

    .line 316
    array-length v2, p1

    mul-int/2addr v2, v1

    new-array v2, v2, [I

    .line 317
    move v3, v0

    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_0

    aget-object v4, p1, v3

    mul-int v5, v3, v1

    invoke-static {v4, v0, v2, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 318
    :cond_0
    invoke-virtual {p0, v2, p2, v1, p3}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object p1

    return-object p1
.end method

.method public encode([FLcom/cyril/codec/NeuralCodec$Progress;)[[I
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 165
    move-object/from16 v11, p0

    move-object/from16 v0, p1

    move-object/from16 v12, p2

    iget-boolean v1, v11, Lcom/cyril/codec/NeuralCodec;->loaded:Z

    if-eqz v1, :cond_a

    .line 166
    array-length v13, v0

    .line 167
    add-int/lit16 v1, v13, -0x2580

    const/4 v14, 0x0

    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x410c200000000000L    # 230400.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v15, 0x1

    invoke-static {v15, v1}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 168
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v14}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, v11, Lcom/cyril/codec/NeuralCodec;->silentCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 171
    new-array v9, v10, [[[I

    .line 172
    invoke-direct {v11, v0, v14, v13}, Lcom/cyril/codec/NeuralCodec;->encodeWindow([FII)[[I

    move-result-object v1

    aput-object v1, v9, v14

    .line 173
    aget-object v1, v9, v14

    array-length v8, v1

    .line 174
    new-instance v7, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v7, v15}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 177
    if-le v10, v15, :cond_5

    .line 178
    invoke-virtual/range {p0 .. p0}, Lcom/cyril/codec/NeuralCodec;->parallelWindows()I

    move-result v1

    add-int/lit8 v2, v10, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v15, v1}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 179
    if-le v6, v15, :cond_2

    .line 180
    nop

    .line 181
    invoke-static {v6}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v5

    .line 183
    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 184
    move v3, v15

    :goto_0
    if-ge v3, v10, :cond_0

    .line 185
    nop

    .line 186
    new-instance v2, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v1, v2

    move-object v15, v2

    move-object/from16 v2, p0

    move/from16 v16, v3

    move-object v3, v9

    move-object v14, v4

    move/from16 v4, v16

    move-object v12, v5

    move-object/from16 v5, p1

    move/from16 v17, v6

    move v6, v13

    move-object/from16 v18, v7

    move/from16 v19, v8

    move-object/from16 v8, p2

    move-object/from16 v20, v9

    move v9, v10

    move v0, v10

    move/from16 v10, v17

    :try_start_1
    invoke-direct/range {v1 .. v10}, Lcom/cyril/codec/NeuralCodec$$ExternalSyntheticLambda1;-><init>(Lcom/cyril/codec/NeuralCodec;[[[II[FILjava/util/concurrent/atomic/AtomicInteger;Lcom/cyril/codec/NeuralCodec$Progress;II)V

    invoke-interface {v12, v15}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-interface {v14, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    add-int/lit8 v3, v16, 0x1

    move v10, v0

    move-object v5, v12

    move-object v4, v14

    move/from16 v6, v17

    move-object/from16 v7, v18

    move/from16 v8, v19

    move-object/from16 v9, v20

    const/4 v14, 0x0

    const/4 v15, 0x1

    move-object/from16 v0, p1

    move-object/from16 v12, p2

    goto :goto_0

    .line 193
    :cond_0
    move-object v14, v4

    move-object v12, v5

    move/from16 v19, v8

    move-object/from16 v20, v9

    move v0, v10

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;

    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 195
    :cond_1
    invoke-interface {v12}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 196
    nop

    .line 197
    move v2, v0

    goto :goto_4

    .line 195
    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v12, v5

    :goto_2
    invoke-interface {v12}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 196
    throw v0

    .line 198
    :cond_2
    move/from16 v19, v8

    move-object/from16 v20, v9

    move v0, v10

    const/4 v1, 0x1

    :goto_3
    if-ge v1, v0, :cond_4

    .line 199
    move v2, v0

    move-object/from16 v0, p1

    invoke-direct {v11, v0, v1, v13}, Lcom/cyril/codec/NeuralCodec;->encodeWindow([FII)[[I

    move-result-object v3

    aput-object v3, v20, v1

    .line 200
    move-object/from16 v3, p2

    if-eqz v3, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u795e\u7ecf\u7f16\u7801 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u7a97"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V

    .line 198
    :cond_3
    add-int/lit8 v1, v1, 0x1

    move v0, v2

    goto :goto_3

    :cond_4
    move v2, v0

    goto :goto_4

    .line 177
    :cond_5
    move/from16 v19, v8

    move-object/from16 v20, v9

    move v2, v10

    .line 205
    :goto_4
    nop

    .line 206
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    if-ge v0, v2, :cond_6

    aget-object v3, v20, v0

    const/4 v4, 0x0

    aget-object v3, v3, v4

    array-length v3, v3

    add-int/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 207
    :cond_6
    iget-object v0, v11, Lcom/cyril/codec/NeuralCodec;->silentCount:Ljava/util/concurrent/atomic/AtomicInteger;

    if-nez v0, :cond_7

    const/4 v4, 0x0

    goto :goto_6

    :cond_7
    iget-object v0, v11, Lcom/cyril/codec/NeuralCodec;->silentCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    :goto_6
    iput v4, v11, Lcom/cyril/codec/NeuralCodec;->lastSilentWindows:I

    .line 208
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v3, 0x1

    aput v1, v0, v3

    move/from16 v1, v19

    const/4 v4, 0x0

    aput v1, v0, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    .line 209
    nop

    .line 210
    move v3, v4

    move v5, v3

    :goto_7
    if-ge v3, v2, :cond_9

    .line 211
    aget-object v6, v20, v3

    aget-object v6, v6, v4

    array-length v6, v6

    .line 212
    move v7, v4

    :goto_8
    if-ge v7, v1, :cond_8

    aget-object v8, v20, v3

    aget-object v8, v8, v7

    aget-object v9, v0, v7

    invoke-static {v8, v4, v9, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    .line 213
    :cond_8
    add-int/2addr v5, v6

    .line 210
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 215
    :cond_9
    return-object v0

    .line 165
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u6a21\u578b\u672a\u52a0\u8f7d"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public executor()Ljava/lang/String;
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/cyril/codec/NeuralCodec;->executor:Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized info()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 407
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 408
    iget-object v1, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    if-eqz v1, :cond_0

    const-string v1, "enc"

    iget-object v2, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    invoke-virtual {v2}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 409
    :cond_0
    monitor-exit p0

    return-object v0

    .line 406
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isLoaded()Z
    .locals 1

    monitor-enter p0

    .line 97
    :try_start_0
    iget-boolean v0, p0, Lcom/cyril/codec/NeuralCodec;->loaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 97
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method synthetic lambda$decode$1$com-cyril-codec-NeuralCodec([[FI[IIILjava/util/concurrent/atomic/AtomicInteger;Lcom/cyril/codec/NeuralCodec$Progress;II)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 336
    invoke-virtual {p0, p3, p4, p5, p2}, Lcom/cyril/codec/NeuralCodec;->decodeWindow([IIII)[F

    move-result-object p3

    aput-object p3, p1, p2

    .line 337
    invoke-virtual {p6}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    .line 338
    if-eqz p7, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u795e\u7ecf\u89e3\u7801 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u7a97 \u00b7 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u8def\u5e76\u884c"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p7, p1}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V

    .line 339
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method synthetic lambda$encode$0$com-cyril-codec-NeuralCodec([[[II[FILjava/util/concurrent/atomic/AtomicInteger;Lcom/cyril/codec/NeuralCodec$Progress;II)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 187
    invoke-direct {p0, p3, p2, p4}, Lcom/cyril/codec/NeuralCodec;->encodeWindow([FII)[[I

    move-result-object p3

    aput-object p3, p1, p2

    .line 188
    invoke-virtual {p5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    .line 189
    if-eqz p6, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u795e\u7ecf\u7f16\u7801 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u7a97 \u00b7 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u8def\u5e76\u884c"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p6, p1}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V

    .line 190
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public lastSilentWindows()I
    .locals 1

    .line 262
    iget v0, p0, Lcom/cyril/codec/NeuralCodec;->lastSilentWindows:I

    return v0
.end method

.method public declared-synchronized load(Lcom/cyril/codec/NeuralCodec$Progress;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 101
    :try_start_0
    iget-boolean v0, p0, Lcom/cyril/codec/NeuralCodec;->loaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 102
    :cond_0
    :try_start_1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cyril/codec/NeuralCodec;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "models"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u521b\u5efa\u6a21\u578b\u76ee\u5f55"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 104
    :cond_2
    :goto_0
    new-instance v1, Ljava/io/File;

    const-string v2, "encodec_enc.onnx"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 105
    new-instance v2, Ljava/io/File;

    const-string v3, "encodec_dec.onnx"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 106
    const-string v0, "encodec_enc.onnx"

    invoke-direct {p0, v0, v1, p1}, Lcom/cyril/codec/NeuralCodec;->copyAsset(Ljava/lang/String;Ljava/io/File;Lcom/cyril/codec/NeuralCodec$Progress;)V

    .line 107
    const-string v0, "encodec_dec.onnx"

    invoke-direct {p0, v0, v2, p1}, Lcom/cyril/codec/NeuralCodec;->copyAsset(Ljava/lang/String;Ljava/io/File;Lcom/cyril/codec/NeuralCodec$Progress;)V

    .line 108
    invoke-virtual {p0, v1, v2, p1}, Lcom/cyril/codec/NeuralCodec;->loadModels(Ljava/io/File;Ljava/io/File;Lcom/cyril/codec/NeuralCodec$Progress;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    monitor-exit p0

    return-void

    .line 100
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized loadModels(Ljava/io/File;Ljava/io/File;Lcom/cyril/codec/NeuralCodec$Progress;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 113
    :try_start_0
    iget-boolean v0, p0, Lcom/cyril/codec/NeuralCodec;->loaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 114
    :cond_0
    if-eqz p3, :cond_1

    :try_start_1
    const-string v0, "\u521d\u59cb\u5316\u63a8\u7406\u5f15\u64ce\u2026"

    invoke-interface {p3, v0}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V

    .line 115
    :cond_1
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v0

    iput-object v0, p0, Lcom/cyril/codec/NeuralCodec;->env:Lai/onnxruntime/OrtEnvironment;

    .line 116
    new-instance v0, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v0}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V

    .line 117
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    .line 120
    div-int/lit8 v2, v1, 0x2

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/cyril/codec/NeuralCodec;->par:I

    .line 121
    iget v2, p0, Lcom/cyril/codec/NeuralCodec;->par:I

    div-int v2, v1, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 122
    invoke-virtual {v0, v2}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    .line 123
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lai/onnxruntime/OrtSession$SessionOptions;->setInterOpNumThreads(I)V

    .line 124
    sget-object v4, Lai/onnxruntime/OrtSession$SessionOptions$ExecutionMode;->SEQUENTIAL:Lai/onnxruntime/OrtSession$SessionOptions$ExecutionMode;

    invoke-virtual {v0, v4}, Lai/onnxruntime/OrtSession$SessionOptions;->setExecutionMode(Lai/onnxruntime/OrtSession$SessionOptions$ExecutionMode;)V

    .line 125
    sget-object v4, Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;->ALL_OPT:Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;

    invoke-virtual {v0, v4}, Lai/onnxruntime/OrtSession$SessionOptions;->setOptimizationLevel(Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;)V

    .line 126
    invoke-virtual {v0, v3}, Lai/onnxruntime/OrtSession$SessionOptions;->setMemoryPatternOptimization(Z)V

    .line 127
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CPU\u00d7"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 129
    nop

    .line 131
    :try_start_2
    new-instance v5, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v5}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V

    .line 132
    invoke-virtual {v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addNnapi()V

    .line 133
    invoke-virtual {v5, v2}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    .line 134
    iget-object v2, p0, Lcom/cyril/codec/NeuralCodec;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6, v5}, Lai/onnxruntime/OrtEnvironment;->createSession(Ljava/lang/String;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v2

    .line 135
    iget-object v6, p0, Lcom/cyril/codec/NeuralCodec;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v5}, Lai/onnxruntime/OrtEnvironment;->createSession(Ljava/lang/String;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 139
    goto :goto_0

    .line 136
    :catchall_0
    move-exception v2

    .line 137
    nop

    .line 138
    const/4 v2, 0x0

    move-object v5, v2

    .line 140
    :goto_0
    if-eqz v2, :cond_2

    if-eqz v5, :cond_2

    .line 141
    :try_start_3
    iput-object v2, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    .line 142
    iput-object v5, p0, Lcom/cyril/codec/NeuralCodec;->dec:Lai/onnxruntime/OrtSession;

    .line 143
    const-string v4, "NNAPI \u52a0\u901f"

    goto :goto_1

    .line 145
    :cond_2
    iget-object v2, p0, Lcom/cyril/codec/NeuralCodec;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, v0}, Lai/onnxruntime/OrtEnvironment;->createSession(Ljava/lang/String;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object p1

    iput-object p1, p0, Lcom/cyril/codec/NeuralCodec;->enc:Lai/onnxruntime/OrtSession;

    .line 146
    iget-object p1, p0, Lcom/cyril/codec/NeuralCodec;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lai/onnxruntime/OrtEnvironment;->createSession(Ljava/lang/String;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object p1

    iput-object p1, p0, Lcom/cyril/codec/NeuralCodec;->dec:Lai/onnxruntime/OrtSession;

    .line 148
    :goto_1
    iput-object v4, p0, Lcom/cyril/codec/NeuralCodec;->executor:Ljava/lang/String;

    .line 149
    iput-boolean v3, p0, Lcom/cyril/codec/NeuralCodec;->loaded:Z

    .line 150
    if-eqz p3, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u6a21\u578b\u5c31\u7eea\uff08"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u6838 \u00b7 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Lcom/cyril/codec/NeuralCodec$Progress;->onProgress(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 151
    :cond_3
    monitor-exit p0

    return-void

    .line 112
    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public parallelWindows()I
    .locals 2

    .line 61
    const/4 v0, 0x1

    iget v1, p0, Lcom/cyril/codec/NeuralCodec;->par:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public windowCount(I)I
    .locals 1

    .line 266
    add-int/lit16 p1, p1, 0x2ee

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    div-int/lit16 p1, p1, 0x2ee

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method
