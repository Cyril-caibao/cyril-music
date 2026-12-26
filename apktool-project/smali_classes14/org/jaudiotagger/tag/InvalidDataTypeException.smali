.class public Lorg/jaudiotagger/tag/InvalidDataTypeException;
.super Lorg/jaudiotagger/tag/InvalidTagException;
.source "InvalidDataTypeException.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lorg/jaudiotagger/tag/InvalidTagException;-><init>()V

    .line 27
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "msg"    # Ljava/lang/String;

    .line 44
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/InvalidTagException;-><init>(Ljava/lang/String;)V

    .line 45
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "ex"    # Ljava/lang/Throwable;

    .line 54
    invoke-direct {p0, p1, p2}, Lorg/jaudiotagger/tag/InvalidTagException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 55
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0
    .param p1, "ex"    # Ljava/lang/Throwable;

    .line 35
    invoke-direct {p0, p1}, Lorg/jaudiotagger/tag/InvalidTagException;-><init>(Ljava/lang/Throwable;)V

    .line 36
    return-void
.end method
