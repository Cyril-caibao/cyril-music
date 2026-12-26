.class public Lorg/jaudiotagger/audio/wav/WavFileWriter;
.super Lorg/jaudiotagger/audio/generic/AudioFileWriter2;
.source "WavFileWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AudioFileWriter2;-><init>()V

    return-void
.end method


# virtual methods
.method protected deleteTag(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V
    .locals 1
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "channel"    # Ljava/nio/channels/FileChannel;
    .param p3, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;
        }
    .end annotation

    .line 35
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavTagWriter;

    invoke-direct {v0, p3}, Lorg/jaudiotagger/audio/wav/WavTagWriter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Lorg/jaudiotagger/audio/wav/WavTagWriter;->delete(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;)V

    .line 36
    return-void
.end method

.method protected writeTag(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V
    .locals 1
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "channel"    # Ljava/nio/channels/FileChannel;
    .param p3, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;
        }
    .end annotation

    .line 30
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavTagWriter;

    invoke-direct {v0, p3}, Lorg/jaudiotagger/audio/wav/WavTagWriter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Lorg/jaudiotagger/audio/wav/WavTagWriter;->write(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;)V

    .line 31
    return-void
.end method
