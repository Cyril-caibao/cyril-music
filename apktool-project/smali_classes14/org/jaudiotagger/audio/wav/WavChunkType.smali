.class public final enum Lorg/jaudiotagger/audio/wav/WavChunkType;
.super Ljava/lang/Enum;
.source "WavChunkType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jaudiotagger/audio/wav/WavChunkType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jaudiotagger/audio/wav/WavChunkType;

.field private static final CODE_TYPE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jaudiotagger/audio/wav/WavChunkType;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum CORRUPT_ID3_EARLY:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum CORRUPT_ID3_LATE:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum CORRUPT_LIST:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum DATA:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum FACT:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum FORMAT:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum ID3:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum INFO:Lorg/jaudiotagger/audio/wav/WavChunkType;

.field public static final enum LIST:Lorg/jaudiotagger/audio/wav/WavChunkType;


# instance fields
.field private code:Ljava/lang/String;

.field private description:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 12
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const-string v1, "fmt "

    const-string v2, "Basic Audio Information"

    const-string v3, "FORMAT"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->FORMAT:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 13
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const-string v1, "fact"

    const-string v2, "Only strictly required for Non-PCM or compressed data"

    const-string v3, "FACT"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->FACT:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 14
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const-string v1, "data"

    const-string v2, "Stores the actual audio data"

    const-string v3, "DATA"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->DATA:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 15
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const-string v1, "LIST"

    const/4 v2, 0x3

    const-string v3, "List chunk, wraps round other chunks"

    invoke-direct {v0, v1, v2, v1, v3}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->LIST:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 16
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const/4 v1, 0x4

    const-string v2, "Original metadata implementation"

    const-string v4, "INFO"

    invoke-direct {v0, v4, v1, v4, v2}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->INFO:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 17
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const-string v1, "ID3"

    const/4 v2, 0x5

    const-string v4, "id3 "

    const-string v5, "Stores metadata in ID3 chunk"

    invoke-direct {v0, v1, v2, v4, v5}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->ID3:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 18
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const/4 v1, 0x6

    const-string v2, "iLIS"

    const-string v4, "CORRUPT_LIST"

    invoke-direct {v0, v4, v1, v2, v3}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->CORRUPT_LIST:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 19
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const/4 v1, 0x7

    const-string v2, "d3 \u0000"

    const-string v3, "CORRUPT_ID3_LATE"

    invoke-direct {v0, v3, v1, v2, v5}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->CORRUPT_ID3_LATE:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 20
    new-instance v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    const/16 v1, 0x8

    const-string v2, "\u0000id3"

    const-string v3, "CORRUPT_ID3_EARLY"

    invoke-direct {v0, v3, v1, v2, v5}, Lorg/jaudiotagger/audio/wav/WavChunkType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->CORRUPT_ID3_EARLY:Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 11
    sget-object v6, Lorg/jaudiotagger/audio/wav/WavChunkType;->FORMAT:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v7, Lorg/jaudiotagger/audio/wav/WavChunkType;->FACT:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v8, Lorg/jaudiotagger/audio/wav/WavChunkType;->DATA:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v9, Lorg/jaudiotagger/audio/wav/WavChunkType;->LIST:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v10, Lorg/jaudiotagger/audio/wav/WavChunkType;->INFO:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v11, Lorg/jaudiotagger/audio/wav/WavChunkType;->ID3:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v12, Lorg/jaudiotagger/audio/wav/WavChunkType;->CORRUPT_LIST:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v13, Lorg/jaudiotagger/audio/wav/WavChunkType;->CORRUPT_ID3_LATE:Lorg/jaudiotagger/audio/wav/WavChunkType;

    sget-object v14, Lorg/jaudiotagger/audio/wav/WavChunkType;->CORRUPT_ID3_EARLY:Lorg/jaudiotagger/audio/wav/WavChunkType;

    filled-new-array/range {v6 .. v14}, [Lorg/jaudiotagger/audio/wav/WavChunkType;

    move-result-object v0

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->$VALUES:[Lorg/jaudiotagger/audio/wav/WavChunkType;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->CODE_TYPE_MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p3, "code"    # Ljava/lang/String;
    .param p4, "description"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    iput-object p3, p0, Lorg/jaudiotagger/audio/wav/WavChunkType;->code:Ljava/lang/String;

    .line 46
    iput-object p4, p0, Lorg/jaudiotagger/audio/wav/WavChunkType;->description:Ljava/lang/String;

    .line 47
    return-void
.end method

.method public static declared-synchronized get(Ljava/lang/String;)Lorg/jaudiotagger/audio/wav/WavChunkType;
    .locals 7
    .param p0, "code"    # Ljava/lang/String;

    const-class v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lorg/jaudiotagger/audio/wav/WavChunkType;->CODE_TYPE_MAP:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 34
    invoke-static {}, Lorg/jaudiotagger/audio/wav/WavChunkType;->values()[Lorg/jaudiotagger/audio/wav/WavChunkType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 35
    .local v4, "type":Lorg/jaudiotagger/audio/wav/WavChunkType;
    sget-object v5, Lorg/jaudiotagger/audio/wav/WavChunkType;->CODE_TYPE_MAP:Ljava/util/Map;

    invoke-virtual {v4}, Lorg/jaudiotagger/audio/wav/WavChunkType;->getCode()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    nop

    .end local v4    # "type":Lorg/jaudiotagger/audio/wav/WavChunkType;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 38
    :cond_0
    sget-object v1, Lorg/jaudiotagger/audio/wav/WavChunkType;->CODE_TYPE_MAP:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/audio/wav/WavChunkType;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 32
    .end local p0    # "code":Ljava/lang/String;
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jaudiotagger/audio/wav/WavChunkType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 11
    const-class v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/audio/wav/WavChunkType;

    return-object v0
.end method

.method public static values()[Lorg/jaudiotagger/audio/wav/WavChunkType;
    .locals 1

    .line 11
    sget-object v0, Lorg/jaudiotagger/audio/wav/WavChunkType;->$VALUES:[Lorg/jaudiotagger/audio/wav/WavChunkType;

    invoke-virtual {v0}, [Lorg/jaudiotagger/audio/wav/WavChunkType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/audio/wav/WavChunkType;

    return-object v0
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lorg/jaudiotagger/audio/wav/WavChunkType;->code:Ljava/lang/String;

    return-object v0
.end method
