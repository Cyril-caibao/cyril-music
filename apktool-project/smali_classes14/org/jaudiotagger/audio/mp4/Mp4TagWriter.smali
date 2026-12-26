.class public Lorg/jaudiotagger/audio/mp4/Mp4TagWriter;
.super Ljava/lang/Object;
.source "Mp4TagWriter.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private tc:Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 100
    const-string v0, "org.jaudiotagger.tag.mp4"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/mp4/Mp4TagWriter;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    new-instance v0, Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/mp4/Mp4TagWriter;->tc:Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;

    return-void
.end method

.method private writeTagBox(Lorg/jaudiotagger/tag/Tag;Lorg/jcodec/containers/mp4/MP4Util$Movie;)V
    .locals 4
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "mp4"    # Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Mp4TagWriter;->tc:Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/tag/mp4/Mp4TagCreator;->convert(Lorg/jaudiotagger/tag/Tag;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/IListBox;

    .line 151
    .local v0, "ilst":Lorg/jcodec/containers/mp4/boxes/IListBox;
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v1

    const-class v2, Lorg/jcodec/containers/mp4/boxes/UdtaBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/UdtaBox;->fourcc()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/UdtaBox;

    .line 152
    .local v1, "udta":Lorg/jcodec/containers/mp4/boxes/UdtaBox;
    if-nez v1, :cond_0

    .line 153
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/UdtaBox;->createUdtaBox()Lorg/jcodec/containers/mp4/boxes/UdtaBox;

    move-result-object v1

    .line 154
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 157
    :cond_0
    const-class v2, Lorg/jcodec/containers/mp4/boxes/UdtaMetaBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/UdtaMetaBox;->fourcc()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/UdtaMetaBox;

    .line 158
    .local v2, "meta":Lorg/jcodec/containers/mp4/boxes/UdtaMetaBox;
    if-nez v2, :cond_1

    .line 159
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/UdtaMetaBox;->createUdtaMetaBox()Lorg/jcodec/containers/mp4/boxes/UdtaMetaBox;

    move-result-object v2

    .line 160
    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mp4/boxes/UdtaBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 162
    :cond_1
    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/IListBox;->fourcc()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lorg/jcodec/containers/mp4/boxes/UdtaMetaBox;->replace(Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 163
    return-void
.end method


# virtual methods
.method public delete(Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 6
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .param p2, "rafTemp"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    :try_start_0
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 176
    .local v0, "fi":Ljava/nio/channels/FileChannel;
    :try_start_1
    invoke-static {v0}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v1

    .line 177
    .local v1, "mp4":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/UdtaBox;->fourcc()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->removeChildren([Ljava/lang/String;)V

    .line 179
    new-instance v2, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;

    invoke-direct {v2}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;-><init>()V

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->modify(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 180
    nop

    .end local v1    # "mp4":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 182
    .end local v0    # "fi":Ljava/nio/channels/FileChannel;
    :cond_0
    nop

    .line 183
    return-void

    .line 175
    .restart local v0    # "fi":Ljava/nio/channels/FileChannel;
    :catchall_0
    move-exception v1

    .end local v0    # "fi":Ljava/nio/channels/FileChannel;
    .end local p1    # "raf":Ljava/io/RandomAccessFile;
    .end local p2    # "rafTemp":Ljava/io/RandomAccessFile;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 180
    .restart local v0    # "fi":Ljava/nio/channels/FileChannel;
    .restart local p1    # "raf":Ljava/io/RandomAccessFile;
    .restart local p2    # "rafTemp":Ljava/io/RandomAccessFile;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_1

    :try_start_4
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v3

    :try_start_5
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "raf":Ljava/io/RandomAccessFile;
    .end local p2    # "rafTemp":Ljava/io/RandomAccessFile;
    :cond_1
    :goto_0
    throw v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .end local v0    # "fi":Ljava/nio/channels/FileChannel;
    .restart local p1    # "raf":Ljava/io/RandomAccessFile;
    .restart local p2    # "rafTemp":Ljava/io/RandomAccessFile;
    :catch_0
    move-exception v0

    .line 181
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public write(Lorg/jaudiotagger/audio/AudioFile;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 14
    .param p1, "af"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p2, "raf"    # Ljava/io/RandomAccessFile;
    .param p3, "rafTemp"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    sget-object v0, Lorg/jaudiotagger/audio/mp4/Mp4TagWriter;->logger:Ljava/util/logging/Logger;

    const-string v1, "Started writing tag data"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 115
    invoke-virtual/range {p2 .. p2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 116
    .local v1, "fi":Ljava/nio/channels/FileChannel;
    :try_start_0
    invoke-virtual/range {p3 .. p3}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-object v2, v0

    .line 115
    .local v2, "fo":Ljava/nio/channels/FileChannel;
    nop

    .line 117
    :try_start_1
    invoke-static {v1}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v0

    .line 118
    .local v0, "mp4":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/AudioFile;->getTag()Lorg/jaudiotagger/tag/Tag;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v4, p0

    :try_start_2
    invoke-direct {p0, v3, v0}, Lorg/jaudiotagger/audio/mp4/Mp4TagWriter;->writeTagBox(Lorg/jaudiotagger/tag/Tag;Lorg/jcodec/containers/mp4/MP4Util$Movie;)V

    .line 120
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v3

    const-class v5, Lorg/jcodec/containers/mp4/boxes/MovieExtendsBox;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MovieExtendsBox;->fourcc()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/MovieExtendsBox;

    .line 121
    .local v3, "mvex":Lorg/jcodec/containers/mp4/boxes/MovieExtendsBox;
    const-wide/16 v5, 0x0

    if-eqz v3, :cond_1

    .line 123
    invoke-virtual {v2, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 124
    invoke-static {v2, v0}, Lorg/jcodec/containers/mp4/MP4Util;->writeFullMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Movie;)V

    .line 127
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getOthers()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    .line 128
    .local v6, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v6, v1, v2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->copy(Ljava/nio/channels/FileChannel;Ljava/nio/channels/WritableByteChannel;)V

    .line 129
    .end local v6    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    goto :goto_0

    :cond_0
    goto :goto_2

    .line 131
    :cond_1
    invoke-virtual {p1}, Lorg/jaudiotagger/audio/AudioFile;->getFile()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v7

    .line 132
    .local v7, "path":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v8

    invoke-virtual {v8}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v8

    array-length v9, v8

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v9, :cond_2

    aget-object v11, v8, v10

    .line 134
    .local v11, "tb":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "file://"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setDataRef(Ljava/lang/String;)V

    .line 132
    .end local v11    # "tb":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 138
    :cond_2
    invoke-virtual {v1, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 139
    invoke-virtual/range {p2 .. p2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v8

    invoke-static {v1, v2, v8, v9}, Lorg/jaudiotagger/audio/generic/Utils;->copy(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/channels/WritableByteChannel;J)V

    .line 141
    invoke-virtual {v1, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 142
    invoke-virtual {v2, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 143
    new-instance v5, Lorg/jaudiotagger/audio/mp4/ReplaceMP4Editor;

    invoke-direct {v5}, Lorg/jaudiotagger/audio/mp4/ReplaceMP4Editor;-><init>()V

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v6

    invoke-virtual {v5, v1, v2, v6}, Lorg/jaudiotagger/audio/mp4/ReplaceMP4Editor;->modifyOrReplace(Ljava/nio/channels/FileChannel;Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 145
    .end local v0    # "mp4":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .end local v3    # "mvex":Lorg/jcodec/containers/mp4/boxes/MovieExtendsBox;
    .end local v7    # "path":Ljava/lang/String;
    :goto_2
    if-eqz v2, :cond_3

    :try_start_3
    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .end local v2    # "fo":Ljava/nio/channels/FileChannel;
    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V

    .line 146
    .end local v1    # "fi":Ljava/nio/channels/FileChannel;
    :cond_4
    return-void

    .line 115
    .restart local v1    # "fi":Ljava/nio/channels/FileChannel;
    .restart local v2    # "fo":Ljava/nio/channels/FileChannel;
    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v4, p0

    :goto_3
    move-object v3, v0

    .end local v1    # "fi":Ljava/nio/channels/FileChannel;
    .end local v2    # "fo":Ljava/nio/channels/FileChannel;
    .end local p1    # "af":Lorg/jaudiotagger/audio/AudioFile;
    .end local p2    # "raf":Ljava/io/RandomAccessFile;
    .end local p3    # "rafTemp":Ljava/io/RandomAccessFile;
    :try_start_4
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 145
    .restart local v1    # "fi":Ljava/nio/channels/FileChannel;
    .restart local v2    # "fo":Ljava/nio/channels/FileChannel;
    .restart local p1    # "af":Lorg/jaudiotagger/audio/AudioFile;
    .restart local p2    # "raf":Ljava/io/RandomAccessFile;
    .restart local p3    # "rafTemp":Ljava/io/RandomAccessFile;
    :catchall_2
    move-exception v0

    move-object v5, v0

    if-eqz v2, :cond_5

    :try_start_5
    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_6
    invoke-virtual {v3, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "fi":Ljava/nio/channels/FileChannel;
    .end local p1    # "af":Lorg/jaudiotagger/audio/AudioFile;
    .end local p2    # "raf":Ljava/io/RandomAccessFile;
    .end local p3    # "rafTemp":Ljava/io/RandomAccessFile;
    :cond_5
    :goto_4
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 115
    .end local v2    # "fo":Ljava/nio/channels/FileChannel;
    .restart local v1    # "fi":Ljava/nio/channels/FileChannel;
    .restart local p1    # "af":Lorg/jaudiotagger/audio/AudioFile;
    .restart local p2    # "raf":Ljava/io/RandomAccessFile;
    .restart local p3    # "rafTemp":Ljava/io/RandomAccessFile;
    :catchall_4
    move-exception v0

    goto :goto_5

    :catchall_5
    move-exception v0

    move-object v4, p0

    :goto_5
    move-object v2, v0

    .end local v1    # "fi":Ljava/nio/channels/FileChannel;
    .end local p1    # "af":Lorg/jaudiotagger/audio/AudioFile;
    .end local p2    # "raf":Ljava/io/RandomAccessFile;
    .end local p3    # "rafTemp":Ljava/io/RandomAccessFile;
    :try_start_7
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 145
    .restart local v1    # "fi":Ljava/nio/channels/FileChannel;
    .restart local p1    # "af":Lorg/jaudiotagger/audio/AudioFile;
    .restart local p2    # "raf":Ljava/io/RandomAccessFile;
    .restart local p3    # "rafTemp":Ljava/io/RandomAccessFile;
    :catchall_6
    move-exception v0

    move-object v3, v0

    if-eqz v1, :cond_6

    :try_start_8
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v0

    move-object v5, v0

    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_6
    throw v3
.end method
