.class public Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;
.super Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;
.source "FrameBodySYTC.java"

# interfaces
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v24FrameBody;
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v23FrameBody;


# static fields
.field public static final MILLISECONDS:I = 0x2

.field public static final MPEG_FRAMES:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 78
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;-><init>()V

    .line 79
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "TimeStampFormat"

    invoke-virtual {p0, v1, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 80
    return-void
.end method

.method public constructor <init>(I[B)V
    .locals 2
    .param p1, "timestampFormat"    # I
    .param p2, "tempo"    # [B

    .line 86
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;-><init>()V

    .line 87
    const-string v0, "TimeStampFormat"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 88
    const-string v0, "SynchronisedTempoList"

    invoke-virtual {p0, v0, p2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;I)V
    .locals 0
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p2, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidTagException;
        }
    .end annotation

    .line 99
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 100
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;)V
    .locals 0
    .param p1, "body"    # Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;

    .line 108
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;-><init>(Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;)V

    .line 109
    return-void
.end method


# virtual methods
.method public addTempo(JI)V
    .locals 9
    .param p1, "timestamp"    # J
    .param p3, "tempo"    # I

    .line 173
    invoke-virtual {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->removeTempo(J)Z

    .line 174
    const-string v0, "SynchronisedTempoList"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 175
    .local v0, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;>;"
    const/4 v1, 0x0

    .line 176
    .local v1, "insertIndex":I
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-gtz v2, :cond_1

    .line 177
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    .line 178
    .local v3, "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v4

    .line 179
    .local v4, "translatedTimestamp":J
    cmp-long v6, p1, v4

    if-gez v6, :cond_0

    .line 180
    goto :goto_1

    .line 182
    :cond_0
    nop

    .end local v3    # "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    .end local v4    # "translatedTimestamp":J
    add-int/lit8 v1, v1, 0x1

    .line 183
    goto :goto_0

    .line 185
    :cond_1
    :goto_1
    new-instance v8, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    const-string v3, "SynchronisedTempo"

    move-object v2, v8

    move-object v4, p0

    move v5, p3

    move-wide v6, p1

    invoke-direct/range {v2 .. v7}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;IJ)V

    invoke-interface {v0, v1, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 186
    return-void
.end method

.method public clearTempi()V
    .locals 1

    .line 214
    const-string v0, "SynchronisedTempoList"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 215
    return-void
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    .line 219
    const-string v0, "SYTC"

    return-object v0
.end method

.method public getTempi()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 144
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Integer;>;"
    const-string v1, "SynchronisedTempoList"

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 145
    .local v1, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    .line 146
    .local v3, "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTempo()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    .end local v3    # "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    goto :goto_0

    .line 148
    :cond_0
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    return-object v2
.end method

.method public getTimestampFormat()I
    .locals 1

    .line 121
    const-string v0, "TimeStampFormat"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public getTimestamps()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 157
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 158
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    const-string v1, "SynchronisedTempoList"

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 159
    .local v1, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    .line 160
    .local v3, "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    .end local v3    # "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    goto :goto_0

    .line 162
    :cond_0
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method public read(Ljava/nio/ByteBuffer;)V
    .locals 9
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidTagException;
        }
    .end annotation

    .line 224
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;->read(Ljava/nio/ByteBuffer;)V

    .line 227
    const-string v0, "SynchronisedTempoList"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 228
    .local v0, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;>;"
    const-wide/16 v1, 0x0

    .line 229
    .local v1, "lastTimestamp":J
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    .line 230
    .local v4, "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v5

    cmp-long v5, v5, v1

    if-gez v5, :cond_0

    .line 231
    sget-object v5, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->logger:Ljava/util/logging/Logger;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Synchronised tempo codes are not in chronological order. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " is followed by "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 234
    :cond_0
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v1

    .line 235
    .end local v4    # "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    goto :goto_0

    .line 236
    :cond_1
    return-void
.end method

.method public removeTempo(J)Z
    .locals 6
    .param p1, "timestamp"    # J

    .line 195
    const-string v0, "SynchronisedTempoList"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 196
    .local v0, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;>;"
    const/4 v1, 0x0

    .line 197
    .local v1, "removed":Z
    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v2

    .local v2, "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 198
    invoke-interface {v2}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;

    .line 199
    .local v3, "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v4

    cmp-long v4, p1, v4

    if-nez v4, :cond_0

    .line 200
    invoke-interface {v2}, Ljava/util/ListIterator;->remove()V

    .line 201
    const/4 v1, 0x1

    .line 203
    :cond_0
    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;->getTimestamp()J

    move-result-wide v4

    cmp-long v4, p1, v4

    if-lez v4, :cond_1

    .line 204
    goto :goto_1

    .line 206
    .end local v3    # "code":Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;
    :cond_1
    goto :goto_0

    .line 207
    .end local v2    # "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCode;>;"
    :cond_2
    :goto_1
    return v1
.end method

.method public setTimestampFormat(I)V
    .locals 3
    .param p1, "timestampFormat"    # I

    .line 131
    invoke-static {}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTimestampTypes;->getInstanceOf()Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTimestampTypes;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTimestampTypes;->getValueForId(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 134
    const-string v0, "TimeStampFormat"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 135
    return-void

    .line 132
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Timestamp format must be 1 or 2 (ID3v2.4, 4.7): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected setupObjectList()V
    .locals 4

    .line 240
    iget-object v0, p0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->objectList:Ljava/util/ArrayList;

    new-instance v1, Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    const-string v2, "TimeStampFormat"

    const/4 v3, 0x1

    invoke-direct {v1, v2, p0, v3}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 241
    iget-object v0, p0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;->objectList:Ljava/util/ArrayList;

    new-instance v1, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCodeList;

    invoke-direct {v1, p0}, Lorg/jaudiotagger/tag/datatype/SynchronisedTempoCodeList;-><init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodySYTC;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    return-void
.end method
