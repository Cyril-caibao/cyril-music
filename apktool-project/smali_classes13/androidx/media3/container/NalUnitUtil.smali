.class public final Landroidx/media3/container/NalUnitUtil;
.super Ljava/lang/Object;
.source "NalUnitUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/container/NalUnitUtil$SpsData;,
        Landroidx/media3/container/NalUnitUtil$H265SpsData;,
        Landroidx/media3/container/NalUnitUtil$PpsData;
    }
.end annotation


# static fields
.field public static final ASPECT_RATIO_IDC_VALUES:[F

.field public static final EXTENDED_SAR:I = 0xff

.field private static final H264_NAL_UNIT_TYPE_SEI:I = 0x6

.field private static final H264_NAL_UNIT_TYPE_SPS:I = 0x7

.field private static final H265_NAL_UNIT_TYPE_PREFIX_SEI:I = 0x27

.field public static final NAL_START_CODE:[B

.field public static final NAL_UNIT_TYPE_AUD:I = 0x9

.field public static final NAL_UNIT_TYPE_IDR:I = 0x5

.field public static final NAL_UNIT_TYPE_NON_IDR:I = 0x1

.field public static final NAL_UNIT_TYPE_PARTITION_A:I = 0x2

.field public static final NAL_UNIT_TYPE_PPS:I = 0x8

.field public static final NAL_UNIT_TYPE_PREFIX:I = 0xe

.field public static final NAL_UNIT_TYPE_SEI:I = 0x6

.field public static final NAL_UNIT_TYPE_SPS:I = 0x7

.field private static final TAG:Ljava/lang/String; = "NalUnitUtil"

.field private static scratchEscapePositions:[I

.field private static final scratchEscapePositionsLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 207
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/media3/container/NalUnitUtil;->NAL_START_CODE:[B

    .line 213
    const/16 v0, 0x11

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Landroidx/media3/container/NalUnitUtil;->ASPECT_RATIO_IDC_VALUES:[F

    .line 238
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositionsLock:Ljava/lang/Object;

    .line 244
    const/16 v0, 0xa

    new-array v0, v0, [I

    sput-object v0, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositions:[I

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f8ba2e9
        0x3f68ba2f
        0x3fba2e8c
        0x3f9b26ca
        0x400ba2e9
        0x3fe8ba2f
        0x403a2e8c
        0x401b26ca
        0x3fd1745d
        0x3fae8ba3
        0x3ff83e10
        0x3fcede62
        0x3faaaaab
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 1050
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1052
    return-void
.end method

.method public static clearPrefixFlags([Z)V
    .locals 2
    .param p0, "prefixFlags"    # [Z

    .line 884
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 885
    const/4 v1, 0x1

    aput-boolean v0, p0, v1

    .line 886
    const/4 v1, 0x2

    aput-boolean v0, p0, v1

    .line 887
    return-void
.end method

.method public static discardToSps(Ljava/nio/ByteBuffer;)V
    .locals 6
    .param p0, "data"    # Ljava/nio/ByteBuffer;

    .line 303
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 304
    .local v0, "length":I
    const/4 v1, 0x0

    .line 305
    .local v1, "consecutiveZeros":I
    const/4 v2, 0x0

    .line 306
    .local v2, "offset":I
    :goto_0
    add-int/lit8 v3, v2, 0x1

    if-ge v3, v0, :cond_3

    .line 307
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    .line 308
    .local v3, "value":I
    const/4 v4, 0x3

    if-ne v1, v4, :cond_0

    .line 309
    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    and-int/lit8 v4, v4, 0x1f

    const/4 v5, 0x7

    if-ne v4, v5, :cond_1

    .line 311
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 312
    .local v4, "offsetData":Ljava/nio/ByteBuffer;
    add-int/lit8 v5, v2, -0x3

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 313
    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 314
    const/4 v5, 0x0

    invoke-virtual {p0, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 315
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 316
    return-void

    .line 318
    .end local v4    # "offsetData":Ljava/nio/ByteBuffer;
    :cond_0
    if-nez v3, :cond_1

    .line 319
    add-int/lit8 v1, v1, 0x1

    .line 321
    :cond_1
    if-eqz v3, :cond_2

    .line 322
    const/4 v1, 0x0

    .line 324
    :cond_2
    nop

    .end local v3    # "value":I
    add-int/lit8 v2, v2, 0x1

    .line 325
    goto :goto_0

    .line 327
    :cond_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 328
    return-void
.end method

.method public static findNalUnit([BII[Z)I
    .locals 7
    .param p0, "data"    # [B
    .param p1, "startOffset"    # I
    .param p2, "endOffset"    # I
    .param p3, "prefixFlags"    # [Z

    .line 822
    sub-int v0, p2, p1

    .line 824
    .local v0, "length":I
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 825
    if-nez v0, :cond_1

    .line 826
    return p2

    .line 829
    :cond_1
    aget-boolean v3, p3, v1

    if-eqz v3, :cond_2

    .line 830
    invoke-static {p3}, Landroidx/media3/container/NalUnitUtil;->clearPrefixFlags([Z)V

    .line 831
    add-int/lit8 v1, p1, -0x3

    return v1

    .line 832
    :cond_2
    if-le v0, v2, :cond_3

    aget-boolean v3, p3, v2

    if-eqz v3, :cond_3

    aget-byte v3, p0, p1

    if-ne v3, v2, :cond_3

    .line 833
    invoke-static {p3}, Landroidx/media3/container/NalUnitUtil;->clearPrefixFlags([Z)V

    .line 834
    add-int/lit8 v1, p1, -0x2

    return v1

    .line 835
    :cond_3
    const/4 v3, 0x2

    if-le v0, v3, :cond_4

    aget-boolean v4, p3, v3

    if-eqz v4, :cond_4

    aget-byte v4, p0, p1

    if-nez v4, :cond_4

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    if-ne v4, v2, :cond_4

    .line 839
    invoke-static {p3}, Landroidx/media3/container/NalUnitUtil;->clearPrefixFlags([Z)V

    .line 840
    add-int/lit8 v1, p1, -0x1

    return v1

    .line 843
    :cond_4
    add-int/lit8 v4, p2, -0x1

    .line 846
    .local v4, "limit":I
    add-int/lit8 v5, p1, 0x2

    .local v5, "i":I
    :goto_1
    if-ge v5, v4, :cond_7

    .line 847
    aget-byte v6, p0, v5

    and-int/lit16 v6, v6, 0xfe

    if-eqz v6, :cond_5

    goto :goto_2

    .line 850
    :cond_5
    add-int/lit8 v6, v5, -0x2

    aget-byte v6, p0, v6

    if-nez v6, :cond_6

    add-int/lit8 v6, v5, -0x1

    aget-byte v6, p0, v6

    if-nez v6, :cond_6

    aget-byte v6, p0, v5

    if-ne v6, v2, :cond_6

    .line 851
    invoke-static {p3}, Landroidx/media3/container/NalUnitUtil;->clearPrefixFlags([Z)V

    .line 852
    add-int/lit8 v1, v5, -0x2

    return v1

    .line 856
    :cond_6
    add-int/lit8 v5, v5, -0x2

    .line 846
    :goto_2
    add-int/lit8 v5, v5, 0x3

    goto :goto_1

    .line 861
    .end local v5    # "i":I
    :cond_7
    nop

    .line 862
    if-le v0, v3, :cond_9

    .line 863
    add-int/lit8 v5, p2, -0x3

    aget-byte v5, p0, v5

    if-nez v5, :cond_8

    add-int/lit8 v5, p2, -0x2

    aget-byte v5, p0, v5

    if-nez v5, :cond_8

    add-int/lit8 v5, p2, -0x1

    aget-byte v5, p0, v5

    if-ne v5, v2, :cond_8

    move v5, v2

    goto :goto_3

    :cond_8
    move v5, v1

    goto :goto_3

    .line 864
    :cond_9
    if-ne v0, v3, :cond_b

    .line 865
    aget-boolean v5, p3, v3

    if-eqz v5, :cond_a

    add-int/lit8 v5, p2, -0x2

    aget-byte v5, p0, v5

    if-nez v5, :cond_a

    add-int/lit8 v5, p2, -0x1

    aget-byte v5, p0, v5

    if-ne v5, v2, :cond_a

    move v5, v2

    goto :goto_3

    :cond_a
    move v5, v1

    goto :goto_3

    .line 866
    :cond_b
    aget-boolean v5, p3, v2

    if-eqz v5, :cond_c

    add-int/lit8 v5, p2, -0x1

    aget-byte v5, p0, v5

    if-ne v5, v2, :cond_c

    move v5, v2

    goto :goto_3

    :cond_c
    move v5, v1

    :goto_3
    aput-boolean v5, p3, v1

    .line 868
    nop

    .line 869
    if-le v0, v2, :cond_e

    .line 870
    add-int/lit8 v5, p2, -0x2

    aget-byte v5, p0, v5

    if-nez v5, :cond_d

    add-int/lit8 v5, p2, -0x1

    aget-byte v5, p0, v5

    if-nez v5, :cond_d

    move v5, v2

    goto :goto_4

    :cond_d
    move v5, v1

    goto :goto_4

    .line 871
    :cond_e
    aget-boolean v5, p3, v3

    if-eqz v5, :cond_f

    add-int/lit8 v5, p2, -0x1

    aget-byte v5, p0, v5

    if-nez v5, :cond_f

    move v5, v2

    goto :goto_4

    :cond_f
    move v5, v1

    :goto_4
    aput-boolean v5, p3, v2

    .line 873
    add-int/lit8 v5, p2, -0x1

    aget-byte v5, p0, v5

    if-nez v5, :cond_10

    move v1, v2

    :cond_10
    aput-boolean v1, p3, v3

    .line 875
    return p2
.end method

.method private static findNextUnescapeIndex([BII)I
    .locals 3
    .param p0, "bytes"    # [B
    .param p1, "offset"    # I
    .param p2, "limit"    # I

    .line 890
    move v0, p1

    .local v0, "i":I
    :goto_0
    add-int/lit8 v1, p2, -0x2

    if-ge v0, v1, :cond_1

    .line 891
    aget-byte v1, p0, v0

    if-nez v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    if-nez v1, :cond_0

    add-int/lit8 v1, v0, 0x2

    aget-byte v1, p0, v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 892
    return v0

    .line 890
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 895
    .end local v0    # "i":I
    :cond_1
    return p2
.end method

.method public static getH265NalUnitType([BI)I
    .locals 1
    .param p0, "data"    # [B
    .param p1, "offset"    # I

    .line 367
    add-int/lit8 v0, p1, 0x3

    aget-byte v0, p0, v0

    and-int/lit8 v0, v0, 0x7e

    shr-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static getNalUnitType([BI)I
    .locals 1
    .param p0, "data"    # [B
    .param p1, "offset"    # I

    .line 355
    add-int/lit8 v0, p1, 0x3

    aget-byte v0, p0, v0

    and-int/lit8 v0, v0, 0x1f

    return v0
.end method

.method public static isNalUnitSei(Ljava/lang/String;B)Z
    .locals 3
    .param p0, "mimeType"    # Ljava/lang/String;
    .param p1, "nalUnitHeaderFirstByte"    # B

    .line 340
    const-string/jumbo v0, "video/avc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    and-int/lit8 v0, p1, 0x1f

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1

    .line 342
    :cond_0
    const-string/jumbo v0, "video/hevc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    and-int/lit8 v0, p1, 0x7e

    shr-int/2addr v0, v1

    const/16 v2, 0x27

    if-ne v0, v2, :cond_2

    :cond_1
    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 340
    :goto_0
    return v1
.end method

.method public static parseH265SpsNalUnit([BII)Landroidx/media3/container/NalUnitUtil$H265SpsData;
    .locals 1
    .param p0, "nalData"    # [B
    .param p1, "nalOffset"    # I
    .param p2, "nalLimit"    # I

    .line 597
    add-int/lit8 v0, p1, 0x2

    invoke-static {p0, v0, p2}, Landroidx/media3/container/NalUnitUtil;->parseH265SpsNalUnitPayload([BII)Landroidx/media3/container/NalUnitUtil$H265SpsData;

    move-result-object v0

    return-object v0
.end method

.method public static parseH265SpsNalUnitPayload([BII)Landroidx/media3/container/NalUnitUtil$H265SpsData;
    .locals 42
    .param p0, "nalData"    # [B
    .param p1, "nalOffset"    # I
    .param p2, "nalLimit"    # I

    .line 611
    new-instance v0, Landroidx/media3/container/ParsableNalUnitBitArray;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/container/ParsableNalUnitBitArray;-><init>([BII)V

    .line 612
    .local v0, "data":Landroidx/media3/container/ParsableNalUnitBitArray;
    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 613
    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v5

    .line 614
    .local v5, "maxSubLayersMinus1":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 615
    const/4 v6, 0x2

    invoke-virtual {v0, v6}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v25

    .line 616
    .local v25, "generalProfileSpace":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v26

    .line 617
    .local v26, "generalTierFlag":Z
    const/4 v7, 0x5

    invoke-virtual {v0, v7}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v27

    .line 618
    .local v27, "generalProfileIdc":I
    const/4 v7, 0x0

    .line 619
    .local v7, "generalProfileCompatibilityFlags":I
    const/4 v8, 0x0

    move/from16 v28, v7

    .end local v7    # "generalProfileCompatibilityFlags":I
    .local v8, "i":I
    .local v28, "generalProfileCompatibilityFlags":I
    :goto_0
    const/16 v7, 0x20

    const/4 v9, 0x1

    if-ge v8, v7, :cond_1

    .line 620
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 621
    shl-int v7, v9, v8

    or-int v7, v28, v7

    move/from16 v28, v7

    .line 619
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 624
    .end local v8    # "i":I
    :cond_1
    const/4 v7, 0x6

    new-array v15, v7, [I

    .line 625
    .local v15, "constraintBytes":[I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    array-length v8, v15

    const/16 v10, 0x8

    if-ge v7, v8, :cond_2

    .line 626
    invoke-virtual {v0, v10}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v8

    aput v8, v15, v7

    .line 625
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 628
    .end local v7    # "i":I
    :cond_2
    invoke-virtual {v0, v10}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v29

    .line 629
    .local v29, "generalLevelIdc":I
    const/4 v7, 0x0

    .line 630
    .local v7, "toSkip":I
    const/4 v8, 0x0

    move v14, v7

    .end local v7    # "toSkip":I
    .restart local v8    # "i":I
    .local v14, "toSkip":I
    :goto_2
    if-ge v8, v5, :cond_5

    .line 631
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 632
    add-int/lit8 v14, v14, 0x59

    .line 634
    :cond_3
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 635
    add-int/lit8 v14, v14, 0x8

    .line 630
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 638
    .end local v8    # "i":I
    :cond_5
    invoke-virtual {v0, v14}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 639
    if-lez v5, :cond_6

    .line 640
    rsub-int/lit8 v7, v5, 0x8

    mul-int/2addr v7, v6

    invoke-virtual {v0, v7}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 642
    :cond_6
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v30

    .line 643
    .local v30, "seqParameterSetId":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v13

    .line 644
    .local v13, "chromaFormatIdc":I
    if-ne v13, v4, :cond_7

    .line 645
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 647
    :cond_7
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v7

    .line 648
    .local v7, "frameWidth":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v8

    .line 649
    .local v8, "frameHeight":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v11

    if-eqz v11, :cond_b

    .line 650
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v11

    .line 651
    .local v11, "confWinLeftOffset":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v12

    .line 652
    .local v12, "confWinRightOffset":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v16

    .line 653
    .local v16, "confWinTopOffset":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v17

    .line 655
    .local v17, "confWinBottomOffset":I
    if-eq v13, v9, :cond_9

    if-ne v13, v6, :cond_8

    goto :goto_3

    :cond_8
    move/from16 v18, v9

    goto :goto_4

    :cond_9
    :goto_3
    move/from16 v18, v6

    .line 656
    .local v18, "subWidthC":I
    :goto_4
    if-ne v13, v9, :cond_a

    move/from16 v19, v6

    goto :goto_5

    :cond_a
    move/from16 v19, v9

    .line 657
    .local v19, "subHeightC":I
    :goto_5
    add-int v20, v11, v12

    mul-int v20, v20, v18

    sub-int v7, v7, v20

    .line 658
    add-int v20, v16, v17

    mul-int v20, v20, v19

    sub-int v8, v8, v20

    move/from16 v31, v7

    goto :goto_6

    .line 649
    .end local v11    # "confWinLeftOffset":I
    .end local v12    # "confWinRightOffset":I
    .end local v16    # "confWinTopOffset":I
    .end local v17    # "confWinBottomOffset":I
    .end local v18    # "subWidthC":I
    .end local v19    # "subHeightC":I
    :cond_b
    move/from16 v31, v7

    .line 660
    .end local v7    # "frameWidth":I
    .local v31, "frameWidth":I
    :goto_6
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v32

    .line 661
    .local v32, "bitDepthLumaMinus8":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v33

    .line 662
    .local v33, "bitDepthChromaMinus8":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v34

    .line 663
    .local v34, "log2MaxPicOrderCntLsbMinus4":I
    const/4 v7, -0x1

    .line 665
    .local v7, "maxNumReorderPics":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v11

    if-eqz v11, :cond_c

    const/4 v11, 0x0

    goto :goto_7

    :cond_c
    move v11, v5

    :goto_7
    move v12, v7

    .end local v7    # "maxNumReorderPics":I
    .local v11, "i":I
    .local v12, "maxNumReorderPics":I
    :goto_8
    if-gt v11, v5, :cond_d

    .line 666
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 668
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v7

    invoke-static {v7, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 669
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 665
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    .line 671
    .end local v11    # "i":I
    :cond_d
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 672
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 673
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 674
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 675
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 676
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 678
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v35

    .line 679
    .local v35, "scalingListEnabled":Z
    if-eqz v35, :cond_e

    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_e

    .line 680
    invoke-static {v0}, Landroidx/media3/container/NalUnitUtil;->skipH265ScalingList(Landroidx/media3/container/ParsableNalUnitBitArray;)V

    .line 682
    :cond_e
    invoke-virtual {v0, v6}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 683
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_f

    .line 685
    invoke-virtual {v0, v10}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 686
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 687
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 688
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 690
    :cond_f
    invoke-static {v0}, Landroidx/media3/container/NalUnitUtil;->skipShortTermReferencePictureSets(Landroidx/media3/container/ParsableNalUnitBitArray;)V

    .line 691
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_10

    .line 692
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v7

    .line 693
    .local v7, "numLongTermRefPicsSps":I
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_9
    if-ge v11, v7, :cond_10

    .line 694
    add-int/lit8 v16, v34, 0x4

    .line 696
    .local v16, "ltRefPicPocLsbSpsLength":I
    add-int/lit8 v9, v16, 0x1

    invoke-virtual {v0, v9}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 693
    .end local v16    # "ltRefPicPocLsbSpsLength":I
    add-int/lit8 v11, v11, 0x1

    const/4 v9, 0x1

    goto :goto_9

    .line 699
    .end local v7    # "numLongTermRefPicsSps":I
    .end local v11    # "i":I
    :cond_10
    invoke-virtual {v0, v6}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 700
    const/4 v7, -0x1

    .line 701
    .local v7, "colorSpace":I
    const/4 v9, -0x1

    .line 702
    .local v9, "colorRange":I
    const/4 v11, -0x1

    .line 703
    .local v11, "colorTransfer":I
    const/high16 v16, 0x3f800000    # 1.0f

    .line 704
    .local v16, "pixelWidthHeightRatio":F
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v18

    if-eqz v18, :cond_1b

    .line 705
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v18

    if-eqz v18, :cond_14

    .line 706
    invoke-virtual {v0, v10}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v6

    .line 707
    .local v6, "aspectRatioIdc":I
    const/16 v10, 0xff

    if-ne v6, v10, :cond_12

    .line 708
    const/16 v10, 0x10

    invoke-virtual {v0, v10}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v4

    .line 709
    .local v4, "sarWidth":I
    invoke-virtual {v0, v10}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v10

    .line 710
    .local v10, "sarHeight":I
    if-eqz v4, :cond_11

    if-eqz v10, :cond_11

    .line 711
    int-to-float v1, v4

    int-to-float v2, v10

    div-float v16, v1, v2

    .line 713
    .end local v4    # "sarWidth":I
    .end local v10    # "sarHeight":I
    :cond_11
    goto :goto_a

    :cond_12
    sget-object v1, Landroidx/media3/container/NalUnitUtil;->ASPECT_RATIO_IDC_VALUES:[F

    array-length v1, v1

    if-ge v6, v1, :cond_13

    .line 714
    sget-object v1, Landroidx/media3/container/NalUnitUtil;->ASPECT_RATIO_IDC_VALUES:[F

    aget v1, v1, v6

    move/from16 v16, v1

    .end local v16    # "pixelWidthHeightRatio":F
    .local v1, "pixelWidthHeightRatio":F
    goto :goto_a

    .line 716
    .end local v1    # "pixelWidthHeightRatio":F
    .restart local v16    # "pixelWidthHeightRatio":F
    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected aspect_ratio_idc value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NalUnitUtil"

    invoke-static {v2, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 719
    .end local v6    # "aspectRatioIdc":I
    :cond_14
    :goto_a
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 720
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 722
    :cond_15
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 723
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 725
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v6, 0x1

    goto :goto_b

    :cond_16
    const/4 v6, 0x2

    :goto_b
    move v1, v6

    .line 726
    .end local v9    # "colorRange":I
    .local v1, "colorRange":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 727
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v4

    .line 728
    .local v4, "colorPrimaries":I
    invoke-virtual {v0, v2}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v6

    .line 729
    .local v6, "transferCharacteristics":I
    invoke-virtual {v0, v2}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 731
    invoke-static {v4}, Landroidx/media3/common/ColorInfo;->isoColorPrimariesToColorSpace(I)I

    move-result v2

    .line 732
    .end local v7    # "colorSpace":I
    .local v2, "colorSpace":I
    nop

    .line 733
    invoke-static {v6}, Landroidx/media3/common/ColorInfo;->isoTransferCharacteristicsToColorTransfer(I)I

    move-result v7

    move v9, v1

    move v11, v7

    move v7, v2

    .end local v11    # "colorTransfer":I
    .local v7, "colorTransfer":I
    goto :goto_c

    .line 726
    .end local v2    # "colorSpace":I
    .end local v4    # "colorPrimaries":I
    .end local v6    # "transferCharacteristics":I
    .local v7, "colorSpace":I
    .restart local v11    # "colorTransfer":I
    :cond_17
    move v9, v1

    .line 736
    .end local v1    # "colorRange":I
    .restart local v9    # "colorRange":I
    :cond_18
    :goto_c
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 737
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 738
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 740
    :cond_19
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 741
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 744
    mul-int/lit8 v8, v8, 0x2

    move v1, v7

    move v2, v8

    move v4, v9

    move v6, v11

    move/from16 v36, v16

    goto :goto_d

    .line 741
    :cond_1a
    move v1, v7

    move v2, v8

    move v4, v9

    move v6, v11

    move/from16 v36, v16

    goto :goto_d

    .line 704
    :cond_1b
    move v1, v7

    move v2, v8

    move v4, v9

    move v6, v11

    move/from16 v36, v16

    .line 748
    .end local v7    # "colorSpace":I
    .end local v8    # "frameHeight":I
    .end local v9    # "colorRange":I
    .end local v11    # "colorTransfer":I
    .end local v16    # "pixelWidthHeightRatio":F
    .local v1, "colorSpace":I
    .local v2, "frameHeight":I
    .local v4, "colorRange":I
    .local v6, "colorTransfer":I
    .local v36, "pixelWidthHeightRatio":F
    :goto_d
    new-instance v37, Landroidx/media3/container/NalUnitUtil$H265SpsData;

    move-object/from16 v7, v37

    move/from16 v8, v25

    move/from16 v9, v26

    move/from16 v10, v27

    move/from16 v11, v28

    move/from16 v38, v12

    .end local v12    # "maxNumReorderPics":I
    .local v38, "maxNumReorderPics":I
    move v12, v13

    move/from16 v39, v13

    .end local v13    # "chromaFormatIdc":I
    .local v39, "chromaFormatIdc":I
    move/from16 v13, v32

    move/from16 v40, v14

    .end local v14    # "toSkip":I
    .local v40, "toSkip":I
    move/from16 v14, v33

    move-object/from16 v41, v15

    .end local v15    # "constraintBytes":[I
    .local v41, "constraintBytes":[I
    move/from16 v16, v29

    move/from16 v17, v30

    move/from16 v18, v31

    move/from16 v19, v2

    move/from16 v20, v36

    move/from16 v21, v38

    move/from16 v22, v1

    move/from16 v23, v4

    move/from16 v24, v6

    invoke-direct/range {v7 .. v24}, Landroidx/media3/container/NalUnitUtil$H265SpsData;-><init>(IZIIIII[IIIIIFIIII)V

    return-object v37
.end method

.method public static parsePpsNalUnit([BII)Landroidx/media3/container/NalUnitUtil$PpsData;
    .locals 1
    .param p0, "nalData"    # [B
    .param p1, "nalOffset"    # I
    .param p2, "nalLimit"    # I

    .line 778
    add-int/lit8 v0, p1, 0x1

    invoke-static {p0, v0, p2}, Landroidx/media3/container/NalUnitUtil;->parsePpsNalUnitPayload([BII)Landroidx/media3/container/NalUnitUtil$PpsData;

    move-result-object v0

    return-object v0
.end method

.method public static parsePpsNalUnitPayload([BII)Landroidx/media3/container/NalUnitUtil$PpsData;
    .locals 5
    .param p0, "nalData"    # [B
    .param p1, "nalOffset"    # I
    .param p2, "nalLimit"    # I

    .line 791
    new-instance v0, Landroidx/media3/container/ParsableNalUnitBitArray;

    invoke-direct {v0, p0, p1, p2}, Landroidx/media3/container/ParsableNalUnitBitArray;-><init>([BII)V

    .line 792
    .local v0, "data":Landroidx/media3/container/ParsableNalUnitBitArray;
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v1

    .line 793
    .local v1, "picParameterSetId":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v2

    .line 794
    .local v2, "seqParameterSetId":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 795
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v3

    .line 796
    .local v3, "bottomFieldPicOrderInFramePresentFlag":Z
    new-instance v4, Landroidx/media3/container/NalUnitUtil$PpsData;

    invoke-direct {v4, v1, v2, v3}, Landroidx/media3/container/NalUnitUtil$PpsData;-><init>(IIZ)V

    return-object v4
.end method

.method public static parseSpsNalUnit([BII)Landroidx/media3/container/NalUnitUtil$SpsData;
    .locals 1
    .param p0, "nalData"    # [B
    .param p1, "nalOffset"    # I
    .param p2, "nalLimit"    # I

    .line 380
    add-int/lit8 v0, p1, 0x1

    invoke-static {p0, v0, p2}, Landroidx/media3/container/NalUnitUtil;->parseSpsNalUnitPayload([BII)Landroidx/media3/container/NalUnitUtil$SpsData;

    move-result-object v0

    return-object v0
.end method

.method public static parseSpsNalUnitPayload([BII)Landroidx/media3/container/NalUnitUtil$SpsData;
    .locals 49
    .param p0, "nalData"    # [B
    .param p1, "nalOffset"    # I
    .param p2, "nalLimit"    # I

    .line 393
    new-instance v0, Landroidx/media3/container/ParsableNalUnitBitArray;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/container/ParsableNalUnitBitArray;-><init>([BII)V

    .line 394
    .local v0, "data":Landroidx/media3/container/ParsableNalUnitBitArray;
    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v15

    .line 395
    .local v15, "profileIdc":I
    invoke-virtual {v0, v4}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v26

    .line 396
    .local v26, "constraintsFlagsAndReservedZero2Bits":I
    invoke-virtual {v0, v4}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v27

    .line 397
    .local v27, "levelIdc":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v28

    .line 399
    .local v28, "seqParameterSetId":I
    const/4 v5, 0x1

    .line 400
    .local v5, "chromaFormatIdc":I
    const/4 v6, 0x0

    .line 401
    .local v6, "separateColorPlaneFlag":Z
    const/4 v7, 0x0

    .line 402
    .local v7, "bitDepthLumaMinus8":I
    const/4 v8, 0x0

    .line 403
    .local v8, "bitDepthChromaMinus8":I
    const/16 v9, 0x56

    const/16 v10, 0x2c

    const/16 v11, 0xf4

    const/16 v12, 0x7a

    const/16 v13, 0x6e

    const/4 v14, 0x3

    const/16 v4, 0x64

    if-eq v15, v4, :cond_1

    if-eq v15, v13, :cond_1

    if-eq v15, v12, :cond_1

    if-eq v15, v11, :cond_1

    if-eq v15, v10, :cond_1

    const/16 v11, 0x53

    if-eq v15, v11, :cond_1

    if-eq v15, v9, :cond_1

    const/16 v11, 0x76

    if-eq v15, v11, :cond_1

    const/16 v11, 0x80

    if-eq v15, v11, :cond_1

    const/16 v11, 0x8a

    if-ne v15, v11, :cond_0

    goto :goto_0

    :cond_0
    move v4, v5

    move/from16 v29, v6

    move/from16 v30, v7

    move/from16 v31, v8

    goto :goto_4

    .line 413
    :cond_1
    :goto_0
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v5

    .line 414
    if-ne v5, v14, :cond_2

    .line 415
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v6

    .line 417
    :cond_2
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v7

    .line 418
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v8

    .line 419
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 420
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v11

    .line 421
    .local v11, "seqScalingMatrixPresentFlag":Z
    if-eqz v11, :cond_6

    .line 422
    if-eq v5, v14, :cond_3

    const/16 v19, 0x8

    goto :goto_1

    :cond_3
    const/16 v19, 0xc

    :goto_1
    move/from16 v20, v19

    .line 423
    .local v20, "limit":I
    const/16 v19, 0x0

    move/from16 v12, v19

    .local v12, "i":I
    :goto_2
    move/from16 v13, v20

    .end local v20    # "limit":I
    .local v13, "limit":I
    if-ge v12, v13, :cond_6

    .line 424
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v20

    .line 425
    .local v20, "seqScalingListPresentFlag":Z
    if-eqz v20, :cond_5

    .line 426
    const/4 v4, 0x6

    if-ge v12, v4, :cond_4

    const/16 v4, 0x10

    goto :goto_3

    :cond_4
    const/16 v4, 0x40

    :goto_3
    invoke-static {v0, v4}, Landroidx/media3/container/NalUnitUtil;->skipScalingList(Landroidx/media3/container/ParsableNalUnitBitArray;I)V

    .line 423
    .end local v20    # "seqScalingListPresentFlag":Z
    :cond_5
    add-int/lit8 v12, v12, 0x1

    move/from16 v20, v13

    const/16 v4, 0x64

    const/16 v13, 0x6e

    goto :goto_2

    .line 432
    .end local v11    # "seqScalingMatrixPresentFlag":Z
    .end local v12    # "i":I
    .end local v13    # "limit":I
    :cond_6
    move v4, v5

    move/from16 v29, v6

    move/from16 v30, v7

    move/from16 v31, v8

    .end local v5    # "chromaFormatIdc":I
    .end local v6    # "separateColorPlaneFlag":Z
    .end local v7    # "bitDepthLumaMinus8":I
    .end local v8    # "bitDepthChromaMinus8":I
    .local v4, "chromaFormatIdc":I
    .local v29, "separateColorPlaneFlag":Z
    .local v30, "bitDepthLumaMinus8":I
    .local v31, "bitDepthChromaMinus8":I
    :goto_4
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v5

    add-int/lit8 v32, v5, 0x4

    .line 433
    .local v32, "frameNumLength":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v13

    .line 434
    .local v13, "picOrderCntType":I
    const/4 v5, 0x0

    .line 435
    .local v5, "picOrderCntLsbLength":I
    const/4 v6, 0x0

    .line 436
    .local v6, "deltaPicOrderAlwaysZeroFlag":Z
    const/4 v7, 0x1

    if-nez v13, :cond_7

    .line 438
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v8

    add-int/lit8 v5, v8, 0x4

    move/from16 v33, v5

    move/from16 v34, v6

    goto :goto_6

    .line 439
    :cond_7
    if-ne v13, v7, :cond_9

    .line 440
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v6

    .line 441
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    .line 442
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    .line 443
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v8

    int-to-long v11, v8

    .line 444
    .local v11, "numRefFramesInPicOrderCntCycle":J
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_5
    int-to-long v9, v8

    cmp-long v9, v9, v11

    if-gez v9, :cond_8

    .line 445
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 444
    add-int/lit8 v8, v8, 0x1

    const/16 v9, 0x56

    const/16 v10, 0x2c

    goto :goto_5

    :cond_8
    move/from16 v33, v5

    move/from16 v34, v6

    goto :goto_6

    .line 439
    .end local v8    # "i":I
    .end local v11    # "numRefFramesInPicOrderCntCycle":J
    :cond_9
    move/from16 v33, v5

    move/from16 v34, v6

    .line 448
    .end local v5    # "picOrderCntLsbLength":I
    .end local v6    # "deltaPicOrderAlwaysZeroFlag":Z
    .local v33, "picOrderCntLsbLength":I
    .local v34, "deltaPicOrderAlwaysZeroFlag":Z
    :goto_6
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v35

    .line 449
    .local v35, "maxNumRefFrames":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 451
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v5

    add-int/lit8 v36, v5, 0x1

    .line 452
    .local v36, "picWidthInMbs":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v5

    add-int/lit8 v37, v5, 0x1

    .line 453
    .local v37, "picHeightInMapUnits":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v38

    .line 454
    .local v38, "frameMbsOnlyFlag":Z
    rsub-int/lit8 v5, v38, 0x2

    mul-int v39, v5, v37

    .line 455
    .local v39, "frameHeightInMbs":I
    if-nez v38, :cond_a

    .line 456
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 459
    :cond_a
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 460
    mul-int/lit8 v5, v36, 0x10

    .line 461
    .local v5, "frameWidth":I
    mul-int/lit8 v6, v39, 0x10

    .line 462
    .local v6, "frameHeight":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v40

    .line 463
    .local v40, "frameCroppingFlag":Z
    if-eqz v40, :cond_e

    .line 464
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v9

    .line 465
    .local v9, "frameCropLeftOffset":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v10

    .line 466
    .local v10, "frameCropRightOffset":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v11

    .line 467
    .local v11, "frameCropTopOffset":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v12

    .line 470
    .local v12, "frameCropBottomOffset":I
    if-nez v4, :cond_b

    .line 471
    const/16 v24, 0x1

    .line 472
    .local v24, "cropUnitX":I
    rsub-int/lit8 v25, v38, 0x2

    .local v25, "cropUnitY":I
    goto :goto_9

    .line 474
    .end local v24    # "cropUnitX":I
    .end local v25    # "cropUnitY":I
    :cond_b
    if-ne v4, v14, :cond_c

    move/from16 v24, v7

    goto :goto_7

    :cond_c
    const/16 v24, 0x2

    .line 475
    .local v24, "subWidthC":I
    :goto_7
    if-ne v4, v7, :cond_d

    const/16 v25, 0x2

    goto :goto_8

    :cond_d
    move/from16 v25, v7

    .line 476
    .local v25, "subHeightC":I
    :goto_8
    move/from16 v41, v24

    .line 477
    .local v41, "cropUnitX":I
    rsub-int/lit8 v42, v38, 0x2

    mul-int v42, v42, v25

    move/from16 v24, v41

    move/from16 v25, v42

    .line 479
    .end local v41    # "cropUnitX":I
    .local v24, "cropUnitX":I
    .local v25, "cropUnitY":I
    :goto_9
    add-int v41, v9, v10

    mul-int v41, v41, v24

    sub-int v5, v5, v41

    .line 480
    add-int v41, v11, v12

    mul-int v41, v41, v25

    sub-int v6, v6, v41

    move/from16 v41, v5

    move/from16 v42, v6

    goto :goto_a

    .line 463
    .end local v9    # "frameCropLeftOffset":I
    .end local v10    # "frameCropRightOffset":I
    .end local v11    # "frameCropTopOffset":I
    .end local v12    # "frameCropBottomOffset":I
    .end local v24    # "cropUnitX":I
    .end local v25    # "cropUnitY":I
    :cond_e
    move/from16 v41, v5

    move/from16 v42, v6

    .line 483
    .end local v5    # "frameWidth":I
    .end local v6    # "frameHeight":I
    .local v41, "frameWidth":I
    .local v42, "frameHeight":I
    :goto_a
    const/4 v5, -0x1

    .line 484
    .local v5, "colorSpace":I
    const/4 v6, -0x1

    .line 485
    .local v6, "colorRange":I
    const/4 v9, -0x1

    .line 486
    .local v9, "colorTransfer":I
    const/high16 v10, 0x3f800000    # 1.0f

    .line 497
    .local v10, "pixelWidthHeightRatio":F
    const/16 v11, 0x2c

    if-eq v15, v11, :cond_f

    const/16 v11, 0x56

    if-eq v15, v11, :cond_f

    const/16 v11, 0x64

    if-eq v15, v11, :cond_f

    const/16 v11, 0x6e

    if-eq v15, v11, :cond_f

    const/16 v11, 0x7a

    if-eq v15, v11, :cond_f

    const/16 v11, 0xf4

    if-ne v15, v11, :cond_10

    :cond_f
    and-int/lit8 v11, v26, 0x10

    if-eqz v11, :cond_10

    .line 498
    const/4 v11, 0x0

    goto :goto_b

    .line 499
    :cond_10
    const/16 v11, 0x10

    :goto_b
    nop

    .line 500
    .local v11, "maxNumReorderFrames":I
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v12

    if-eqz v12, :cond_1f

    .line 502
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v12

    .line 503
    .local v12, "aspectRatioInfoPresentFlag":Z
    if-eqz v12, :cond_14

    .line 504
    const/16 v7, 0x8

    invoke-virtual {v0, v7}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v8

    .line 505
    .local v8, "aspectRatioIdc":I
    const/16 v7, 0xff

    if-ne v8, v7, :cond_12

    .line 506
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v14

    .line 507
    .local v14, "sarWidth":I
    invoke-virtual {v0, v7}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v7

    .line 508
    .local v7, "sarHeight":I
    if-eqz v14, :cond_11

    if-eqz v7, :cond_11

    .line 509
    int-to-float v1, v14

    int-to-float v2, v7

    div-float v10, v1, v2

    .line 511
    .end local v7    # "sarHeight":I
    .end local v14    # "sarWidth":I
    :cond_11
    goto :goto_c

    :cond_12
    sget-object v1, Landroidx/media3/container/NalUnitUtil;->ASPECT_RATIO_IDC_VALUES:[F

    array-length v1, v1

    if-ge v8, v1, :cond_13

    .line 512
    sget-object v1, Landroidx/media3/container/NalUnitUtil;->ASPECT_RATIO_IDC_VALUES:[F

    aget v10, v1, v8

    goto :goto_c

    .line 514
    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected aspect_ratio_idc value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NalUnitUtil"

    invoke-static {v2, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 517
    .end local v8    # "aspectRatioIdc":I
    :cond_14
    :goto_c
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 518
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 520
    :cond_15
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 521
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 523
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v7, 0x1

    goto :goto_d

    :cond_16
    const/4 v7, 0x2

    :goto_d
    move v6, v7

    .line 524
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 525
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v2

    .line 526
    .local v2, "colorPrimaries":I
    invoke-virtual {v0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBits(I)I

    move-result v7

    .line 527
    .local v7, "transferCharacteristics":I
    invoke-virtual {v0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 529
    invoke-static {v2}, Landroidx/media3/common/ColorInfo;->isoColorPrimariesToColorSpace(I)I

    move-result v5

    .line 530
    nop

    .line 531
    invoke-static {v7}, Landroidx/media3/common/ColorInfo;->isoTransferCharacteristicsToColorTransfer(I)I

    move-result v9

    .line 534
    .end local v2    # "colorPrimaries":I
    .end local v7    # "transferCharacteristics":I
    :cond_17
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 535
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 536
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 538
    :cond_18
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 539
    const/16 v1, 0x41

    invoke-virtual {v0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 541
    :cond_19
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    .line 542
    .local v1, "nalHrdParametersPresent":Z
    if-eqz v1, :cond_1a

    .line 543
    invoke-static {v0}, Landroidx/media3/container/NalUnitUtil;->skipHrdParameters(Landroidx/media3/container/ParsableNalUnitBitArray;)V

    .line 545
    :cond_1a
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v2

    .line 546
    .local v2, "vclHrdParametersPresent":Z
    if-eqz v2, :cond_1b

    .line 547
    invoke-static {v0}, Landroidx/media3/container/NalUnitUtil;->skipHrdParameters(Landroidx/media3/container/ParsableNalUnitBitArray;)V

    .line 549
    :cond_1b
    if-nez v1, :cond_1c

    if-eqz v2, :cond_1d

    .line 550
    :cond_1c
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 552
    :cond_1d
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 553
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v7

    if-eqz v7, :cond_1e

    .line 554
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 555
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 556
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 557
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 558
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 559
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v11

    .line 560
    invoke-virtual {v0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move v1, v5

    move v2, v6

    move/from16 v43, v9

    move/from16 v44, v10

    move/from16 v45, v11

    goto :goto_e

    .line 553
    :cond_1e
    move v1, v5

    move v2, v6

    move/from16 v43, v9

    move/from16 v44, v10

    move/from16 v45, v11

    goto :goto_e

    .line 500
    .end local v1    # "nalHrdParametersPresent":Z
    .end local v2    # "vclHrdParametersPresent":Z
    .end local v12    # "aspectRatioInfoPresentFlag":Z
    :cond_1f
    move v1, v5

    move v2, v6

    move/from16 v43, v9

    move/from16 v44, v10

    move/from16 v45, v11

    .line 564
    .end local v5    # "colorSpace":I
    .end local v6    # "colorRange":I
    .end local v9    # "colorTransfer":I
    .end local v10    # "pixelWidthHeightRatio":F
    .end local v11    # "maxNumReorderFrames":I
    .local v1, "colorSpace":I
    .local v2, "colorRange":I
    .local v43, "colorTransfer":I
    .local v44, "pixelWidthHeightRatio":F
    .local v45, "maxNumReorderFrames":I
    :goto_e
    new-instance v46, Landroidx/media3/container/NalUnitUtil$SpsData;

    move-object/from16 v5, v46

    move v6, v15

    move/from16 v7, v26

    move/from16 v8, v27

    move/from16 v9, v28

    move/from16 v10, v35

    move/from16 v11, v41

    move/from16 v12, v42

    move/from16 v47, v13

    .end local v13    # "picOrderCntType":I
    .local v47, "picOrderCntType":I
    move/from16 v13, v44

    move/from16 v14, v30

    move/from16 v48, v15

    .end local v15    # "profileIdc":I
    .local v48, "profileIdc":I
    move/from16 v15, v31

    move/from16 v16, v29

    move/from16 v17, v38

    move/from16 v18, v32

    move/from16 v19, v47

    move/from16 v20, v33

    move/from16 v21, v34

    move/from16 v22, v1

    move/from16 v23, v2

    move/from16 v24, v43

    move/from16 v25, v45

    invoke-direct/range {v5 .. v25}, Landroidx/media3/container/NalUnitUtil$SpsData;-><init>(IIIIIIIFIIZZIIIZIIII)V

    return-object v46
.end method

.method private static skipH265ScalingList(Landroidx/media3/container/ParsableNalUnitBitArray;)V
    .locals 6
    .param p0, "bitArray"    # Landroidx/media3/container/ParsableNalUnitBitArray;

    .line 927
    const/4 v0, 0x0

    .local v0, "sizeId":I
    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_5

    .line 928
    const/4 v2, 0x0

    .local v2, "matrixId":I
    :goto_1
    const/4 v3, 0x6

    if-ge v2, v3, :cond_4

    .line 929
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_0

    .line 931
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    goto :goto_3

    .line 933
    :cond_0
    shl-int/lit8 v3, v0, 0x1

    add-int/2addr v3, v1

    shl-int v3, v4, v3

    const/16 v5, 0x40

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 934
    .local v3, "coefNum":I
    if-le v0, v4, :cond_1

    .line 936
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    .line 938
    :cond_1
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    if-ge v5, v3, :cond_2

    .line 939
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    .line 938
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 928
    .end local v3    # "coefNum":I
    .end local v5    # "i":I
    :cond_2
    :goto_3
    const/4 v3, 0x3

    if-ne v0, v3, :cond_3

    move v4, v3

    :cond_3
    add-int/2addr v2, v4

    goto :goto_1

    .line 927
    .end local v2    # "matrixId":I
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 944
    .end local v0    # "sizeId":I
    :cond_5
    return-void
.end method

.method private static skipHrdParameters(Landroidx/media3/container/ParsableNalUnitBitArray;)V
    .locals 2
    .param p0, "data"    # Landroidx/media3/container/ParsableNalUnitBitArray;

    .line 912
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 913
    .local v0, "codedPictureBufferCount":I
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 914
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 915
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 916
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 917
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 914
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 923
    .end local v1    # "i":I
    :cond_0
    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBits(I)V

    .line 924
    return-void
.end method

.method private static skipScalingList(Landroidx/media3/container/ParsableNalUnitBitArray;I)V
    .locals 5
    .param p0, "bitArray"    # Landroidx/media3/container/ParsableNalUnitBitArray;
    .param p1, "size"    # I

    .line 899
    const/16 v0, 0x8

    .line 900
    .local v0, "lastScale":I
    const/16 v1, 0x8

    .line 901
    .local v1, "nextScale":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p1, :cond_2

    .line 902
    if-eqz v1, :cond_0

    .line 903
    invoke-virtual {p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    move-result v3

    .line 904
    .local v3, "deltaScale":I
    add-int v4, v0, v3

    add-int/lit16 v4, v4, 0x100

    rem-int/lit16 v4, v4, 0x100

    move v1, v4

    .line 906
    .end local v3    # "deltaScale":I
    :cond_0
    if-nez v1, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    move v0, v3

    .line 901
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 908
    .end local v2    # "i":I
    :cond_2
    return-void
.end method

.method private static skipShortTermReferencePictureSets(Landroidx/media3/container/ParsableNalUnitBitArray;)V
    .locals 21
    .param p0, "bitArray"    # Landroidx/media3/container/ParsableNalUnitBitArray;

    .line 953
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v0

    .line 958
    .local v0, "numShortTermRefPicSets":I
    const/4 v1, -0x1

    .line 959
    .local v1, "previousNumNegativePics":I
    const/4 v2, -0x1

    .line 960
    .local v2, "previousNumPositivePics":I
    const/4 v3, 0x0

    new-array v4, v3, [I

    .line 961
    .local v4, "previousDeltaPocS0":[I
    new-array v5, v3, [I

    .line 962
    .local v5, "previousDeltaPocS1":[I
    const/4 v6, 0x0

    .local v6, "stRpsIdx":I
    :goto_0
    if-ge v6, v0, :cond_12

    .line 968
    const/4 v7, 0x1

    if-eqz v6, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v7

    goto :goto_1

    :cond_0
    move v8, v3

    .line 969
    .local v8, "interRefPicSetPredictionFlag":Z
    :goto_1
    if-eqz v8, :cond_d

    .line 970
    add-int v9, v1, v2

    .line 972
    .local v9, "previousNumDeltaPocs":I
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v10

    .line 973
    .local v10, "deltaRpsSign":I
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v11

    add-int/2addr v11, v7

    .line 974
    .local v11, "absDeltaRps":I
    mul-int/lit8 v12, v10, 0x2

    rsub-int/lit8 v12, v12, 0x1

    mul-int/2addr v12, v11

    .line 976
    .local v12, "deltaRps":I
    add-int/lit8 v13, v9, 0x1

    new-array v13, v13, [Z

    .line 977
    .local v13, "useDeltaFlags":[Z
    const/4 v14, 0x0

    .local v14, "j":I
    :goto_2
    if-gt v14, v9, :cond_2

    .line 978
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v15

    if-nez v15, :cond_1

    .line 979
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readBit()Z

    move-result v15

    aput-boolean v15, v13, v14

    goto :goto_3

    .line 982
    :cond_1
    aput-boolean v7, v13, v14

    .line 977
    :goto_3
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 988
    .end local v14    # "j":I
    :cond_2
    const/4 v7, 0x0

    .line 989
    .local v7, "i":I
    add-int/lit8 v14, v9, 0x1

    new-array v14, v14, [I

    .line 990
    .local v14, "deltaPocS0":[I
    add-int/lit8 v15, v9, 0x1

    new-array v15, v15, [I

    .line 991
    .local v15, "deltaPocS1":[I
    add-int/lit8 v16, v2, -0x1

    .local v16, "j":I
    :goto_4
    if-ltz v16, :cond_4

    .line 992
    aget v17, v5, v16

    add-int v17, v17, v12

    .line 993
    .local v17, "dPoc":I
    if-gez v17, :cond_3

    add-int v18, v1, v16

    aget-boolean v18, v13, v18

    if-eqz v18, :cond_3

    .line 994
    add-int/lit8 v18, v7, 0x1

    .end local v7    # "i":I
    .local v18, "i":I
    aput v17, v14, v7

    move/from16 v7, v18

    .line 991
    .end local v17    # "dPoc":I
    .end local v18    # "i":I
    .restart local v7    # "i":I
    :cond_3
    add-int/lit8 v16, v16, -0x1

    goto :goto_4

    .line 997
    .end local v16    # "j":I
    :cond_4
    if-gez v12, :cond_5

    aget-boolean v16, v13, v9

    if-eqz v16, :cond_5

    .line 998
    add-int/lit8 v16, v7, 0x1

    .end local v7    # "i":I
    .local v16, "i":I
    aput v12, v14, v7

    move/from16 v7, v16

    .line 1000
    .end local v16    # "i":I
    .restart local v7    # "i":I
    :cond_5
    const/16 v16, 0x0

    move/from16 v3, v16

    .local v3, "j":I
    :goto_5
    if-ge v3, v1, :cond_7

    .line 1001
    aget v17, v4, v3

    add-int v17, v17, v12

    .line 1002
    .restart local v17    # "dPoc":I
    if-gez v17, :cond_6

    aget-boolean v18, v13, v3

    if-eqz v18, :cond_6

    .line 1003
    add-int/lit8 v18, v7, 0x1

    .end local v7    # "i":I
    .restart local v18    # "i":I
    aput v17, v14, v7

    move/from16 v7, v18

    .line 1000
    .end local v17    # "dPoc":I
    .end local v18    # "i":I
    .restart local v7    # "i":I
    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 1006
    .end local v3    # "j":I
    :cond_7
    move v3, v7

    .line 1007
    .local v3, "numNegativePics":I
    invoke-static {v14, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v14

    .line 1009
    const/4 v7, 0x0

    .line 1010
    add-int/lit8 v17, v1, -0x1

    .local v17, "j":I
    :goto_6
    if-ltz v17, :cond_9

    .line 1011
    aget v18, v4, v17

    add-int v18, v18, v12

    .line 1012
    .local v18, "dPoc":I
    if-lez v18, :cond_8

    aget-boolean v19, v13, v17

    if-eqz v19, :cond_8

    .line 1013
    add-int/lit8 v19, v7, 0x1

    .end local v7    # "i":I
    .local v19, "i":I
    aput v18, v15, v7

    move/from16 v7, v19

    .line 1010
    .end local v18    # "dPoc":I
    .end local v19    # "i":I
    .restart local v7    # "i":I
    :cond_8
    add-int/lit8 v17, v17, -0x1

    goto :goto_6

    .line 1016
    .end local v17    # "j":I
    :cond_9
    if-lez v12, :cond_a

    aget-boolean v17, v13, v9

    if-eqz v17, :cond_a

    .line 1017
    add-int/lit8 v17, v7, 0x1

    .end local v7    # "i":I
    .local v17, "i":I
    aput v12, v15, v7

    move/from16 v7, v17

    .line 1019
    .end local v17    # "i":I
    .restart local v7    # "i":I
    :cond_a
    const/16 v17, 0x0

    move/from16 v20, v17

    move/from16 v17, v0

    move/from16 v0, v20

    .local v0, "j":I
    .local v17, "numShortTermRefPicSets":I
    :goto_7
    if-ge v0, v2, :cond_c

    .line 1020
    aget v18, v5, v0

    add-int v18, v18, v12

    .line 1021
    .restart local v18    # "dPoc":I
    if-lez v18, :cond_b

    add-int v19, v1, v0

    aget-boolean v19, v13, v19

    if-eqz v19, :cond_b

    .line 1022
    add-int/lit8 v19, v7, 0x1

    .end local v7    # "i":I
    .restart local v19    # "i":I
    aput v18, v15, v7

    move/from16 v7, v19

    .line 1019
    .end local v18    # "dPoc":I
    .end local v19    # "i":I
    .restart local v7    # "i":I
    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 1025
    .end local v0    # "j":I
    :cond_c
    move v0, v7

    .line 1026
    .local v0, "numPositivePics":I
    invoke-static {v15, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v7

    .line 1027
    .end local v9    # "previousNumDeltaPocs":I
    .end local v10    # "deltaRpsSign":I
    .end local v11    # "absDeltaRps":I
    .end local v12    # "deltaRps":I
    .end local v13    # "useDeltaFlags":[Z
    .end local v15    # "deltaPocS1":[I
    .local v7, "deltaPocS1":[I
    goto :goto_c

    .line 1028
    .end local v3    # "numNegativePics":I
    .end local v7    # "deltaPocS1":[I
    .end local v14    # "deltaPocS0":[I
    .end local v17    # "numShortTermRefPicSets":I
    .local v0, "numShortTermRefPicSets":I
    :cond_d
    move/from16 v17, v0

    .end local v0    # "numShortTermRefPicSets":I
    .restart local v17    # "numShortTermRefPicSets":I
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v3

    .line 1029
    .restart local v3    # "numNegativePics":I
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v0

    .line 1030
    .local v0, "numPositivePics":I
    new-array v14, v3, [I

    .line 1031
    .restart local v14    # "deltaPocS0":[I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_8
    if-ge v9, v3, :cond_f

    .line 1032
    nop

    .line 1033
    if-lez v9, :cond_e

    add-int/lit8 v10, v9, -0x1

    aget v10, v14, v10

    goto :goto_9

    :cond_e
    const/4 v10, 0x0

    :goto_9
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v11

    add-int/2addr v11, v7

    sub-int/2addr v10, v11

    aput v10, v14, v9

    .line 1034
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 1031
    add-int/lit8 v9, v9, 0x1

    goto :goto_8

    .line 1036
    .end local v9    # "i":I
    :cond_f
    new-array v9, v0, [I

    .line 1037
    .local v9, "deltaPocS1":[I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_a
    if-ge v10, v0, :cond_11

    .line 1038
    nop

    .line 1039
    if-lez v10, :cond_10

    add-int/lit8 v11, v10, -0x1

    aget v11, v9, v11

    goto :goto_b

    :cond_10
    const/4 v11, 0x0

    :goto_b
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v12

    add-int/2addr v12, v7

    add-int/2addr v11, v12

    aput v11, v9, v10

    .line 1040
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/container/ParsableNalUnitBitArray;->skipBit()V

    .line 1037
    add-int/lit8 v10, v10, 0x1

    goto :goto_a

    :cond_11
    move-object v7, v9

    .line 1043
    .end local v9    # "deltaPocS1":[I
    .end local v10    # "i":I
    .restart local v7    # "deltaPocS1":[I
    :goto_c
    move v1, v3

    .line 1044
    move v2, v0

    .line 1045
    move-object v4, v14

    .line 1046
    move-object v5, v7

    .line 962
    .end local v0    # "numPositivePics":I
    .end local v3    # "numNegativePics":I
    .end local v7    # "deltaPocS1":[I
    .end local v8    # "interRefPicSetPredictionFlag":Z
    .end local v14    # "deltaPocS0":[I
    add-int/lit8 v6, v6, 0x1

    move/from16 v0, v17

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 1048
    .end local v6    # "stRpsIdx":I
    .end local v17    # "numShortTermRefPicSets":I
    .local v0, "numShortTermRefPicSets":I
    :cond_12
    return-void
.end method

.method public static unescapeStream([BI)I
    .locals 11
    .param p0, "data"    # [B
    .param p1, "limit"    # I

    .line 258
    sget-object v0, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 259
    const/4 v1, 0x0

    .line 260
    .local v1, "position":I
    const/4 v2, 0x0

    .line 261
    .local v2, "scratchEscapeCount":I
    :cond_0
    :goto_0
    if-ge v1, p1, :cond_2

    .line 262
    :try_start_0
    invoke-static {p0, v1, p1}, Landroidx/media3/container/NalUnitUtil;->findNextUnescapeIndex([BII)I

    move-result v3

    move v1, v3

    .line 263
    if-ge v1, p1, :cond_0

    .line 264
    sget-object v3, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositions:[I

    array-length v3, v3

    if-gt v3, v2, :cond_1

    .line 266
    sget-object v3, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositions:[I

    sget-object v4, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositions:[I

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x2

    .line 267
    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    sput-object v3, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositions:[I

    .line 269
    :cond_1
    sget-object v3, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositions:[I

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "scratchEscapeCount":I
    .local v4, "scratchEscapeCount":I
    aput v1, v3, v2

    .line 270
    add-int/lit8 v1, v1, 0x3

    move v2, v4

    goto :goto_0

    .line 290
    .end local v1    # "position":I
    .end local v4    # "scratchEscapeCount":I
    :catchall_0
    move-exception v1

    goto :goto_2

    .line 274
    .restart local v1    # "position":I
    .restart local v2    # "scratchEscapeCount":I
    :cond_2
    sub-int v3, p1, v2

    .line 275
    .local v3, "unescapedLength":I
    const/4 v4, 0x0

    .line 276
    .local v4, "escapedPosition":I
    const/4 v5, 0x0

    .line 277
    .local v5, "unescapedPosition":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    if-ge v6, v2, :cond_3

    .line 278
    sget-object v7, Landroidx/media3/container/NalUnitUtil;->scratchEscapePositions:[I

    aget v7, v7, v6

    .line 279
    .local v7, "nextEscapePosition":I
    sub-int v8, v7, v4

    .line 280
    .local v8, "copyLength":I
    invoke-static {p0, v4, p0, v5, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 281
    add-int/2addr v5, v8

    .line 282
    add-int/lit8 v9, v5, 0x1

    .end local v5    # "unescapedPosition":I
    .local v9, "unescapedPosition":I
    const/4 v10, 0x0

    aput-byte v10, p0, v5

    .line 283
    add-int/lit8 v5, v9, 0x1

    .end local v9    # "unescapedPosition":I
    .restart local v5    # "unescapedPosition":I
    aput-byte v10, p0, v9

    .line 284
    add-int/lit8 v9, v8, 0x3

    add-int/2addr v4, v9

    .line 277
    .end local v7    # "nextEscapePosition":I
    .end local v8    # "copyLength":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 287
    .end local v6    # "i":I
    :cond_3
    sub-int v6, v3, v5

    .line 288
    .local v6, "remainingLength":I
    invoke-static {p0, v4, p0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 289
    monitor-exit v0

    return v3

    .line 290
    .end local v1    # "position":I
    .end local v2    # "scratchEscapeCount":I
    .end local v3    # "unescapedLength":I
    .end local v4    # "escapedPosition":I
    .end local v5    # "unescapedPosition":I
    .end local v6    # "remainingLength":I
    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
