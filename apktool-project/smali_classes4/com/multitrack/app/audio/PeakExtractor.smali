.class public final Lcom/multitrack/app/audio/PeakExtractor;
.super Ljava/lang/Object;
.source "PeakExtractor.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPeakExtractor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PeakExtractor.kt\ncom/multitrack/app/audio/PeakExtractor\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,233:1\n1549#2:234\n1620#2,3:235\n1855#2,2:238\n*S KotlinDebug\n*F\n+ 1 PeakExtractor.kt\ncom/multitrack/app/audio/PeakExtractor\n*L\n54#1:234\n54#1:235,3\n61#1:238,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J.\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\nJ \u0010\u000e\u001a\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\"\u0010\u0012\u001a\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J*\u0010\u0013\u001a\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0014\u001a\u00020\nJJ\u0010\u0015\u001a\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00072\u0006\u0010\u0017\u001a\u00020\u00072\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\nH\u0002J\u000e\u0010\u001b\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u0011J@\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00072\u0006\u0010\u0017\u001a\u00020\u00072\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u001e\u001a\u00020\n2\u0006\u0010\u001f\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\nH\u0002J\u001a\u0010 \u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070!2\u0006\u0010\u0010\u001a\u00020\u0011J\u0006\u0010\"\u001a\u00020\nJ\u0008\u0010\u0014\u001a\u00020\nH\u0002R\u0016\u0010\u0003\u001a\n \u0005*\u0004\u0018\u00010\u00040\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lcom/multitrack/app/audio/PeakExtractor;",
        "",
        "()V",
        "POOL",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "aggregatePeaks",
        "",
        "basePeaks",
        "totalFrames",
        "",
        "startFrame",
        "endFrame",
        "pixelWidth",
        "computeAll",
        "Lkotlin/Triple;",
        "buf",
        "Lcom/multitrack/app/audio/PcmBuffer;",
        "computeAllOld",
        "computeAllParallel",
        "threads",
        "computeAllSerial",
        "mono",
        "pl",
        "pr",
        "buckets",
        "frames",
        "computeBasePeaks",
        "computeRange",
        "",
        "fromBucket",
        "toBucket",
        "computeStereoPeaks",
        "Lkotlin/Pair;",
        "defaultThreads",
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

.field public static final INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

