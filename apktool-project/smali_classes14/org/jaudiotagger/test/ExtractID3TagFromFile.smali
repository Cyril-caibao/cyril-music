.class public Lorg/jaudiotagger/test/ExtractID3TagFromFile;
.super Ljava/lang/Object;
.source "ExtractID3TagFromFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jaudiotagger/test/ExtractID3TagFromFile$MP3FileFilter;
    }
.end annotation


# static fields
.field public static final IDENT:Ljava/lang/String; = "$Id$"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 8
    .param p0, "args"    # [Ljava/lang/String;

    .line 14
    new-instance v0, Lorg/jaudiotagger/test/ExtractID3TagFromFile;

    invoke-direct {v0}, Lorg/jaudiotagger/test/ExtractID3TagFromFile;-><init>()V

    .line 16
    .local v0, "test":Lorg/jaudiotagger/test/ExtractID3TagFromFile;
    array-length v1, p0

    const/4 v2, 0x2

    const-string v3, "usage ExtractID3TagFromFile Filename FilenameOut"

    const/4 v4, 0x1

    if-eq v1, v2, :cond_0

    .line 17
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 18
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "      You must enter the file to extract the tag from and where to extract to"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 19
    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 22
    :cond_0
    new-instance v1, Ljava/io/File;

    const/4 v2, 0x0

    aget-object v5, p0, v2

    invoke-direct {v1, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 23
    .local v1, "file":Ljava/io/File;
    new-instance v5, Ljava/io/File;

    aget-object v6, p0, v4

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 24
    .local v5, "outFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_1

    .line 25
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v6, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 26
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "      File "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v2, p0, v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " could not be found"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 27
    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 31
    :cond_1
    :try_start_0
    new-instance v2, Lorg/jaudiotagger/audio/mp3/MP3File;

    invoke-direct {v2, v1}, Lorg/jaudiotagger/audio/mp3/MP3File;-><init>(Ljava/io/File;)V

    .line 32
    .local v2, "tmpMP3":Lorg/jaudiotagger/audio/mp3/MP3File;
    invoke-virtual {v2, v5}, Lorg/jaudiotagger/audio/mp3/MP3File;->extractID3v2TagDataIntoFile(Ljava/io/File;)Ljava/io/File;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    nop

    .end local v2    # "tmpMP3":Lorg/jaudiotagger/audio/mp3/MP3File;
    goto :goto_0

    .line 33
    :catch_0
    move-exception v2

    .line 34
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v6, "Unable to extract tag"

    invoke-virtual {v3, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 35
    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 37
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method
