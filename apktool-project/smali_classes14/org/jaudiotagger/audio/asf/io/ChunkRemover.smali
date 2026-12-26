.class public Lorg/jaudiotagger/audio/asf/io/ChunkRemover;
.super Ljava/lang/Object;
.source "ChunkRemover.java"

# interfaces
.implements Lorg/jaudiotagger/audio/asf/io/ChunkModifier;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final toRemove:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jaudiotagger/audio/asf/data/GUID;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 17
    return-void
.end method

.method public varargs constructor <init>([Lorg/jaudiotagger/audio/asf/data/GUID;)V
    .locals 4
    .param p1, "guids"    # [Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/audio/asf/io/ChunkRemover;->toRemove:Ljava/util/Set;

    .line 32
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 33
    .local v2, "current":Lorg/jaudiotagger/audio/asf/data/GUID;
    iget-object v3, p0, Lorg/jaudiotagger/audio/asf/io/ChunkRemover;->toRemove:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 32
    .end local v2    # "current":Lorg/jaudiotagger/audio/asf/data/GUID;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 35
    :cond_0
    return-void
.end method


# virtual methods
.method public isApplicable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z
    .locals 1
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;

    .line 41
    iget-object v0, p0, Lorg/jaudiotagger/audio/asf/io/ChunkRemover;->toRemove:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public modify(Lorg/jaudiotagger/audio/asf/data/GUID;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    .locals 7
    .param p1, "guid"    # Lorg/jaudiotagger/audio/asf/data/GUID;
    .param p2, "source"    # Ljava/io/InputStream;
    .param p3, "destination"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 52
    new-instance v1, Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    const-wide/16 v2, 0x0

    new-array v4, v0, [Lorg/jaudiotagger/audio/asf/data/GUID;

    invoke-direct {v1, v0, v2, v3, v4}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;-><init>(IJ[Lorg/jaudiotagger/audio/asf/data/GUID;)V

    move-object v0, v1

    .local v0, "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    goto :goto_0

    .line 54
    .end local v0    # "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/audio/asf/io/ChunkRemover;->isApplicable(Lorg/jaudiotagger/audio/asf/data/GUID;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 57
    invoke-static {p2}, Lorg/jaudiotagger/audio/asf/util/Utils;->readUINT64(Ljava/io/InputStream;)J

    move-result-wide v1

    .line 58
    .local v1, "chunkLen":J
    const-wide/16 v3, 0x18

    sub-long v3, v1, v3

    invoke-virtual {p2, v3, v4}, Ljava/io/InputStream;->skip(J)J

    .line 59
    new-instance v3, Lorg/jaudiotagger/audio/asf/io/ModificationResult;

    const-wide/16 v4, -0x1

    mul-long/2addr v4, v1

    const/4 v6, 0x1

    new-array v6, v6, [Lorg/jaudiotagger/audio/asf/data/GUID;

    aput-object p1, v6, v0

    const/4 v0, -0x1

    invoke-direct {v3, v0, v4, v5, v6}, Lorg/jaudiotagger/audio/asf/io/ModificationResult;-><init>(IJ[Lorg/jaudiotagger/audio/asf/data/GUID;)V

    move-object v0, v3

    .line 61
    .end local v1    # "chunkLen":J
    .restart local v0    # "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    :goto_0
    return-object v0

    .line 54
    .end local v0    # "result":Lorg/jaudiotagger/audio/asf/io/ModificationResult;
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
