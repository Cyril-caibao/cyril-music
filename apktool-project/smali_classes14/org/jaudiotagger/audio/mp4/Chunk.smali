.class public Lorg/jaudiotagger/audio/mp4/Chunk;
.super Ljava/lang/Object;
.source "Chunk.java"


# static fields
.field public static final UNEQUAL_DUR:I = -0x1

.field public static final UNEQUAL_SIZES:I = -0x1


# instance fields
.field private data:Ljava/nio/ByteBuffer;

.field private entry:I

.field private offset:J

.field private sampleCount:I

.field private sampleDur:I

.field private sampleDurs:[I

.field private sampleSize:I

.field private sampleSizes:[I

.field private startTv:J


# direct methods
.method public constructor <init>(JJII[II[II)V
    .locals 0
    .param p1, "offset"    # J
    .param p3, "startTv"    # J
    .param p5, "sampleCount"    # I
    .param p6, "sampleSize"    # I
    .param p7, "sampleSizes"    # [I
    .param p8, "sampleDur"    # I
    .param p9, "sampleDurs"    # [I
    .param p10, "entry"    # I

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-wide p1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->offset:J

    .line 31
    iput-wide p3, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->startTv:J

    .line 32
    iput p5, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    .line 33
    iput p6, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    .line 34
    iput-object p7, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    .line 35
    iput p8, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    .line 36
    iput-object p9, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    .line 37
    iput p10, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->entry:I

    .line 38
    return-void
.end method

.method public static createFrom(Lorg/jaudiotagger/audio/mp4/Chunk;)Lorg/jaudiotagger/audio/mp4/Chunk;
    .locals 12
    .param p0, "other"    # Lorg/jaudiotagger/audio/mp4/Chunk;

    .line 41
    new-instance v11, Lorg/jaudiotagger/audio/mp4/Chunk;

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getOffset()J

    move-result-wide v1

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getStartTv()J

    move-result-wide v3

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleCount()I

    move-result v5

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSize()I

    move-result v6

    .line 42
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleSizes()[I

    move-result-object v7

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleDur()I

    move-result v8

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getSampleDurs()[I

    move-result-object v9

    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp4/Chunk;->getEntry()I

    move-result v10

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lorg/jaudiotagger/audio/mp4/Chunk;-><init>(JJII[II[II)V

    .line 41
    return-object v11
.end method


# virtual methods
.method public dropFrontSamples(I)V
    .locals 6
    .param p1, "drop"    # I

    .line 112
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    .line 113
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_1

    .line 114
    iget-wide v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->offset:J

    iget-object v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    aget v4, v4, v0

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->offset:J

    .line 115
    iget-object v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->data:Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_0

    .line 116
    iget-object v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->data:Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    aget v3, v3, v0

    invoke-static {v2, v3}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 113
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 118
    .end local v0    # "i":I
    :cond_1
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    iget-object v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    array-length v2, v2

    invoke-static {v0, p1, v2}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    goto :goto_1

    .line 120
    :cond_2
    iget-wide v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->offset:J

    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    mul-int/2addr v0, p1

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->offset:J

    .line 121
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->data:Ljava/nio/ByteBuffer;

    iget v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    mul-int/2addr v2, p1

    invoke-static {v0, v2}, Lorg/jaudiotagger/audio/generic/Utils;->skip(Ljava/nio/ByteBuffer;I)I

    .line 124
    :goto_1
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    if-ne v0, v1, :cond_3

    .line 125
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    array-length v1, v1

    invoke-static {v0, p1, v1}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    .line 127
    :cond_3
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    .line 128
    return-void
.end method

.method public dropTailSamples(I)V
    .locals 3
    .param p1, "drop"    # I

    .line 131
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 132
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    iget-object v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    array-length v2, v2

    sub-int/2addr v2, p1

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    .line 135
    :cond_0
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    if-ne v0, v1, :cond_1

    .line 136
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    array-length v1, v1

    sub-int/2addr v1, p1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    .line 138
    :cond_1
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    .line 139
    return-void
.end method

.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getDuration()I
    .locals 3

    .line 78
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 79
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    iget v1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    mul-int/2addr v0, v1

    return v0

    .line 80
    :cond_0
    const/4 v0, 0x0

    .line 81
    .local v0, "sum":I
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_0
    iget-object v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 82
    iget-object v2, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    aget v2, v2, v1

    .line 83
    .local v2, "i":I
    add-int/2addr v0, v2

    .line 81
    .end local v2    # "i":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 85
    .end local v1    # "j":I
    :cond_1
    return v0
.end method

.method public getEntry()I
    .locals 1

    .line 74
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->entry:I

    return v0
.end method

.method public getOffset()J
    .locals 2

    .line 46
    iget-wide v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->offset:J

    return-wide v0
.end method

.method public getSampleCount()I
    .locals 1

    .line 54
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    return v0
.end method

.method public getSampleDur()I
    .locals 1

    .line 66
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    return v0
.end method

.method public getSampleDurs()[I
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    return-object v0
.end method

.method public getSampleSize()I
    .locals 1

    .line 58
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    return v0
.end method

.method public getSampleSizes()[I
    .locals 1

    .line 62
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    return-object v0
.end method

.method public getSize()J
    .locals 6

    .line 89
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 90
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSize:I

    iget v1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    mul-int/2addr v0, v1

    int-to-long v0, v0

    return-wide v0

    .line 91
    :cond_0
    const-wide/16 v0, 0x0

    .line 92
    .local v0, "sum":J
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_0
    iget-object v3, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 93
    iget-object v3, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    aget v3, v3, v2

    .line 94
    .local v3, "i":I
    int-to-long v4, v3

    add-long/2addr v0, v4

    .line 92
    .end local v3    # "i":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 96
    .end local v2    # "j":I
    :cond_1
    return-wide v0
.end method

.method public getStartTv()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->startTv:J

    return-wide v0
.end method

.method public setData(Ljava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "data"    # Ljava/nio/ByteBuffer;

    .line 104
    iput-object p1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->data:Ljava/nio/ByteBuffer;

    .line 105
    return-void
.end method

.method public setSampleSizes([I)V
    .locals 0
    .param p1, "sampleSizes"    # [I

    .line 179
    iput-object p1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleSizes:[I

    .line 180
    return-void
.end method

.method public setStartTv(J)V
    .locals 0
    .param p1, "startTv"    # J

    .line 108
    iput-wide p1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->startTv:J

    .line 109
    return-void
.end method

.method public trimFront(J)V
    .locals 7
    .param p1, "cutDur"    # J

    .line 142
    iget-wide v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->startTv:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->startTv:J

    .line 143
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-le v0, v2, :cond_3

    .line 144
    const/4 v0, 0x0

    .line 145
    .local v0, "drop":I
    const/4 v3, 0x0

    .local v3, "s":I
    :goto_0
    iget v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    if-ge v3, v4, :cond_2

    .line 146
    iget v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    if-ne v4, v1, :cond_0

    iget-object v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    aget v4, v4, v3

    goto :goto_1

    :cond_0
    iget v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    :goto_1
    int-to-long v4, v4

    .line 147
    .local v4, "dur":J
    cmp-long v6, v4, p1

    if-lez v6, :cond_1

    .line 148
    goto :goto_2

    .line 149
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 150
    sub-long/2addr p1, v4

    .line 145
    .end local v4    # "dur":J
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 152
    .end local v3    # "s":I
    :cond_2
    :goto_2
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/audio/mp4/Chunk;->dropFrontSamples(I)V

    .line 154
    .end local v0    # "drop":I
    :cond_3
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    if-ne v0, v1, :cond_4

    .line 155
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    int-to-long v2, v2

    sub-long/2addr v2, p1

    long-to-int v2, v2

    aput v2, v0, v1

    goto :goto_3

    .line 156
    :cond_4
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    if-ne v0, v2, :cond_5

    .line 157
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    iput v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    .line 158
    :cond_5
    :goto_3
    return-void
.end method

.method public trimTail(J)V
    .locals 7
    .param p1, "cutDur"    # J

    .line 161
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-le v0, v2, :cond_3

    .line 162
    const/4 v0, 0x0

    .line 163
    .local v0, "drop":I
    const/4 v3, 0x0

    .local v3, "s":I
    :goto_0
    iget v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    if-ge v3, v4, :cond_2

    .line 164
    iget v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    if-ne v4, v1, :cond_0

    iget-object v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    iget v5, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    sub-int/2addr v5, v3

    sub-int/2addr v5, v2

    aget v4, v4, v5

    goto :goto_1

    :cond_0
    iget v4, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    :goto_1
    int-to-long v4, v4

    .line 165
    .local v4, "dur":J
    cmp-long v6, v4, p1

    if-lez v6, :cond_1

    .line 166
    goto :goto_2

    .line 167
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 168
    sub-long/2addr p1, v4

    .line 163
    .end local v4    # "dur":J
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 170
    .end local v3    # "s":I
    :cond_2
    :goto_2
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/audio/mp4/Chunk;->dropTailSamples(I)V

    .line 172
    .end local v0    # "drop":I
    :cond_3
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    if-ne v0, v1, :cond_4

    .line 173
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    iget-object v1, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDurs:[I

    array-length v1, v1

    sub-int/2addr v1, v2

    aget v2, v0, v1

    int-to-long v2, v2

    sub-long/2addr v2, p1

    long-to-int v2, v2

    aput v2, v0, v1

    goto :goto_3

    .line 174
    :cond_4
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleCount:I

    if-ne v0, v2, :cond_5

    .line 175
    iget v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    iput v0, p0, Lorg/jaudiotagger/audio/mp4/Chunk;->sampleDur:I

    .line 176
    :cond_5
    :goto_3
    return-void
.end method
