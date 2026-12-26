.class public Lorg/jaudiotagger/audio/opus/OpusFileWriter;
.super Lorg/jaudiotagger/audio/generic/AudioFileWriter;
.source "OpusFileWriter.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private vtw:Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-string v0, "org.jaudiotagger.audio.opus"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/opus/OpusFileWriter;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AudioFileWriter;-><init>()V

    .line 22
    new-instance v0, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/opus/OpusFileWriter;->vtw:Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;

    return-void
.end method


# virtual methods
.method protected deleteTag(Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 1
    .param p1, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p2, "raf"    # Ljava/io/RandomAccessFile;
    .param p3, "tempRaf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lorg/jaudiotagger/audio/opus/OpusFileWriter;->vtw:Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;

    invoke-virtual {v0, p2, p3}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->delete(Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V

    .line 30
    return-void
.end method

.method protected writeTag(Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 1
    .param p1, "audioFile"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p2, "tag"    # Lorg/jaudiotagger/tag/Tag;
    .param p3, "raf"    # Ljava/io/RandomAccessFile;
    .param p4, "rafTemp"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Lorg/jaudiotagger/audio/exceptions/CannotWriteException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lorg/jaudiotagger/audio/opus/OpusFileWriter;->vtw:Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;

    invoke-virtual {v0, p2, p3, p4}, Lorg/jaudiotagger/audio/opus/OpusVorbisTagWriter;->write(Lorg/jaudiotagger/tag/Tag;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V

    .line 26
    return-void
.end method
