.class public Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;
.super Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;
.source "FrameBodyETCO.java"

# interfaces
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v24FrameBody;
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v23FrameBody;


# static fields
.field public static final MILLISECONDS:I = 0x2

.field public static final MPEG_FRAMES:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 110
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;-><init>()V

    .line 111
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "TimeStampFormat"

    invoke-virtual {p0, v1, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 112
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

    .line 126
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 127
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;)V
    .locals 0
    .param p1, "body"    # Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;

    .line 115
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;-><init>(Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;)V

    .line 116
    return-void
.end method

.method private resolveRelativeTimestamps()V
    .locals 9

    .line 265
    const-string v0, "TimedEventList"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 266
    .local v0, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    const-wide/16 v1, 0x0

    .line 267
    .local v1, "lastTimestamp":J
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 268
    .local v4, "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_0

    move-wide v5, v1

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v5

    .line 269
    .local v5, "translatedTimestamp":J
    :goto_1
    invoke-virtual {v4, v5, v6}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->setTimestamp(J)V

    .line 270
    move-wide v1, v5

    .line 271
    .end local v4    # "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    .end local v5    # "translatedTimestamp":J
    goto :goto_0

    .line 272
    :cond_1
    return-void
.end method

.method private static varargs toSet([I)Ljava/util/Set;
    .locals 5
    .param p0, "types"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 309
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 310
    .local v0, "typeSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    .line 311
    .local v3, "type":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 310
    .end local v3    # "type":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 313
    :cond_0
    return-object v0
.end method


# virtual methods
.method public varargs addTimingCode(J[I)V
    .locals 16
    .param p1, "timestamp"    # J
    .param p3, "types"    # [I

    .line 208
    move-object/from16 v6, p3

    const-string v0, "TimedEventList"

    move-object/from16 v7, p0

    invoke-virtual {v7, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/util/List;

    .line 209
    .local v8, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    const-wide/16 v0, 0x0

    .line 210
    .local v0, "lastTimestamp":J
    const/4 v2, 0x0

    .line 211
    .local v2, "insertIndex":I
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_2

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    invoke-virtual {v3}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v9

    cmp-long v3, v9, p1

    if-gtz v3, :cond_2

    .line 212
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 213
    .local v5, "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    invoke-virtual {v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-nez v9, :cond_0

    move-wide v9, v0

    goto :goto_1

    :cond_0
    invoke-virtual {v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v9

    .line 214
    .local v9, "translatedTimestamp":J
    :goto_1
    cmp-long v11, p1, v9

    if-gez v11, :cond_1

    .line 215
    goto :goto_2

    .line 217
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 218
    move-wide v0, v9

    .line 219
    .end local v5    # "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    .end local v9    # "translatedTimestamp":J
    goto :goto_0

    .line 221
    :cond_2
    :goto_2
    move-wide v9, v0

    .end local v0    # "lastTimestamp":J
    .local v9, "lastTimestamp":J
    array-length v11, v6

    move v12, v2

    move v13, v4

    .end local v2    # "insertIndex":I
    .local v12, "insertIndex":I
    :goto_3
    if-ge v13, v11, :cond_3

    aget v14, v6, v13

    .line 222
    .local v14, "type":I
    new-instance v15, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    const-string v1, "TimedEvent"

    move-object v0, v15

    move-object/from16 v2, p0

    move v3, v14

    move-wide/from16 v4, p1

    invoke-direct/range {v0 .. v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;IJ)V

    invoke-interface {v8, v12, v15}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 223
    nop

    .end local v14    # "type":I
    add-int/lit8 v12, v12, 0x1

    .line 221
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 225
    :cond_3
    return-void
.end method

.method public clearTimingCodes()V
    .locals 1

    .line 258
    const-string v0, "TimedEventList"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 259
    return-void
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    .line 296
    const-string v0, "ETCO"

    return-object v0
.end method

.method public getTimestampFormat()I
    .locals 1

    .line 139
    const-string v0, "TimeStampFormat"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public varargs getTimestamps([I)Ljava/util/List;
    .locals 11
    .param p1, "type"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 187
    invoke-static {p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->toSet([I)Ljava/util/Set;

    move-result-object v0

    .line 188
    .local v0, "typeSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 189
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    const-string v2, "TimedEventList"

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 190
    .local v2, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    const-wide/16 v3, 0x0

    .line 191
    .local v3, "lastTimestamp":J
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 192
    .local v6, "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    invoke-virtual {v6}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-nez v7, :cond_0

    move-wide v7, v3

    goto :goto_1

    :cond_0
    invoke-virtual {v6}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v7

    .line 193
    .local v7, "translatedTimestamp":J
    :goto_1
    invoke-virtual {v6}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 194
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    :cond_1
    move-wide v3, v7

    .line 197
    .end local v6    # "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    .end local v7    # "translatedTimestamp":J
    goto :goto_0

    .line 198
    :cond_2
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    return-object v5
.end method

.method public getTimingCodes()Ljava/util/Map;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[I>;"
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 162
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;[I>;"
    const-string v1, "TimedEventList"

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 163
    .local v1, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    const-wide/16 v2, 0x0

    .line 164
    .local v2, "lastTimestamp":J
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 165
    .local v5, "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    invoke-virtual {v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_0

    move-wide v6, v2

    goto :goto_1

    :cond_0
    invoke-virtual {v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v6

    .line 166
    .local v6, "translatedTimestamp":J
    :goto_1
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    .line 167
    .local v8, "types":[I
    if-nez v8, :cond_1

    .line 168
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v10

    filled-new-array {v10}, [I

    move-result-object v10

    invoke-interface {v0, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 170
    :cond_1
    array-length v9, v8

    add-int/lit8 v9, v9, 0x1

    new-array v9, v9, [I

    .line 171
    .local v9, "newTypes":[I
    array-length v10, v8

    const/4 v11, 0x0

    invoke-static {v8, v11, v9, v11, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 172
    array-length v10, v9

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v5}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v11

    aput v11, v9, v10

    .line 173
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v0, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .end local v9    # "newTypes":[I
    :goto_2
    move-wide v2, v6

    .line 176
    .end local v5    # "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    .end local v6    # "translatedTimestamp":J
    .end local v8    # "types":[I
    goto :goto_0

    .line 177
    :cond_2
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    return-object v4
.end method

.method public read(Ljava/nio/ByteBuffer;)V
    .locals 11
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidTagException;
        }
    .end annotation

    .line 276
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/framebody/AbstractID3v2FrameBody;->read(Ljava/nio/ByteBuffer;)V

    .line 279
    const-string v0, "TimedEventList"

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 280
    .local v0, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    const-wide/16 v1, 0x0

    .line 281
    .local v1, "lastTimestamp":J
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 282
    .local v4, "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_0

    move-wide v5, v1

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v5

    .line 283
    .local v5, "translatedTimestamp":J
    :goto_1
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v7

    cmp-long v7, v7, v1

    if-gez v7, :cond_1

    .line 284
    sget-object v7, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->logger:Ljava/util/logging/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Event codes are not in chronological order. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " is followed by "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 287
    :cond_1
    move-wide v1, v5

    .line 288
    .end local v4    # "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    .end local v5    # "translatedTimestamp":J
    goto :goto_0

    .line 289
    :cond_2
    return-void
.end method

.method public varargs removeTimingCode(J[I)Z
    .locals 7
    .param p1, "timestamp"    # J
    .param p3, "types"    # [I

    .line 237
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->resolveRelativeTimestamps()V

    .line 238
    invoke-static {p3}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->toSet([I)Ljava/util/Set;

    move-result-object v0

    .line 239
    .local v0, "typeSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const-string v1, "TimedEventList"

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->getObjectValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 240
    .local v1, "codes":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    const/4 v2, 0x0

    .line 241
    .local v2, "removed":Z
    invoke-interface {v1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v3

    .local v3, "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    :goto_0
    invoke-interface {v3}, Ljava/util/ListIterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 242
    invoke-interface {v3}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/tag/datatype/EventTimingCode;

    .line 243
    .local v4, "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v5

    cmp-long v5, p1, v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getType()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 244
    invoke-interface {v3}, Ljava/util/ListIterator;->remove()V

    .line 245
    const/4 v2, 0x1

    .line 247
    :cond_0
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/EventTimingCode;->getTimestamp()J

    move-result-wide v5

    cmp-long v5, p1, v5

    if-lez v5, :cond_1

    .line 248
    goto :goto_1

    .line 250
    .end local v4    # "code":Lorg/jaudiotagger/tag/datatype/EventTimingCode;
    :cond_1
    goto :goto_0

    .line 251
    .end local v3    # "iterator":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Lorg/jaudiotagger/tag/datatype/EventTimingCode;>;"
    :cond_2
    :goto_1
    return v2
.end method

.method public setTimestampFormat(I)V
    .locals 3
    .param p1, "timestampFormat"    # I

    .line 149
    invoke-static {}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTimestampTypes;->getInstanceOf()Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTimestampTypes;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/id3/valuepair/EventTimingTimestampTypes;->getValueForId(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    const-string v0, "TimeStampFormat"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 153
    return-void

    .line 150
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Timestamp format must be 1 or 2 (ID3v2.4, 4.5): "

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

    .line 304
    iget-object v0, p0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->objectList:Ljava/util/ArrayList;

    new-instance v1, Lorg/jaudiotagger/tag/datatype/NumberHashMap;

    const-string v2, "TimeStampFormat"

    const/4 v3, 0x1

    invoke-direct {v1, v2, p0, v3}, Lorg/jaudiotagger/tag/datatype/NumberHashMap;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 305
    iget-object v0, p0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;->objectList:Ljava/util/ArrayList;

    new-instance v1, Lorg/jaudiotagger/tag/datatype/EventTimingCodeList;

    invoke-direct {v1, p0}, Lorg/jaudiotagger/tag/datatype/EventTimingCodeList;-><init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodyETCO;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 306
    return-void
.end method
