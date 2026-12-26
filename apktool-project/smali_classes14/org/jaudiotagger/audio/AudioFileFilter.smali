.class public Lorg/jaudiotagger/audio/AudioFileFilter;
.super Ljava/lang/Object;
.source "AudioFileFilter.java"

# interfaces
.implements Ljava/io/FileFilter;


# instance fields
.field private final allowDirectories:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/jaudiotagger/audio/AudioFileFilter;-><init>(Z)V

    .line 47
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0
    .param p1, "allowDirectories"    # Z

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-boolean p1, p0, Lorg/jaudiotagger/audio/AudioFileFilter;->allowDirectories:Z

    .line 43
    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 57
    invoke-virtual {p1}, Ljava/io/File;->isHidden()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 62
    iget-boolean v0, p0, Lorg/jaudiotagger/audio/AudioFileFilter;->allowDirectories:Z

    return v0

    .line 65
    :cond_1
    invoke-static {p1}, Lorg/jaudiotagger/audio/generic/Utils;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 68
    .local v0, "ext":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/jaudiotagger/audio/SupportedFileFormat;->valueOf(Ljava/lang/String;)Lorg/jaudiotagger/audio/SupportedFileFormat;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_2

    .line 69
    const/4 v1, 0x1

    return v1

    .line 74
    :cond_2
    nop

    .line 75
    return v1

    .line 71
    :catch_0
    move-exception v2

    .line 73
    .local v2, "iae":Ljava/lang/IllegalArgumentException;
    return v1

    .line 58
    .end local v0    # "ext":Ljava/lang/String;
    .end local v2    # "iae":Ljava/lang/IllegalArgumentException;
    :cond_3
    :goto_0
    return v1
.end method
