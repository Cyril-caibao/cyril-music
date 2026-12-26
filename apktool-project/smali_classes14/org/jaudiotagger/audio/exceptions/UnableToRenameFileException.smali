.class public Lorg/jaudiotagger/audio/exceptions/UnableToRenameFileException;
.super Ljava/io/IOException;
.source "UnableToRenameFileException.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "message"    # Ljava/lang/String;

    .line 11
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 12
    return-void
.end method
