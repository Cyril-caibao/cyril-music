.class public Lorg/jcodec/containers/mp4/boxes/TrunBox;
.super Lorg/jcodec/containers/mp4/boxes/FullBox;
.source "TrunBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mp4/boxes/TrunBox$Factory;
    }
.end annotation


# static fields
.field private static final DATA_OFFSET_AVAILABLE:I = 0x1

.field private static final FIRST_SAMPLE_FLAGS_AVAILABLE:I = 0x4

.field private static final SAMPLE_COMPOSITION_OFFSET_AVAILABLE:I = 0x800

.field private static final SAMPLE_DURATION_AVAILABLE:I = 0x100

.field private static final SAMPLE_FLAGS_AVAILABLE:I = 0x400

.field private static final SAMPLE_SIZE_AVAILABLE:I = 0x200


# instance fields
.field private dataOffset:I

.field private firstSampleFlags:I

.field private sampleCompositionOffset:[I

.field private sampleCount:I

.field private sampleDuration:[I

.field private sampleFlags:[I

.field private sampleSize:[I


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/Header;)V
    .locals 0
    .param p1, "header"    # Lorg/jcodec/containers/mp4/boxes/Header;

    .line 75
    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/boxes/FullBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 76
    return-void
.end method

.method static synthetic access$002(Lorg/jcodec/containers/mp4/boxes/TrunBox;I)I
    .locals 0
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .param p1, "x1"    # I

    .line 36
    iput p1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->dataOffset:I

    return p1
.end method

.method static synthetic access$102(Lorg/jcodec/containers/mp4/boxes/TrunBox;I)I
    .locals 0
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .param p1, "x1"    # I

    .line 36
    iput p1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->firstSampleFlags:I

    return p1
.end method

.method static synthetic access$200(Lorg/jcodec/containers/mp4/boxes/TrunBox;)I
    .locals 1
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;

    .line 36
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    return v0
.end method

.method static synthetic access$302(Lorg/jcodec/containers/mp4/boxes/TrunBox;[I)[I
    .locals 0
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .param p1, "x1"    # [I

    .line 36
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    return-object p1
.end method

.method static synthetic access$402(Lorg/jcodec/containers/mp4/boxes/TrunBox;[I)[I
    .locals 0
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .param p1, "x1"    # [I

    .line 36
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    return-object p1
.end method

.method static synthetic access$502(Lorg/jcodec/containers/mp4/boxes/TrunBox;[I)[I
    .locals 0
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .param p1, "x1"    # [I

    .line 36
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    return-object p1
.end method

.method static synthetic access$602(Lorg/jcodec/containers/mp4/boxes/TrunBox;[I)[I
    .locals 0
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .param p1, "x1"    # [I

    .line 36
    iput-object p1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    return-object p1
.end method

.method public static copy(Lorg/jcodec/containers/mp4/boxes/TrunBox;)Lorg/jcodec/containers/mp4/boxes/TrunBox$Factory;
    .locals 7
    .param p0, "other"    # Lorg/jcodec/containers/mp4/boxes/TrunBox;

    .line 67
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    iget v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->dataOffset:I

    iget v2, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->firstSampleFlags:I

    iget-object v3, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    iget-object v4, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    iget-object v5, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    iget-object v6, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    .line 68
    invoke-static/range {v0 .. v6}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->createTrunBox2(III[I[I[I[I)Lorg/jcodec/containers/mp4/boxes/TrunBox;

    move-result-object v0

    .line 69
    .local v0, "box":Lorg/jcodec/containers/mp4/boxes/TrunBox;
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->getFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->setFlags(I)V

    .line 70
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->getVersion()B

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->setVersion(B)V

    .line 71
    new-instance v1, Lorg/jcodec/containers/mp4/boxes/TrunBox$Factory;

    invoke-direct {v1, v0}, Lorg/jcodec/containers/mp4/boxes/TrunBox$Factory;-><init>(Lorg/jcodec/containers/mp4/boxes/TrunBox;)V

    return-object v1
.end method

.method public static create(I)Lorg/jcodec/containers/mp4/boxes/TrunBox$Factory;
    .locals 2
    .param p0, "sampleCount"    # I

    .line 63
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/TrunBox$Factory;

    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->createTrunBox1(I)Lorg/jcodec/containers/mp4/boxes/TrunBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrunBox$Factory;-><init>(Lorg/jcodec/containers/mp4/boxes/TrunBox;)V

    return-object v0
.end method

.method public static createTrunBox()Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .locals 3

    .line 255
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrunBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    return-object v0
.end method

.method public static createTrunBox1(I)Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .locals 3
    .param p0, "sampleCount"    # I

    .line 79
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrunBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 80
    .local v0, "trun":Lorg/jcodec/containers/mp4/boxes/TrunBox;
    iput p0, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    .line 81
    return-object v0
.end method

.method public static createTrunBox2(III[I[I[I[I)Lorg/jcodec/containers/mp4/boxes/TrunBox;
    .locals 3
    .param p0, "sampleCount"    # I
    .param p1, "dataOffset"    # I
    .param p2, "firstSampleFlags"    # I
    .param p3, "sampleDuration"    # [I
    .param p4, "sampleSize"    # [I
    .param p5, "sampleFlags"    # [I
    .param p6, "sampleCompositionOffset"    # [I

    .line 86
    new-instance v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrunBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    .line 87
    .local v0, "trun":Lorg/jcodec/containers/mp4/boxes/TrunBox;
    iput p0, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    .line 88
    iput p1, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->dataOffset:I

    .line 89
    iput p2, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->firstSampleFlags:I

    .line 90
    iput-object p3, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    .line 91
    iput-object p4, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    .line 92
    iput-object p5, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    .line 93
    iput-object p6, v0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    .line 94
    return-object v0
.end method

.method public static flagsGetSampleDegradationPriority(I)I
    .locals 2
    .param p0, "flags"    # I

    .line 251
    shr-int/lit8 v0, p0, 0x10

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public static flagsGetSampleDependsOn(I)I
    .locals 1
    .param p0, "flags"    # I

    .line 231
    shr-int/lit8 v0, p0, 0x6

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public static flagsGetSampleHasRedundancy(I)I
    .locals 1
    .param p0, "flags"    # I

    .line 239
    shr-int/lit8 v0, p0, 0xa

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public static flagsGetSampleIsDependedOn(I)I
    .locals 1
    .param p0, "flags"    # I

    .line 235
    shr-int/lit8 v0, p0, 0x8

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public static flagsGetSampleIsDifferentSample(I)I
    .locals 1
    .param p0, "flags"    # I

    .line 247
    shr-int/lit8 v0, p0, 0xf

    and-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static flagsGetSamplePaddingValue(I)I
    .locals 1
    .param p0, "flags"    # I

    .line 243
    shr-int/lit8 v0, p0, 0xc

    and-int/lit8 v0, v0, 0x7

    return v0
.end method

.method public static fourcc()Ljava/lang/String;
    .locals 1

    .line 55
    const-string v0, "trun"

    return-object v0
.end method


# virtual methods
.method public doWrite(Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "out"    # Ljava/nio/ByteBuffer;

    .line 293
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/boxes/FullBox;->doWrite(Ljava/nio/ByteBuffer;)V

    .line 294
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 295
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isDataOffsetAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 296
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->dataOffset:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 297
    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isFirstSampleFlagsAvailable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 298
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->firstSampleFlags:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 300
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    if-ge v0, v1, :cond_6

    .line 301
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleDurationAvailable()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 302
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    aget v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 303
    :cond_2
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleSizeAvailable()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 304
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    aget v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 305
    :cond_3
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleFlagsAvailable()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 306
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    aget v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 307
    :cond_4
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleCompositionOffsetAvailable()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 308
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    aget v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 300
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 310
    .end local v0    # "i":I
    :cond_6
    return-void
.end method

.method public estimateSize()I
    .locals 1

    .line 314
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x18

    return v0
.end method

.method public getDataOffset()I
    .locals 1

    .line 167
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->dataOffset:I

    return v0
.end method

.method public getFirstSampleFlags()I
    .locals 1

    .line 171
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->firstSampleFlags:I

    return v0
.end method

.method public getSampleCompositionOffset(I)J
    .locals 2
    .param p1, "i"    # I

    .line 203
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    aget v0, v0, p1

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->u(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSampleCompositionOffsets()[I
    .locals 1

    .line 187
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    return-object v0
.end method

.method public getSampleCount()J
    .locals 2

    .line 163
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->u(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSampleDuration(I)J
    .locals 2
    .param p1, "i"    # I

    .line 191
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    aget v0, v0, p1

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->u(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSampleDurations()[I
    .locals 1

    .line 175
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    return-object v0
.end method

.method public getSampleFlags(I)I
    .locals 1
    .param p1, "i"    # I

    .line 199
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    aget v0, v0, p1

    return v0
.end method

.method public getSampleSize(I)J
    .locals 2
    .param p1, "i"    # I

    .line 195
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    aget v0, v0, p1

    invoke-static {v0}, Lorg/jaudiotagger/audio/generic/Utils;->u(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSampleSizes()[I
    .locals 1

    .line 179
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    return-object v0
.end method

.method public getSamplesFlags()[I
    .locals 1

    .line 183
    iget-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    return-object v0
.end method

.method public isDataOffsetAvailable()Z
    .locals 2

    .line 207
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isFirstSampleFlagsAvailable()Z
    .locals 1

    .line 227
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSampleCompositionOffsetAvailable()Z
    .locals 1

    .line 211
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->flags:I

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSampleDurationAvailable()Z
    .locals 1

    .line 223
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->flags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSampleFlagsAvailable()Z
    .locals 1

    .line 215
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->flags:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSampleSizeAvailable()Z
    .locals 1

    .line 219
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->flags:I

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 3
    .param p1, "input"    # Ljava/nio/ByteBuffer;

    .line 260
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/boxes/FullBox;->parse(Ljava/nio/ByteBuffer;)V

    .line 262
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleFlagsAvailable()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isFirstSampleFlagsAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 263
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Broken stream"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 265
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    .line 266
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isDataOffsetAvailable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 267
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->dataOffset:I

    .line 268
    :cond_2
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isFirstSampleFlagsAvailable()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 269
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->firstSampleFlags:I

    .line 270
    :cond_3
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleDurationAvailable()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 271
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    .line 272
    :cond_4
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleSizeAvailable()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 273
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    .line 274
    :cond_5
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleFlagsAvailable()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 275
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    .line 276
    :cond_6
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleCompositionOffsetAvailable()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 277
    iget v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    .line 279
    :cond_7
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCount:I

    if-ge v0, v1, :cond_c

    .line 280
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleDurationAvailable()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 281
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleDuration:[I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    aput v2, v1, v0

    .line 282
    :cond_8
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleSizeAvailable()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 283
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleSize:[I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    aput v2, v1, v0

    .line 284
    :cond_9
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleFlagsAvailable()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 285
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleFlags:[I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    aput v2, v1, v0

    .line 286
    :cond_a
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrunBox;->isSampleCompositionOffsetAvailable()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 287
    iget-object v1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->sampleCompositionOffset:[I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    aput v2, v1, v0

    .line 279
    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 289
    .end local v0    # "i":I
    :cond_c
    return-void
.end method

.method public setDataOffset(I)V
    .locals 0
    .param p1, "dataOffset"    # I

    .line 59
    iput p1, p0, Lorg/jcodec/containers/mp4/boxes/TrunBox;->dataOffset:I

    .line 60
    return-void
.end method
