.class public Lorg/jaudiotagger/tag/datatype/NumberVariableLength;
.super Lorg/jaudiotagger/tag/datatype/AbstractDataType;
.source "NumberVariableLength.java"


# static fields
.field private static final MAXIMUM_NO_OF_DIGITS:I = 0x8

.field private static final MINIMUM_NO_OF_DIGITS:I = 0x1


# instance fields
.field minLength:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V
    .locals 1
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;
    .param p3, "minimumSize"    # I

    .line 54
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 42
    const/4 v0, 0x1

    iput v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    .line 57
    iput p3, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    .line 59
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/datatype/NumberVariableLength;)V
    .locals 1
    .param p1, "copy"    # Lorg/jaudiotagger/tag/datatype/NumberVariableLength;

    .line 62
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Lorg/jaudiotagger/tag/datatype/AbstractDataType;)V

    .line 42
    const/4 v0, 0x1

    iput v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    .line 63
    iget v0, p1, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    iput v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    .line 64
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .line 123
    instance-of v0, p1, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 124
    return v1

    .line 127
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;

    .line 129
    .local v0, "object":Lorg/jaudiotagger/tag/datatype/NumberVariableLength;
    iget v2, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    iget v3, v0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    if-ne v2, v3, :cond_1

    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getMaximumLenth()I
    .locals 1

    .line 72
    const/16 v0, 0x8

    return v0
.end method

.method public getMinimumLength()I
    .locals 1

    .line 81
    iget v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    return v0
.end method

.method public getSize()I
    .locals 6

    .line 97
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->value:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 98
    const/4 v0, 0x0

    return v0

    .line 101
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->value:Ljava/lang/Object;

    invoke-static {v0}, Lorg/jaudiotagger/tag/id3/ID3Tags;->getWholeNumber(Ljava/lang/Object;)J

    move-result-wide v0

    .line 102
    .local v0, "temp":J
    const/4 v2, 0x0

    .line 104
    .local v2, "size":I
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_0
    const/16 v4, 0x8

    if-gt v3, v4, :cond_2

    .line 105
    long-to-int v5, v0

    int-to-byte v5, v5

    and-int/lit16 v5, v5, 0xff

    .line 107
    .local v5, "current":I
    if-eqz v5, :cond_1

    .line 108
    move v2, v3

    .line 111
    :cond_1
    shr-long/2addr v0, v4

    .line 104
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 114
    .end local v3    # "i":I
    .end local v5    # "current":I
    :cond_2
    iget v3, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    if-le v3, v2, :cond_3

    iget v3, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    goto :goto_1

    :cond_3
    move v3, v2

    :goto_1
    return v3
.end method

.method public readByteArray([BI)V
    .locals 5
    .param p1, "arr"    # [B
    .param p2, "offset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidDataTypeException;
        }
    .end annotation

    .line 143
    if-eqz p1, :cond_4

    .line 148
    if-ltz p2, :cond_3

    .line 156
    array-length v0, p1

    if-lt p2, v0, :cond_1

    .line 157
    iget v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    if-nez v0, :cond_0

    .line 158
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->value:Ljava/lang/Object;

    .line 159
    return-void

    .line 161
    :cond_0
    new-instance v0, Lorg/jaudiotagger/tag/InvalidDataTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Offset to byte array is out of bounds: offset = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", array.length = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jaudiotagger/tag/InvalidDataTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :cond_1
    const-wide/16 v0, 0x0

    .line 169
    .local v0, "lvalue":J
    move v2, p2

    .local v2, "i":I
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    .line 170
    const/16 v3, 0x8

    shl-long/2addr v0, v3

    .line 171
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    add-long/2addr v0, v3

    .line 169
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 174
    .end local v2    # "i":I
    :cond_2
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->value:Ljava/lang/Object;

    .line 175
    return-void

    .line 149
    .end local v0    # "lvalue":J
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "negativer offset into an array offset:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    :cond_4
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Byte array is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setMinimumSize(I)V
    .locals 0
    .param p1, "minimumSize"    # I

    .line 88
    if-lez p1, :cond_0

    .line 89
    iput p1, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->minLength:I

    .line 91
    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->value:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 183
    const-string v0, ""

    return-object v0

    .line 185
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->value:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeByteArray()[B
    .locals 7

    .line 195
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->getSize()I

    move-result v0

    .line 198
    .local v0, "size":I
    if-nez v0, :cond_0

    .line 199
    const/4 v1, 0x0

    new-array v1, v1, [B

    .local v1, "arr":[B
    goto :goto_1

    .line 201
    .end local v1    # "arr":[B
    :cond_0
    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/NumberVariableLength;->value:Ljava/lang/Object;

    invoke-static {v1}, Lorg/jaudiotagger/tag/id3/ID3Tags;->getWholeNumber(Ljava/lang/Object;)J

    move-result-wide v1

    .line 202
    .local v1, "temp":J
    new-array v3, v0, [B

    .line 206
    .local v3, "arr":[B
    add-int/lit8 v4, v0, -0x1

    .local v4, "i":I
    :goto_0
    if-ltz v4, :cond_1

    .line 207
    const-wide/16 v5, 0xff

    and-long/2addr v5, v1

    long-to-int v5, v5

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 208
    const/16 v5, 0x8

    shr-long/2addr v1, v5

    .line 206
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_1
    move-object v1, v3

    .line 211
    .end local v3    # "arr":[B
    .end local v4    # "i":I
    .local v1, "arr":[B
    :goto_1
    return-object v1
.end method
