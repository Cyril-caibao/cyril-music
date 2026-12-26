.class public final Lcom/multitrack/app/audio/lavasr/LavaSrModels;
.super Ljava/lang/Object;
.source "LavaSrModels.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLavaSrModels.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LavaSrModels.kt\ncom/multitrack/app/audio/lavasr/LavaSrModels\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,77:1\n1#2:78\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0014\u001a\u00020\u0015J\u000e\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u0017\u001a\u00020\u0004J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u001bR\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u000c\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\n\u001a\u00020\u0010@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/multitrack/app/audio/lavasr/LavaSrModels;",
        "",
        "()V",
        "appContext",
        "Landroid/content/Context;",
        "backbone",
        "Lai/onnxruntime/OrtSession;",
        "env",
        "Lai/onnxruntime/OrtEnvironment;",
        "head",
        "<set-?>",
        "",
        "lastError",
        "getLastError",
        "()Ljava/lang/String;",
        "loading",
        "",
        "ready",
        "getReady",
        "()Z",
        "ensureLoaded",
        "",
        "install",
        "context",
        "newStream",
        "Lcom/multitrack/app/audio/lavasr/LavaSrStream;",
        "sampleRate",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

.field private static volatile appContext:Landroid/content/Context;

.field private static backbone:Lai/onnxruntime/OrtSession;

.field private static env:Lai/onnxruntime/OrtEnvironment;

.field private static head:Lai/onnxruntime/OrtSession;

.field private static volatile lastError:Ljava/lang/String;

.field private static volatile loading:Z

.field private static volatile ready:Z


# direct methods
.method public static synthetic $r8$lambda$sjpHoRx8WUCSpiq-3bC9K9YOgx8()V
    .locals 0

    invoke-static {}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->ensureLoaded$lambda$4()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    invoke-direct {v0}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final ensureLoaded$lambda$4()V
    .locals 10

    nop

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->appContext:Landroid/content/Context;

    if-eqz v1, :cond_0

    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v2

    new-instance v3, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v3}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V

    move-object v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    sget-object v6, Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;->ALL_OPT:Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;

    invoke-virtual {v4, v6}, Lai/onnxruntime/OrtSession$SessionOptions;->setOptimizationLevel(Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;)V

    nop

    nop

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "lavasr/backbone_int8.onnx"

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    check-cast v4, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    move-object v5, v4

    check-cast v5, Ljava/io/InputStream;

    const/4 v6, 0x0

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v5}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v5, 0x0

    :try_start_2
    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v4, v7

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "lavasr/head_int8.onnx"

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    check-cast v6, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    move-object v7, v6

    check-cast v7, Ljava/io/InputStream;

    const/4 v8, 0x0

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v7}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v5, v9

    invoke-virtual {v2, v4, v3}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v6

    invoke-virtual {v2, v5, v3}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v7

    sput-object v2, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->env:Lai/onnxruntime/OrtEnvironment;

    sput-object v6, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->backbone:Lai/onnxruntime/OrtSession;

    sput-object v7, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->head:Lai/onnxruntime/OrtSession;

    const/4 v8, 0x1

    sput-boolean v8, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->ready:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_0

    :catchall_0
    move-exception v5

    :try_start_5
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v7

    :try_start_6
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_2
    move-exception v5

    :try_start_7
    throw v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v6

    :try_start_8
    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "\u6ca1\u6709\u5e94\u7528\u4e0a\u4e0b\u6587"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v1

    :try_start_9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    const-string v3, ""

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->lastError:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :goto_0
    sput-boolean v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->loading:Z

    nop

    return-void

    :catchall_5
    move-exception v1

    sput-boolean v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->loading:Z

    throw v1
.end method


# virtual methods
.method public final ensureLoaded()V
    .locals 4

    sget-boolean v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->ready:Z

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->loading:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    sget-boolean v1, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->ready:Z

    if-nez v1, :cond_2

    sget-boolean v1, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->loading:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->loading:Z

    nop

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/multitrack/app/audio/lavasr/LavaSrModels$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/multitrack/app/audio/lavasr/LavaSrModels$$ExternalSyntheticLambda0;-><init>()V

    const-string v3, "lavasr-load"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    move-object v2, v0

    const/4 v3, 0x0

    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public final getLastError()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final getReady()Z
    .locals 1

    sget-boolean v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->ready:Z

    return v0
.end method

.method public final install(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->appContext:Landroid/content/Context;

    return-void
.end method

.method public final newStream(I)Lcom/multitrack/app/audio/lavasr/LavaSrStream;
    .locals 7

    sget-object v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->env:Lai/onnxruntime/OrtEnvironment;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    sget-object v2, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->backbone:Lai/onnxruntime/OrtSession;

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    sget-object v3, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->head:Lai/onnxruntime/OrtSession;

    if-nez v3, :cond_2

    return-object v1

    :cond_2
    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    const/4 v5, 0x0

    new-instance v6, Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    invoke-direct {v6, v0, v2, v3, p1}, Lcom/multitrack/app/audio/lavasr/LavaSrStream;-><init>(Lai/onnxruntime/OrtEnvironment;Lai/onnxruntime/OrtSession;Lai/onnxruntime/OrtSession;I)V

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :goto_0
    invoke-static {v4}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v4

    :goto_1
    check-cast v1, Lcom/multitrack/app/audio/lavasr/LavaSrStream;

    return-object v1
.end method
