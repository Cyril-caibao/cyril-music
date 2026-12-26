.class public Lorg/jaudiotagger/tag/id3/ID3v11Tag;
.super Lorg/jaudiotagger/tag/id3/ID3v1Tag;
.source "ID3v11Tag.java"


# static fields
.field protected static final FIELD_COMMENT_LENGTH:I = 0x1c

.field protected static final FIELD_COMMENT_POS:I = 0x61

.field protected static final FIELD_TRACK_INDICATOR_LENGTH:I = 0x1

.field protected static final FIELD_TRACK_INDICATOR_POS:I = 0x7d

.field protected static final FIELD_TRACK_LENGTH:I = 0x1

.field protected static final FIELD_TRACK_POS:I = 0x7e

.field private static final MAJOR_VERSION:B = 0x1t

.field private static final RELEASE:B = 0x1t

.field private static final REVISION:B = 0x0t

.field protected static final TRACK_MAX_VALUE:I = 0xff

.field protected static final TRACK_MIN_VALUE:I = 0x1

.field protected static final TRACK_UNDEFINED:I = 0x0

.field protected static final TYPE_TRACK:Ljava/lang/String; = "track"


# instance fields
.field protected track:B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 100
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;-><init>()V

    .line 70
    const/4 v0, 0x0

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 102
    return-void
.end method

