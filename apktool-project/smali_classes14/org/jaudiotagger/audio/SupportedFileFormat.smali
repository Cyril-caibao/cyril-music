.class public abstract enum Lorg/jaudiotagger/audio/SupportedFileFormat;
.super Ljava/lang/Enum;
.source "SupportedFileFormat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jaudiotagger/audio/SupportedFileFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum AIF:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum AIFC:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum AIFF:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum DSF:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum FLAC:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum M4A:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum M4B:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum M4P:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum MP3:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum MP4:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum OGG:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum OPUS:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum RA:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum RM:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum UNKNOWN:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum WAV:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field public static final enum WMA:Lorg/jaudiotagger/audio/SupportedFileFormat;

.field private static final extensionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jaudiotagger/audio/SupportedFileFormat;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private filesuffix:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 21

    .line 25
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$1;

    const/4 v1, 0x0

    const-string v2, "ogg"

    const-string v3, "OGG"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$1;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->OGG:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 31
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$2;

    const/4 v1, 0x1

    const-string v2, "mp3"

    const-string v3, "MP3"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$2;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->MP3:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 37
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$3;

    const/4 v1, 0x2

    const-string v2, "flac"

    const-string v3, "FLAC"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$3;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->FLAC:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 43
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$4;

    const/4 v1, 0x3

    const-string v2, "mp4"

    const-string v3, "MP4"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$4;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->MP4:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 49
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$5;

    const/4 v1, 0x4

    const-string v2, "m4a"

    const-string v3, "M4A"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$5;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->M4A:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 55
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$6;

    const/4 v1, 0x5

    const-string v2, "m4p"

    const-string v3, "M4P"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$6;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->M4P:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 61
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$7;

    const/4 v1, 0x6

    const-string v2, "wma"

    const-string v3, "WMA"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$7;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->WMA:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 67
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$8;

    const/4 v1, 0x7

    const-string v2, "wav"

    const-string v3, "WAV"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$8;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->WAV:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 73
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$9;

    const/16 v1, 0x8

    const-string v2, "ra"

    const-string v3, "RA"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$9;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->RA:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 79
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$10;

    const/16 v1, 0x9

    const-string v2, "rm"

    const-string v3, "RM"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$10;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->RM:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 85
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$11;

    const/16 v1, 0xa

    const-string v2, "m4b"

    const-string v3, "M4B"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$11;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->M4B:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 91
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$12;

    const/16 v1, 0xb

    const-string v2, "aif"

    const-string v3, "AIF"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$12;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->AIF:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 97
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$13;

    const/16 v1, 0xc

    const-string v2, "aiff"

    const-string v3, "AIFF"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$13;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->AIFF:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 103
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$14;

    const/16 v1, 0xd

    const-string v2, "aifc"

    const-string v3, "AIFC"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$14;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->AIFC:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 109
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$15;

    const/16 v1, 0xe

    const-string v2, "dsf"

    const-string v3, "DSF"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$15;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->DSF:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 115
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$16;

    const/16 v1, 0xf

    const-string v2, "opus"

    const-string v3, "OPUS"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$16;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->OPUS:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 121
    new-instance v0, Lorg/jaudiotagger/audio/SupportedFileFormat$17;

    const/16 v1, 0x10

    const-string v2, ""

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lorg/jaudiotagger/audio/SupportedFileFormat$17;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->UNKNOWN:Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 24
    sget-object v4, Lorg/jaudiotagger/audio/SupportedFileFormat;->OGG:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v5, Lorg/jaudiotagger/audio/SupportedFileFormat;->MP3:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v6, Lorg/jaudiotagger/audio/SupportedFileFormat;->FLAC:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v7, Lorg/jaudiotagger/audio/SupportedFileFormat;->MP4:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v8, Lorg/jaudiotagger/audio/SupportedFileFormat;->M4A:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v9, Lorg/jaudiotagger/audio/SupportedFileFormat;->M4P:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v10, Lorg/jaudiotagger/audio/SupportedFileFormat;->WMA:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v11, Lorg/jaudiotagger/audio/SupportedFileFormat;->WAV:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v12, Lorg/jaudiotagger/audio/SupportedFileFormat;->RA:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v13, Lorg/jaudiotagger/audio/SupportedFileFormat;->RM:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v14, Lorg/jaudiotagger/audio/SupportedFileFormat;->M4B:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v15, Lorg/jaudiotagger/audio/SupportedFileFormat;->AIF:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v16, Lorg/jaudiotagger/audio/SupportedFileFormat;->AIFF:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v17, Lorg/jaudiotagger/audio/SupportedFileFormat;->AIFC:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v18, Lorg/jaudiotagger/audio/SupportedFileFormat;->DSF:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v19, Lorg/jaudiotagger/audio/SupportedFileFormat;->OPUS:Lorg/jaudiotagger/audio/SupportedFileFormat;

    sget-object v20, Lorg/jaudiotagger/audio/SupportedFileFormat;->UNKNOWN:Lorg/jaudiotagger/audio/SupportedFileFormat;

    filled-new-array/range {v4 .. v20}, [Lorg/jaudiotagger/audio/SupportedFileFormat;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->$VALUES:[Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 131
    invoke-static {}, Lorg/jaudiotagger/audio/SupportedFileFormat;->values()[Lorg/jaudiotagger/audio/SupportedFileFormat;

    move-result-object v0

    .line 132
    .local v0, "values":[Lorg/jaudiotagger/audio/SupportedFileFormat;
    new-instance v1, Ljava/util/HashMap;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    sput-object v1, Lorg/jaudiotagger/audio/SupportedFileFormat;->extensionMap:Ljava/util/Map;

    .line 133
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 134
    aget-object v2, v0, v1

    .line 135
    .local v2, "format":Lorg/jaudiotagger/audio/SupportedFileFormat;
    sget-object v3, Lorg/jaudiotagger/audio/SupportedFileFormat;->extensionMap:Ljava/util/Map;

    iget-object v4, v2, Lorg/jaudiotagger/audio/SupportedFileFormat;->filesuffix:Ljava/lang/String;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    .end local v2    # "format":Lorg/jaudiotagger/audio/SupportedFileFormat;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 137
    .end local v0    # "values":[Lorg/jaudiotagger/audio/SupportedFileFormat;
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p3, "filesuffix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 158
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 159
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jaudiotagger/audio/SupportedFileFormat;->filesuffix:Ljava/lang/String;

    .line 160
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Lorg/jaudiotagger/audio/SupportedFileFormat$1;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # I
    .param p3, "x2"    # Ljava/lang/String;
    .param p4, "x3"    # Lorg/jaudiotagger/audio/SupportedFileFormat$1;

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lorg/jaudiotagger/audio/SupportedFileFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static fromExtension(Ljava/lang/String;)Lorg/jaudiotagger/audio/SupportedFileFormat;
    .locals 2
    .param p0, "fileExtension"    # Ljava/lang/String;

    .line 148
    if-nez p0, :cond_0

    .line 149
    sget-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->UNKNOWN:Lorg/jaudiotagger/audio/SupportedFileFormat;

    return-object v0

    .line 151
    :cond_0
    sget-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->extensionMap:Ljava/util/Map;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/audio/SupportedFileFormat;

    .line 152
    .local v0, "format":Lorg/jaudiotagger/audio/SupportedFileFormat;
    if-nez v0, :cond_1

    sget-object v1, Lorg/jaudiotagger/audio/SupportedFileFormat;->UNKNOWN:Lorg/jaudiotagger/audio/SupportedFileFormat;

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jaudiotagger/audio/SupportedFileFormat;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 24
    const-class v0, Lorg/jaudiotagger/audio/SupportedFileFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/audio/SupportedFileFormat;

    return-object v0
.end method

.method public static values()[Lorg/jaudiotagger/audio/SupportedFileFormat;
    .locals 1

    .line 24
    sget-object v0, Lorg/jaudiotagger/audio/SupportedFileFormat;->$VALUES:[Lorg/jaudiotagger/audio/SupportedFileFormat;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/SupportedFileFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/SupportedFileFormat;

    return-object v0
.end method


# virtual methods
.method public abstract createDefaultTag()Lorg/jaudiotagger/tag/Tag;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation
.end method

.method public getFilesuffix()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lorg/jaudiotagger/audio/SupportedFileFormat;->filesuffix:Ljava/lang/String;

    return-object v0
.end method
