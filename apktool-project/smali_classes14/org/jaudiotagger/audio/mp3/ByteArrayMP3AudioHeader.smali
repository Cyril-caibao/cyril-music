.class public Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;
.super Lorg/jaudiotagger/audio/mp3/MP3AudioHeader;
.source "ByteArrayMP3AudioHeader.java"


# direct methods
.method public constructor <init>([B)V
    .locals 6
    .param p1, "fileBytes"    # [B

    .line 9
    invoke-direct {p0}, Lorg/jaudiotagger/audio/mp3/MP3AudioHeader;-><init>()V

    .line 14
    const-wide/16 v0, 0x0

    .line 17
    .local v0, "filePointerCount":J
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 19
    .local v2, "bb":Ljava/nio/ByteBuffer;
    const/4 v3, 0x0

    .line 21
    .local v3, "syncFound":Z
    :cond_0
    invoke-static {v2}, Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;->isMPEGFrame(Ljava/nio/ByteBuffer;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 24
    :try_start_0
    invoke-static {v2}, Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;->parseMPEGHeader(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->mp3FrameHeader:Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;

    .line 25
    const/4 v3, 0x1

    .line 26
    iget-object v4, p0, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->mp3FrameHeader:Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;

    invoke-static {v2, v4}, Lorg/jaudiotagger/audio/mp3/XingFrame;->isXingFrame(Ljava/nio/ByteBuffer;Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;)Ljava/nio/ByteBuffer;

    move-result-object v4
    :try_end_0
    .catch Lorg/jaudiotagger/audio/exceptions/InvalidAudioFrameException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v5, v4

    .local v5, "header":Ljava/nio/ByteBuffer;
    if-eqz v4, :cond_1

    .line 29
    :try_start_1
    invoke-static {v5}, Lorg/jaudiotagger/audio/mp3/XingFrame;->parseXingFrame(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/mp3/XingFrame;

    move-result-object v4

    iput-object v4, p0, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->mp3XingFrame:Lorg/jaudiotagger/audio/mp3/XingFrame;
    :try_end_1
    .catch Lorg/jaudiotagger/audio/exceptions/InvalidAudioFrameException; {:try_start_1 .. :try_end_1} :catch_0

    .line 33
    goto :goto_0

    .line 30
    :catch_0
    move-exception v4

    .line 34
    :goto_0
    goto :goto_2

    .line 45
    :cond_1
    :try_start_2
    invoke-direct {p0, v2}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->isNextFrameValid(Ljava/nio/ByteBuffer;)Z

    move-result v4
    :try_end_2
    .catch Lorg/jaudiotagger/audio/exceptions/InvalidAudioFrameException; {:try_start_2 .. :try_end_2} :catch_1

    move v3, v4

    .line 46
    if-eqz v3, :cond_2

    .line 47
    goto :goto_2

    .line 54
    :cond_2
    goto :goto_1

    .line 51
    .end local v5    # "header":Ljava/nio/ByteBuffer;
    :catch_1
    move-exception v4

    .line 56
    :cond_3
    :goto_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 57
    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    .line 59
    if-eqz v3, :cond_0

    .line 61
    :goto_2
    array-length v4, p1

    int-to-long v4, v4

    invoke-virtual {p0, v4, v5}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->setFileSize(J)V

    .line 62
    invoke-virtual {p0, v0, v1}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->setMp3StartByte(J)V

    .line 63
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->setTimePerFrame()V

    .line 64
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->setNumberOfFrames()V

    .line 65
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->setTrackLength()V

    .line 66
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->setBitRate()V

    .line 67
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->setEncoder()V

    .line 68
    return-void
.end method

.method private isNextFrameValid(Ljava/nio/ByteBuffer;)Z
    .locals 5
    .param p1, "bb"    # Ljava/nio/ByteBuffer;

    .line 71
    const/4 v0, 0x0

    .line 72
    .local v0, "result":Z
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 74
    .local v1, "currentPosition":I
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Lorg/jaudiotagger/audio/mp3/ByteArrayMP3AudioHeader;->mp3FrameHeader:Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;

    invoke-virtual {v3}, Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;->getFrameLength()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 75
    invoke-static {p1}, Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;->isMPEGFrame(Ljava/nio/ByteBuffer;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 77
    :try_start_0
    invoke-static {p1}, Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;->parseMPEGHeader(Ljava/nio/ByteBuffer;)Lorg/jaudiotagger/audio/mp3/MPEGFrameHeader;

    .line 78
    sget-object v2, Lorg/jaudiotagger/audio/mp3/MP3AudioHeader;->logger:Ljava/util/logging/Logger;

    const-string v3, "Check next frame confirms is an audio header "

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/jaudiotagger/audio/exceptions/InvalidAudioFrameException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    const/4 v0, 0x1

    .line 83
    goto :goto_0

    .line 80
    :catch_0
    move-exception v2

    .line 81
    .local v2, "ex":Lorg/jaudiotagger/audio/exceptions/InvalidAudioFrameException;
    sget-object v3, Lorg/jaudiotagger/audio/mp3/MP3AudioHeader;->logger:Ljava/util/logging/Logger;

    const-string v4, "Check next frame has identified this is not an audio header"

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    .line 82
    const/4 v0, 0x0

    .line 86
    .end local v2    # "ex":Lorg/jaudiotagger/audio/exceptions/InvalidAudioFrameException;
    :cond_0
    :goto_0
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 87
    return v0
.end method
