.class public Lorg/jaudiotagger/audio/dsf/Dsf;
.super Ljava/lang/Object;
.source "Dsf.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createDefaultTag()Lorg/jaudiotagger/tag/Tag;
    .locals 1

    .line 11
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->createDefaultID3Tag()Lorg/jaudiotagger/tag/id3/AbstractID3v2Tag;

    move-result-object v0

    return-object v0
.end method
