.class public Lorg/jaudiotagger/audio/aiff/AiffFileWriter;
.super Lorg/jaudiotagger/audio/generic/AudioFileWriter2;
.source "AiffFileWriter.java"


# instance fields
.field private tw:Lorg/jaudiotagger/audio/aiff/AiffTagWriter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/AudioFileWriter2;-><init>()V

    .line 33
    new-instance v0, Lorg/jaudiotagger/audio/aiff/AiffTagWriter;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/aiff/AiffTagWriter;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/aiff/AiffFileWriter;->tw:Lorg/jaudiotagger/audio/aiff/AiffTagWriter;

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

    .line 42
    iget-object v0, p0, Lorg/jaudiotagger/audio/aiff/AiffFileWriter;->tw:Lorg/jaudiotagger/audio/aiff/AiffTagWriter;

    invoke-virtual {v0, p1, p2, p3}, Lorg/jaudiotagger/audio/aiff/AiffTagWriter;->delete(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V

    .line 43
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

    .line 37
    iget-object v0, p0, Lorg/jaudiotagger/audio/aiff/AiffFileWriter;->tw:Lorg/jaudiotagger/audio/aiff/AiffTagWriter;

    invoke-virtual {v0, p1, p2, p3}, Lorg/jaudiotagger/audio/aiff/AiffTagWriter;->write(Lorg/jaudiotagger/tag/Tag;Ljava/nio/channels/FileChannel;Ljava/lang/String;)V

    .line 38
    return-void
.end method
