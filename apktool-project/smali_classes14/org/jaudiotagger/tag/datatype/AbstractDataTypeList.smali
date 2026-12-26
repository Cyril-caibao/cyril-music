.class public abstract Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;
.super Lorg/jaudiotagger/tag/datatype/AbstractDataType;
.source "AbstractDataTypeList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/jaudiotagger/tag/datatype/AbstractDataType;",
        ">",
        "Lorg/jaudiotagger/tag/datatype/AbstractDataType;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 1
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 34
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->setValue(Ljava/util/List;)V

    .line 36
    return-void
.end method

.method protected constructor <init>(Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<",
            "TT;>;)V"
        }
    .end annotation

    .line 47
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    .local p1, "copy":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Lorg/jaudiotagger/tag/datatype/AbstractDataType;)V

    .line 48
    return-void
.end method


# virtual methods
.method protected abstract createListElement()Lorg/jaudiotagger/tag/datatype/AbstractDataType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public getSize()I
    .locals 4

    .line 64
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    const/4 v0, 0x0

    .line 65
    .local v0, "size":I
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/datatype/AbstractDataType;

    .line 66
    .local v2, "t":Lorg/jaudiotagger/tag/datatype/AbstractDataType;, "TT;"
    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->getSize()I

    move-result v3

    add-int/2addr v0, v3

    .line 67
    .end local v2    # "t":Lorg/jaudiotagger/tag/datatype/AbstractDataType;, "TT;"
    goto :goto_0

    .line 68
    :cond_0
    return v0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 1

    .line 31
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 51
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    invoke-super {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 130
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public readByteArray([BI)V
    .locals 3
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidDataTypeException;
        }
    .end annotation

    .line 80
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    if-eqz p1, :cond_3

    .line 84
    if-ltz p2, :cond_2

    .line 89
    array-length v0, p1

    if-lt p2, v0, :cond_0

    .line 90
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 91
    return-void

    .line 93
    :cond_0
    move v0, p2

    .local v0, "currentOffset":I
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 94
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->createListElement()Lorg/jaudiotagger/tag/datatype/AbstractDataType;

    move-result-object v1

    .line 95
    .local v1, "data":Lorg/jaudiotagger/tag/datatype/AbstractDataType;, "TT;"
    invoke-virtual {v1, p1, v0}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->readByteArray([BI)V

    .line 96
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->frameBody:Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 97
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->getSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 99
    .end local v1    # "data":Lorg/jaudiotagger/tag/datatype/AbstractDataType;, "TT;"
    goto :goto_0

    .line 100
    .end local v0    # "currentOffset":I
    :cond_1
    return-void

    .line 85
    :cond_2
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

    .line 81
    :cond_3
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Byte array is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setValue(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 55
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<TT;>;"
    new-instance v0, Ljava/util/ArrayList;

    if-nez p1, :cond_0

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_0
    invoke-super {p0, v0}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->setValue(Ljava/lang/Object;)V

    .line 56
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 135
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "{}"

    :goto_0
    return-object v0
.end method

.method public writeByteArray()[B
    .locals 7

    .line 116
    .local p0, "this":Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;, "Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList<TT;>;"
    sget-object v0, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Writing DataTypeList "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 117
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getSize()I

    move-result v0

    new-array v0, v0, [B

    .line 118
    .local v0, "buffer":[B
    const/4 v1, 0x0

    .line 119
    .local v1, "offset":I
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/AbstractDataTypeList;->getValue()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/datatype/AbstractDataType;

    .line 120
    .local v3, "data":Lorg/jaudiotagger/tag/datatype/AbstractDataType;
    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->writeByteArray()[B

    move-result-object v4

    .line 121
    .local v4, "bytes":[B
    const/4 v5, 0x0

    array-length v6, v4

    invoke-static {v4, v5, v0, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 122
    array-length v5, v4

    add-int/2addr v1, v5

    .line 123
    .end local v3    # "data":Lorg/jaudiotagger/tag/datatype/AbstractDataType;
    .end local v4    # "bytes":[B
    goto :goto_0

    .line 125
    :cond_0
    return-object v0
.end method
