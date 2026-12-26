.class public Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;
.super Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyPairs;
.source "FrameBodyTIPL.java"

# interfaces
.implements Lorg/jaudiotagger/tag/id3/framebody/ID3v24FrameBody;


# static fields
.field public static final ARRANGER:Ljava/lang/String;

.field public static final DJMIXER:Ljava/lang/String;

.field public static final ENGINEER:Ljava/lang/String;

.field public static final MIXER:Ljava/lang/String;

.field public static final PRODUCER:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    sget-object v0, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->ENGINEER:Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->getKey()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->ENGINEER:Ljava/lang/String;

    .line 45
    sget-object v0, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->MIXER:Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->getKey()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->MIXER:Ljava/lang/String;

    .line 46
    sget-object v0, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->DJMIXER:Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->getKey()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->DJMIXER:Ljava/lang/String;

    .line 47
    sget-object v0, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->PRODUCER:Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->getKey()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->PRODUCER:Ljava/lang/String;

    .line 48
    sget-object v0, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->ARRANGER:Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;

    invoke-virtual {v0}, Lorg/jaudiotagger/tag/id3/valuepair/StandardIPLSKey;->getKey()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->ARRANGER:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyPairs;-><init>()V

    .line 55
    return-void
.end method

.method public constructor <init>(BLjava/lang/String;)V
    .locals 0
    .param p1, "textEncoding"    # B
    .param p2, "text"    # Ljava/lang/String;

    .line 64
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyPairs;-><init>(BLjava/lang/String;)V

    .line 65
    return-void
.end method

.method public constructor <init>(BLjava/util/List;)V
    .locals 3
    .param p1, "textEncoding"    # B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B",
            "Ljava/util/List<",
            "Lorg/jaudiotagger/tag/datatype/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 95
    .local p2, "pairs":Ljava/util/List;, "Ljava/util/List<Lorg/jaudiotagger/tag/datatype/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyPairs;-><init>()V

    .line 96
    const-string v0, "TextEncoding"

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 97
    new-instance v0, Lorg/jaudiotagger/tag/datatype/PairedTextEncodedStringNullTerminated$ValuePairs;

    invoke-direct {v0}, Lorg/jaudiotagger/tag/datatype/PairedTextEncodedStringNullTerminated$ValuePairs;-><init>()V

    .line 98
    .local v0, "values":Lorg/jaudiotagger/tag/datatype/PairedTextEncodedStringNullTerminated$ValuePairs;
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/tag/datatype/Pair;

    .line 99
    .local v2, "next":Lorg/jaudiotagger/tag/datatype/Pair;, "Lorg/jaudiotagger/tag/datatype/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v0, v2}, Lorg/jaudiotagger/tag/datatype/PairedTextEncodedStringNullTerminated$ValuePairs;->add(Lorg/jaudiotagger/tag/datatype/Pair;)V

    .line 100
    .end local v2    # "next":Lorg/jaudiotagger/tag/datatype/Pair;, "Lorg/jaudiotagger/tag/datatype/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 101
    :cond_0
    const-string v1, "Text"

    invoke-virtual {p0, v1, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 102
    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;I)V
    .locals 0
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p2, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/tag/InvalidTagException;
        }
    .end annotation

    .line 75
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyPairs;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 76
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/framebody/FrameBodyIPLS;)V
    .locals 2
    .param p1, "body"    # Lorg/jaudiotagger/tag/id3/framebody/FrameBodyIPLS;

    .line 83
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/framebody/AbstractFrameBodyPairs;-><init>()V

    .line 84
    invoke-virtual {p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyIPLS;->getTextEncoding()B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    const-string v1, "TextEncoding"

    invoke-virtual {p0, v1, v0}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 85
    const-string v0, "Text"

    invoke-virtual {p1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyIPLS;->getPairing()Lorg/jaudiotagger/tag/datatype/PairedTextEncodedStringNullTerminated$ValuePairs;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/jaudiotagger/tag/id3/framebody/FrameBodyTIPL;->setObjectValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 86
    return-void
.end method


# virtual methods
.method public getIdentifier()Ljava/lang/String;
    .locals 1

    .line 111
    const-string v0, "TIPL"

    return-object v0
.end method
