.class public Lorg/jaudiotagger/tag/datatype/EventTimingCode;
.super Lorg/jaudiotagger/tag/datatype/AbstractDataType;
.source "EventTimingCode.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static final SIZE:I = 0x5


# instance fields
.field private timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

.field private type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 6
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 40
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;IJ)V

    .line 41
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;IJ)V
    .locals 4
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;
    .param p3, "type"    # I
    .param p4, "timestamp"    # J

    .line 44
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 30
    new-instance v0, Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    const/4 v1, 0x1

    const-string v2, "TypeOfEvent"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    .line 31
    new-instance v0, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    const-string v1, "DateTime"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    .line 45
    invoke-virtual {p0, p2}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 46
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->setValue(Ljava/lang/Object;)V

    .line 47
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setValue(Ljava/lang/Object;)V

    .line 48
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/datatype/EventTimingCode;)V
    .locals 4
    .param p1, "copy"    # Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 34
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Lorg/jaudiotagger/tag/datatype/AbstractDataType;)V

    .line 30
    new-instance v0, Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    const/4 v1, 0x1

    const-string v2, "TypeOfEvent"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    .line 31
    new-instance v0, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    const-string v1, "DateTime"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    .line 35
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    iget-object v1, p1, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->setValue(Ljava/lang/Object;)V

    .line 36
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    iget-object v1, p1, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setValue(Ljava/lang/Object;)V

    .line 37
    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .line 134
    new-instance v0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    invoke-direct {v0, p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;-><init>(Lorg/jaudiotagger/tag/datatype/EventTimingCode;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 112
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 113
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 114
    :cond_1
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 116
    :cond_2
    move-object v2, p1

    check-cast v2, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 117
    .local v2, "that":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v3

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v4

    if-ne v3, v4, :cond_3

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v3

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    return v0

    .line 113
    .end local v2    # "that":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    :cond_4
    :goto_1
    return v1
.end method

.method public getSize()I
    .locals 1

    .line 75
    const/4 v0, 0x5

    return v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 58
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getType()I
    .locals 1

    .line 66
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 4

    .line 122
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 123
    .local v0, "result":I
    :goto_0
    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    if-eqz v3, :cond_1

    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_1
    add-int/2addr v2, v1

    .line 124
    .end local v0    # "result":I
    .local v2, "result":I
    return v2
.end method

.method public readByteArray([BI)V
    .locals 5
    .param p1, "buffer"    # [B
    .param p2, "originalOffset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidDataTypeException;
        }
    .end annotation

    .line 80
    move v0, p2

    .line 81
    .local v0, "localOffset":I
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getSize()I

    move-result v1

    .line 83
    .local v1, "size":I
    sget-object v2, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->logger:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "offset:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 87
    array-length v2, p1

    sub-int/2addr v2, v1

    if-gt p2, v2, :cond_0

    .line 92
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-virtual {v2, p1, v0}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->readByteArray([BI)V

    .line 93
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->getSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 94
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v2, p1, v0}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->readByteArray([BI)V

    .line 95
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->getSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 96
    return-void

    .line 88
    :cond_0
    sget-object v2, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->logger:Ljava/util/logging/Logger;

    const-string v3, "Invalid size for FrameBody"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 89
    new-instance v2, Lorg/jaudiotagger/tag/InvalidDataTypeException;

    invoke-direct {v2, v3}, Lorg/jaudiotagger/tag/InvalidDataTypeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 1
    .param p1, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 52
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 53
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 54
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 55
    return-void
.end method

.method public setTimestamp(J)V
    .locals 2
    .param p1, "timestamp"    # J

    .line 62
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setValue(Ljava/lang/Object;)V

    .line 63
    return-void
.end method

.method public setType(I)V
    .locals 2
    .param p1, "type"    # I

    .line 70
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->setValue(Ljava/lang/Object;)V

    .line 71
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTypes;->getInstanceOf()Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTypes;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTypes;->getValueForId(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"), "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeByteArray()[B
    .locals 6

    .line 100
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->type:Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;->writeByteArray()[B

    move-result-object v0

    .line 101
    .local v0, "typeData":[B
    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->writeByteArray()[B

    move-result-object v1

    .line 102
    .local v1, "timeData":[B
    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    array-length v2, v0

    array-length v3, v1

    add-int/2addr v2, v3

    new-array v2, v2, [B

    .line 105
    .local v2, "objectData":[B
    array-length v3, v0

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 106
    array-length v3, v0

    array-length v5, v1

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    return-object v2

    .line 102
    .end local v2    # "objectData":[B
    :cond_1
    :goto_0
    const/4 v2, 0x0

    return-object v2
.end method
