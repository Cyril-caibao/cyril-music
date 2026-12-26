.class public Lorg/jaudiotagger/audio/asf/data/GUIDFormatException;
.super Ljava/lang/IllegalArgumentException;
.source "GUIDFormatException.java"


# static fields
.field private static final serialVersionUID:J = 0x53c2ebc437d00cb9L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "detail"    # Ljava/lang/String;

    .line 22
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 23
    return-void
.end method
