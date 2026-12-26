.class public Lorg/jaudiotagger/audio/generic/ModificationHandler;
.super Ljava/lang/Object;
.source "ModificationHandler.java"

# interfaces
.implements Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;


# instance fields
.field private listeners:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addAudioFileModificationListener(Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;)V
    .locals 1
    .param p1, "l"    # Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;

    .line 46
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 47
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 49
    :cond_0
    return-void
.end method

.method public fileModified(Lorg/jaudiotagger/audio/AudioFile;Ljava/io/File;)V
    .locals 3
    .param p1, "original"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p2, "temporary"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;

    .line 59
    .local v1, "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    move-object v2, v1

    .line 61
    .local v2, "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    :try_start_0
    invoke-interface {v2, p1, p2}, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;->fileModified(Lorg/jaudiotagger/audio/AudioFile;Ljava/io/File;)V
    :try_end_0
    .catch Lorg/jaudiotagger/audio/exceptions/ModifyVetoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    nop

    .line 66
    .end local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .end local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    goto :goto_0

    .line 62
    .restart local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .restart local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    :catch_0
    move-exception v0

    .line 63
    .local v0, "e":Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;
    invoke-virtual {p0, v2, p1, v0}, Lorg/jaudiotagger/audio/generic/ModificationHandler;->vetoThrown(Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;)V

    .line 64
    throw v0

    .line 67
    .end local v0    # "e":Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;
    .end local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .end local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    :cond_0
    return-void
.end method

.method public fileOperationFinished(Ljava/io/File;)V
    .locals 3
    .param p1, "result"    # Ljava/io/File;

    .line 75
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;

    .line 76
    .local v1, "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    move-object v2, v1

    .line 77
    .local v2, "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    invoke-interface {v2, p1}, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;->fileOperationFinished(Ljava/io/File;)V

    .line 78
    .end local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .end local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    goto :goto_0

    .line 79
    :cond_0
    return-void
.end method

.method public fileWillBeModified(Lorg/jaudiotagger/audio/AudioFile;Z)V
    .locals 3
    .param p1, "file"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p2, "delete"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;

    .line 89
    .local v1, "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    move-object v2, v1

    .line 91
    .local v2, "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    :try_start_0
    invoke-interface {v2, p1, p2}, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;->fileWillBeModified(Lorg/jaudiotagger/audio/AudioFile;Z)V
    :try_end_0
    .catch Lorg/jaudiotagger/audio/exceptions/ModifyVetoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    nop

    .line 96
    .end local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .end local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    goto :goto_0

    .line 92
    .restart local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .restart local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    :catch_0
    move-exception v0

    .line 93
    .local v0, "e":Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;
    invoke-virtual {p0, v2, p1, v0}, Lorg/jaudiotagger/audio/generic/ModificationHandler;->vetoThrown(Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;)V

    .line 94
    throw v0

    .line 97
    .end local v0    # "e":Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;
    .end local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .end local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    :cond_0
    return-void
.end method

.method public removeAudioFileModificationListener(Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;)V
    .locals 1
    .param p1, "l"    # Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;

    .line 105
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    .line 106
    return-void
.end method

.method public vetoThrown(Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;)V
    .locals 3
    .param p1, "cause"    # Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .param p2, "original"    # Lorg/jaudiotagger/audio/AudioFile;
    .param p3, "veto"    # Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;

    .line 116
    iget-object v0, p0, Lorg/jaudiotagger/audio/generic/ModificationHandler;->listeners:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;

    .line 117
    .local v1, "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    move-object v2, v1

    .line 118
    .local v2, "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    invoke-interface {v2, p1, p2, p3}, Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;->vetoThrown(Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;Lorg/jaudiotagger/audio/AudioFile;Lorg/jaudiotagger/audio/exceptions/ModifyVetoException;)V

    .line 119
    .end local v1    # "listener":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    .end local v2    # "current":Lorg/jaudiotagger/audio/generic/AudioFileModificationListener;
    goto :goto_0

    .line 120
    :cond_0
    return-void
.end method
