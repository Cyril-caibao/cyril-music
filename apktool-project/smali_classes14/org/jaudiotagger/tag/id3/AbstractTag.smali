.class public abstract Lorg/jaudiotagger/tag/id3/AbstractTag;
.super Lorg/jaudiotagger/tag/id3/AbstractTagItem;
.source "AbstractTag.java"


# static fields
.field protected static final TYPE_TAG:Ljava/lang/String; = "tag"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Lorg/jaudiotagger/tag/id3/AbstractTagItem;-><init>()V

    .line 39
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/tag/id3/AbstractTag;)V
    .locals 0
    .param p1, "copyObject"    # Lorg/jaudiotagger/tag/id3/AbstractTag;

    .line 42
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/id3/AbstractTagItem;-><init>(Lorg/jaudiotagger/tag/id3/AbstractTagItem;)V

    .line 43
    return-void
.end method


# virtual methods
.method public abstract delete(Ljava/io/RandomAccessFile;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .line 79
    instance-of v0, p1, Lorg/jaudiotagger/tag/id3/AbstractTag;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Lorg/jaudiotagger/tag/id3/AbstractTagItem;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public abstract iterator()Ljava/util/Iterator;
.end method

.method public abstract seek(Ljava/nio/ByteBuffer;)Z
.end method

.method public abstract write(Ljava/io/RandomAccessFile;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
