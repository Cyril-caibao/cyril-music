.class public Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;
.super Ljava/lang/Object;
.source "InplaceMP4Editor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private fetchBox(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Atom;)Ljava/nio/ByteBuffer;
    .locals 2
    .param p1, "fi"    # Ljava/nio/channels/FileChannel;
    .param p2, "moov"    # Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getOffset()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 83
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/Header;->getSize()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {p1, v0}, Lorg/jaudiotagger/audio/generic/Utils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 84
    .local v0, "oldMov":Ljava/nio/ByteBuffer;
    return-object v0
.end method

.method private getMoov(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .locals 4
    .param p1, "f"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-static {p1}, Lorg/jcodec/containers/mp4/MP4Util;->getRootAtoms(Ljava/nio/channels/FileChannel;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    .line 100
    .local v1, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v2

    const-string v3, "moov"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 101
    return-object v1

    .line 103
    .end local v1    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    :cond_0
    goto :goto_0

    .line 104
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private parseBox(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 2
    .param p1, "oldMov"    # Ljava/nio/ByteBuffer;

    .line 88
    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/Header;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v0

    .line 89
    .local v0, "header":Lorg/jcodec/containers/mp4/boxes/Header;
    invoke-static {}, Lorg/jcodec/containers/mp4/BoxFactory;->getDefault()Lorg/jcodec/containers/mp4/IBoxFactory;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/jcodec/containers/mp4/boxes/Box;->parseBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/boxes/Header;Lorg/jcodec/containers/mp4/IBoxFactory;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    .line 90
    .local v1, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    return-object v1
.end method

.method private replaceBox(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Atom;Ljava/nio/ByteBuffer;)V
    .locals 2
    .param p1, "fi"    # Ljava/nio/channels/FileChannel;
    .param p2, "atom"    # Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .param p3, "buffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getOffset()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 95
    invoke-virtual {p1, p3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 96
    return-void
.end method

.method private rewriteBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/boxes/Box;)Z
    .locals 3
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "box"    # Lorg/jcodec/containers/mp4/boxes/Box;

    .line 66
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 67
    invoke-virtual {p2, p1}, Lorg/jcodec/containers/mp4/boxes/Box;->write(Ljava/nio/ByteBuffer;)V

    .line 68
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 69
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    .line 70
    return v0

    .line 71
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 72
    sget-object v1, Lorg/jcodec/containers/mp4/boxes/Header;->FOURCC_FREE:[B

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 74
    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;
    :try_end_0
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    const/4 v0, 0x1

    return v0

    .line 76
    :catch_0
    move-exception v1

    .line 77
    .local v1, "e":Ljava/nio/BufferOverflowException;
    return v0
.end method


# virtual methods
.method public modify(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)Z
    .locals 5
    .param p1, "fi"    # Ljava/nio/channels/FileChannel;
    .param p2, "edit"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->getMoov(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Atom;

    move-result-object v0

    .line 49
    .local v0, "moovAtom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-direct {p0, p1, v0}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->fetchBox(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Atom;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 50
    .local v1, "moovBuffer":Ljava/nio/ByteBuffer;
    invoke-direct {p0, v1}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->parseBox(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/MovieBox;

    .line 52
    .local v2, "moovBox":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getBoxes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 53
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getBoxes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 54
    .local v4, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-virtual {v2, v4}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 55
    .end local v4    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    goto :goto_0

    .line 57
    :cond_0
    invoke-direct {p0, v1, v2}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->rewriteBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/boxes/Box;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 58
    const/4 v3, 0x0

    return v3

    .line 60
    :cond_1
    invoke-direct {p0, p1, v0, v1}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->replaceBox(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Atom;Ljava/nio/ByteBuffer;)V

    .line 61
    const/4 v3, 0x1

    return v3
.end method
