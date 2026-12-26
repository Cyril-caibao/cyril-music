.class public Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;
.super Lorg/jaudiotagger/tag/datatype/TextEncodedStringSizeTerminated;
.source "StringSizeTerminated.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 0
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 49
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/datatype/TextEncodedStringSizeTerminated;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 50
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;)V
    .locals 0
    .param p1, "object"    # Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;

    .line 53
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/datatype/TextEncodedStringSizeTerminated;-><init>(Lorg/jaudiotagger/tag/datatype/TextEncodedStringSizeTerminated;)V

    .line 54
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .line 57
    instance-of v0, p1, Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/TextEncodedStringSizeTerminated;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected getTextEncodingCharSet()Ljava/nio/charset/Charset;
    .locals 1

    .line 61
    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    return-object v0
.end method
