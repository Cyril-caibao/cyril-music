.class public Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;
.super Lorg/jaudiotagger/tag/datatype/AbstractDataType;
.source "ByteArraySizeTerminated.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 0
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 34
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 35
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;)V
    .locals 0
    .param p1, "object"    # Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;

    .line 38
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Lorg/jaudiotagger/tag/datatype/AbstractDataType;)V

    .line 39
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .line 57
    instance-of v0, p1, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getSize()I
    .locals 2

    .line 47
    const/4 v0, 0x0

    .line 49
    .local v0, "len":I
    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->value:Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 50
    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->value:Ljava/lang/Object;

    check-cast v1, [B

    check-cast v1, [B

    array-length v0, v1

    .line 53
    :cond_0
    return v0
.end method

.method public readByteArray([BI)V
    .locals 3
    .param p1, "arr"    # [B
    .param p2, "offset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidDataTypeException;
        }
    .end annotation

    .line 68
    if-eqz p1, :cond_2

    .line 72
    if-ltz p2, :cond_1

    .line 77
    array-length v0, p1

    if-lt p2, v0, :cond_0

    .line 78
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->value:Ljava/lang/Object;

    .line 79
    return-void

    .line 82
    :cond_0
    array-length v0, p1

    sub-int/2addr v0, p2

    .line 83
    .local v0, "len":I
    new-array v1, v0, [B

    iput-object v1, p0, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->value:Ljava/lang/Object;

    .line 84
    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->value:Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 85
    return-void

    .line 73
    .end local v0    # "len":I
    :cond_1
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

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

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :cond_2
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Byte array is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->getSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeByteArray()[B
    .locals 3

    .line 103
    sget-object v0, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Writing byte array"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/ByteArraySizeTerminated;->value:Ljava/lang/Object;

    check-cast v0, [B

    check-cast v0, [B

    return-object v0
.end method
