.class public Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
.super Ljava/lang/Object;
.source "GenericAudioHeader.java"

# interfaces
.implements Lorg/jaudiotagger/audio/AudioHeader;


# instance fields
.field private audioDataEndPosition:Ljava/lang/Long;

.field private audioDataLength:Ljava/lang/Long;

.field private audioDataStartPosition:Ljava/lang/Long;

.field private bitRate:Ljava/lang/Integer;

.field private bitsPerSample:Ljava/lang/Integer;

.field private byteRate:Ljava/lang/Integer;

.field private encodingType:Ljava/lang/String;

.field private isLossless:Ljava/lang/Boolean;

.field private isVbr:Ljava/lang/Boolean;

.field private noOfChannels:Ljava/lang/Integer;

.field private noOfSamples:Ljava/lang/Long;

.field private samplingRate:Ljava/lang/Integer;

.field private trackLength:Ljava/lang/Double;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isVbr:Ljava/lang/Boolean;

    .line 57
    return-void
.end method


# virtual methods
.method public getAudioDataEndPosition()Ljava/lang/Long;
    .locals 1

    .line 351
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataEndPosition:Ljava/lang/Long;

    return-object v0
.end method

.method public getAudioDataLength()Ljava/lang/Long;
    .locals 1

    .line 320
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataLength:Ljava/lang/Long;

    return-object v0
.end method

.method public getAudioDataStartPosition()Ljava/lang/Long;
    .locals 1

    .line 342
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataStartPosition:Ljava/lang/Long;

    return-object v0
.end method

.method public getBitRate()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitRate:Ljava/lang/Integer;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBitRateAsNumber()J
    .locals 2

    .line 71
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitRate:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getBitsPerSample()I
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitsPerSample:Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 151
    const/4 v0, -0x1

    return v0

    .line 153
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitsPerSample:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getByteRate()Ljava/lang/Integer;
    .locals 1

    .line 328
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->byteRate:Ljava/lang/Integer;

    return-object v0
.end method

.method public getChannelNumber()I
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfChannels:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getChannels()Ljava/lang/String;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->getChannelNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEncodingType()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->encodingType:Ljava/lang/String;

    return-object v0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->encodingType:Ljava/lang/String;

    return-object v0
.end method

.method public getNoOfSamples()Ljava/lang/Long;
    .locals 1

    .line 332
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfSamples:Ljava/lang/Long;

    return-object v0
.end method

.method public getPreciseTrackLength()D
    .locals 2

    .line 129
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->trackLength:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getSampleRate()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->samplingRate:Ljava/lang/Integer;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSampleRateAsNumber()I
    .locals 1

    .line 142
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->samplingRate:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getTrackLength()I
    .locals 2

    .line 118
    invoke-virtual {p0}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->getPreciseTrackLength()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public isLossless()Z
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isLossless:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 179
    const/4 v0, 0x0

    return v0

    .line 181
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isLossless:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isVariableBitRate()Z
    .locals 1

    .line 164
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isVbr:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 165
    const/4 v0, 0x0

    return v0

    .line 167
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isVbr:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setAudioDataEndPosition(Ljava/lang/Long;)V
    .locals 0
    .param p1, "audioDataEndPosition"    # Ljava/lang/Long;

    .line 355
    iput-object p1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataEndPosition:Ljava/lang/Long;

    .line 356
    return-void
.end method

.method public setAudioDataLength(J)V
    .locals 1
    .param p1, "audioDataLength"    # J

    .line 324
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataLength:Ljava/lang/Long;

    .line 325
    return-void
.end method

.method public setAudioDataStartPosition(Ljava/lang/Long;)V
    .locals 0
    .param p1, "audioDataStartPosition"    # Ljava/lang/Long;

    .line 346
    iput-object p1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataStartPosition:Ljava/lang/Long;

    .line 347
    return-void
.end method

.method public setBitRate(I)V
    .locals 1
    .param p1, "bitRate"    # I

    .line 190
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitRate:Ljava/lang/Integer;

    .line 191
    return-void
.end method

.method public setBitsPerSample(I)V
    .locals 1
    .param p1, "bitsPerSample"    # I

    .line 237
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitsPerSample:Ljava/lang/Integer;

    .line 238
    return-void
