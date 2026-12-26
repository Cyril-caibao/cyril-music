.class public final Lai/onnxruntime/OrtUtil;
.super Ljava/lang/Object;
.source "OrtUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lai/onnxruntime/OrtUtil$BufferTuple;
    }
.end annotation


# static fields
.field private static final logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lai/onnxruntime/OrtUtil;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OrtUtil;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capacityFromSize(I)I
    .locals 4
    .param p0, "size"    # I

    .line 471
    int-to-double v0, p0

    const-wide/high16 v2, 0x3fe8000000000000L    # 0.75

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method static convertBoxedPrimitiveToArray(Lai/onnxruntime/OnnxJavaType;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "javaType"    # Lai/onnxruntime/OnnxJavaType;
    .param p1, "data"    # Ljava/lang/Object;

    .line 426
    sget-object v0, Lai/onnxruntime/OrtUtil$1;->$SwitchMap$ai$onnxruntime$OnnxJavaType:[I

    invoke-virtual {p0}, Lai/onnxruntime/OnnxJavaType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 459
    const/4 v0, 0x0

    return-object v0

    .line 453
    :pswitch_0
    new-array v0, v2, [Z

    .line 454
    .local v0, "booleanArr":[Z
    move-object v2, p1

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v0, v1

    .line 455
    return-object v0

    .line 449
    .end local v0    # "booleanArr":[Z
    :pswitch_1
    new-array v0, v2, [J

    .line 450
    .local v0, "longArr":[J
    move-object v2, p1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    aput-wide v2, v0, v1

    .line 451
    return-object v0

    .line 445
    .end local v0    # "longArr":[J
    :pswitch_2
    new-array v0, v2, [I

    .line 446
    .local v0, "intArr":[I
    move-object v2, p1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 447
    return-object v0

    .line 441
    .end local v0    # "intArr":[I
    :pswitch_3
    new-array v0, v2, [S

    .line 442
    .local v0, "shortArr":[S
    move-object v2, p1

    check-cast v2, Ljava/lang/Short;

    invoke-virtual {v2}, Ljava/lang/Short;->shortValue()S

    move-result v2

    aput-short v2, v0, v1

    .line 443
    return-object v0

    .line 437
    .end local v0    # "shortArr":[S
    :pswitch_4
    new-array v0, v2, [B

    .line 438
    .local v0, "byteArr":[B
    move-object v2, p1

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    .line 439
    return-object v0

    .line 432
    .end local v0    # "byteArr":[B
    :pswitch_5
    new-array v0, v2, [D

    .line 433
    .local v0, "doubleArr":[D
    move-object v2, p1

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    aput-wide v2, v0, v1

    .line 434
    return-object v0

    .line 428
    .end local v0    # "doubleArr":[D
    :pswitch_6
    new-array v0, v2, [F

    .line 429
    .local v0, "floatArr":[F
    move-object v2, p1

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aput v2, v0, v1

    .line 430
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static elementCount([J)J
    .locals 7
    .param p0, "shape"    # [J

    .line 345
    const-wide/16 v0, 0x1

    .line 346
    .local v0, "count":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 347
    aget-wide v3, p0, v2

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    .line 348
    aget-wide v3, p0, v2

    mul-long/2addr v0, v3

    .line 346
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 350
    :cond_0
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "Received negative value in shape "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 351
    invoke-static {p0}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 354
    .end local v2    # "i":I
    :cond_1
    return-wide v0
.end method

.method private static flattenString([Ljava/lang/Object;Ljava/util/ArrayList;)V
    .locals 6
    .param p0, "input"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 399
    .local p1, "output":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 400
    .local v2, "i":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 401
    .local v3, "iClazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v3}, Ljava/lang/Class;->isArray()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 402
    invoke-virtual {v3}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 403
    move-object v4, v2

    check-cast v4, [Ljava/lang/Object;

    invoke-static {v4, p1}, Lai/onnxruntime/OrtUtil;->flattenString([Ljava/lang/Object;Ljava/util/ArrayList;)V

    goto :goto_1

    .line 404
    :cond_0
    invoke-virtual {v3}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v4

    const-class v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 405
    move-object v4, v2

    check-cast v4, [Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 399
    .end local v2    # "i":Ljava/lang/Object;
    .end local v3    # "iClazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 407
    .restart local v2    # "i":Ljava/lang/Object;
    .restart local v3    # "iClazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Found a non-String, non-array element type, "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 410
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Found an element type where there should have been an array. Class = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 414
    .end local v2    # "i":Ljava/lang/Object;
    .end local v3    # "iClazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_3
    return-void
.end method

.method public static flattenString(Ljava/lang/Object;)[Ljava/lang/String;
    .locals 2
    .param p0, "o"    # Ljava/lang/Object;

    .line 381
    instance-of v0, p0, [Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 382
    move-object v0, p0

    check-cast v0, [Ljava/lang/String;

    return-object v0

    .line 384
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 386
    .local v0, "output":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object v1, p0

    check-cast v1, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lai/onnxruntime/OrtUtil;->flattenString([Ljava/lang/Object;Ljava/util/ArrayList;)V

    .line 388
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1
.end method

.method public static newBooleanArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 95
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 96
    .local v0, "intShape":[I
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static newByteArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 106
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 107
    .local v0, "intShape":[I
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static newDoubleArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 161
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 162
    .local v0, "intShape":[I
    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static newFloatArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 150
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 151
    .local v0, "intShape":[I
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static newIntArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 128
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 129
    .local v0, "intShape":[I
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static newLongArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 139
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 140
    .local v0, "intShape":[I
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static newShortArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 117
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 118
    .local v0, "intShape":[I
    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static newStringArray([J)Ljava/lang/Object;
    .locals 2
    .param p0, "shape"    # [J

    .line 172
    invoke-static {p0}, Lai/onnxruntime/OrtUtil;->transformShape([J)[I

    move-result-object v0

    .line 173
    .local v0, "intShape":[I
    const-class v1, Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static prepareBuffer(Ljava/nio/Buffer;Lai/onnxruntime/OnnxJavaType;)Lai/onnxruntime/OrtUtil$BufferTuple;
    .locals 17
    .param p0, "data"    # Ljava/nio/Buffer;
    .param p1, "type"    # Lai/onnxruntime/OnnxJavaType;

    .line 483
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lai/onnxruntime/OnnxJavaType;->STRING:Lai/onnxruntime/OnnxJavaType;

    if-eq v1, v2, :cond_3

    sget-object v2, Lai/onnxruntime/OnnxJavaType;->UNKNOWN:Lai/onnxruntime/OnnxJavaType;

    if-eq v1, v2, :cond_3

    .line 487
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    int-to-long v2, v2

    iget v4, v1, Lai/onnxruntime/OnnxJavaType;->size:I

    int-to-long v4, v4

    mul-long/2addr v2, v4

    .line 488
    .local v2, "bufferSizeLong":J
    iget v4, v1, Lai/onnxruntime/OnnxJavaType;->size:I

    mul-int/lit8 v4, v4, 0x8

    const v5, 0x7fffffff

    sub-int/2addr v5, v4

    int-to-long v4, v5

    cmp-long v4, v2, v4

    if-gtz v4, :cond_2

    .line 499
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->remaining()I

    move-result v4

    iget v5, v1, Lai/onnxruntime/OnnxJavaType;->size:I

    mul-int/2addr v4, v5

    .line 501
    .local v4, "bufferSize":I
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->isDirect()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 502
    move-object/from16 v5, p0

    .line 503
    .local v5, "tmp":Ljava/nio/Buffer;
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->position()I

    move-result v6

    iget v7, v1, Lai/onnxruntime/OnnxJavaType;->size:I

    mul-int/2addr v6, v7

    .local v6, "bufferPos":I
    goto/16 :goto_1

    .line 506
    .end local v5    # "tmp":Ljava/nio/Buffer;
    .end local v6    # "bufferPos":I
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->position()I

    move-result v5

    .line 507
    .local v5, "origPosition":I
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 508
    .local v6, "buffer":Ljava/nio/ByteBuffer;
    sget-object v7, Lai/onnxruntime/OrtUtil$1;->$SwitchMap$ai$onnxruntime$OnnxJavaType:[I

    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OnnxJavaType;->ordinal()I

    move-result v8

    aget v7, v7, v8

    packed-switch v7, :pswitch_data_0

    .line 533
    :pswitch_0
    new-instance v7, Ljava/lang/IllegalStateException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Impossible to reach here, managed to cast a buffer as an incorrect type, found "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v7

    .line 530
    :pswitch_1
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Ljava/nio/LongBuffer;

    invoke-virtual {v7, v8}, Ljava/nio/LongBuffer;->put(Ljava/nio/LongBuffer;)Ljava/nio/LongBuffer;

    move-result-object v7

    .line 531
    .local v7, "tmp":Ljava/nio/Buffer;
    goto :goto_0

    .line 527
    .end local v7    # "tmp":Ljava/nio/Buffer;
    :pswitch_2
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Ljava/nio/IntBuffer;

    invoke-virtual {v7, v8}, Ljava/nio/IntBuffer;->put(Ljava/nio/IntBuffer;)Ljava/nio/IntBuffer;

    move-result-object v7

    .line 528
    .restart local v7    # "tmp":Ljava/nio/Buffer;
    goto :goto_0

    .line 524
    .end local v7    # "tmp":Ljava/nio/Buffer;
    :pswitch_3
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Ljava/nio/ShortBuffer;

    invoke-virtual {v7, v8}, Ljava/nio/ShortBuffer;->put(Ljava/nio/ShortBuffer;)Ljava/nio/ShortBuffer;

    move-result-object v7

    .line 525
    .restart local v7    # "tmp":Ljava/nio/Buffer;
    goto :goto_0

    .line 519
    .end local v7    # "tmp":Ljava/nio/Buffer;
    :pswitch_4
    move-object v7, v0

    check-cast v7, Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 520
    .restart local v7    # "tmp":Ljava/nio/Buffer;
    goto :goto_0

    .line 513
    .end local v7    # "tmp":Ljava/nio/Buffer;
    :pswitch_5
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asDoubleBuffer()Ljava/nio/DoubleBuffer;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Ljava/nio/DoubleBuffer;

    invoke-virtual {v7, v8}, Ljava/nio/DoubleBuffer;->put(Ljava/nio/DoubleBuffer;)Ljava/nio/DoubleBuffer;

    move-result-object v7

    .line 514
    .restart local v7    # "tmp":Ljava/nio/Buffer;
    goto :goto_0

    .line 510
    .end local v7    # "tmp":Ljava/nio/Buffer;
    :pswitch_6
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v7

    move-object v8, v0

    check-cast v8, Ljava/nio/FloatBuffer;

    invoke-virtual {v7, v8}, Ljava/nio/FloatBuffer;->put(Ljava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;

    move-result-object v7

    .line 511
    .restart local v7    # "tmp":Ljava/nio/Buffer;
    nop

    .line 537
    :goto_0
    invoke-virtual {v0, v5}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 538
    invoke-virtual {v7}, Ljava/nio/Buffer;->rewind()Ljava/nio/Buffer;

    .line 539
    const/4 v8, 0x0

    move-object v5, v7

    move v6, v8

    .line 542
    .end local v7    # "tmp":Ljava/nio/Buffer;
    .local v5, "tmp":Ljava/nio/Buffer;
    .local v6, "bufferPos":I
    :goto_1
    new-instance v7, Lai/onnxruntime/OrtUtil$BufferTuple;

    int-to-long v12, v4

    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->remaining()I

    move-result v8

    int-to-long v14, v8

    if-eq v5, v0, :cond_1

    const/4 v8, 0x1

    goto :goto_2

    :cond_1
    const/4 v8, 0x0

    :goto_2
    move/from16 v16, v8

    move-object v9, v7

    move-object v10, v5

    move v11, v6

    invoke-direct/range {v9 .. v16}, Lai/onnxruntime/OrtUtil$BufferTuple;-><init>(Ljava/nio/Buffer;IJJZ)V

    return-object v7

    .line 492
    .end local v4    # "bufferSize":I
    .end local v5    # "tmp":Ljava/nio/Buffer;
    .end local v6    # "bufferPos":I
    :cond_2
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cannot allocate a direct buffer of the requested size and type, size "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 494
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->remaining()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", type = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 484
    .end local v2    # "bufferSizeLong":J
    :cond_3
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot create a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " tensor from a buffer"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method private static reshape(Ljava/lang/Object;Ljava/lang/Object;I)I
    .locals 9
    .param p0, "input"    # Ljava/lang/Object;
    .param p1, "output"    # Ljava/lang/Object;
    .param p2, "position"    # I

    .line 306
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    const-string v1, "Found element type when expecting an array. Class "

    if-eqz v0, :cond_4

    .line 307
    move-object v0, p1

    check-cast v0, [Ljava/lang/Object;

    .line 308
    .local v0, "outputArray":[Ljava/lang/Object;
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 309
    .local v5, "outputElement":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    .line 310
    .local v6, "outputElementClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v6}, Ljava/lang/Class;->isArray()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 311
    invoke-virtual {v6}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v7

    .line 312
    .local v7, "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v7}, Ljava/lang/Class;->isPrimitive()Z

    move-result v8

    if-nez v8, :cond_1

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_0

    goto :goto_1

    .line 317
    :cond_0
    invoke-static {p0, v5, p2}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    move-result p2

    goto :goto_2

    .line 313
    :cond_1
    :goto_1
    invoke-static {v5}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v8

    .line 314
    .local v8, "length":I
    invoke-static {p0, p2, v5, v3, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 315
    add-int/2addr p2, v8

    .line 316
    .end local v8    # "length":I
    nop

    .line 319
    .end local v7    # "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2
    nop

    .line 308
    .end local v5    # "outputElement":Ljava/lang/Object;
    .end local v6    # "outputElementClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 320
    .restart local v5    # "outputElement":Ljava/lang/Object;
    .restart local v6    # "outputElementClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 324
    .end local v0    # "outputArray":[Ljava/lang/Object;
    .end local v5    # "outputElement":Ljava/lang/Object;
    .end local v6    # "outputElementClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_3
    nop

    .line 329
    return p2

    .line 325
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 326
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static reshape([B[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [B
    .param p1, "shape"    # [J

    .line 201
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newByteArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 202
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 203
    return-object v0
.end method

.method public static reshape([D[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [D
    .param p1, "shape"    # [J

    .line 276
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newDoubleArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 277
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 278
    return-object v0
.end method

.method public static reshape([F[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [F
    .param p1, "shape"    # [J

    .line 261
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newFloatArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 262
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 263
    return-object v0
.end method

.method public static reshape([I[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [I
    .param p1, "shape"    # [J

    .line 231
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newIntArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 232
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 233
    return-object v0
.end method

.method public static reshape([J[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [J
    .param p1, "shape"    # [J

    .line 246
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newLongArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 247
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 248
    return-object v0
.end method

.method public static reshape([Ljava/lang/String;[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [Ljava/lang/String;
    .param p1, "shape"    # [J

    .line 291
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newStringArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 292
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 293
    return-object v0
.end method

.method public static reshape([S[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [S
    .param p1, "shape"    # [J

    .line 216
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newShortArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 217
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 218
    return-object v0
.end method

.method public static reshape([Z[J)Ljava/lang/Object;
    .locals 2
    .param p0, "input"    # [Z
    .param p1, "shape"    # [J

    .line 186
    invoke-static {p1}, Lai/onnxruntime/OrtUtil;->newBooleanArray([J)Ljava/lang/Object;

    move-result-object v0

    .line 187
    .local v0, "output":Ljava/lang/Object;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lai/onnxruntime/OrtUtil;->reshape(Ljava/lang/Object;Ljava/lang/Object;I)I

    .line 188
    return-object v0
.end method

.method public static transformShape([J)[I
    .locals 7
    .param p0, "shape"    # [J

    .line 38
    array-length v0, p0

    if-eqz v0, :cond_2

    array-length v0, p0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    .line 44
    array-length v0, p0

    new-array v0, v0, [I

    .line 45
    .local v0, "newShape":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 46
    aget-wide v2, p0, v1

    .line 47
    .local v2, "curDim":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_0

    const-wide/32 v4, 0x7fffffff

    cmp-long v4, v2, v4

    if-gtz v4, :cond_0

    .line 52
    long-to-int v4, v2

    aput v4, v0, v1

    .line 45
    .end local v2    # "curDim":J
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 48
    .restart local v2    # "curDim":J
    :cond_0
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid shape for a Java array, expected non-negative entries smaller than Integer.MAX_VALUE. Found "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 50
    invoke-static {p0}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 55
    .end local v1    # "i":I
    .end local v2    # "curDim":J
    :cond_1
    return-object v0

    .line 39
    .end local v0    # "newShape":[I
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Arrays with less than 1 and greater than 8 dimensions are not supported."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static transformShape([I)[J
    .locals 7
    .param p0, "shape"    # [I

    .line 68
    array-length v0, p0

    if-eqz v0, :cond_2

    array-length v0, p0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    .line 74
    array-length v0, p0

    new-array v0, v0, [J

    .line 75
    .local v0, "newShape":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 76
    aget v2, p0, v1

    int-to-long v2, v2

    .line 77
    .local v2, "curDim":J
    const-wide/16 v4, 0x1

    cmp-long v4, v2, v4

    if-ltz v4, :cond_0

    .line 82
    aput-wide v2, v0, v1

    .line 75
    .end local v2    # "curDim":J
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 78
    .restart local v2    # "curDim":J
    :cond_0
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid shape for a Java array, expected positive entries smaller than Integer.MAX_VALUE. Found "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 80
    invoke-static {p0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 85
    .end local v1    # "i":I
    .end local v2    # "curDim":J
    :cond_1
    return-object v0

    .line 69
    .end local v0    # "newShape":[J
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Arrays with less than 1 and greater than 8 dimensions are not supported."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static validateShape([J)Z
    .locals 9
    .param p0, "shape"    # [J

    .line 365
    const/4 v0, 0x1

    .line 366
    .local v0, "valid":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge v1, v2, :cond_2

    .line 367
    aget-wide v5, p0, v1

    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-lez v2, :cond_0

    move v2, v4

    goto :goto_1

    :cond_0
    move v2, v3

    :goto_1
    and-int/2addr v0, v2

    .line 368
    aget-wide v5, p0, v1

    long-to-int v2, v5

    int-to-long v5, v2

    aget-wide v7, p0, v1

    cmp-long v2, v5, v7

    if-nez v2, :cond_1

    move v3, v4

    :cond_1
    and-int/2addr v0, v3

    .line 366
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 370
    .end local v1    # "i":I
    :cond_2
    if-eqz v0, :cond_3

    array-length v1, p0

    const/16 v2, 0x8

    if-gt v1, v2, :cond_3

    move v3, v4

    :cond_3
    return v3
.end method
