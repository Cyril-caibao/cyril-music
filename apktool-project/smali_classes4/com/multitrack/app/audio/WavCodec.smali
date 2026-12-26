.class public final Lcom/multitrack/app/audio/WavCodec;
.super Ljava/lang/Object;
.source "WavCodec.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\n\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\nJ\u001e\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\u0010J \u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00102\u0006\u0010\u0016\u001a\u00020\u0010H\u0002J \u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u0012H\u0002\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/multitrack/app/audio/WavCodec;",
        "",
        "()V",
        "clampS16",
        "",
        "v",
        "",
        "decodeWav",
        "Lcom/multitrack/app/audio/PcmBuffer;",
        "bytes",
        "",
        "encodeWav",
        "left",
        "",
        "right",
        "sampleRate",
        "",
        "readStr",
        "",
        "bb",
        "Ljava/nio/ByteBuffer;",
        "off",
        "len",
        "writeStr",
        "",
        "s",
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

.field public static final INSTANCE:Lcom/multitrack/app/audio/WavCodec;


# direct methods
.method public static synthetic $r8$lambda$LhrIBujX_HZ8DuTo8t-Ums6osAM(II[FLjava/nio/ShortBuffer;[FLkotlin/jvm/functions/Function2;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/multitrack/app/audio/WavCodec;->decodeWav$lambda$0(II[FLjava/nio/ShortBuffer;[FLkotlin/jvm/functions/Function2;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/WavCodec;

    invoke-direct {v0}, Lcom/multitrack/app/audio/WavCodec;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/WavCodec;->INSTANCE:Lcom/multitrack/app/audio/WavCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final clampS16(F)S
    .locals 2
    .param p1, "v"    # F

    .line 184
    move v0, p1

    .line 185
    .local v0, "x":F
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 186
    :cond_0
    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1

    const/high16 v0, -0x40800000    # -1.0f

    .line 187
    :cond_1
    const v1, 0x46fffe00    # 32767.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-short v1, v1

    return v1
.end method

.method private static final decodeWav$lambda$0(II[FLjava/nio/ShortBuffer;[FLkotlin/jvm/functions/Function2;Ljava/util/concurrent/CountDownLatch;)V
    .locals 3
    .param p0, "$a"    # I
    .param p1, "$b"    # I
    .param p2, "$left"    # [F
    .param p3, "$sb"    # Ljava/nio/ShortBuffer;
    .param p4, "$right"    # [F
    .param p5, "$fillPeaks"    # Lkotlin/jvm/functions/Function2;
    .param p6, "$latch"    # Ljava/util/concurrent/CountDownLatch;

    const-string v0, "$left"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$right"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$fillPeaks"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$latch"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    move v0, p0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 107
    mul-int/lit8 v1, v0, 0x2

    invoke-virtual {p3, v1}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x38000000

    mul-float/2addr v1, v2

    aput v1, p2, v0

    .line 108
    mul-int/lit8 v1, v0, 0x2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p3, v1}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    aput v1, p4, v0

    .line 106
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 110
    .end local v0    # "i":I
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p5, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    invoke-virtual {p6}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 112
    return-void
.end method

.method private final readStr(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .locals 3
    .param p1, "bb"    # Ljava/nio/ByteBuffer;
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 16
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p3, :cond_0

    add-int v2, p2, v1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 17
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method private final writeStr(Ljava/nio/ByteBuffer;ILjava/lang/String;)V
    .locals 4
    .param p1, "bb"    # Ljava/nio/ByteBuffer;
    .param p2, "off"    # I
    .param p3, "s"    # Ljava/lang/String;

    .line 21
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_0

    add-int v2, p2, v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    invoke-virtual {p1, v2, v3}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 22
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method public final decodeWav([B)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 39
    .param p1, "bytes"    # [B

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "bytes"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    array-length v2, v1

    const/16 v3, 0xc

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    return-object v4

    .line 27
    :cond_0
    invoke-static/range {p1 .. p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 28
    .local v2, "bb":Ljava/nio/ByteBuffer;
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v3, 0x0

    const/4 v5, 0x4

    invoke-direct {v0, v2, v3, v5}, Lcom/multitrack/app/audio/WavCodec;->readStr(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v6

    const-string v7, "RIFF"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16

    const/16 v6, 0x8

    invoke-direct {v0, v2, v6, v5}, Lcom/multitrack/app/audio/WavCodec;->readStr(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v6

    const-string v7, "WAVE"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    move-object v7, v2

    goto/16 :goto_d

    .line 30
    :cond_1
    const/16 v6, 0xc

    .line 31
    .local v6, "offset":I
    const/4 v7, 0x0

    .local v7, "audioFormat":I
    const/4 v8, 0x0

    .local v8, "channels":I
    const/4 v9, 0x0

    .line 32
    .local v9, "sampleRate":I
    const/4 v10, 0x0

    .line 33
    .local v10, "bits":I
    const/4 v11, -0x1

    .local v11, "dataOffset":I
    const/4 v12, 0x0

    .line 35
    .local v12, "dataLength":I
    :goto_0
    add-int/lit8 v13, v6, 0x8

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v14

    if-gt v13, v14, :cond_4

    .line 36
    invoke-direct {v0, v2, v6, v5}, Lcom/multitrack/app/audio/WavCodec;->readStr(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v13

    .line 37
    .local v13, "id":Ljava/lang/String;
    add-int/lit8 v14, v6, 0x4

    invoke-virtual {v2, v14}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v14

    .line 38
    .local v14, "size":I
    add-int/lit8 v15, v6, 0x8

    .line 39
    .local v15, "body":I
    const-string v3, "fmt "

    invoke-static {v13, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 40
    invoke-virtual {v2, v15}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v3

    const v17, 0xffff

    and-int v3, v3, v17

    .line 41
    .end local v7    # "audioFormat":I
    .local v3, "audioFormat":I
    add-int/lit8 v7, v15, 0x2

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    and-int v7, v7, v17

    .line 42
    .end local v8    # "channels":I
    .local v7, "channels":I
    add-int/lit8 v8, v15, 0x4

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v8

    .line 43
    .end local v9    # "sampleRate":I
    .local v8, "sampleRate":I
    add-int/lit8 v9, v15, 0xe

    invoke-virtual {v2, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v9

    and-int v9, v9, v17

    move v10, v9

    move v9, v8

    move v8, v7

    move v7, v3

    .end local v10    # "bits":I
    .local v9, "bits":I
    goto :goto_1

    .line 44
    .end local v3    # "audioFormat":I
    .local v7, "audioFormat":I
    .local v8, "channels":I
    .local v9, "sampleRate":I
    .restart local v10    # "bits":I
    :cond_2
    const-string v3, "data"

    invoke-static {v13, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 45
    move v11, v15

    .line 46
    move v12, v14

    .line 47
    goto :goto_2

    .line 49
    :cond_3
    :goto_1
    add-int v3, v15, v14

    and-int/lit8 v17, v14, 0x1

    add-int v6, v3, v17

    const/4 v3, 0x0

    .end local v13    # "id":Ljava/lang/String;
    .end local v14    # "size":I
    .end local v15    # "body":I
    goto :goto_0

    .line 52
    :cond_4
    :goto_2
    if-ltz v11, :cond_15

    if-lez v8, :cond_15

    if-nez v10, :cond_5

    move/from16 v32, v6

    move/from16 v33, v7

    move/from16 v34, v12

    move-object v7, v2

    goto/16 :goto_c

    .line 53
    :cond_5
    const/4 v3, 0x3

    if-ne v7, v3, :cond_6

    const/4 v3, 0x1

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    .line 54
    .local v3, "isFloat":Z
    :goto_3
    div-int/lit8 v22, v10, 0x8

    .line 55
    .local v22, "bytesPerSample":I
    div-int v23, v12, v22

    .line 56
    .local v23, "totalSamples":I
    div-int v15, v23, v8

    .line 57
    .local v15, "frames":I
    if-gtz v15, :cond_7

    return-object v4

    .line 59
    :cond_7
    new-array v4, v15, [F

    .line 60
    .local v4, "left":[F
    new-array v14, v15, [F

    .line 63
    .local v14, "right":[F
    const/16 v5, 0x10

    if-ne v10, v5, :cond_c

    const/4 v5, 0x2

    if-ne v8, v5, :cond_c

    .line 64
    invoke-virtual {v2, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 65
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v13

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v13, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v5

    .line 66
    .local v5, "sb":Ljava/nio/ShortBuffer;
    invoke-virtual {v5}, Ljava/nio/ShortBuffer;->capacity()I

    move-result v13

    const/16 v18, 0x2

    div-int/lit8 v13, v13, 0x2

    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 67
    .local v13, "n":I
    int-to-double v0, v13

    move/from16 v32, v6

    .end local v6    # "offset":I
    .local v32, "offset":I
    const/16 v6, 0x200

    move/from16 v33, v7

    .end local v7    # "audioFormat":I
    .local v33, "audioFormat":I
    int-to-double v6, v6

    div-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 68
    .local v0, "buckets":I
    mul-int/lit8 v1, v0, 0x2

    new-array v1, v1, [F

    .line 69
    .local v1, "monoP":[F
    mul-int/lit8 v6, v0, 0x2

    new-array v6, v6, [F

    .line 70
    .local v6, "lp":[F
    mul-int/lit8 v7, v0, 0x2

    new-array v7, v7, [F

    .line 71
    .local v7, "rp":[F
    new-instance v18, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;

    move-object/from16 v24, v18

    move/from16 v25, v0

    move-object/from16 v26, v4

    move-object/from16 v27, v14

    move-object/from16 v28, v1

    move-object/from16 v29, v6

    move-object/from16 v30, v7

    invoke-direct/range {v24 .. v30}, Lcom/multitrack/app/audio/WavCodec$decodeWav$fillPeaks$1;-><init>(I[F[F[F[F[F)V

    move/from16 v20, v15

    .end local v15    # "frames":I
    .local v20, "frames":I
    move-object/from16 v15, v18

    check-cast v15, Lkotlin/jvm/functions/Function2;

    .line 90
    .local v15, "fillPeaks":Lkotlin/jvm/functions/Function2;
    const/high16 v18, 0x40000

    move/from16 v21, v0

    .end local v0    # "buckets":I
    .local v21, "buckets":I
    div-int v0, v13, v18

    move/from16 v34, v12

    const/4 v12, 0x1

    .end local v12    # "dataLength":I
    .local v34, "dataLength":I
    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v12, 0x4

    invoke-static {v12, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 91
    .local v0, "threads":I
    const/4 v12, 0x1

    if-le v0, v12, :cond_a

    const/high16 v12, 0x10000

    if-ge v13, v12, :cond_8

    move/from16 v36, v0

    move-object/from16 v37, v2

    move/from16 v35, v3

    goto :goto_5

    .line 98
    :cond_8
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v12

    .line 99
    .local v12, "pool":Ljava/util/concurrent/ExecutorService;
    move/from16 v35, v3

    .end local v3    # "isFloat":Z
    .local v35, "isFloat":Z
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v3, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object/from16 v31, v3

    .line 100
    .local v31, "latch":Ljava/util/concurrent/CountDownLatch;
    add-int v3, v13, v0

    const/16 v16, 0x1

    add-int/lit8 v3, v3, -0x1

    div-int/2addr v3, v0

    .line 101
    .local v3, "chunk":I
    const/16 v16, 0x0

    move/from16 v36, v0

    move/from16 v0, v16

    .line 102
    .local v0, "from":I
    .local v36, "threads":I
    :goto_4
    if-ge v0, v13, :cond_9

    .line 103
    move/from16 v25, v0

    .line 104
    .local v25, "a":I
    move-object/from16 v37, v2

    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    .local v37, "bb":Ljava/nio/ByteBuffer;
    add-int v2, v0, v3

    invoke-static {v13, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 105
    .local v2, "b":I
    move/from16 v16, v0

    .end local v0    # "from":I
    .local v16, "from":I
    new-instance v0, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;

    move-object/from16 v24, v0

    move/from16 v26, v2

    move-object/from16 v27, v4

    move-object/from16 v28, v5

    move-object/from16 v29, v14

    move-object/from16 v30, v15

    invoke-direct/range {v24 .. v31}, Lcom/multitrack/app/audio/WavCodec$$ExternalSyntheticLambda0;-><init>(II[FLjava/nio/ShortBuffer;[FLkotlin/jvm/functions/Function2;Ljava/util/concurrent/CountDownLatch;)V

    invoke-interface {v12, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 113
    move v0, v2

    move-object/from16 v2, v37

    .end local v2    # "b":I
    .end local v16    # "from":I
    .end local v25    # "a":I
    .restart local v0    # "from":I
    goto :goto_4

    .line 115
    .end local v37    # "bb":Ljava/nio/ByteBuffer;
    .local v2, "bb":Ljava/nio/ByteBuffer;
    :cond_9
    move/from16 v16, v0

    move-object/from16 v37, v2

    .end local v0    # "from":I
    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    .restart local v16    # "from":I
    .restart local v37    # "bb":Ljava/nio/ByteBuffer;
    invoke-virtual/range {v31 .. v31}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 116
    invoke-interface {v12}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    goto :goto_7

    .line 91
    .end local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .end local v16    # "from":I
    .end local v31    # "latch":Ljava/util/concurrent/CountDownLatch;
    .end local v35    # "isFloat":Z
    .end local v36    # "threads":I
    .end local v37    # "bb":Ljava/nio/ByteBuffer;
    .local v0, "threads":I
    .restart local v2    # "bb":Ljava/nio/ByteBuffer;
    .local v3, "isFloat":Z
    :cond_a
    move/from16 v36, v0

    move-object/from16 v37, v2

    move/from16 v35, v3

    .line 92
    .end local v0    # "threads":I
    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    .end local v3    # "isFloat":Z
    .restart local v35    # "isFloat":Z
    .restart local v36    # "threads":I
    .restart local v37    # "bb":Ljava/nio/ByteBuffer;
    :goto_5
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    if-ge v0, v13, :cond_b

    .line 93
    mul-int/lit8 v2, v0, 0x2

    invoke-virtual {v5, v2}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x38000000

    mul-float/2addr v2, v3

    aput v2, v4, v0

    .line 94
    mul-int/lit8 v2, v0, 0x2

    const/4 v12, 0x1

    add-int/2addr v2, v12

    invoke-virtual {v5, v2}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v3

    aput v2, v14, v0

    .line 92
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 96
    .end local v0    # "i":I
    :cond_b
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v15, v0, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    :goto_7
    new-instance v0, Lcom/multitrack/app/audio/PcmBuffer;

    new-instance v2, Lkotlin/Triple;

    invoke-direct {v2, v1, v6, v7}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x2

    move v12, v13

    .end local v13    # "n":I
    .local v12, "n":I
    move-object v13, v0

    move-object/from16 v31, v14

    .end local v14    # "right":[F
    .local v31, "right":[F
    move v14, v9

    move/from16 v38, v20

    move-object/from16 v20, v15

    .end local v15    # "fillPeaks":Lkotlin/jvm/functions/Function2;
    .local v20, "fillPeaks":Lkotlin/jvm/functions/Function2;
    .local v38, "frames":I
    move v15, v3

    move-object/from16 v16, v4

    move-object/from16 v17, v31

    move/from16 v18, v38

    move-object/from16 v19, v2

    invoke-direct/range {v13 .. v19}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;)V

    return-object v0

    .line 63
    .end local v1    # "monoP":[F
    .end local v5    # "sb":Ljava/nio/ShortBuffer;
    .end local v20    # "fillPeaks":Lkotlin/jvm/functions/Function2;
    .end local v21    # "buckets":I
    .end local v31    # "right":[F
    .end local v32    # "offset":I
    .end local v33    # "audioFormat":I
    .end local v34    # "dataLength":I
    .end local v35    # "isFloat":Z
    .end local v36    # "threads":I
    .end local v37    # "bb":Ljava/nio/ByteBuffer;
    .end local v38    # "frames":I
    .restart local v2    # "bb":Ljava/nio/ByteBuffer;
    .restart local v3    # "isFloat":Z
    .local v6, "offset":I
    .local v7, "audioFormat":I
    .local v12, "dataLength":I
    .restart local v14    # "right":[F
    .local v15, "frames":I
    :cond_c
    move-object/from16 v37, v2

    move/from16 v35, v3

    move/from16 v32, v6

    move/from16 v33, v7

    move/from16 v34, v12

    move-object/from16 v31, v14

    move/from16 v38, v15

    .line 121
    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    .end local v3    # "isFloat":Z
    .end local v6    # "offset":I
    .end local v7    # "audioFormat":I
    .end local v12    # "dataLength":I
    .end local v14    # "right":[F
    .end local v15    # "frames":I
    .restart local v31    # "right":[F
    .restart local v32    # "offset":I
    .restart local v33    # "audioFormat":I
    .restart local v34    # "dataLength":I
    .restart local v35    # "isFloat":Z
    .restart local v37    # "bb":Ljava/nio/ByteBuffer;
    .restart local v38    # "frames":I
    move v0, v11

    .line 122
    .local v0, "pos":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    move/from16 v2, v38

    .end local v38    # "frames":I
    .local v2, "frames":I
    if-ge v1, v2, :cond_13

    .line 123
    const/4 v3, 0x0

    .local v3, "c":I
    :goto_9
    if-ge v3, v8, :cond_12

    .line 124
    const/4 v5, 0x0

    .line 125
    .local v5, "v":F
    nop

    .line 126
    const/16 v6, 0x10

    if-ne v10, v6, :cond_d

    move-object/from16 v7, v37

    .end local v37    # "bb":Ljava/nio/ByteBuffer;
    .local v7, "bb":Ljava/nio/ByteBuffer;
    invoke-virtual {v7, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x47000000    # 32768.0f

    div-float v5, v12, v13

    goto :goto_a

    .line 127
    .end local v7    # "bb":Ljava/nio/ByteBuffer;
    .restart local v37    # "bb":Ljava/nio/ByteBuffer;
    :cond_d
    move-object/from16 v7, v37

    .end local v37    # "bb":Ljava/nio/ByteBuffer;
    .restart local v7    # "bb":Ljava/nio/ByteBuffer;
    const/16 v12, 0x18

    if-ne v10, v12, :cond_f

    .line 128
    invoke-virtual {v7, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v12

    and-int/lit16 v12, v12, 0xff

    .line 129
    .local v12, "b0":I
    add-int/lit8 v13, v0, 0x1

    invoke-virtual {v7, v13}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v13

    and-int/lit16 v13, v13, 0xff

    .line 130
    .local v13, "b1":I
    add-int/lit8 v14, v0, 0x2

    invoke-virtual {v7, v14}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v14

    and-int/lit16 v14, v14, 0xff

    .line 131
    .local v14, "b2":I
    shl-int/lit8 v15, v13, 0x8

    or-int/2addr v15, v12

    shl-int/lit8 v16, v14, 0x10

    or-int v15, v15, v16

    .line 132
    .local v15, "s":I
    const/high16 v16, 0x800000

    and-int v16, v15, v16

    if-eqz v16, :cond_e

    const/high16 v16, -0x1000000

    or-int v15, v15, v16

    .line 133
    :cond_e
    int-to-float v6, v15

    const/high16 v16, 0x4b000000    # 8388608.0f

    div-float v5, v6, v16

    .end local v12    # "b0":I
    .end local v13    # "b1":I
    .end local v14    # "b2":I
    .end local v15    # "s":I
    goto :goto_a

    .line 135
    :cond_f
    const/16 v6, 0x20

    if-ne v10, v6, :cond_10

    if-eqz v35, :cond_10

    invoke-virtual {v7, v0}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v5

    goto :goto_a

    .line 136
    :cond_10
    if-ne v10, v6, :cond_11

    invoke-virtual {v7, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    int-to-float v6, v6

    const/high16 v12, 0x4f000000

    div-float v5, v6, v12

    .line 138
    :cond_11
    :goto_a
    add-int v0, v0, v22

    .line 139
    packed-switch v3, :pswitch_data_0

    .line 142
    aget v6, v4, v1

    add-int/lit8 v12, v8, -0x1

    int-to-float v12, v12

    div-float v12, v5, v12

    add-float/2addr v6, v12

    aput v6, v4, v1

    .line 143
    aget v6, v31, v1

    add-int/lit8 v12, v8, -0x1

    int-to-float v12, v12

    div-float v12, v5, v12

    add-float/2addr v6, v12

    aput v6, v31, v1

    goto :goto_b

    .line 140
    :pswitch_0
    aput v5, v31, v1

    goto :goto_b

    .line 139
    :pswitch_1
    aput v5, v4, v1

    .line 123
    .end local v5    # "v":F
    :goto_b
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v37, v7

    goto/16 :goto_9

    .end local v7    # "bb":Ljava/nio/ByteBuffer;
    .restart local v37    # "bb":Ljava/nio/ByteBuffer;
    :cond_12
    move-object/from16 v7, v37

    .line 122
    .end local v3    # "c":I
    .end local v37    # "bb":Ljava/nio/ByteBuffer;
    .restart local v7    # "bb":Ljava/nio/ByteBuffer;
    add-int/lit8 v1, v1, 0x1

    move/from16 v38, v2

    goto/16 :goto_8

    .end local v7    # "bb":Ljava/nio/ByteBuffer;
    .restart local v37    # "bb":Ljava/nio/ByteBuffer;
    :cond_13
    move-object/from16 v7, v37

    .line 148
    .end local v1    # "i":I
    .end local v37    # "bb":Ljava/nio/ByteBuffer;
    .restart local v7    # "bb":Ljava/nio/ByteBuffer;
    const/4 v1, 0x1

    if-ne v8, v1, :cond_14

    const/16 v29, 0xe

    const/16 v30, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v24, v4

    move-object/from16 v25, v31

    invoke-static/range {v24 .. v30}, Lkotlin/collections/ArraysKt;->copyInto$default([F[FIIIILjava/lang/Object;)[F

    .line 149
    :cond_14
    new-instance v1, Lcom/multitrack/app/audio/PcmBuffer;

    const/16 v20, 0x20

    const/16 v21, 0x0

    const/4 v15, 0x2

    const/16 v19, 0x0

    move-object v13, v1

    move v14, v9

    move-object/from16 v16, v4

    move-object/from16 v17, v31

    move/from16 v18, v2

    invoke-direct/range {v13 .. v21}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1

    .line 52
    .end local v0    # "pos":I
    .end local v4    # "left":[F
    .end local v22    # "bytesPerSample":I
    .end local v23    # "totalSamples":I
    .end local v31    # "right":[F
    .end local v32    # "offset":I
    .end local v33    # "audioFormat":I
    .end local v34    # "dataLength":I
    .end local v35    # "isFloat":Z
    .local v2, "bb":Ljava/nio/ByteBuffer;
    .restart local v6    # "offset":I
    .local v7, "audioFormat":I
    .local v12, "dataLength":I
    :cond_15
    move/from16 v32, v6

    move/from16 v33, v7

    move/from16 v34, v12

    move-object v7, v2

    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    .end local v6    # "offset":I
    .end local v12    # "dataLength":I
    .local v7, "bb":Ljava/nio/ByteBuffer;
    .restart local v32    # "offset":I
    .restart local v33    # "audioFormat":I
    .restart local v34    # "dataLength":I
    :goto_c
    return-object v4

    .line 28
    .end local v7    # "bb":Ljava/nio/ByteBuffer;
    .end local v8    # "channels":I
    .end local v9    # "sampleRate":I
    .end local v10    # "bits":I
    .end local v11    # "dataOffset":I
    .end local v32    # "offset":I
    .end local v33    # "audioFormat":I
    .end local v34    # "dataLength":I
    .restart local v2    # "bb":Ljava/nio/ByteBuffer;
    :cond_16
    move-object v7, v2

    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    .restart local v7    # "bb":Ljava/nio/ByteBuffer;
    :goto_d
    return-object v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final encodeWav([F[FI)[B
    .locals 9
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sampleRate"    # I

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    array-length v0, p1

    array-length v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 155
    .local v0, "frames":I
    const/4 v1, 0x4

    .line 156
    .local v1, "blockAlign":I
    mul-int v2, v0, v1

    .line 157
    .local v2, "dataSize":I
    add-int/lit8 v3, v2, 0x2c

    new-array v3, v3, [B

    .line 158
    .local v3, "buf":[B
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 160
    .local v4, "bb":Ljava/nio/ByteBuffer;
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v5, 0x0

    const-string v6, "RIFF"

    invoke-direct {p0, v4, v5, v6}, Lcom/multitrack/app/audio/WavCodec;->writeStr(Ljava/nio/ByteBuffer;ILjava/lang/String;)V

    .line 161
    add-int/lit8 v5, v2, 0x24

    const/4 v6, 0x4

    invoke-virtual {v4, v6, v5}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 162
    const/16 v5, 0x8

    const-string v6, "WAVE"

    invoke-direct {p0, v4, v5, v6}, Lcom/multitrack/app/audio/WavCodec;->writeStr(Ljava/nio/ByteBuffer;ILjava/lang/String;)V

    .line 163
    const/16 v5, 0xc

    const-string v6, "fmt "

    invoke-direct {p0, v4, v5, v6}, Lcom/multitrack/app/audio/WavCodec;->writeStr(Ljava/nio/ByteBuffer;ILjava/lang/String;)V

    .line 164
    const/16 v5, 0x10

    invoke-virtual {v4, v5, v5}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 165
    const/16 v6, 0x14

    const/4 v7, 0x1

    invoke-virtual {v4, v6, v7}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 166
    const/16 v6, 0x16

    const/4 v7, 0x2

    invoke-virtual {v4, v6, v7}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 167
    const/16 v6, 0x18

    invoke-virtual {v4, v6, p3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 168
    const/16 v6, 0x1c

    mul-int v7, p3, v1

    invoke-virtual {v4, v6, v7}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 169
    const/16 v6, 0x20

    int-to-short v7, v1

    invoke-virtual {v4, v6, v7}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 170
    const/16 v6, 0x22

    invoke-virtual {v4, v6, v5}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 171
    const-string v5, "data"

    const/16 v6, 0x24

    invoke-direct {p0, v4, v6, v5}, Lcom/multitrack/app/audio/WavCodec;->writeStr(Ljava/nio/ByteBuffer;ILjava/lang/String;)V

    .line 172
    const/16 v5, 0x28

    invoke-virtual {v4, v5, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 174
    const/16 v5, 0x2c

    .line 175
    .local v5, "pos":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v0, :cond_0

    .line 176
    aget v7, p1, v6

    invoke-direct {p0, v7}, Lcom/multitrack/app/audio/WavCodec;->clampS16(F)S

    move-result v7

    invoke-virtual {v4, v5, v7}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 177
    add-int/lit8 v7, v5, 0x2

    aget v8, p2, v6

    invoke-direct {p0, v8}, Lcom/multitrack/app/audio/WavCodec;->clampS16(F)S

    move-result v8

    invoke-virtual {v4, v7, v8}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    add-int/lit8 v5, v5, 0x4

    .line 178
    nop

    .line 175
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 180
    .end local v6    # "i":I
    :cond_0
    return-object v3
.end method
