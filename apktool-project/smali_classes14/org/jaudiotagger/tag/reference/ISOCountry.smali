.class public Lorg/jaudiotagger/tag/reference/ISOCountry;
.super Ljava/lang/Object;
.source "ISOCountry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    }
.end annotation


# static fields
.field private static codeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jaudiotagger/tag/reference/ISOCountry$Country;",
            ">;"
        }
    .end annotation
.end field

.field private static descriptionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jaudiotagger/tag/reference/ISOCountry$Country;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jaudiotagger/tag/reference/ISOCountry;->codeMap:Ljava/util/Map;

    .line 22
    invoke-static {}, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;->values()[Lorg/jaudiotagger/tag/reference/ISOCountry$Country;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 23
    .local v4, "country":Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    sget-object v5, Lorg/jaudiotagger/tag/reference/ISOCountry;->codeMap:Ljava/util/Map;

    invoke-static {v4}, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;->access$000(Lorg/jaudiotagger/tag/reference/ISOCountry$Country;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .end local v4    # "country":Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 26
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jaudiotagger/tag/reference/ISOCountry;->descriptionMap:Ljava/util/Map;

    .line 27
    invoke-static {}, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;->values()[Lorg/jaudiotagger/tag/reference/ISOCountry$Country;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 28
    .local v3, "country":Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    sget-object v4, Lorg/jaudiotagger/tag/reference/ISOCountry;->descriptionMap:Ljava/util/Map;

    invoke-static {v3}, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;->access$100(Lorg/jaudiotagger/tag/reference/ISOCountry$Country;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .end local v3    # "country":Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 31
    :cond_1
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCountryByCode(Ljava/lang/String;)Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    .locals 1
    .param p0, "code"    # Ljava/lang/String;

    .line 38
    sget-object v0, Lorg/jaudiotagger/tag/reference/ISOCountry;->codeMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;

    return-object v0
.end method

.method public static getCountryByDescription(Ljava/lang/String;)Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    .locals 1
    .param p0, "description"    # Ljava/lang/String;

    .line 46
    sget-object v0, Lorg/jaudiotagger/tag/reference/ISOCountry;->descriptionMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;

    return-object v0
.end method

.method public static getDescriptionsAsArray()[Ljava/lang/String;
    .locals 7

    .line 323
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 324
    .local v0, "descriptions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;->values()[Lorg/jaudiotagger/tag/reference/ISOCountry$Country;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    .line 325
    .local v5, "country":Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    invoke-static {v5}, Lorg/jaudiotagger/tag/reference/ISOCountry$Country;->access$100(Lorg/jaudiotagger/tag/reference/ISOCountry$Country;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 324
    .end local v5    # "country":Lorg/jaudiotagger/tag/reference/ISOCountry$Country;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 327
    :cond_0
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1
.end method
