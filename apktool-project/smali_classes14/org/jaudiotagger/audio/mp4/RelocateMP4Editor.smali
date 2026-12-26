.class public Lorg/jaudiotagger/audio/mp4/RelocateMP4Editor;
.super Ljava/lang/Object;
.source "RelocateMP4Editor.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-string v0, "org.jaudiotagger.audio.mp4.writer"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/mp4/RelocateMP4Editor;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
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

    .line 54
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getOffset()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 55
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/Header;->getSize()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {p1, v0}, Lorg/jaudiotagger/audio/generic/Utils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 56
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

    .line 66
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

    .line 67
    .local v1, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v2

    const-string v3, "moov"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    return-object v1

    .line 70
    .end local v1    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    :cond_0
    goto :goto_0

    .line 71
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private parseBox(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 2
    .param p1, "oldMov"    # Ljava/nio/ByteBuffer;

    .line 60
    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/Header;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v0

    .line 61
    .local v0, "header":Lorg/jcodec/containers/mp4/boxes/Header;
    invoke-static {}, Lorg/jcodec/containers/mp4/BoxFactory;->getDefault()Lorg/jcodec/containers/mp4/IBoxFactory;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/jcodec/containers/mp4/boxes/Box;->parseBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/boxes/Header;Lorg/jcodec/containers/mp4/IBoxFactory;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    .line 62
    .local v1, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    return-object v1
.end method


# virtual methods
.method public modifyOrRelocate(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 1
    .param p1, "src"    # Ljava/nio/channels/FileChannel;
    .param p2, "edit"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    new-instance v0, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;-><init>()V

    invoke-virtual {v0, p1, p2}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->modify(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)Z

    move-result v0

    .line 29
    .local v0, "modify":Z
    if-nez v0, :cond_0

    .line 30
    invoke-virtual {p0, p1, p2}, Lorg/jaudiotagger/audio/mp4/RelocateMP4Editor;->relocate(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    .line 31
    :cond_0
    return-void
.end method

.method public relocate(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 7
    .param p1, "fi"    # Ljava/nio/channels/FileChannel;
    .param p2, "edit"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1}, Lorg/jaudiotagger/audio/mp4/RelocateMP4Editor;->getMoov(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Atom;

    move-result-object v0

    .line 35
    .local v0, "moovAtom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-direct {p0, p1, v0}, Lorg/jaudiotagger/audio/mp4/RelocateMP4Editor;->fetchBox(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Atom;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 36
    .local v1, "moovBuffer":Ljava/nio/ByteBuffer;
    invoke-direct {p0, v1}, Lorg/jaudiotagger/audio/mp4/RelocateMP4Editor;->parseBox(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/MovieBox;

    .line 38
    .local v2, "moovBox":Lorg/jcodec/containers/mp4/boxes/MovieBox;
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

    .line 39
    .local v4, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-virtual {v2, v4}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->replaceBox(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 40
    .end local v4    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    goto :goto_0

    .line 42
    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getOffset()J

    move-result-wide v3

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/Header;->getSize()J

    move-result-wide v5

    add-long/2addr v3, v5

    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    .line 43
    sget-object v3, Lorg/jaudiotagger/audio/mp4/RelocateMP4Editor;->logger:Ljava/util/logging/Logger;

    const-string v4, "Relocating movie header to the end of the file."

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    .line 44
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getOffset()J

    move-result-wide v3

    const-wide/16 v5, 0x4

    add-long/2addr v3, v5

    invoke-virtual {p1, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 45
    sget-object v3, Lorg/jcodec/containers/mp4/boxes/Header;->FOURCC_FREE:[B

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 46
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    goto :goto_1

    .line 48
    :cond_1
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getOffset()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 50
    :goto_1
    invoke-static {p1, v2}, Lorg/jcodec/containers/mp4/MP4Util;->writeMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    .line 51
    return-void
.end method