.field private static final POOL:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$1I6EAYXvOEtYCzwuDoTHx1ZP9Uo(IIILcom/multitrack/app/audio/PcmBuffer;[F[F[FLjava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllParallel$lambda$3(IIILcom/multitrack/app/audio/PcmBuffer;[F[F[FLjava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MdwBieA9O8tnYRwzm1fYGPSR_94(IILcom/multitrack/app/audio/PcmBuffer;[F[F[FI)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/multitrack/app/audio/PeakExtractor;->computeAll$lambda$1$lambda$0(IILcom/multitrack/app/audio/PcmBuffer;[F[F[FI)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/multitrack/app/audio/PeakExtractor;

    invoke-direct {v0}, Lcom/multitrack/app/audio/PeakExtractor;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    .line 14
    nop

    .line 15
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 14
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/PeakExtractor;->POOL:Ljava/util/concurrent/ExecutorService;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/PeakExtractor;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final computeAll$lambda$1$lambda$0(IILcom/multitrack/app/audio/PcmBuffer;[F[F[FI)V
    .locals 9
    .param p0, "$from"    # I
    .param p1, "$to"    # I
    .param p2, "$buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .param p3, "$mono"    # [F
    .param p4, "$pl"    # [F
    .param p5, "$pr"    # [F
    .param p6, "$frames"    # I

    const-string v0, "$buf"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$mono"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$pl"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$pr"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    if-ge p0, p1, :cond_0

    sget-object v1, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p0

    move v7, p1

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/multitrack/app/audio/PeakExtractor;->computeRange(Lcom/multitrack/app/audio/PcmBuffer;[F[F[FIII)V

    .line 59
    :cond_0
    return-void
.end method

.method private final computeAllOld(Lcom/multitrack/app/audio/PcmBuffer;)Lkotlin/Triple;
    .locals 19
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/audio/PcmBuffer;",
            ")",
            "Lkotlin/Triple<",
            "[F[F[F>;"
        }
    .end annotation

    .line 101
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v0

    .line 102
    .local v0, "frames":I
    int-to-double v1, v0

    const/16 v3, 0x200

    int-to-double v3, v3

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 103
    .local v1, "buckets":I
    mul-int/lit8 v3, v1, 0x2

    new-array v3, v3, [F

    .line 104
    .local v3, "mono":[F
    mul-int/lit8 v4, v1, 0x2

    new-array v4, v4, [F

    .line 105
    .local v4, "pl":[F
    mul-int/lit8 v5, v1, 0x2

    new-array v5, v5, [F

    .line 106
    .local v5, "pr":[F
    const/4 v6, 0x0

    .local v6, "b":I
    :goto_0
    if-ge v6, v1, :cond_9

    .line 107
    mul-int/lit16 v7, v6, 0x200

    .line 108
    .local v7, "start":I
    add-int/lit16 v8, v7, 0x200

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 109
    .local v8, "end":I
    const/4 v9, 0x0

    .local v9, "mn":F
    const/4 v10, 0x0

    .line 110
    .local v10, "mx":F
    const/4 v11, 0x0

    .local v11, "mnL":F
    const/4 v12, 0x0

    .local v12, "mxL":F
    const/4 v13, 0x0

    .local v13, "mnR":F
    const/4 v14, 0x0

    .line 111
    .local v14, "mxR":F
    move v15, v7

    .local v15, "i":I
    :goto_1
    if-ge v15, v8, :cond_8

    .line 112
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v16

    aget v16, v16, v15

    .line 113
    .local v16, "l":F
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v17

    aget v17, v17, v15

    .line 114
    .local v17, "r":F
    cmpg-float v18, v16, v11

    if-gez v18, :cond_0

    move/from16 v11, v16

    .line 115
    :cond_0
    cmpl-float v18, v16, v12

    if-lez v18, :cond_1

    move/from16 v12, v16

    .line 116
    :cond_1
    cmpg-float v18, v17, v13

    if-gez v18, :cond_2

    move/from16 v13, v17

    .line 117
    :cond_2
    cmpl-float v18, v17, v14

    if-lez v18, :cond_3

    move/from16 v14, v17

    .line 118
    :cond_3
    cmpg-float v18, v16, v9

    if-gez v18, :cond_4

    move/from16 v9, v16

    .line 119
    :cond_4
    cmpl-float v18, v16, v10

    if-lez v18, :cond_5

    move/from16 v10, v16

    .line 120
    :cond_5
    cmpg-float v18, v17, v9

    if-gez v18, :cond_6

    move/from16 v9, v17

    .line 121
    :cond_6
    cmpl-float v18, v17, v10

    if-lez v18, :cond_7

    move/from16 v10, v17

    .line 111
    .end local v16    # "l":F
    .end local v17    # "r":F
    :cond_7
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    .line 123
    .end local v15    # "i":I
    :cond_8
    mul-int/lit8 v15, v6, 0x2

    aput v9, v3, v15

    mul-int/lit8 v15, v6, 0x2

    add-int/2addr v15, v2

    aput v10, v3, v15

    .line 124
    mul-int/lit8 v15, v6, 0x2

    aput v11, v4, v15

    mul-int/lit8 v15, v6, 0x2

    add-int/2addr v15, v2

    aput v12, v4, v15

    .line 125
    mul-int/lit8 v15, v6, 0x2

    aput v13, v5, v15

    mul-int/lit8 v15, v6, 0x2

    add-int/2addr v15, v2

    aput v14, v5, v15

    .line 106
    .end local v7    # "start":I
    .end local v8    # "end":I
    .end local v9    # "mn":F
    .end local v10    # "mx":F
    .end local v11    # "mnL":F
    .end local v12    # "mxL":F
    .end local v13    # "mnR":F
    .end local v14    # "mxR":F
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 127
    .end local v6    # "b":I
    :cond_9
    new-instance v2, Lkotlin/Triple;

    invoke-direct {v2, v3, v4, v5}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method public static synthetic computeAllParallel$default(Lcom/multitrack/app/audio/PeakExtractor;Lcom/multitrack/app/audio/PcmBuffer;IILjava/lang/Object;)Lkotlin/Triple;
    .locals 0

    .line 131
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Lcom/multitrack/app/audio/PeakExtractor;->defaultThreads()I

    move-result p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllParallel(Lcom/multitrack/app/audio/PcmBuffer;I)Lkotlin/Triple;

    move-result-object p0

    return-object p0
.end method

.method private static final computeAllParallel$lambda$3(IIILcom/multitrack/app/audio/PcmBuffer;[F[F[FLjava/util/concurrent/CountDownLatch;)V
    .locals 19
    .param p0, "$from"    # I
    .param p1, "$to"    # I
    .param p2, "$frames"    # I
    .param p3, "$buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .param p4, "$mono"    # [F
    .param p5, "$pl"    # [F
    .param p6, "$pr"    # [F
    .param p7, "$latch"    # Ljava/util/concurrent/CountDownLatch;

    move-object/from16 v0, p4

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    const-string v3, "$buf"

    move-object/from16 v4, p3

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$mono"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$pl"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$pr"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$latch"

    move-object/from16 v5, p7

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    move/from16 v3, p0

    .local v3, "b":I
    :goto_0
    move/from16 v6, p1

    if-ge v3, v6, :cond_9

    .line 147
    mul-int/lit16 v7, v3, 0x200

    .line 148
    .local v7, "start":I
    add-int/lit16 v8, v7, 0x200

    move/from16 v9, p2

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 149
    .local v8, "end":I
    const/4 v10, 0x0

    .local v10, "mn":F
    const/4 v11, 0x0

    .line 150
    .local v11, "mx":F
    const/4 v12, 0x0

    .local v12, "mnL":F
    const/4 v13, 0x0

    .local v13, "mxL":F
    const/4 v14, 0x0

    .local v14, "mnR":F
    const/4 v15, 0x0

    .line 151
    .local v15, "mxR":F
    move/from16 v16, v7

    move/from16 v4, v16

    .local v4, "i":I
    :goto_1
    if-ge v4, v8, :cond_8

    .line 152
    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v16

    aget v16, v16, v4

    .line 153
    .local v16, "l":F
    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v17

    aget v17, v17, v4

    .line 154
    .local v17, "r":F
    cmpg-float v18, v16, v12

    if-gez v18, :cond_0

    move/from16 v12, v16

    .line 155
    :cond_0
    cmpl-float v18, v16, v13

    if-lez v18, :cond_1

    move/from16 v13, v16

    .line 156
    :cond_1
    cmpg-float v18, v17, v14

    if-gez v18, :cond_2

    move/from16 v14, v17

    .line 157
    :cond_2
    cmpl-float v18, v17, v15

    if-lez v18, :cond_3

    move/from16 v15, v17

    .line 158
    :cond_3
    cmpg-float v18, v16, v10

    if-gez v18, :cond_4

    move/from16 v10, v16

    .line 159
    :cond_4
    cmpl-float v18, v16, v11

    if-lez v18, :cond_5

    move/from16 v11, v16

    .line 160
    :cond_5
    cmpg-float v18, v17, v10

    if-gez v18, :cond_6

    move/from16 v10, v17

    .line 161
    :cond_6
    cmpl-float v18, v17, v11

    if-lez v18, :cond_7

    move/from16 v11, v17

    .line 151
    .end local v16    # "l":F
    .end local v17    # "r":F
    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 163
    .end local v4    # "i":I
    :cond_8
    mul-int/lit8 v4, v3, 0x2

    aput v10, v0, v4

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, 0x1

    aput v11, v0, v4

    .line 164
    mul-int/lit8 v4, v3, 0x2

    aput v12, v1, v4

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, 0x1

    aput v13, v1, v4

    .line 165
    mul-int/lit8 v4, v3, 0x2

    aput v14, v2, v4

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, 0x1

    aput v15, v2, v4

    .line 146
    .end local v7    # "start":I
    .end local v8    # "end":I
    .end local v10    # "mn":F
    .end local v11    # "mx":F
    .end local v12    # "mnL":F
    .end local v13    # "mxL":F
    .end local v14    # "mnR":F
    .end local v15    # "mxR":F
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v4, p3

    goto :goto_0

    :cond_9
    move/from16 v9, p2

    .line 167
    .end local v3    # "b":I
    invoke-virtual/range {p7 .. p7}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 168
    return-void
.end method

.method private final computeAllSerial(Lcom/multitrack/app/audio/PcmBuffer;[F[F[FII)Lkotlin/Triple;
    .locals 8
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .param p2, "mono"    # [F
    .param p3, "pl"    # [F
    .param p4, "pr"    # [F
    .param p5, "buckets"    # I
    .param p6, "frames"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/audio/PcmBuffer;",
            "[F[F[FII)",
            "Lkotlin/Triple<",
            "[F[F[F>;"
        }
    .end annotation

    .line 69
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/audio/PeakExtractor;->computeRange(Lcom/multitrack/app/audio/PcmBuffer;[F[F[FIII)V

    .line 70
    new-instance v0, Lkotlin/Triple;

    invoke-direct {v0, p2, p3, p4}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private final computeRange(Lcom/multitrack/app/audio/PcmBuffer;[F[F[FIII)V
    .locals 15
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .param p2, "mono"    # [F
    .param p3, "pl"    # [F
    .param p4, "pr"    # [F
    .param p5, "fromBucket"    # I
    .param p6, "toBucket"    # I
    .param p7, "frames"    # I

    .line 77
    move/from16 v0, p5

    .local v0, "b":I
    :goto_0
    move/from16 v1, p6

    if-ge v0, v1, :cond_9

    .line 78
    mul-int/lit16 v2, v0, 0x200

    .line 79
    .local v2, "start":I
    add-int/lit16 v3, v2, 0x200

    move/from16 v4, p7

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 80
    .local v3, "end":I
    const/4 v5, 0x0

    .local v5, "mn":F
    const/4 v6, 0x0

    .line 81
    .local v6, "mx":F
    const/4 v7, 0x0

    .local v7, "mnL":F
    const/4 v8, 0x0

    .local v8, "mxL":F
    const/4 v9, 0x0

    .local v9, "mnR":F
    const/4 v10, 0x0

    .line 82
    .local v10, "mxR":F
    move v11, v2

    .local v11, "i":I
    :goto_1
    if-ge v11, v3, :cond_8

    .line 83
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v12

    aget v12, v12, v11

    .line 84
    .local v12, "l":F
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v13

    aget v13, v13, v11

    .line 85
    .local v13, "r":F
    cmpg-float v14, v12, v7

    if-gez v14, :cond_0

    move v7, v12

    .line 86
    :cond_0
    cmpl-float v14, v12, v8

    if-lez v14, :cond_1

    move v8, v12

    .line 87
    :cond_1
    cmpg-float v14, v13, v9

    if-gez v14, :cond_2

    move v9, v13

    .line 88
    :cond_2
    cmpl-float v14, v13, v10

    if-lez v14, :cond_3

    move v10, v13

    .line 89
    :cond_3
    cmpg-float v14, v12, v5

    if-gez v14, :cond_4

    move v5, v12

    .line 90
    :cond_4
    cmpl-float v14, v12, v6

    if-lez v14, :cond_5

    move v6, v12

    .line 91
    :cond_5
    cmpg-float v14, v13, v5

    if-gez v14, :cond_6

    move v5, v13

    .line 92
    :cond_6
    cmpl-float v14, v13, v6

    if-lez v14, :cond_7

    move v6, v13

    .line 82
    .end local v12    # "l":F
    .end local v13    # "r":F
    :cond_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 94
    .end local v11    # "i":I
    :cond_8
    mul-int/lit8 v11, v0, 0x2

    aput v5, p2, v11

    mul-int/lit8 v11, v0, 0x2

    add-int/lit8 v11, v11, 0x1

    aput v6, p2, v11

    .line 95
    mul-int/lit8 v11, v0, 0x2

    aput v7, p3, v11

    mul-int/lit8 v11, v0, 0x2

    add-int/lit8 v11, v11, 0x1

    aput v8, p3, v11

    .line 96
    mul-int/lit8 v11, v0, 0x2

    aput v9, p4, v11

    mul-int/lit8 v11, v0, 0x2

    add-int/lit8 v11, v11, 0x1

    aput v10, p4, v11

    .line 77
    .end local v2    # "start":I
    .end local v3    # "end":I
    .end local v5    # "mn":F
    .end local v6    # "mx":F
    .end local v7    # "mnL":F
    .end local v8    # "mxL":F
    .end local v9    # "mnR":F
    .end local v10    # "mxR":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_9
    move/from16 v4, p7

    .line 98
    .end local v0    # "b":I
    return-void
.end method

.method private final threads()I
    .locals 3

    .line 18
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    return v0
.end method


# virtual methods
.method public final aggregatePeaks([FIIII)[F
    .locals 20
    .param p1, "basePeaks"    # [F
    .param p2, "totalFrames"    # I
    .param p3, "startFrame"    # I
    .param p4, "endFrame"    # I
    .param p5, "pixelWidth"    # I

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "basePeaks"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    array-length v3, v0

    div-int/lit8 v3, v3, 0x2

    .line 212
    .local v3, "buckets":I
    const/4 v4, 0x1

    move/from16 v5, p5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 213
    .local v6, "pxCount":I
    mul-int/lit8 v7, v6, 0x2

    new-array v7, v7, [F

    .line 214
    .local v7, "out":[F
    sub-int v8, p4, v2

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 215
    .local v8, "span":I
    const/4 v9, 0x0

    .local v9, "px":I
    :goto_0
    if-ge v9, v6, :cond_3

    .line 216
    int-to-double v10, v2

    int-to-double v12, v9

    int-to-double v14, v6

    div-double/2addr v12, v14

    int-to-double v14, v8

    mul-double/2addr v12, v14

    add-double/2addr v10, v12

    .line 217
    .local v10, "f0":D
    int-to-double v12, v2

    int-to-double v14, v9

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    add-double v14, v14, v16

    int-to-double v4, v6

    div-double/2addr v14, v4

    int-to-double v4, v8

    mul-double/2addr v14, v4

    add-double/2addr v12, v14

    .line 218
    .local v12, "f1":D
    int-to-double v4, v1

    div-double v4, v10, v4

    int-to-double v14, v3

    mul-double/2addr v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 219
    .local v4, "b0":I
    add-int/lit8 v5, v4, 0x1

    int-to-double v14, v1

    div-double v14, v12, v14

    int-to-double v1, v3

    mul-double/2addr v14, v1

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 220
    .local v1, "b1":I
    const/4 v2, 0x0

    .local v2, "mn":F
    const/4 v5, 0x0

    .line 221
    .local v5, "mx":F
    const/4 v14, 0x0

    invoke-static {v14, v4}, Ljava/lang/Math;->max(II)I

    move-result v14

    .local v14, "b":I
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v15

    :goto_1
    if-ge v14, v15, :cond_2

    .line 222
    mul-int/lit8 v17, v14, 0x2

    aget v17, v0, v17

    .line 223
    .local v17, "vmin":F
    mul-int/lit8 v18, v14, 0x2

    const/16 v16, 0x1

    add-int/lit8 v18, v18, 0x1

    aget v18, v0, v18

    .line 224
    .local v18, "vmax":F
    cmpg-float v19, v17, v2

    if-gez v19, :cond_0

    move/from16 v2, v17

    .line 225
    :cond_0
    cmpl-float v19, v18, v5

    if-lez v19, :cond_1

    move/from16 v5, v18

    .line 221
    .end local v17    # "vmin":F
    .end local v18    # "vmax":F
    :cond_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 227
    .end local v14    # "b":I
    :cond_2
    mul-int/lit8 v14, v9, 0x2

    aput v2, v7, v14

    .line 228
    mul-int/lit8 v14, v9, 0x2

    const/4 v15, 0x1

    add-int/2addr v14, v15

    aput v5, v7, v14

    .line 215
    .end local v1    # "b1":I
    .end local v2    # "mn":F
    .end local v4    # "b0":I
    .end local v5    # "mx":F
    .end local v10    # "f0":D
    .end local v12    # "f1":D
    add-int/lit8 v9, v9, 0x1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v5, p5

    move v4, v15

    goto :goto_0

    .line 230
    .end local v9    # "px":I
    :cond_3
    return-object v7
.end method

.method public final computeAll(Lcom/multitrack/app/audio/PcmBuffer;)Lkotlin/Triple;
    .locals 28
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/audio/PcmBuffer;",
            ")",
            "Lkotlin/Triple<",
            "[F[F[F>;"
        }
    .end annotation

    const-string v0, "buf"

    move-object/from16 v9, p1

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v0

    .line 45
    .local v0, "frames":I
    int-to-double v1, v0

    const/16 v3, 0x200

    int-to-double v3, v3

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 46
    .local v10, "buckets":I
    mul-int/lit8 v1, v10, 0x2

    new-array v11, v1, [F

    .line 47
    .local v11, "mono":[F
    mul-int/lit8 v1, v10, 0x2

    new-array v12, v1, [F

    .line 48
    .local v12, "pl":[F
    mul-int/lit8 v1, v10, 0x2

    new-array v13, v1, [F

    .line 49
    .local v13, "pr":[F
    invoke-direct/range {p0 .. p0}, Lcom/multitrack/app/audio/PeakExtractor;->threads()I

    move-result v1

    invoke-static {v1, v10}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v14

    .line 50
    .local v14, "nThreads":I
    const/16 v1, 0x400

    if-lt v10, v1, :cond_3

    if-gt v14, v2, :cond_0

    move/from16 v25, v14

    goto/16 :goto_2

    .line 53
    :cond_0
    add-int v1, v10, v14

    sub-int/2addr v1, v2

    div-int v15, v1, v14

    .line 54
    .local v15, "chunk":I
    const/4 v1, 0x0

    invoke-static {v1, v14}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 234
    .local v16, "$i$f$map":I
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v8, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v17, v8

    .local v17, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    move-object v7, v1

    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .local v7, "destination$iv$iv":Ljava/util/Collection;
    const/16 v18, 0x0

    .line 235
    .local v18, "$i$f$mapTo":I
    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_0
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    move-object/from16 v1, v19

    check-cast v1, Lkotlin/collections/IntIterator;

    invoke-virtual {v1}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v20

    .line 236
    .local v20, "item$iv$iv":I
    move/from16 v21, v20

    .local v21, "t":I
    const/16 v22, 0x0

    .line 55
    .local v22, "$i$a$-map-PeakExtractor$computeAll$futures$1":I
    mul-int v23, v21, v15

    .line 56
    .local v23, "from":I
    add-int/lit8 v1, v21, 0x1

    mul-int/2addr v1, v15

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v24

    .line 57
    .local v24, "to":I
    sget-object v6, Lcom/multitrack/app/audio/PeakExtractor;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;

    move-object v1, v5

    move/from16 v2, v23

    move/from16 v3, v24

    move-object/from16 v4, p1

    move-object v9, v5

    move-object v5, v11

    move/from16 v25, v14

    move-object v14, v6

    .end local v14    # "nThreads":I
    .local v25, "nThreads":I
    move-object v6, v12

    move/from16 v26, v15

    move-object v15, v7

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .local v15, "destination$iv$iv":Ljava/util/Collection;
    .local v26, "chunk":I
    move-object v7, v13

    move-object/from16 v27, v8

    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .local v27, "$this$map$iv":Ljava/lang/Iterable;
    move v8, v0

    invoke-direct/range {v1 .. v8}, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda1;-><init>(IILcom/multitrack/app/audio/PcmBuffer;[F[F[FI)V

    invoke-interface {v14, v9}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v1

    .line 236
    .end local v21    # "t":I
    .end local v22    # "$i$a$-map-PeakExtractor$computeAll$futures$1":I
    .end local v23    # "from":I
    .end local v24    # "to":I
    invoke-interface {v15, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v9, p1

    move-object v7, v15

    move/from16 v14, v25

    move/from16 v15, v26

    move-object/from16 v8, v27

    goto :goto_0

    .line 237
    .end local v20    # "item$iv$iv":I
    .end local v25    # "nThreads":I
    .end local v26    # "chunk":I
    .end local v27    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v7    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v14    # "nThreads":I
    .local v15, "chunk":I
    :cond_1
    move-object/from16 v27, v8

    move/from16 v25, v14

    move/from16 v26, v15

    move-object v15, v7

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v14    # "nThreads":I
    .end local v15    # "chunk":I
    .end local v17    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapTo":I
    .restart local v25    # "nThreads":I
    .restart local v26    # "chunk":I
    .restart local v27    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v15

    check-cast v1, Ljava/util/List;

    .line 234
    nop

    .line 54
    .end local v16    # "$i$f$map":I
    .end local v27    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 61
    .local v1, "futures":Ljava/util/List;
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 238
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Ljava/util/concurrent/Future;

    .local v6, "it":Ljava/util/concurrent/Future;
    const/4 v7, 0x0

    .line 61
    .local v7, "$i$a$-forEach-PeakExtractor$computeAll$1":I
    invoke-interface {v6}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 238
    .end local v6    # "it":Ljava/util/concurrent/Future;
    .end local v7    # "$i$a$-forEach-PeakExtractor$computeAll$1":I
    nop

    .end local v5    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 239
    :cond_2
    nop

    .line 62
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    new-instance v2, Lkotlin/Triple;

    invoke-direct {v2, v11, v12, v13}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    .line 50
    .end local v1    # "futures":Ljava/util/List;
    .end local v25    # "nThreads":I
    .end local v26    # "chunk":I
    .restart local v14    # "nThreads":I
    :cond_3
    move/from16 v25, v14

    .line 51
    .end local v14    # "nThreads":I
    .restart local v25    # "nThreads":I
    :goto_2
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v11

    move-object v4, v12

    move-object v5, v13

    move v6, v10

    move v7, v0

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllSerial(Lcom/multitrack/app/audio/PcmBuffer;[F[F[FII)Lkotlin/Triple;

    move-result-object v1

    return-object v1
.end method

.method public final computeAllParallel(Lcom/multitrack/app/audio/PcmBuffer;I)Lkotlin/Triple;
    .locals 20
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .param p2, "threads"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/audio/PcmBuffer;",
            "I)",
            "Lkotlin/Triple<",
            "[F[F[F>;"
        }
    .end annotation

    move/from16 v0, p2

    const-string v1, "buf"

    move-object/from16 v11, p1

    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v1

    .line 133
    .local v1, "frames":I
    const/16 v2, 0x1000

    if-lt v1, v2, :cond_2

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    move/from16 v19, v1

    goto/16 :goto_1

    .line 134
    :cond_0
    int-to-double v3, v1

    const/16 v5, 0x200

    int-to-double v5, v5

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 135
    .local v12, "buckets":I
    mul-int/lit8 v3, v12, 0x2

    new-array v13, v3, [F

    .line 136
    .local v13, "mono":[F
    mul-int/lit8 v3, v12, 0x2

    new-array v14, v3, [F

    .line 137
    .local v14, "pl":[F
    mul-int/lit8 v3, v12, 0x2

    new-array v15, v3, [F

    .line 138
    .local v15, "pr":[F
    add-int v3, v12, v0

    sub-int/2addr v3, v2

    div-int v16, v3, v0

    .line 139
    .local v16, "chunk":I
    invoke-static/range {p2 .. p2}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v9

    .line 140
    .local v9, "pool":Ljava/util/concurrent/ExecutorService;
    new-instance v10, Ljava/util/concurrent/CountDownLatch;

    add-int v3, v12, v16

    sub-int/2addr v3, v2

    div-int v3, v3, v16

    invoke-direct {v10, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 141
    .local v10, "latch":Ljava/util/concurrent/CountDownLatch;
    const/4 v2, 0x0

    move v8, v2

    .line 142
    .local v8, "b0":I
    :goto_0
    if-ge v8, v12, :cond_1

    .line 143
    move v3, v8

    .line 144
    .local v3, "from":I
    add-int v2, v8, v16

    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    move-result v17

    .line 145
    .local v17, "to":I
    new-instance v7, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;

    move-object v2, v7

    move/from16 v4, v17

    move v5, v1

    move-object/from16 v6, p1

    move-object v0, v7

    move-object v7, v13

    move/from16 v18, v8

    .end local v8    # "b0":I
    .local v18, "b0":I
    move-object v8, v14

    move/from16 v19, v1

    move-object v1, v9

    .end local v9    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v1, "pool":Ljava/util/concurrent/ExecutorService;
    .local v19, "frames":I
    move-object v9, v15

    invoke-direct/range {v2 .. v10}, Lcom/multitrack/app/audio/PeakExtractor$$ExternalSyntheticLambda0;-><init>(IIILcom/multitrack/app/audio/PcmBuffer;[F[F[FLjava/util/concurrent/CountDownLatch;)V

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 169
    move/from16 v8, v17

    move/from16 v0, p2

    move-object v9, v1

    move/from16 v1, v19

    .end local v3    # "from":I
    .end local v17    # "to":I
    .end local v18    # "b0":I
    .restart local v8    # "b0":I
    goto :goto_0

    .line 171
    .end local v19    # "frames":I
    .local v1, "frames":I
    .restart local v9    # "pool":Ljava/util/concurrent/ExecutorService;
    :cond_1
    move/from16 v19, v1

    move-object v1, v9

    .end local v9    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v1, "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v19    # "frames":I
    invoke-virtual {v10}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 172
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 173
    new-instance v0, Lkotlin/Triple;

    invoke-direct {v0, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 133
    .end local v8    # "b0":I
    .end local v10    # "latch":Ljava/util/concurrent/CountDownLatch;
    .end local v12    # "buckets":I
    .end local v13    # "mono":[F
    .end local v14    # "pl":[F
    .end local v15    # "pr":[F
    .end local v16    # "chunk":I
    .end local v19    # "frames":I
    .local v1, "frames":I
    :cond_2
    move/from16 v19, v1

    .end local v1    # "frames":I
    .restart local v19    # "frames":I
    :goto_1
    invoke-virtual/range {p0 .. p1}, Lcom/multitrack/app/audio/PeakExtractor;->computeAll(Lcom/multitrack/app/audio/PcmBuffer;)Lkotlin/Triple;

    move-result-object v0

    return-object v0
.end method

.method public final computeBasePeaks(Lcom/multitrack/app/audio/PcmBuffer;)[F
    .locals 13
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;

    const-string v0, "buf"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-virtual {p1}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v0

    .line 23
    .local v0, "frames":I
    int-to-double v1, v0

    const/16 v3, 0x200

    int-to-double v3, v3

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 24
    .local v1, "buckets":I
    mul-int/lit8 v3, v1, 0x2

    new-array v3, v3, [F

    .line 25
    .local v3, "peaks":[F
    const/4 v4, 0x0

    .local v4, "b":I
    :goto_0
    if-ge v4, v1, :cond_5

    .line 26
    mul-int/lit16 v5, v4, 0x200

    .line 27
    .local v5, "start":I
    add-int/lit16 v6, v5, 0x200

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 28
    .local v6, "end":I
    const/4 v7, 0x0

    .local v7, "mn":F
    const/4 v8, 0x0

    .line 29
    .local v8, "mx":F
    move v9, v5

    .local v9, "i":I
    :goto_1
    if-ge v9, v6, :cond_4

    .line 30
    invoke-virtual {p1}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v10

    aget v10, v10, v9

    .local v10, "l":F
    invoke-virtual {p1}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v11

    aget v11, v11, v9

    .line 31
    .local v11, "r":F
    cmpg-float v12, v10, v7

    if-gez v12, :cond_0

    move v7, v10

    .line 32
    :cond_0
    cmpl-float v12, v10, v8

    if-lez v12, :cond_1

    move v8, v10

    .line 33
    :cond_1
    cmpg-float v12, v11, v7

    if-gez v12, :cond_2

    move v7, v11

    .line 34
    :cond_2
    cmpl-float v12, v11, v8

    if-lez v12, :cond_3

    move v8, v11

    .line 29
    .end local v10    # "l":F
    .end local v11    # "r":F
    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 36
    .end local v9    # "i":I
    :cond_4
    mul-int/lit8 v9, v4, 0x2

    aput v7, v3, v9

    .line 37
    mul-int/lit8 v9, v4, 0x2

    add-int/2addr v9, v2

    aput v8, v3, v9

    .line 25
    .end local v5    # "start":I
    .end local v6    # "end":I
    .end local v7    # "mn":F
    .end local v8    # "mx":F
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 39
    .end local v4    # "b":I
    :cond_5
    return-object v3
.end method

.method public final computeStereoPeaks(Lcom/multitrack/app/audio/PcmBuffer;)Lkotlin/Pair;
    .locals 17
    .param p1, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/audio/PcmBuffer;",
            ")",
            "Lkotlin/Pair<",
            "[F[F>;"
        }
    .end annotation

    const-string v0, "buf"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 181
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v0

    .line 182
    .local v0, "frames":I
    int-to-double v2, v0

    const/16 v4, 0x200

    int-to-double v4, v4

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 183
    .local v2, "buckets":I
    mul-int/lit8 v4, v2, 0x2

    new-array v4, v4, [F

    .line 184
    .local v4, "pl":[F
    mul-int/lit8 v5, v2, 0x2

    new-array v5, v5, [F

    .line 185
    .local v5, "pr":[F
    const/4 v6, 0x0

    .local v6, "b":I
    :goto_0
    if-ge v6, v2, :cond_5

    .line 186
    mul-int/lit16 v7, v6, 0x200

    .line 187
    .local v7, "start":I
    add-int/lit16 v8, v7, 0x200

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 188
    .local v8, "end":I
    const/4 v9, 0x0

    .local v9, "mnL":F
    const/4 v10, 0x0

    .local v10, "mxL":F
    const/4 v11, 0x0

    .local v11, "mnR":F
    const/4 v12, 0x0

    .line 189
    .local v12, "mxR":F
    move v13, v7

    .local v13, "i":I
    :goto_1
    if-ge v13, v8, :cond_4

    .line 190
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v14

    aget v14, v14, v13

    .line 191
    .local v14, "l":F
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v15

    aget v15, v15, v13

    .line 192
    .local v15, "r":F
    cmpg-float v16, v14, v9

    if-gez v16, :cond_0

    move v9, v14

    .line 193
    :cond_0
    cmpl-float v16, v14, v10

    if-lez v16, :cond_1

    move v10, v14

    .line 194
    :cond_1
    cmpg-float v16, v15, v11

    if-gez v16, :cond_2

    move v11, v15

    .line 195
    :cond_2
    cmpl-float v16, v15, v12

    if-lez v16, :cond_3

    move v12, v15

    .line 189
    .end local v14    # "l":F
    .end local v15    # "r":F
    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 197
    .end local v13    # "i":I
    :cond_4
    mul-int/lit8 v13, v6, 0x2

    aput v9, v4, v13

    mul-int/lit8 v13, v6, 0x2

    add-int/2addr v13, v3

    aput v10, v4, v13

    .line 198
    mul-int/lit8 v13, v6, 0x2

    aput v11, v5, v13

    mul-int/lit8 v13, v6, 0x2

    add-int/2addr v13, v3

    aput v12, v5, v13

    .line 185
    .end local v7    # "start":I
    .end local v8    # "end":I
    .end local v9    # "mnL":F
    .end local v10    # "mxL":F
    .end local v11    # "mnR":F
    .end local v12    # "mxR":F
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 200
    .end local v6    # "b":I
    :cond_5
    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    return-object v3
.end method

.method public final defaultThreads()I
    .locals 3

    .line 177
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    return v0
.end method
