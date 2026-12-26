.class public Lorg/jcodec/containers/mp4/MP4Util$Movie;
.super Ljava/lang/Object;
.source "MP4Util.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mp4/MP4Util;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Movie"
.end annotation


# instance fields
.field private final ftyp:Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

.field private final moov:Lorg/jcodec/containers/mp4/boxes/MovieBox;

.field private final others:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/MP4Util$Atom;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/FileTypeBox;Lorg/jcodec/containers/mp4/boxes/MovieBox;Ljava/util/List;)V
    .locals 0
    .param p1, "ftyp"    # Lorg/jcodec/containers/mp4/boxes/FileTypeBox;
    .param p2, "moov"    # Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/containers/mp4/boxes/FileTypeBox;",
            "Lorg/jcodec/containers/mp4/boxes/MovieBox;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/MP4Util$Atom;",
            ">;)V"
        }
    .end annotation

    .line 32
    .local p3, "others":Ljava/util/List;, "Ljava/util/List<Lorg/jcodec/containers/mp4/MP4Util$Atom;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lorg/jcodec/containers/mp4/MP4Util$Movie;->ftyp:Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    .line 34
    iput-object p2, p0, Lorg/jcodec/containers/mp4/MP4Util$Movie;->moov:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    .line 35
    iput-object p3, p0, Lorg/jcodec/containers/mp4/MP4Util$Movie;->others:Ljava/util/List;

    .line 36
    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/containers/mp4/MP4Util$Movie;)Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 1
    .param p0, "x0"    # Lorg/jcodec/containers/mp4/MP4Util$Movie;

    .line 27
    iget-object v0, p0, Lorg/jcodec/containers/mp4/MP4Util$Movie;->moov:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    return-object v0
.end method


# virtual methods
.method public getFtyp()Lorg/jcodec/containers/mp4/boxes/FileTypeBox;
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/jcodec/containers/mp4/MP4Util$Movie;->ftyp:Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    return-object v0
.end method

.method public getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/jcodec/containers/mp4/MP4Util$Movie;->moov:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    return-object v0
.end method

.method public getOthers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/MP4Util$Atom;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lorg/jcodec/containers/mp4/MP4Util$Movie;->others:Ljava/util/List;

    return-object v0
.end method
