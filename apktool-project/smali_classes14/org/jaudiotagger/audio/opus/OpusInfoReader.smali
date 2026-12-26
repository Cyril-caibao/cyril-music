.class public Lorg/jaudiotagger/audio/opus/OpusInfoReader;
.super Ljava/lang/Object;
.source "OpusInfoReader.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-string v0, "org.jaudiotagger.audio.opus.atom"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/opus/OpusInfoReader;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    .locals 8
    .param p1, "raf"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/CannotReadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 24
    .local v0, "start":J
    new-instance v2, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;

    invoke-direct {v2}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;-><init>()V

    .line 25
    .local v2, "info":Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
    sget-object v3, Lorg/jaudiotagger/audio/opus/OpusInfoReader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Started"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 29
    sget-object v3, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    array-length v3, v3

    new-array v3, v3, [B

    .line 30
    .local v3, "b":[B
    invoke-virtual {p1, v3}, Ljava/io/RandomAccessFile;->read([B)I

    .line 31
    sget-object v4, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_1

    .line 32
    const-wide/16 v4, 0x0

    invoke-virtual {p1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 33
    invoke-static {p1}, Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;->isId3Tag(Ljava/io/RandomAccessFile;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 34
    invoke-virtual {p1, v3}, Ljava/io/RandomAccessFile;->read([B)I

    .line 35
    sget-object v4, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->CAPTURE_PATTERN:[B

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 36
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    goto :goto_0

    .line 39
    :cond_0
    new-instance v4, Lorg/jaudiotagger/audio/exceptions/CannotReadException;

    sget-object v5, Lorg/jaudiotagger/logging/ErrorMessage;->OGG_HEADER_CANNOT_BE_FOUND:Lorg/jaudiotagger/logging/ErrorMessage;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v3}, Ljava/lang/String;-><init>([B)V

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/jaudiotagger/logging/ErrorMessage;->getMsg([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/jaudiotagger/audio/exceptions/CannotReadException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 42
    :cond_1
    :goto_0
    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 45
    invoke-static {p1}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->read(Ljava/io/RandomAccessFile;)Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;

    move-result-object v4

    .line 46
    .local v4, "pageHeader":Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;
    invoke-virtual {v4}, Lorg/jaudiotagger/audio/ogg/util/OggPageHeader;->getPageLength()I

    move-result v5

    new-array v5, v5, [B

    .line 48
    .local v5, "vorbisData":[B
    invoke-virtual {p1, v5}, Ljava/io/RandomAccessFile;->read([B)I

    .line 49
    new-instance v6, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;

    invoke-direct {v6, v5}, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;-><init>([B)V

    .line 52
    .local v6, "opusIdHeader":Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->getAudioChannels()B

    move-result v7

    invoke-virtual {v2, v7}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setChannelNumber(I)V

    .line 53
    invoke-virtual {v6}, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->getAudioSampleRate()I

    move-result v7

    invoke-virtual {v2, v7}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setSamplingRate(I)V

    .line 54
    const-string v7, "Opus Vorbis 1.0"

    invoke-virtual {v2, v7}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->setEncodingType(Ljava/lang/String;)V

    .line 56
    return-object v2
.end method
