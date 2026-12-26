.class public abstract Lorg/jaudiotagger/tag/lyrics3/AbstractLyrics3v2FieldFrameBody;
.super Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;
.source "AbstractLyrics3v2FieldFrameBody.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;-><init>()V

    .line 37
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/lyrics3/AbstractLyrics3v2FieldFrameBody;)V
    .locals 0
    .param p1, "copyObject"    # Lorg/jaudiotagger/tag/lyrics3/AbstractLyrics3v2FieldFrameBody;

    .line 40
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;-><init>(Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 41
    return-void
.end method


# virtual methods
.method public read(Ljava/nio/ByteBuffer;)V
    .locals 6
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidTagException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/lyrics3/AbstractLyrics3v2FieldFrameBody;->getSize()I

    move-result v0

    .line 109
    .local v0, "size":I
    new-array v1, v0, [B

    .line 110
    .local v1, "buffer":[B
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 112
    const/4 v2, 0x0

    .line 117
    .local v2, "offset":I
    iget-object v3, p0, Lorg/jaudiotagger/tag/lyrics3/AbstractLyrics3v2FieldFrameBody;->objectList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->listIterator()Ljava/util/ListIterator;

    move-result-object v3

    .line 118
    .local v3, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/jaudiotagger/tag/datatype/AbstractDataType;>;"
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 120
    add-int/lit8 v4, v0, -0x1

    if-gt v2, v4, :cond_0

    .line 125
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jaudiotagger/tag/datatype/AbstractDataType;

    .line 126
    .local v4, "object":Lorg/jaudiotagger/tag/datatype/AbstractDataType;
    invoke-virtual {v4, v1, v2}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->readByteArray([BI)V

    .line 128
    invoke-virtual {v4}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->getSize()I

    move-result v5

    add-int/2addr v2, v5

    goto :goto_0

    .line 121
    .end local v4    # "object":Lorg/jaudiotagger/tag/datatype/AbstractDataType;
    :cond_0
    new-instance v4, Lorg/jaudiotagger/tag/InvalidTagException;

    const-string v5, "Invalid size for Frame Body"

    invoke-direct {v4, v5}, Lorg/jaudiotagger/tag/InvalidTagException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 130
    :cond_1
    return-void
.end method

.method protected readHeader(Ljava/io/RandomAccessFile;)I
    .locals 4
    .param p1, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidTagException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    const/4 v0, 0x5

    new-array v1, v0, [B

    .line 56
    .local v1, "buffer":[B
    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Ljava/io/RandomAccessFile;->read([BII)I

    .line 57
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1, v2, v0}, Ljava/lang/String;-><init>([BII)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 59
    .local v0, "size":I
    if-nez v0, :cond_1

    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jaudiotagger/tag/TagOptionSingleton;->isLyrics3KeepEmptyFieldIfRead()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    new-instance v2, Lorg/jaudiotagger/tag/InvalidTagException;

    const-string v3, "Lyircs3v2 Field has size of zero."

    invoke-direct {v2, v3}, Lorg/jaudiotagger/tag/InvalidTagException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 63
    :cond_1
    :goto_0
    return v0
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 3
    .param p1, "file"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lorg/jaudiotagger/tag/lyrics3/AbstractLyrics3v2FieldFrameBody;->objectList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    .line 144
    .local v0, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/jaudiotagger/tag/datatype/AbstractDataType;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 145
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/tag/datatype/AbstractDataType;

    .line 146
    .local v1, "object":Lorg/jaudiotagger/tag/datatype/AbstractDataType;
    invoke-virtual {v1}, Lorg/jaudiotagger/tag/datatype/AbstractDataType;->writeByteArray()[B

    move-result-object v2

    .line 147
    .local v2, "buffer":[B
    invoke-virtual {p1, v2}, Ljava/io/RandomAccessFile;->write([B)V

    goto :goto_0

    .line 149
    .end local v1    # "object":Lorg/jaudiotagger/tag/datatype/AbstractDataType;
    .end local v2    # "buffer":[B
    :cond_0
    return-void
.end method

.method protected writeHeader(Ljava/io/RandomAccessFile;I)V
    .locals 6
    .param p1, "file"    # Ljava/io/RandomAccessFile;
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    const/4 v0, 0x0

    .line 76
    .local v0, "offset":I
    const/4 v1, 0x5

    new-array v2, v1, [B

    .line 81
    .local v2, "buffer":[B
    invoke-virtual {p0}, Lorg/jaudiotagger/tag/lyrics3/AbstractLyrics3v2FieldFrameBody;->getSize()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 83
    .local v3, "str":Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    rsub-int/lit8 v5, v5, 0x5

    if-ge v4, v5, :cond_0

    .line 84
    const/16 v5, 0x30

    aput-byte v5, v2, v4

    .line 83
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 87
    .end local v4    # "i":I
    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v1, v4

    add-int/2addr v0, v1

    .line 89
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_1

    .line 90
    add-int v4, v1, v0

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    .line 89
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 93
    .end local v1    # "i":I
    :cond_1
    invoke-virtual {p1, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 94
    return-void
.end method
