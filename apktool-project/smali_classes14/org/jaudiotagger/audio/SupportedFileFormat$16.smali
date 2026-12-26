.class final enum Lorg/jaudiotagger/audio/SupportedFileFormat$16;
.super Lorg/jaudiotagger/audio/SupportedFileFormat;
.source "SupportedFileFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jaudiotagger/audio/SupportedFileFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1
    .param p3, "filesuffix"    # Ljava/lang/String;

    .line 115
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/jaudiotagger/audio/SupportedFileFormat;-><init>(Ljava/lang/String;ILjava/lang/String;Lorg/jaudiotagger/audio/SupportedFileFormat$1;)V

    return-void
.end method


# virtual methods
.method public createDefaultTag()Lorg/jaudiotagger/tag/Tag;
    .locals 1

    .line 118
    invoke-static {}, Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;->createNewTag()Lorg/jaudiotagger/tag/vorbiscomment/VorbisCommentTag;

    move-result-object v0

    return-object v0
.end method
