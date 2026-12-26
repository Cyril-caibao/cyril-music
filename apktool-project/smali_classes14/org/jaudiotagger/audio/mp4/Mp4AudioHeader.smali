.class public Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;
.super Lorg/jaudiotagger/audio/generic/GenericAudioHeader;
.source "Mp4AudioHeader.java"


# instance fields
.field private brand:Ljava/lang/String;

.field private kind:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

.field private profile:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lorg/jaudiotagger/audio/generic/GenericAudioHeader;-><init>()V

    return-void
.end method


# virtual methods
.method public getBrand()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->brand:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;
    .locals 1

    .line 23
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->kind:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    return-object v0
.end method

.method public getProfile()Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->profile:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    return-object v0
.end method

.method public setBrand(Ljava/lang/String;)V
    .locals 0
    .param p1, "brand"    # Ljava/lang/String;

    .line 46
    iput-object p1, p0, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->brand:Ljava/lang/String;

    .line 47
    return-void
.end method

.method public setKind(Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;)V
    .locals 0
    .param p1, "kind"    # Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 16
    iput-object p1, p0, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->kind:Lorg/jcodec/containers/mp4/boxes/EsdsBox$Kind;

    .line 17
    return-void
.end method

.method public setProfile(Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;)V
    .locals 0
    .param p1, "profile"    # Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 32
    iput-object p1, p0, Lorg/jaudiotagger/audio/mp4/Mp4AudioHeader;->profile:Lorg/jcodec/containers/mp4/boxes/EsdsBox$AudioProfile;

    .line 33
    return-void
.end method