.end method

.method public setByteRate(I)V
    .locals 1
    .param p1, "byteRate"    # I

    .line 246
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->byteRate:Ljava/lang/Integer;

    .line 247
    return-void
.end method

.method public setChannelNumber(I)V
    .locals 1
    .param p1, "channelMode"    # I

    .line 199
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfChannels:Ljava/lang/Integer;

    .line 200
    return-void
.end method

.method public setEncodingType(Ljava/lang/String;)V
    .locals 0
    .param p1, "encodingType"    # Ljava/lang/String;

    .line 210
    iput-object p1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->encodingType:Ljava/lang/String;

    .line 211
    return-void
.end method

.method public setLossless(Z)V
    .locals 1
    .param p1, "isLossless"    # Z

    .line 265
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isLossless:Ljava/lang/Boolean;

    .line 266
    return-void
.end method

.method public setNoOfSamples(Ljava/lang/Long;)V
    .locals 0
    .param p1, "noOfSamples"    # Ljava/lang/Long;

    .line 336
    iput-object p1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfSamples:Ljava/lang/Long;

    .line 337
    return-void
.end method

.method public setPreciseLength(D)V
    .locals 1
    .param p1, "length"    # D

    .line 219
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->trackLength:Ljava/lang/Double;

    .line 220
    return-void
.end method

.method public setSamplingRate(I)V
    .locals 1
    .param p1, "samplingRate"    # I

    .line 228
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->samplingRate:Ljava/lang/Integer;

    .line 229
    return-void
.end method

.method public setVariableBitRate(Z)V
    .locals 1
    .param p1, "isVbr"    # Z

    .line 256
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isVbr:Ljava/lang/Boolean;

    .line 257
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 276
    .local v0, "out":Ljava/lang/StringBuilder;
    const-string v1, "Audio Header content:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataLength:Ljava/lang/Long;

    const-string v2, "\n"

    if-eqz v1, :cond_0

    .line 278
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\taudioDataLength:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataLength:Ljava/lang/Long;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    :cond_0
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataStartPosition:Ljava/lang/Long;

    if-eqz v1, :cond_1

    .line 281
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\taudioDataStartPosition:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataStartPosition:Ljava/lang/Long;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    :cond_1
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataEndPosition:Ljava/lang/Long;

    if-eqz v1, :cond_2

    .line 284
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\taudioDataEndPosition:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->audioDataEndPosition:Ljava/lang/Long;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    :cond_2
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->byteRate:Ljava/lang/Integer;

    if-eqz v1, :cond_3

    .line 287
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tbyteRate:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->byteRate:Ljava/lang/Integer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    :cond_3
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitRate:Ljava/lang/Integer;

    if-eqz v1, :cond_4

    .line 290
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tbitRate:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitRate:Ljava/lang/Integer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    :cond_4
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->samplingRate:Ljava/lang/Integer;

    if-eqz v1, :cond_5

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tsamplingRate:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->samplingRate:Ljava/lang/Integer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    :cond_5
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitsPerSample:Ljava/lang/Integer;

    if-eqz v1, :cond_6

    .line 296
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tbitsPerSample:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->bitsPerSample:Ljava/lang/Integer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    :cond_6
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfSamples:Ljava/lang/Long;

    if-eqz v1, :cond_7

    .line 299
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ttotalNoSamples:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfSamples:Ljava/lang/Long;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    :cond_7
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfChannels:Ljava/lang/Integer;

    if-eqz v1, :cond_8

    .line 302
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tnumberOfChannels:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->noOfChannels:Ljava/lang/Integer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    :cond_8
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->encodingType:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 305
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tencodingType:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->encodingType:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    :cond_9
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isVbr:Ljava/lang/Boolean;

    if-eqz v1, :cond_a

    .line 308
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tisVbr:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isVbr:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    :cond_a
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isLossless:Ljava/lang/Boolean;

    if-eqz v1, :cond_b

    .line 311
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\tisLossless:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->isLossless:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    :cond_b
    iget-object v1, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->trackLength:Ljava/lang/Double;

    if-eqz v1, :cond_c

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ttrackDuration:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;->trackLength:Ljava/lang/Double;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    :cond_c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