.method public constructor <init>(Ljava/io/RandomAccessFile;)V
    .locals 1
    .param p1, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/TagNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    const-string v0, ""

    invoke-direct {p0, p1, v0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;-><init>(Ljava/io/RandomAccessFile;Ljava/lang/String;)V

    .line 224
    return-void
.end method

.method public constructor <init>(Ljava/io/RandomAccessFile;Ljava/lang/String;)V
    .locals 6
    .param p1, "file"    # Ljava/io/RandomAccessFile;
    .param p2, "loggingFilename"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/TagNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;-><init>()V

    .line 70
    const/4 v0, 0x0

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 200
    invoke-virtual {p0, p2}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->setLoggingFilename(Ljava/lang/String;)V

    .line 202
    const/16 v0, 0x80

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 204
    .local v0, "byteBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 205
    .local v1, "fc":Ljava/nio/channels/FileChannel;
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x80

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 207
    invoke-virtual {v1, v0}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    .line 208
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 209
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->read(Ljava/nio/ByteBuffer;)V

    .line 211
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/AbstractTag;)V
    .locals 8
    .param p1, "mp3tag"    # Lorg/jaudiotagger/tag/id3/AbstractTag;

    .line 119
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;-><init>()V

    .line 70
    const/4 v0, 0x0

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 120
    if-eqz p1, :cond_a

    .line 121
    instance-of v0, p1, Lorg/jaudiotagger/tag/id3/ID3v1Tag;

    if-eqz v0, :cond_1

    .line 122
    instance-of v0, p1, Lorg/jaudiotagger/tag/id3/ID3v11Tag;

    if-nez v0, :cond_0

    .line 126
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/tag/id3/ID3v1Tag;

    .line 127
    .local v0, "id3old":Lorg/jaudiotagger/tag/id3/ID3v1Tag;
    iget-object v1, v0, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->title:Ljava/lang/String;

    iput-object v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    .line 128
    iget-object v1, v0, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->artist:Ljava/lang/String;

    iput-object v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    .line 129
    iget-object v1, v0, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->album:Ljava/lang/String;

    iput-object v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    .line 130
    iget-object v1, v0, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->comment:Ljava/lang/String;

    iput-object v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    .line 131
    iget-object v1, v0, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->year:Ljava/lang/String;

    iput-object v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    .line 132
    iget-byte v1, v0, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->genre:B

    iput-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->genre:B

    .line 133
    .end local v0    # "id3old":Lorg/jaudiotagger/tag/id3/ID3v1Tag;
    goto/16 :goto_3

    .line 123
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Copy Constructor not called. Please type cast the argument"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_1
    instance-of v0, p1, Lorg/jaudiotagger/tag/id3/ID3v24Tag;

    if-nez v0, :cond_2

    .line 137
    new-instance v0, Lorg/jaudiotagger/tag/id3/ID3v24Tag;

    invoke-direct {v0, p1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;-><init>(Lorg/jaudiotagger/tag/id3/AbstractTag;)V

    .local v0, "id3tag":Lorg/jaudiotagger/tag/id3/ID3v24Tag;
    goto :goto_0

    .line 139
    .end local v0    # "id3tag":Lorg/jaudiotagger/tag/id3/ID3v24Tag;
    :cond_2
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/tag/id3/ID3v24Tag;

    .line 143
    .restart local v0    # "id3tag":Lorg/jaudiotagger/tag/id3/ID3v24Tag;
    :goto_0
    const-string v1, "TIT2"

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->hasFrame(Ljava/lang/String;)Z

    move-result v2

    const/16 v3, 0x1e

    if-eqz v2, :cond_3

    .line 144
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->getFrame(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/id3/ID3v24Frame;

    .line 145
    .local v1, "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/id3/ID3v24Frame;->getBody()Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIT2;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIT2;->getText()Ljava/lang/String;

    move-result-object v2

    .line 146
    .local v2, "text":Ljava/lang/String;
    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    .line 148
    .end local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    .end local v2    # "text":Ljava/lang/String;
    :cond_3
    const-string v1, "TPE1"

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->hasFrame(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 149
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->getFrame(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/id3/ID3v24Frame;

    .line 150
    .restart local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/id3/ID3v24Frame;->getBody()Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPE1;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTPE1;->getText()Ljava/lang/String;

    move-result-object v2

    .line 151
    .restart local v2    # "text":Ljava/lang/String;
    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    .line 153
    .end local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    .end local v2    # "text":Ljava/lang/String;
    :cond_4
    const-string v1, "TALB"

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->hasFrame(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 154
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->getFrame(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/id3/ID3v24Frame;

    .line 155
    .restart local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/id3/ID3v24Frame;->getBody()Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTALB;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTALB;->getText()Ljava/lang/String;

    move-result-object v2

    .line 156
    .restart local v2    # "text":Ljava/lang/String;
    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    .line 158
    .end local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    .end local v2    # "text":Ljava/lang/String;
    :cond_5
    const-string v1, "TDRC"

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->hasFrame(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 159
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->getFrame(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/id3/ID3v24Frame;

    .line 160
    .restart local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/id3/ID3v24Frame;->getBody()Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTDRC;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTDRC;->getText()Ljava/lang/String;

    move-result-object v2

    .line 161
    .restart local v2    # "text":Ljava/lang/String;
    const/4 v3, 0x4

    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    .line 164
    .end local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    .end local v2    # "text":Ljava/lang/String;
    :cond_6
    const-string v1, "COMM"

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->hasFrame(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 165
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->getFrameOfType(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v1

    .line 166
    .local v1, "iterator":Ljava/util/Iterator;
    const-string v2, ""

    .line 167
    .restart local v2    # "text":Ljava/lang/String;
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 168
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/tag/id3/ID3v24Frame;

    .line 169
    .local v3, "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lorg/jaudiotagger/tag/id3/ID3v24Frame;->getBody()Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    move-result-object v5

    check-cast v5, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyCOMM;

    invoke-virtual {v5}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyCOMM;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 171
    .end local v3    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    :cond_7
    const/16 v3, 0x1c

    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    .line 173
    .end local v1    # "iterator":Ljava/util/Iterator;
    .end local v2    # "text":Ljava/lang/String;
    :cond_8
    const-string v1, "TCON"

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->hasFrame(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 174
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->getFrame(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/id3/ID3v24Frame;

    .line 175
    .local v1, "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/id3/ID3v24Frame;->getBody()Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTCON;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTCON;->getText()Ljava/lang/String;

    move-result-object v2

    .line 177
    .restart local v2    # "text":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Lorg/jaudiotagger/tag/id3/ID3Tags;->findNumber(Ljava/lang/String;)J

    move-result-wide v3

    long-to-int v3, v3

    int-to-byte v3, v3

    iput-byte v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->genre:B
    :try_end_0
    .catch Lorg/jaudiotagger/tag/TagException; {:try_start_0 .. :try_end_0} :catch_0

    .line 181
    goto :goto_2

    .line 178
    :catch_0
    move-exception v3

    .line 179
    .local v3, "ex":Lorg/jaudiotagger/tag/TagException;
    sget-object v4, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->logger:Ljava/util/logging/Logger;

    sget-object v5, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getLoggingFilename()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ":Unable to convert TCON frame to format suitable for v11 tag"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 180
    const/4 v4, -0x1

    iput-byte v4, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->genre:B

    .line 183
    .end local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    .end local v2    # "text":Ljava/lang/String;
    .end local v3    # "ex":Lorg/jaudiotagger/tag/TagException;
    :cond_9
    :goto_2
    const-string v1, "TRCK"

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->hasFrame(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 184
    invoke-virtual {v0, v1}, Lorg/jaudiotagger/tag/id3/ID3v24Tag;->getFrame(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/id3/ID3v24Frame;

    .line 185
    .restart local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/id3/ID3v24Frame;->getBody()Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTRCK;->getTrackNo()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-byte v2, v2

    iput-byte v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 189
    .end local v0    # "id3tag":Lorg/jaudiotagger/tag/id3/ID3v24Tag;
    .end local v1    # "frame":Lorg/jaudiotagger/tag/id3/ID3v24Frame;
    :cond_a
    :goto_3
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/ID3v11Tag;)V
    .locals 1
    .param p1, "copyObject"    # Lorg/jaudiotagger/tag/id3/ID3v11Tag;

    .line 109
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;-><init>(Lorg/jaudiotagger/tag/id3/ID3v1Tag;)V

    .line 70
    const/4 v0, 0x0

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 110
    iget-byte v0, p1, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 111
    return-void
.end method


# virtual methods
.method public addTrack(Ljava/lang/String;)V
    .locals 0
    .param p1, "track"    # Ljava/lang/String;

    .line 282
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->setTrack(Ljava/lang/String;)V

    .line 283
    return-void
.end method

.method public createStructure()V
    .locals 4

    .line 521
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tag"

    invoke-virtual {v0, v2, v1}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->openHeadingElement(Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, "title"

    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, "artist"

    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, "album"

    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, "year"

    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;Ljava/lang/String;)V

    .line 527
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, "comment"

    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, "track"

    iget-byte v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    invoke-virtual {v0, v1, v3}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;I)V

    .line 529
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    const-string v1, "genre"

    iget-byte v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->genre:B

    invoke-virtual {v0, v1, v3}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->addElement(Ljava/lang/String;I)V

    .line 530
    invoke-static {}, Lorg/jaudiotagger/audio/mp3/MP3File;->getStructureFormatter()Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/jaudiotagger/logging/AbstractTagDisplayFormatter;->closeHeadingElement(Ljava/lang/String;)V

    .line 532
    return-void
.end method

.method public deleteField(Lorg/jaudiotagger/tag/FieldKey;)V
    .locals 1
    .param p1, "genericKey"    # Lorg/jaudiotagger/tag/FieldKey;

    .line 365
    sget-object v0, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    if-ne p1, v0, :cond_0

    .line 366
    const/4 v0, 0x0

    iput-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    goto :goto_0

    .line 368
    :cond_0
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->deleteField(Lorg/jaudiotagger/tag/FieldKey;)V

    .line 370
    :goto_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .line 380
    instance-of v0, p1, Lorg/jaudiotagger/tag/id3/ID3v11Tag;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 381
    return v1

    .line 383
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;

    .line 384
    .local v0, "object":Lorg/jaudiotagger/tag/id3/ID3v11Tag;
    iget-byte v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    iget-byte v3, v0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    if-ne v2, v3, :cond_1

    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getFieldCount()I
    .locals 1

    .line 105
    const/4 v0, 0x7

    return v0
.end method

.method public getFields(Lorg/jaudiotagger/tag/FieldKey;)Ljava/util/List;
    .locals 1
    .param p1, "genericKey"    # Lorg/jaudiotagger/tag/FieldKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jaudiotagger/tag/FieldKey;",
            ")",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/tag/TagField;",
            ">;"
        }
    .end annotation

    .line 304
    sget-object v0, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    if-ne p1, v0, :cond_0

    .line 305
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getTrack()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 307
    :cond_0
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->getFields(Lorg/jaudiotagger/tag/FieldKey;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getFirst(Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;
    .locals 2
    .param p1, "genericKey"    # Lorg/jaudiotagger/tag/FieldKey;

    .line 312
    sget-object v0, Lorg/jaudiotagger/tag/id3/ID3v11Tag$1;->$SwitchMap$org$jaudiotagger$tag$FieldKey:[I

    invoke-virtual {p1}, Lorg/jaudiotagger/tag/FieldKey;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 335
    const-string v0, ""

    return-object v0

    .line 332
    :pswitch_0
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirstComment()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 329
    :pswitch_1
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirstTrack()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 326
    :pswitch_2
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirstYear()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 323
    :pswitch_3
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirstGenre()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 320
    :pswitch_4
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirstTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 317
    :pswitch_5
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirstAlbum()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 314
    :pswitch_6
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirstArtist()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getFirstComment()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public getFirstField(Ljava/lang/String;)Lorg/jaudiotagger/tag/TagField;
    .locals 2
    .param p1, "id"    # Ljava/lang/String;

    .line 342
    sget-object v0, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/FieldKey;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 343
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getTrack()Ljava/util/List;

    move-result-object v0

    .line 344
    .local v0, "results":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/TagField;>;"
    if-eqz v0, :cond_0

    .line 345
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 346
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/TagField;

    return-object v1

    .line 349
    :cond_0
    const/4 v1, 0x0

    return-object v1

    .line 351
    .end local v0    # "results":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/TagField;>;"
    :cond_1
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->getFirstField(Ljava/lang/String;)Lorg/jaudiotagger/tag/TagField;

    move-result-object v0

    return-object v0
.end method

.method public getFirstTrack()Ljava/lang/String;
    .locals 1

    .line 278
    iget-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMajorVersion()B
    .locals 1

    .line 87
    const/4 v0, 0x1

    return v0
.end method

.method public getRelease()B
    .locals 1

    .line 80
    const/4 v0, 0x1

    return v0
.end method

.method public getRevision()B
    .locals 1

    .line 94
    const/4 v0, 0x0

    return v0
.end method

.method public getTrack()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/tag/TagField;",
            ">;"
        }
    .end annotation

    .line 286
    sget-object v0, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirst(Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 287
    new-instance v0, Lorg/jaudiotagger/tag/id3/ID3v1TagField;

    sget-object v1, Lorg/jaudiotagger/tag/id3/ID3v1FieldKey;->TRACK:Lorg/jaudiotagger/tag/id3/ID3v1FieldKey;

    invoke-virtual {v1}, Lorg/jaudiotagger/tag/id3/ID3v1FieldKey;->name()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->getFirst(Lorg/jaudiotagger/tag/FieldKey;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/jaudiotagger/tag/id3/ID3v1TagField;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    .local v0, "field":Lorg/jaudiotagger/tag/id3/ID3v1TagField;
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->returnFieldToList(Lorg/jaudiotagger/tag/id3/ID3v1TagField;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 290
    .end local v0    # "field":Lorg/jaudiotagger/tag/id3/ID3v1TagField;
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 356
    iget-byte v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    if-gtz v0, :cond_0

    invoke-super {p0}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public read(Ljava/nio/ByteBuffer;)V
    .locals 8
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/TagNotFoundException;
        }
    .end annotation

    .line 420
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->seek(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 423
    sget-object v0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->logger:Ljava/util/logging/Logger;

    const-string v1, "Reading v1.1 tag"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    .line 426
    const/16 v0, 0x80

    new-array v1, v0, [B

    .line 427
    .local v1, "dataBuffer":[B
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 428
    invoke-virtual {p1, v1, v2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 429
    new-instance v0, Ljava/lang/String;

    const/4 v3, 0x3

    const-string v4, "ISO-8859-1"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    const/16 v6, 0x1e

    invoke-direct {v0, v1, v3, v6, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    .line 430
    sget-object v0, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->endofStringPattern:Ljava/util/regex/Pattern;

    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 431
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 432
    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    .line 434
    :cond_0
    new-instance v3, Ljava/lang/String;

    const/16 v5, 0x21

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v7

    invoke-direct {v3, v1, v5, v6, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    .line 435
    sget-object v3, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->endofStringPattern:Ljava/util/regex/Pattern;

    iget-object v5, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 436
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 437
    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    .line 439
    :cond_1
    new-instance v3, Ljava/lang/String;

    const/16 v5, 0x3f

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v7

    invoke-direct {v3, v1, v5, v6, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    .line 440
    sget-object v3, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->endofStringPattern:Ljava/util/regex/Pattern;

    iget-object v5, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 441
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 442
    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    .line 444
    :cond_2
    new-instance v3, Ljava/lang/String;

    const/4 v5, 0x4

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    const/16 v7, 0x5d

    invoke-direct {v3, v1, v7, v5, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    .line 445
    sget-object v3, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->endofStringPattern:Ljava/util/regex/Pattern;

    iget-object v5, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 446
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 447
    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    .line 449
    :cond_3
    new-instance v3, Ljava/lang/String;

    const/16 v5, 0x1c

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    const/16 v6, 0x61

    invoke-direct {v3, v1, v6, v5, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    .line 450
    sget-object v3, Lorg/jaudiotagger/tag/id3/AbstractID3v1Tag;->endofStringPattern:Ljava/util/regex/Pattern;

    iget-object v4, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 451
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 452
    iget-object v3, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    .line 454
    :cond_4
    const/16 v2, 0x7e

    aget-byte v2, v1, v2

    iput-byte v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 455
    const/16 v2, 0x7f

    aget-byte v2, v1, v2

    iput-byte v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->genre:B

    .line 456
    return-void

    .line 421
    .end local v0    # "m":Ljava/util/regex/Matcher;
    .end local v1    # "dataBuffer":[B
    :cond_5
    new-instance v0, Lorg/jaudiotagger/tag/TagNotFoundException;

    const-string v1, "ID3v1 tag not found"

    invoke-direct {v0, v1}, Lorg/jaudiotagger/tag/TagNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public seek(Ljava/nio/ByteBuffer;)Z
    .locals 3
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;

    .line 395
    const/4 v0, 0x3

    new-array v1, v0, [B

    .line 397
    .local v1, "buffer":[B
    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 398
    sget-object v0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->TAG_ID:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    .line 399
    return v2

    .line 403
    :cond_0
    const/16 v0, 0x7d

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 404
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    if-eqz v0, :cond_1

    .line 405
    return v2

    .line 410
    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 2
    .param p1, "comment"    # Ljava/lang/String;

    .line 232
    if-eqz p1, :cond_0

    .line 235
    const/16 v0, 0x1c

    invoke-static {p1, v0}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    .line 236
    return-void

    .line 233
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    sget-object v1, Lorg/jaudiotagger/logging/ErrorMessage;->GENERAL_INVALID_NULL_ARGUMENT:Lorg/jaudiotagger/logging/ErrorMessage;

    invoke-virtual {v1}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setField(Lorg/jaudiotagger/tag/TagField;)V
    .locals 2
    .param p1, "field"    # Lorg/jaudiotagger/tag/TagField;

    .line 295
    invoke-interface {p1}, Lorg/jaudiotagger/tag/TagField;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jaudiotagger/tag/FieldKey;->valueOf(Ljava/lang/String;)Lorg/jaudiotagger/tag/FieldKey;

    move-result-object v0

    .line 296
    .local v0, "genericKey":Lorg/jaudiotagger/tag/FieldKey;
    sget-object v1, Lorg/jaudiotagger/tag/FieldKey;->TRACK:Lorg/jaudiotagger/tag/FieldKey;

    if-ne v0, v1, :cond_0

    .line 297
    invoke-interface {p1}, Lorg/jaudiotagger/tag/TagField;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->setTrack(Ljava/lang/String;)V

    goto :goto_0

    .line 299
    :cond_0
    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v1Tag;->setField(Lorg/jaudiotagger/tag/TagField;)V

    .line 301
    :goto_0
    return-void
.end method

.method public setTrack(Ljava/lang/String;)V
    .locals 2
    .param p1, "trackValue"    # Ljava/lang/String;

    .line 258
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    .local v0, "trackAsInt":I
    goto :goto_0

    .line 259
    .end local v0    # "trackAsInt":I
    :catch_0
    move-exception v0

    .line 260
    .local v0, "e":Ljava/lang/NumberFormatException;
    const/4 v1, 0x0

    move v0, v1

    .line 264
    .local v0, "trackAsInt":I
    :goto_0
    const/16 v1, 0xff

    if-gt v0, v1, :cond_1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 267
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-byte v1, v1

    iput-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    goto :goto_2

    .line 265
    :cond_1
    :goto_1
    const/4 v1, 0x0

    iput-byte v1, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    .line 269
    :goto_2
    return-void
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 7
    .param p1, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 466
    sget-object v0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->logger:Ljava/util/logging/Logger;

    const-string v1, "Saving ID3v11 tag to file"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 467
    const/16 v0, 0x80

    new-array v0, v0, [B

    .line 470
    .local v0, "buffer":[B
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->delete(Ljava/io/RandomAccessFile;)V

    .line 471
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 472
    sget-object v1, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->TAG_ID:[B

    sget-object v2, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->TAG_ID:[B

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 473
    const/4 v1, 0x3

    .line 474
    .local v1, "offset":I
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/TagOptionSingleton;->isId3v1SaveTitle()Z

    move-result v2

    const/16 v3, 0x1e

    if-eqz v2, :cond_0

    .line 475
    iget-object v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->title:Ljava/lang/String;

    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 476
    .local v2, "str":Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 477
    add-int v5, v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v0, v5

    .line 476
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 480
    .end local v2    # "str":Ljava/lang/String;
    .end local v4    # "i":I
    :cond_0
    const/16 v1, 0x21

    .line 481
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/TagOptionSingleton;->isId3v1SaveArtist()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 482
    iget-object v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->artist:Ljava/lang/String;

    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 483
    .restart local v2    # "str":Ljava/lang/String;
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 484
    add-int v5, v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v0, v5

    .line 483
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 487
    .end local v2    # "str":Ljava/lang/String;
    .end local v4    # "i":I
    :cond_1
    const/16 v1, 0x3f

    .line 488
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/TagOptionSingleton;->isId3v1SaveAlbum()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 489
    iget-object v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->album:Ljava/lang/String;

    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 490
    .restart local v2    # "str":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 491
    add-int v4, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 490
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 494
    .end local v2    # "str":Ljava/lang/String;
    .end local v3    # "i":I
    :cond_2
    const/16 v1, 0x5d

    .line 495
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/TagOptionSingleton;->isId3v1SaveYear()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 496
    iget-object v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->year:Ljava/lang/String;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 497
    .restart local v2    # "str":Ljava/lang/String;
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_3
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 498
    add-int v4, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 497
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 501
    .end local v2    # "str":Ljava/lang/String;
    .end local v3    # "i":I
    :cond_3
    const/16 v1, 0x61

    .line 502
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/TagOptionSingleton;->isId3v1SaveComment()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 503
    iget-object v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->comment:Ljava/lang/String;

    const/16 v3, 0x1c

    invoke-static {v2, v3}, Lorg/jaudiotagger/tag/id3/ID3Tags;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 504
    .restart local v2    # "str":Ljava/lang/String;
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 505
    add-int v4, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 504
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 508
    .end local v2    # "str":Ljava/lang/String;
    .end local v3    # "i":I
    :cond_4
    const/16 v1, 0x7e

    .line 509
    iget-byte v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->track:B

    aput-byte v2, v0, v1

    .line 510
    const/16 v1, 0x7f

    .line 511
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/TagOptionSingleton;->isId3v1SaveGenre()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 512
    iget-byte v2, p0, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->genre:B

    aput-byte v2, v0, v1

    .line 514
    :cond_5
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 516
    sget-object v2, Lorg/jaudiotagger/tag/id3/ID3v11Tag;->logger:Ljava/util/logging/Logger;

    const-string v3, "Saved ID3v11 tag to file"

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 517
    return-void
.end method
