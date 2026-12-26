.class public Lorg/jaudiotagger/tag/FieldDataInvalidException;
.super Lorg/jaudiotagger/tag/TagException;
.source "FieldDataInvalidException.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lorg/jaudiotagger/tag/TagException;-><init>()V

    .line 14
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "msg"    # Ljava/lang/String;

    .line 31
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/TagException;-><init>(Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "ex"    # Ljava/lang/Throwable;

    .line 41
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/TagException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 42
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0
    .param p1, "ex"    # Ljava/lang/Throwable;

    .line 22
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/TagException;-><init>(Ljava/lang/Throwable;)V

    .line 23
    return-void
.end method
