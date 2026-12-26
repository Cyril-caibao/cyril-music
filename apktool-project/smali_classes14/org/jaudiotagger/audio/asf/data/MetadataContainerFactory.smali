.class public final Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;
.super Ljava/lang/Object;
.source "MetadataContainerFactory.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final INSTANCE:Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    nop

    .line 16
    new-instance v0, Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;

    invoke-direct {v0}, Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;-><init>()V

    sput-object v0, Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;->INSTANCE:Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    return-void
.end method

.method public static getInstance()Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;
    .locals 1

    .line 24
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;->INSTANCE:Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;

    return-object v0
.end method


# virtual methods
.method public createContainer(Lorg/jaudiotagger/audio/asf/data/ContainerType;)Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    .locals 3
    .param p1, "type"    # Lorg/jaudiotagger/audio/asf/data/ContainerType;

    .line 42
    const-wide/16 v0, 0x0

    sget-object v2, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {p0, p1, v0, v1, v2}, Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;->createContainer(Lorg/jaudiotagger/audio/asf/data/ContainerType;JLjava/math/BigInteger;)Lorg/jaudiotagger/audio/asf/data/MetadataContainer;

    move-result-object v0

    return-object v0
.end method

.method public createContainer(Lorg/jaudiotagger/audio/asf/data/ContainerType;JLjava/math/BigInteger;)Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    .locals 1
    .param p1, "type"    # Lorg/jaudiotagger/audio/asf/data/ContainerType;
    .param p2, "pos"    # J
    .param p4, "chunkSize"    # Ljava/math/BigInteger;

    .line 59
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/ContainerType;->CONTENT_DESCRIPTION:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    if-ne p1, v0, :cond_0

    .line 60
    new-instance v0, Lorg/jaudiotagger/audio/asf/data/ContentDescription;

    invoke-direct {v0, p2, p3, p4}, Lorg/jaudiotagger/audio/asf/data/ContentDescription;-><init>(JLjava/math/BigInteger;)V

    .local v0, "result":Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    goto :goto_0

    .line 61
    .end local v0    # "result":Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    :cond_0
    sget-object v0, Lorg/jaudiotagger/audio/asf/data/ContainerType;->CONTENT_BRANDING:Lorg/jaudiotagger/audio/asf/data/ContainerType;

    if-ne p1, v0, :cond_1

    .line 62
    new-instance v0, Lorg/jaudiotagger/audio/asf/data/ContentBranding;

    invoke-direct {v0, p2, p3, p4}, Lorg/jaudiotagger/audio/asf/data/ContentBranding;-><init>(JLjava/math/BigInteger;)V

    .restart local v0    # "result":Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    goto :goto_0

    .line 64
    .end local v0    # "result":Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    :cond_1
    new-instance v0, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/jaudiotagger/audio/asf/data/MetadataContainer;-><init>(Lorg/jaudiotagger/audio/asf/data/ContainerType;JLjava/math/BigInteger;)V

    .line 66
    .restart local v0    # "result":Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    :goto_0
    return-object v0
.end method

.method public createContainers([Lorg/jaudiotagger/audio/asf/data/ContainerType;)[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    .locals 3
    .param p1, "types"    # [Lorg/jaudiotagger/audio/asf/data/ContainerType;

    .line 77
    if-eqz p1, :cond_1

    .line 78
    array-length v0, p1

    new-array v0, v0, [Lorg/jaudiotagger/audio/asf/data/MetadataContainer;

    .line 79
    .local v0, "result":[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 80
    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lorg/jaudiotagger/audio/asf/data/MetadataContainerFactory;->createContainer(Lorg/jaudiotagger/audio/asf/data/ContainerType;)Lorg/jaudiotagger/audio/asf/data/MetadataContainer;

    move-result-object v2

    aput-object v2, v0, v1

    .line 79
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 82
    .end local v1    # "i":I
    :cond_0
    return-object v0

    .line 77
    .end local v0    # "result":[Lorg/jaudiotagger/audio/asf/data/MetadataContainer;
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
