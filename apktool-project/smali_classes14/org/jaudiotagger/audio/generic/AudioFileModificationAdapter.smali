.class public Lorg/jaudiotagger/audio/generic/AudioFileModificationAdapter;
.super Ljava/lang/Object;
.source "AudioFileModificationAdapter.java"

# interfaces
.implements Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fileModified(Lorg/jaudiotagger/audio/AudioFile;Ljava/io/File;)V
    .locals 0
    .param p1, "original"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p2, "temporary"    # Ljava/io/File;

    .line 39
    return-void
.end method

.method public fileOperationFinished(Ljava/io/File;)V
    .locals 0
    .param p1, "result"    # Ljava/io/File;

    .line 48
    return-void
.end method

.method public fileWillBeModified(Lorg/jaudiotagger/audio/AudioFile;Z)V
    .locals 0
    .param p1, "file"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p2, "delete"    # Z

    .line 58
    return-void
.end method

.method public vetoThrown(Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;)V
    .locals 0
    .param p1, "cause"    # Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .param p2, "original"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p3, "veto"    # Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;

    .line 69
    return-void
.end method
