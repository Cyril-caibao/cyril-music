.class public Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;
.super Ljava/lang/Object;
.source "OpusVorbisIdentificationHeader.java"


# static fields
.field public static logger:Ljava/util/logging/Logger;


# instance fields
.field private audioChannels:B

.field private audioSampleRate:I

.field private bitrateMaximal:I

.field private bitrateMinimal:I

.field private bitrateNominal:I

.field private channelMap:[B

.field private channelMapFamily:B

.field private isValid:Z

.field private outputGain:S

.field private preSkip:S

.field private streamCount:B

.field private streamCountTwoChannel:B

.field private vorbisVersion:B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-string v0, "org.jaudiotagger.audio.ogg.opus"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1
    .param p1, "vorbisData"    # [B

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->isValid:Z

    .line 51
    invoke-direct {p0, p1}, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->decodeHeader([B)V

    .line 52
    return-void
.end method

.method private decodeHeader([B)V
    .locals 5
    .param p1, "b"    # [B

    .line 159
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 160
    .local v0, "buf":Ljava/nio/ByteBuffer;
    const/16 v1, 0x8

    invoke-static {v0, v1}, Lorg/jaudiotagger/audio/generic/Utils;->readString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    .line 162
    .local v1, "oggHead":Ljava/lang/String;
    const-string v2, "OpusHead"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 163
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->vorbisVersion:B

    .line 164
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioChannels:B

    .line 165
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    iput-short v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->preSkip:S

    .line 166
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioSampleRate:I

    .line 167
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    iput-short v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->outputGain:S

    .line 168
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMapFamily:B

    .line 170
    iget-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMapFamily:B

    if-lez v2, :cond_0

    .line 171
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCount:B

    .line 172
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCountTwoChannel:B

    .line 174
    iget-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioChannels:B

    new-array v2, v2, [B

    iput-object v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMap:[B

    .line 175
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-byte v3, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioChannels:B

    if-ge v2, v3, :cond_0

    .line 176
    iget-object v3, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMap:[B

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v3, v2

    .line 175
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 180
    .end local v2    # "i":I
    :cond_0
    const/4 v2, 0x1

    iput-boolean v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->isValid:Z

    .line 182
    :cond_1
    return-void
.end method


# virtual methods
.method public getAudioChannels()B
    .locals 1

    .line 71
    iget-byte v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioChannels:B

    return v0
.end method

.method public getAudioSampleRate()I
    .locals 1

    .line 87
    iget v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioSampleRate:I

    return v0
.end method

.method public getBitrateMaximal()I
    .locals 1

    .line 151
    iget v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateMaximal:I

    return v0
.end method

.method public getBitrateMinimal()I
    .locals 1

    .line 135
    iget v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateMinimal:I

    return v0
.end method

.method public getBitrateNominal()I
    .locals 1

    .line 143
    iget v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateNominal:I

    return v0
.end method

.method public getChannelMap()[B
    .locals 1

    .line 127
    iget-object v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMap:[B

    return-object v0
.end method

.method public getChannelMapFamily()B
    .locals 1

    .line 103
    iget-byte v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMapFamily:B

    return v0
.end method

.method public getOutputGain()S
    .locals 1

    .line 95
    iget-short v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->outputGain:S

    return v0
.end method

.method public getPreSkip()S
    .locals 1

    .line 79
    iget-short v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->preSkip:S

    return v0
.end method

.method public getStreamCount()B
    .locals 1

    .line 111
    iget-byte v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCount:B

    return v0
.end method

.method public getStreamCountTwoChannel()B
    .locals 1

    .line 119
    iget-byte v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCountTwoChannel:B

    return v0
.end method

.method public getVorbisVersion()B
    .locals 1

    .line 63
    iget-byte v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->vorbisVersion:B

    return v0
.end method

.method public isValid()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->isValid:Z

    return v0
.end method

.method public setAudioChannels(B)V
    .locals 0
    .param p1, "audioChannels"    # B

    .line 75
    iput-byte p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioChannels:B

    .line 76
    return-void
.end method

.method public setAudioSampleRate(I)V
    .locals 0
    .param p1, "audioSampleRate"    # I

    .line 91
    iput p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioSampleRate:I

    .line 92
    return-void
.end method

.method public setBitrateMaximal(I)V
    .locals 0
    .param p1, "bitrateMaximal"    # I

    .line 155
    iput p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateMaximal:I

    .line 156
    return-void
.end method

.method public setBitrateMinimal(I)V
    .locals 0
    .param p1, "bitrateMinimal"    # I

    .line 139
    iput p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateMinimal:I

    .line 140
    return-void
.end method

.method public setBitrateNominal(I)V
    .locals 0
    .param p1, "bitrateNominal"    # I

    .line 147
    iput p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateNominal:I

    .line 148
    return-void
.end method

.method public setChannelMap([B)V
    .locals 0
    .param p1, "channelMap"    # [B

    .line 131
    iput-object p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMap:[B

    .line 132
    return-void
.end method

.method public setChannelMapFamily(B)V
    .locals 0
    .param p1, "channelMapFamily"    # B

    .line 107
    iput-byte p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMapFamily:B

    .line 108
    return-void
.end method

.method public setOutputGain(S)V
    .locals 0
    .param p1, "outputGain"    # S

    .line 99
    iput-short p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->outputGain:S

    .line 100
    return-void
.end method

.method public setPreSkip(S)V
    .locals 0
    .param p1, "preSkip"    # S

    .line 83
    iput-short p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->preSkip:S

    .line 84
    return-void
.end method

.method public setStreamCount(B)V
    .locals 0
    .param p1, "streamCount"    # B

    .line 115
    iput-byte p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCount:B

    .line 116
    return-void
.end method

.method public setStreamCountTwoChannel(B)V
    .locals 0
    .param p1, "streamCountTwoChannel"    # B

    .line 123
    iput-byte p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCountTwoChannel:B

    .line 124
    return-void
.end method

.method public setValid(Z)V
    .locals 0
    .param p1, "valid"    # Z

    .line 59
    iput-boolean p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->isValid:Z

    .line 60
    return-void
.end method

.method public setVorbisVersion(B)V
    .locals 0
    .param p1, "vorbisVersion"    # B

    .line 67
    iput-byte p1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->vorbisVersion:B

    .line 68
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 186
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "OpusVorbisIdentificationHeader{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 187
    .local v0, "sb":Ljava/lang/StringBuffer;
    const-string v1, "isValid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-boolean v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->isValid:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    .line 188
    const-string v1, ", vorbisVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->vorbisVersion:B

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 189
    const-string v1, ", audioChannels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioChannels:B

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 190
    const-string v1, ", preSkip="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-short v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->preSkip:S

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 191
    const-string v1, ", audioSampleRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->audioSampleRate:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 192
    const-string v1, ", outputGain="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-short v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->outputGain:S

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 193
    const-string v1, ", channelMapFamily="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMapFamily:B

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 194
    const-string v1, ", streamCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCount:B

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 195
    const-string v1, ", streamCountTwoChannel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-byte v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->streamCountTwoChannel:B

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 196
    const-string v1, ", channelMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 197
    iget-object v1, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMap:[B

    if-nez v1, :cond_0

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 199
    :cond_0
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 200
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMap:[B

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 201
    if-nez v1, :cond_1

    const-string v2, ""

    goto :goto_1

    :cond_1
    const-string v2, ", "

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->channelMap:[B

    aget-byte v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 200
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 202
    .end local v1    # "i":I
    :cond_2
    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 204
    :goto_2
    const-string v1, ", bitrateMinimal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateMinimal:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 205
    const-string v1, ", bitrateNominal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateNominal:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 206
    const-string v1, ", bitrateMaximal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget v2, p0, Lorg/jaudiotagger/audio/opus/util/OpusVorbisIdentificationHeader;->bitrateMaximal:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 207
    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 208
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
