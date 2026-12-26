.class public Lorg/jcodec/containers/mp4/MP4Util;
.super Ljava/lang/Object;
.source "MP4Util.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mp4/MP4Util$Atom;,
        Lorg/jcodec/containers/mp4/MP4Util$Movie;
    }
.end annotation


# static fields
.field private static final LOGGER:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lorg/jcodec/containers/mp4/MP4Util;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jcodec/containers/mp4/MP4Util;->LOGGER:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static atom(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .locals 4
    .param p0, "input"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    .line 153
    .local v0, "off":J
    const/16 v2, 0x10

    invoke-static {p0, v2}, Lorg/jaudiotagger/audio/generic/Utils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/Header;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v2

    .line 155
    .local v2, "atom":Lorg/jcodec/containers/mp4/boxes/Header;
    if-nez v2, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    new-instance v3, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    invoke-direct {v3, v2, v0, v1}, Lorg/jcodec/containers/mp4/MP4Util$Atom;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;J)V

    :goto_0
    return-object v3
.end method

.method public static createRefFullMovie(Ljava/nio/channels/FileChannel;Ljava/lang/String;)Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .locals 4
    .param p0, "input"    # Ljava/nio/channels/FileChannel;
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    invoke-static {p0}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v0

    .line 74
    .local v0, "movie":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    invoke-static {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->access$000(Lorg/jcodec/containers/mp4/MP4Util$Movie;)Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v1

    .line 75
    .local v1, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 76
    aget-object v3, v1, v2

    .line 77
    .local v3, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v3, p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setDataRef(Ljava/lang/String;)V

    .line 75
    .end local v3    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 79
    .end local v2    # "i":I
    :cond_0
    return-object v0
.end method

.method public static createRefFullMovieFromFile(Ljava/io/File;)Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .locals 3
    .param p0, "source"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    const/4 v0, 0x0

    .line 253
    .local v0, "input":Ljava/nio/channels/FileChannel;
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    move-object v0, v1

    .line 254
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp4/MP4Util;->createRefFullMovie(Ljava/nio/channels/FileChannel;Ljava/lang/String;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 256
    if-eqz v0, :cond_0

    .line 257
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 254
    :cond_0
    return-object v1

    .line 256
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 257
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 258
    :cond_1
    throw v1
.end method

.method public static createRefMovie(Ljava/nio/channels/FileChannel;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 4
    .param p0, "input"    # Ljava/nio/channels/FileChannel;
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-static {p0}, Lorg/jcodec/containers/mp4/MP4Util;->parseMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    .line 54
    .local v0, "movie":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v1

    .line 55
    .local v1, "tracks":[Lorg/jcodec/containers/mp4/boxes/TrakBox;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 56
    aget-object v3, v1, v2

    .line 57
    .local v3, "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    invoke-virtual {v3, p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setDataRef(Ljava/lang/String;)V

    .line 55
    .end local v3    # "trakBox":Lorg/jcodec/containers/mp4/boxes/TrakBox;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 59
    .end local v2    # "i":I
    :cond_0
    return-object v0
.end method

.method public static createRefMovieFromFile(Ljava/io/File;)Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 3
    .param p0, "source"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    const/4 v0, 0x0

    .line 211
    .local v0, "input":Ljava/nio/channels/FileChannel;
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    move-object v0, v1

    .line 212
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp4/MP4Util;->createRefMovie(Ljava/nio/channels/FileChannel;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 214
    if-eqz v0, :cond_0

    .line 215
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 212
    :cond_0
    return-object v1

    .line 214
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 215
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 216
    :cond_1
    throw v1
.end method

.method public static doWriteFullMovieToChannel(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Movie;I)V
    .locals 4
    .param p0, "out"    # Ljava/nio/channels/FileChannel;
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .param p2, "additionalSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 266
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/containers/mp4/MP4Util;->estimateMoovBoxSize(Lorg/jcodec/containers/mp4/boxes/MovieBox;)I

    move-result v0

    add-int/2addr v0, p2

    .line 267
    .local v0, "sizeHint":I
    sget-object v1, Lorg/jcodec/containers/mp4/MP4Util;->LOGGER:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Using "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes for MOOV box"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 269
    add-int/lit16 v1, v0, 0x80

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 270
    .local v1, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getFtyp()Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/jcodec/containers/mp4/boxes/FileTypeBox;->write(Ljava/nio/ByteBuffer;)V

    .line 271
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->write(Ljava/nio/ByteBuffer;)V

    .line 272
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 273
    invoke-virtual {p0, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 274
    return-void
.end method

.method public static doWriteMovieToChannel(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;I)V
    .locals 4
    .param p0, "out"    # Ljava/nio/channels/FileChannel;
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .param p2, "additionalSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    invoke-static {p1}, Lorg/jcodec/containers/mp4/MP4Util;->estimateMoovBoxSize(Lorg/jcodec/containers/mp4/boxes/MovieBox;)I

    move-result v0

    add-int/2addr v0, p2

    .line 231
    .local v0, "sizeHint":I
    sget-object v1, Lorg/jcodec/containers/mp4/MP4Util;->LOGGER:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Using "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes for MOOV box"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 233
    mul-int/lit8 v1, v0, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 234
    .local v1, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {p1, v1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->write(Ljava/nio/ByteBuffer;)V

    .line 235
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 236
    invoke-virtual {p0, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 237
    return-void
.end method

.method public static estimateMoovBoxSize(Lorg/jcodec/containers/mp4/boxes/MovieBox;)I
    .locals 1
    .param p0, "movie"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;

    .line 284
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->estimateSize()I

    move-result v0

    add-int/lit16 v0, v0, 0x1000

    return v0
.end method

.method public static findFirstAtom(Ljava/lang/String;Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .locals 4
    .param p0, "fourcc"    # Ljava/lang/String;
    .param p1, "input"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    invoke-static {p1}, Lorg/jcodec/containers/mp4/MP4Util;->getRootAtoms(Ljava/nio/channels/FileChannel;)Ljava/util/List;

    move-result-object v0

    .line 144
    .local v0, "rootAtoms":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/MP4Util$Atom;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    .line 145
    .local v2, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 146
    return-object v2

    .line 147
    .end local v2    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    :cond_0
    goto :goto_0

    .line 148
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getMoov(Ljava/util/List;)Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/MP4Util$Atom;",
            ">;)",
            "Lorg/jcodec/containers/mp4/MP4Util$Atom;"
        }
    .end annotation

    .line 134
    .local p0, "rootAtoms":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/MP4Util$Atom;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    .line 135
    .local v1, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v2

    const-string v3, "moov"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 136
    return-object v1

    .line 138
    .end local v1    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    :cond_0
    goto :goto_0

    .line 139
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getRootAtoms(Ljava/nio/channels/FileChannel;)Ljava/util/List;
    .locals 6
    .param p0, "input"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/channels/FileChannel;",
            ")",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/MP4Util$Atom;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 119
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/MP4Util$Atom;>;"
    const-wide/16 v1, 0x0

    .line 121
    .local v1, "off":J
    :goto_0
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v3

    cmp-long v3, v1, v3

    if-gez v3, :cond_1

    .line 122
    invoke-virtual {p0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 123
    const/16 v3, 0x10

    invoke-static {p0, v3}, Lorg/jaudiotagger/audio/generic/Utils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/Header;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v3

    .line 124
    .local v3, "atom":Lorg/jcodec/containers/mp4/boxes/Header;
    if-nez v3, :cond_0

    .line 125
    goto :goto_1

    .line 126
    :cond_0
    new-instance v4, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    invoke-direct {v4, v3, v1, v2}, Lorg/jcodec/containers/mp4/MP4Util$Atom;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;J)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/Header;->getSize()J

    move-result-wide v4

    add-long/2addr v1, v4

    goto :goto_0

    .line 130
    .end local v3    # "atom":Lorg/jcodec/containers/mp4/boxes/Header;
    :cond_1
    :goto_1
    return-object v0
.end method

.method public static parseBox(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mp4/boxes/Header;Lorg/jcodec/containers/mp4/IBoxFactory;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 5
    .param p0, "input"    # Ljava/nio/ByteBuffer;
    .param p1, "childAtom"    # Lorg/jcodec/containers/mp4/boxes/Header;
    .param p2, "factory"    # Lorg/jcodec/containers/mp4/IBoxFactory;

    .line 187
    invoke-interface {p2, p1}, Lorg/jcodec/containers/mp4/IBoxFactory;->newBox(Lorg/jcodec/containers/mp4/boxes/Header;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    .line 189
    .local v0, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/Header;->getBodySize()J

    move-result-wide v1

    const-wide/32 v3, 0x8000000

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 190
    invoke-virtual {v0, p0}, Lorg/jcodec/containers/mp4/boxes/Box;->parse(Ljava/nio/ByteBuffer;)V

    .line 191
    return-object v0

    .line 193
    :cond_0
    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Box$LeafBox;

    const-string v2, "free"

    const-wide/16 v3, 0x8

    invoke-static {v2, v3, v4}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Box$LeafBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    return-object v1
.end method

.method public static parseFullMovie(Ljava/io/File;)Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .locals 2
    .param p0, "source"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    const/4 v0, 0x0

    .line 242
    .local v0, "input":Ljava/nio/channels/FileChannel;
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    move-object v0, v1

    .line 243
    invoke-static {v0}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 243
    :cond_0
    return-object v1

    .line 245
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 246
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 247
    :cond_1
    throw v1
.end method

.method public static parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .locals 6
    .param p0, "input"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    const/4 v0, 0x0

    .line 84
    .local v0, "ftyp":Lorg/jcodec/containers/mp4/boxes/FileTypeBox;
    invoke-static {p0}, Lorg/jcodec/containers/mp4/MP4Util;->getRootAtoms(Ljava/nio/channels/FileChannel;)Ljava/util/List;

    move-result-object v1

    .line 85
    .local v1, "rootAtoms":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/MP4Util$Atom;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 86
    .local v2, "itr":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/jcodec/containers/mp4/MP4Util$Atom;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 87
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    .line 88
    .local v3, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ftyp"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 89
    invoke-virtual {v3, p0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->parseBox(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v4

    move-object v0, v4

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    .line 90
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 91
    :cond_0
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v4

    const-string v5, "moov"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 92
    invoke-virtual {v3, p0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->parseBox(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/MovieBox;

    .line 93
    .local v4, "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 94
    new-instance v5, Lorg/jcodec/containers/mp4/MP4Util$Movie;

    invoke-direct {v5, v0, v4, v1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;-><init>(Lorg/jcodec/containers/mp4/boxes/FileTypeBox;Lorg/jcodec/containers/mp4/boxes/MovieBox;Ljava/util/List;)V

    return-object v5

    .line 96
    .end local v3    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    .end local v4    # "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    :cond_1
    :goto_1
    goto :goto_0

    .line 97
    :cond_2
    const/4 v3, 0x0

    return-object v3
.end method

.method public static parseMovie(Ljava/io/File;)Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 2
    .param p0, "source"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 198
    const/4 v0, 0x0

    .line 200
    .local v0, "input":Ljava/nio/channels/FileChannel;
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    move-object v0, v1

    .line 201
    invoke-static {v0}, Lorg/jcodec/containers/mp4/MP4Util;->parseMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    if-eqz v0, :cond_0

    .line 204
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 201
    :cond_0
    return-object v1

    .line 203
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 204
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 205
    :cond_1
    throw v1
.end method

.method public static parseMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 4
    .param p0, "input"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-static {p0}, Lorg/jcodec/containers/mp4/MP4Util;->getRootAtoms(Ljava/nio/channels/FileChannel;)Ljava/util/List;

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

    .line 64
    .local v1, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v2

    const-string v3, "moov"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 65
    invoke-virtual {v1, p0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->parseBox(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/MovieBox;

    return-object v0

    .line 67
    .end local v1    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    :cond_0
    goto :goto_0

    .line 68
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static parseMovieFragments(Ljava/nio/channels/FileChannel;)Ljava/util/List;
    .locals 6
    .param p0, "input"    # Ljava/nio/channels/FileChannel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/channels/FileChannel;",
            ")",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    const/4 v0, 0x0

    .line 102
    .local v0, "moov":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 103
    .local v1, "fragments":Ljava/util/LinkedList;, "Ljava/util/LinkedList<Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;>;"
    invoke-static {p0}, Lorg/jcodec/containers/mp4/MP4Util;->getRootAtoms(Ljava/nio/channels/FileChannel;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/MP4Util$Atom;

    .line 104
    .local v3, "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v4

    const-string v5, "moov"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 105
    invoke-virtual {v3, p0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->parseBox(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v4

    move-object v0, v4

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/MovieBox;

    goto :goto_1

    .line 106
    :cond_0
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/Header;->getFourcc()Ljava/lang/String;

    move-result-object v4

    const-string v5, "moof"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 107
    invoke-virtual {v3, p0}, Lorg/jcodec/containers/mp4/MP4Util$Atom;->parseBox(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 109
    .end local v3    # "atom":Lorg/jcodec/containers/mp4/MP4Util$Atom;
    :cond_1
    :goto_1
    goto :goto_0

    .line 110
    :cond_2
    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;

    .line 111
    .local v3, "fragment":Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;
    invoke-virtual {v3, v0}, Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;->setMovie(Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    .line 112
    .end local v3    # "fragment":Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;
    goto :goto_2

    .line 113
    :cond_3
    return-object v1
.end method

.method public static writeBox(Lorg/jcodec/containers/mp4/boxes/Box;I)Ljava/nio/ByteBuffer;
    .locals 1
    .param p0, "box"    # Lorg/jcodec/containers/mp4/boxes/Box;
    .param p1, "approxSize"    # I

    .line 288
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 289
    .local v0, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/boxes/Box;->write(Ljava/nio/ByteBuffer;)V

    .line 290
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 292
    return-object v0
.end method

.method public static writeFullMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Movie;)V
    .locals 1
    .param p0, "out"    # Ljava/nio/channels/FileChannel;
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/MP4Util$Movie;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lorg/jcodec/containers/mp4/MP4Util;->doWriteFullMovieToChannel(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/MP4Util$Movie;I)V

    .line 263
    return-void
.end method

.method public static writeMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 1
    .param p0, "out"    # Ljava/nio/channels/FileChannel;
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 226
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lorg/jcodec/containers/mp4/MP4Util;->doWriteMovieToChannel(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;I)V

    .line 227
    return-void
.end method

.method public static writeMovieToFile(Ljava/io/File;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 4
    .param p0, "f"    # Ljava/io/File;
    .param p1, "movie"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 221
    .local v0, "out":Ljava/nio/channels/FileChannel;
    :try_start_0
    invoke-static {v0, p1}, Lorg/jcodec/containers/mp4/MP4Util;->writeMovie(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 223
    .end local v0    # "out":Ljava/nio/channels/FileChannel;
    :cond_0
    return-void

    .line 220
    .restart local v0    # "out":Ljava/nio/channels/FileChannel;
    :catchall_0
    move-exception v1

    .end local v0    # "out":Ljava/nio/channels/FileChannel;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "movie":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 222
    .restart local v0    # "out":Ljava/nio/channels/FileChannel;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "movie":Lorg/jcodec/containers/mp4/boxes/MovieBox;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v3

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2
.end method
