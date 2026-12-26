.class public Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
.super Lorg/jaudiotagger/tag/datatype/AbstractDataType;
.source "SynchronisedTempoCode.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

.field private timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 6
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 39
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;IJ)V

    .line 40
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;IJ)V
    .locals 4
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;
    .param p3, "tempo"    # I
    .param p4, "timestamp"    # J

    .line 43
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 29
    new-instance v0, Lorg/jaudiotagger/tag/datatype/TempoCode;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SynchronisedTempoData"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/jaudiotagger/tag/datatype/TempoCode;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    .line 30
    new-instance v0, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    const-string v1, "DateTime"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    .line 44
    invoke-virtual {p0, p2}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 45
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/TempoCode;->setValue(Ljava/lang/Object;)V

    .line 46
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setValue(Ljava/lang/Object;)V

    .line 47
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;)V
    .locals 4
    .param p1, "copy"    # Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    .line 33
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;-><init>(Lorg/jaudiotagger/tag/datatype/AbstractDataType;)V

    .line 29
    new-instance v0, Lorg/jaudiotagger/tag/datatype/TempoCode;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SynchronisedTempoData"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/jaudiotagger/tag/datatype/TempoCode;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    .line 30
    new-instance v0, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    const-string v1, "DateTime"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    .line 34
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    iget-object v1, p1, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/TempoCode;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/TempoCode;->setValue(Ljava/lang/Object;)V

    .line 35
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    iget-object v1, p1, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setValue(Ljava/lang/Object;)V

    .line 36
    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .line 135
    new-instance v0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    invoke-direct {v0, p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;-><init>(Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 113
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 114
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 115
    :cond_1
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 117
    :cond_2
    move-object v2, p1

    check-cast v2, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    .line 118
    .local v2, "that":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTempo()I

    move-result v3

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTempo()I

    move-result v4

    if-ne v3, v4, :cond_3

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v3

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    return v0

    .line 114
    .end local v2    # "that":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    :cond_4
    :goto_1
    return v1
.end method

.method public getSize()I
    .locals 2

    .line 76
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/datatype/TempoCode;->getSize()I

    move-result v0

    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->getSize()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getTempo()I
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/datatype/TempoCode;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 57
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    .line 123
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 124
    .local v0, "result":I
    :goto_0
    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    if-eqz v3, :cond_1

    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_1
    add-int/2addr v2, v1

    .line 125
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

    .line 81
    move v0, p2

    .line 82
    .local v0, "localOffset":I
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getSize()I

    move-result v1

    .line 84
    .local v1, "size":I
    sget-object v2, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->logger:Ljava/util/logging/Logger;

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

    .line 88
    array-length v2, p1

    sub-int/2addr v2, v1

    if-gt p2, v2, :cond_0

    .line 93
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v2, p1, v0}, Lorg/jaudiotagger/tag/datatype/TempoCode;->readByteArray([BI)V

    .line 94
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/TempoCode;->getSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 95
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v2, p1, v0}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->readByteArray([BI)V

    .line 96
    iget-object v2, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->getSize()I

    move-result v2

    add-int/2addr v0, v2

    .line 97
    return-void

    .line 89
    :cond_0
    sget-object v2, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->logger:Ljava/util/logging/Logger;

    const-string v3, "Invalid size for FrameBody"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 90
    new-instance v2, Lorg/jaudiotagger/tag/InvalidDataTypeException;

    invoke-direct {v2, v3}, Lorg/jaudiotagger/tag/InvalidDataTypeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 1
    .param p1, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 51
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 52
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/datatype/TempoCode;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 53
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setBody(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 54
    return-void
.end method

.method public setTempo(I)V
    .locals 3
    .param p1, "tempo"    # I

    .line 69
    if-ltz p1, :cond_0

    const/16 v0, 0x1fe

    if-gt p1, v0, :cond_0

    .line 71
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/TempoCode;->setValue(Ljava/lang/Object;)V

    .line 72
    return-void

    .line 70
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tempo must be a positive value less than 511: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setTimestamp(J)V
    .locals 2
    .param p1, "timestamp"    # J

    .line 61
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->setValue(Ljava/lang/Object;)V

    .line 62
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTempo()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTypes;->getInstanceOf()Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTypes;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTempo()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTypes;->getValueForId(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"), "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeByteArray()[B
    .locals 6

    .line 101
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->tempo:Lorg/jaudiotagger/tag/datatype/TempoCode;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/datatype/TempoCode;->writeByteArray()[B

    move-result-object v0

    .line 102
    .local v0, "typeData":[B
    iget-object v1, p0, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->timestamp:Lorg/jaudiotagger/tag/datatype/NumberFixedLength;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/NumberFixedLength;->writeByteArray()[B

    move-result-object v1

    .line 103
    .local v1, "timeData":[B
    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 105
    :cond_0
    array-length v2, v0

    array-length v3, v1

    add-int/2addr v2, v3

    new-array v2, v2, [B

    .line 106
    .local v2, "objectData":[B
    array-length v3, v0

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    array-length v3, v0

    array-length v5, v1

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 108
    return-object v2

    .line 103
    .end local v2    # "objectData":[B
    :cond_1
    :goto_0
    const/4 v2, 0x0

    return-object v2
.end method
