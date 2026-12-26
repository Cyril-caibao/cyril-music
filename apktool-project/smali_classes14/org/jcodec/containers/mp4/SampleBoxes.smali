.class public Lorg/jcodec/containers/mp4/SampleBoxes;
.super Lorg/jcodec/containers/mp4/Boxes;
.source "SampleBoxes.java"


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 9
    invoke-direct {p0}, Lorg/jcodec/containers/mp4/Boxes;-><init>()V

    .line 10
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/SampleBoxes;->clear()V

    .line 12
    const-string v0, "ac-3"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 13
    const-string v0, "cac3"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 14
    const-class v0, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    const-string v1, "ima4"

    invoke-virtual {p0, v1, v0}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 15
    const-string v0, "aac "

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 16
    const-string v0, "celp"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 17
    const-string v0, "hvxc"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 18
    const-string v0, "twvq"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 19
    const-string v0, ".mp1"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 20
    const-string v0, ".mp2"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 21
    const-string v0, "midi"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 22
    const-string v0, "apvs"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 23
    const-string v0, "alac"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 24
    const-string v0, "aach"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 25
    const-string v0, "aacl"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 26
    const-string v0, "aace"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 27
    const-string v0, "aacf"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 28
    const-string v0, "aacp"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 29
    const-string v0, "aacs"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 30
    const-string v0, "samr"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 31
    const-string v0, "AUDB"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 32
    const-string v0, "ilbc"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 33
    new-instance v0, Ljava/lang/String;

    const/4 v2, 0x4

    new-array v3, v2, [B

    fill-array-data v3, :array_0

    invoke-direct {v0, v3}, Ljava/lang/String;-><init>([B)V

    const-class v3, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v3}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 34
    new-instance v0, Ljava/lang/String;

    new-array v2, v2, [B

    fill-array-data v2, :array_1

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 35
    const-string v0, "aes3"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 36
    const-string v0, "NONE"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 37
    const-string v0, "raw "

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 38
    const-string v0, "twos"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 39
    const-string v0, "sowt"

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 40
    const-string v0, "MAC3 "

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 41
    const-string v0, "MAC6 "

    const-class v2, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v2}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 42
    const-class v0, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v1, v0}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 43
    const-string v0, "fl32"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 44
    const-string v0, "fl64"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 45
    const-string v0, "in24"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 46
    const-string v0, "in32"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 47
    const-string v0, "ulaw"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 48
    const-string v0, "alaw"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 49
    const-string v0, "dvca"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 50
    const-string v0, "QDMC"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 51
    const-string v0, "QDM2"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 52
    const-string v0, "Qclp"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 53
    const-string v0, ".mp3"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 54
    const-string v0, "mp4a"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 55
    const-string v0, "lpcm"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 57
    const-string v0, "tmcd"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/TimecodeSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 58
    const-string v0, "time"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/TimecodeSampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 60
    const-string v0, "c608"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 61
    const-string v0, "c708"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 62
    const-string v0, "text"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 65
    const-string v0, "fdsc"

    const-class v1, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/SampleBoxes;->override(Ljava/lang/String;Ljava/lang/Class;)V

    .line 66
    return-void

    :array_0
    .array-data 1
        0x6dt
        0x73t
        0x0t
        0x11t
    .end array-data

    :array_1
    .array-data 1
        0x6dt
        0x73t
        0x0t
        0x31t
    .end array-data
.end method
