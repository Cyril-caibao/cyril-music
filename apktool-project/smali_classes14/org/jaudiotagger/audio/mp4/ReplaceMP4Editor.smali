.class public Lorg/jaudiotagger/audio/mp4/ReplaceMP4Editor;
.super Ljava/lang/Object;
.source "ReplaceMP4Editor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public copy(Ljava/nio/channels/FileChannel;Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 4
    .param p1, "src"    # Ljava/nio/channels/FileChannel;
    .param p2, "dst"    # Ljava/nio/channels/FileChannel;
    .param p3, "edit"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-static {p1}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Ljava/nio/channels/FileChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object v0

    .line 32
    .local v0, "movie":Lorg/jcodec/containers/mp4/MP4Util$Movie;
    invoke-virtual {p3}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getBoxes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/Box;

    .line 33
    .local v2, "box":Lorg/jcodec/containers/mp4/boxes/Box;
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->replaceBox(Lorg/jcodec/containers/mp4/boxes/Box;)V

    .line 34
    .end local v2    # "box":Lorg/jcodec/containers/mp4/boxes/Box;
    goto :goto_0

    .line 36
    :cond_0
    new-instance v1, Lorg/jaudiotagger/audio/mp4/Flatten;

    invoke-direct {v1}, Lorg/jaudiotagger/audio/mp4/Flatten;-><init>()V

    .line 37
    .local v1, "fl":Lorg/jaudiotagger/audio/mp4/Flatten;
    invoke-virtual {v1, v0, p2}, Lorg/jaudiotagger/audio/mp4/Flatten;->flattenChannel(Lorg/jcodec/containers/mp4/MP4Util$Movie;Ljava/nio/channels/FileChannel;)V

    .line 38
    return-void
.end method

.method public modifyOrReplace(Ljava/nio/channels/FileChannel;Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 1
    .param p1, "src"    # Ljava/nio/channels/FileChannel;
    .param p2, "dst"    # Ljava/nio/channels/FileChannel;
    .param p3, "edit"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    new-instance v0, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;-><init>()V

    invoke-virtual {v0, p2, p3}, Lorg/jaudiotagger/audio/mp4/InplaceMP4Editor;->modify(Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)Z

    move-result v0

    .line 25
    .local v0, "modify":Z
    if-nez v0, :cond_0

    .line 26
    invoke-virtual {p0, p1, p2, p3}, Lorg/jaudiotagger/audio/mp4/ReplaceMP4Editor;->copy(Ljava/nio/channels/FileChannel;Ljava/nio/channels/FileChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    .line 27
    :cond_0
    return-void
.end method
