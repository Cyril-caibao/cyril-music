.class public final enum Lorg/jaudiotagger/audio/wav/WavSubFormat;
.super Ljava/lang/Enum;
.source "WavSubFormat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jaudiotagger/audio/wav/WavSubFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jaudiotagger/audio/wav/WavSubFormat;

.field public static final enum FORMAT_ALAW:Lorg/jaudiotagger/audio/wav/WavSubFormat;

.field public static final enum FORMAT_EXTENSIBLE:Lorg/jaudiotagger/audio/wav/WavSubFormat;

.field public static final enum FORMAT_FLOAT:Lorg/jaudiotagger/audio/wav/WavSubFormat;

.field public static final enum FORMAT_GSM_COMPRESSED:Lorg/jaudiotagger/audio/wav/WavSubFormat;

.field public static final enum FORMAT_MULAW:Lorg/jaudiotagger/audio/wav/WavSubFormat;

.field public static final enum FORMAT_PCM:Lorg/jaudiotagger/audio/wav/WavSubFormat;

.field private static final lookup:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jaudiotagger/audio/wav/WavSubFormat;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private code:I

.field private description:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 10
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    const-string v1, "WAV PCM"

    const-string v2, "FORMAT_PCM"

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v2, v3, v4, v1}, Lorg/jaudiotagger/audio/wav/WavSubFormat;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_PCM:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 11
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    const-string v1, "WAV IEEE_FLOAT"

    const-string v2, "FORMAT_FLOAT"

    const/4 v5, 0x3

    invoke-direct {v0, v2, v4, v5, v1}, Lorg/jaudiotagger/audio/wav/WavSubFormat;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_FLOAT:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 12
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    const/4 v1, 0x6

    const-string v2, "WAV A-LAW"

    const-string v4, "FORMAT_ALAW"

    const/4 v6, 0x2

    invoke-direct {v0, v4, v6, v1, v2}, Lorg/jaudiotagger/audio/wav/WavSubFormat;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_ALAW:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 13
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    const/4 v1, 0x7

    const-string v2, "WAV \u00b5-LAW"

    const-string v4, "FORMAT_MULAW"

    invoke-direct {v0, v4, v5, v1, v2}, Lorg/jaudiotagger/audio/wav/WavSubFormat;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_MULAW:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 14
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    const v1, 0xfffe

    const-string v2, "EXTENSIBLE"

    const-string v4, "FORMAT_EXTENSIBLE"

    const/4 v5, 0x4

    invoke-direct {v0, v4, v5, v1, v2}, Lorg/jaudiotagger/audio/wav/WavSubFormat;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_EXTENSIBLE:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 15
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    const/16 v1, 0x31

    const-string v2, "GSM_COMPRESSED"

    const-string v4, "FORMAT_GSM_COMPRESSED"

    const/4 v5, 0x5

    invoke-direct {v0, v4, v5, v1, v2}, Lorg/jaudiotagger/audio/wav/WavSubFormat;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_GSM_COMPRESSED:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 9
    sget-object v6, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_PCM:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    sget-object v7, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_FLOAT:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    sget-object v8, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_ALAW:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    sget-object v9, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_MULAW:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    sget-object v10, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_EXTENSIBLE:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    sget-object v11, Lorg/jaudiotagger/audio/wav/WavSubFormat;->FORMAT_GSM_COMPRESSED:Lorg/jaudiotagger/audio/wav/WavSubFormat;

    filled-new-array/range {v6 .. v11}, [Lorg/jaudiotagger/audio/wav/WavSubFormat;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->$VALUES:[Lorg/jaudiotagger/audio/wav/WavSubFormat;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->lookup:Ljava/util/Map;

    .line 38
    invoke-static {}, Lorg/jaudiotagger/audio/wav/WavSubFormat;->values()[Lorg/jaudiotagger/audio/wav/WavSubFormat;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v2, v0, v3

    .line 39
    .local v2, "next":Lorg/jaudiotagger/audio/wav/WavSubFormat;
    sget-object v4, Lorg/jaudiotagger/audio/wav/WavSubFormat;->lookup:Ljava/util/Map;

    invoke-virtual {v2}, Lorg/jaudiotagger/audio/wav/WavSubFormat;->getCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .end local v2    # "next":Lorg/jaudiotagger/audio/wav/WavSubFormat;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 41
    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .param p3, "code"    # I
    .param p4, "description"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 22
    iput p3, p0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->code:I

    .line 23
    iput-object p4, p0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->description:Ljava/lang/String;

    .line 24
    return-void
.end method

.method public static getByCode(Ljava/lang/Integer;)Lorg/jaudiotagger/audio/wav/WavSubFormat;
    .locals 1
    .param p0, "code"    # Ljava/lang/Integer;

    .line 44
    sget-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->lookup:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jaudiotagger/audio/wav/WavSubFormat;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 9
    const-class v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;

    return-object v0
.end method

.method public static values()[Lorg/jaudiotagger/audio/wav/WavSubFormat;
    .locals 1

    .line 9
    sget-object v0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->$VALUES:[Lorg/jaudiotagger/audio/wav/WavSubFormat;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/wav/WavSubFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/wav/WavSubFormat;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 27
    iget v0, p0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->code:I

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lorg/jaudiotagger/audio/wav/WavSubFormat;->description:Ljava/lang/String;

    return-object v0
.end method
