.class public Lorg/jaudiotagger/tag/datatype/StringDateTime;
.super Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;
.source "StringDateTime.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V
    .locals 0
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "frameBody"    # Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;

    .line 39
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;-><init>(Ljava/lang/String;Lorg/jaudiotagger/tag/id3/AbstractTagFrameBody;)V

    .line 40
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/datatype/StringDateTime;)V
    .locals 0
    .param p1, "object"    # Lorg/jaudiotagger/tag/datatype/StringDateTime;

    .line 43
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;-><init>(Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;)V

    .line 44
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .line 67
    instance-of v0, p1, Lorg/jaudiotagger/tag/datatype/StringDateTime;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/datatype/StringSizeTerminated;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 3

    .line 59
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/StringDateTime;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lorg/jaudiotagger/tag/datatype/StringDateTime;->value:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    const/16 v2, 0x54

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 62
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public setValue(Ljava/lang/Object;)V
    .locals 3
    .param p1, "value"    # Ljava/lang/Object;

    .line 50
    if-eqz p1, :cond_0

    .line 51
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    const/16 v2, 0x54

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/jaudiotagger/tag/datatype/StringDateTime;->value:Ljava/lang/Object;

    .line 53
    :cond_0
    return-void
.end method
