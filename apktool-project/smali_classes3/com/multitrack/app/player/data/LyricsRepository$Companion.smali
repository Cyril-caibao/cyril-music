.class public final Lcom/multitrack/app/player/data/LyricsRepository$Companion;
.super Ljava/lang/Object;
.source "LyricsRepository.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/data/LyricsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLyricsRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LyricsRepository.kt\ncom/multitrack/app/player/data/LyricsRepository$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,166:1\n1549#2:167\n1620#2,3:168\n*S KotlinDebug\n*F\n+ 1 LyricsRepository.kt\ncom/multitrack/app/player/data/LyricsRepository$Companion\n*L\n149#1:167\n149#1:168,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001a\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u00042\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0004\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/LyricsRepository$Companion;",
        "",
        "()V",
        "stanzas",
        "",
        "Lcom/multitrack/app/player/data/LyricsRepository$Stanza;",
        "lines",
        "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/multitrack/app/player/data/LyricsRepository$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final stanzas(Ljava/util/List;)Ljava/util/List;
    .locals 13
    .param p1, "lines"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Line;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Stanza;",
            ">;"
        }
    .end annotation

    const-string v0, "lines"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 148
    :cond_0
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/LyricsRepository$Line;->getAtMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    .line 149
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 167
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 168
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 169
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    .local v7, "it":Lcom/multitrack/app/player/data/LyricsRepository$Line;
    const/4 v8, 0x0

    .line 149
    .local v8, "$i$a$-map-LyricsRepository$Companion$stanzas$1":I
    new-instance v9, Lcom/multitrack/app/player/data/LyricsRepository$Stanza;

    invoke-virtual {v7}, Lcom/multitrack/app/player/data/LyricsRepository$Line;->getText()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    const-wide/16 v11, -0x1

    invoke-direct {v9, v11, v12, v10}, Lcom/multitrack/app/player/data/LyricsRepository$Stanza;-><init>(JLjava/util/List;)V

    .line 169
    .end local v7    # "it":Lcom/multitrack/app/player/data/LyricsRepository$Line;
    .end local v8    # "$i$a$-map-LyricsRepository$Companion$stanzas$1":I
    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 170
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 167
    nop

    .line 149
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    return-object v2

    .line 151
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 152
    .local v0, "out":Ljava/util/ArrayList;
    const/4 v1, 0x0

    .line 153
    .local v1, "i":I
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 154
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/LyricsRepository$Line;->getAtMs()J

    move-result-wide v2

    .line 155
    .local v2, "at":J
    new-instance v4, Ljava/util/ArrayList;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 156
    .local v4, "group":Ljava/util/ArrayList;
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_3

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/LyricsRepository$Line;->getAtMs()J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-nez v5, :cond_3

    .line 157
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/player/data/LyricsRepository$Line;

    invoke-virtual {v5}, Lcom/multitrack/app/player/data/LyricsRepository$Line;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 160
    :cond_3
    new-instance v5, Lcom/multitrack/app/player/data/LyricsRepository$Stanza;

    move-object v6, v4

    check-cast v6, Ljava/util/List;

    invoke-direct {v5, v2, v3, v6}, Lcom/multitrack/app/player/data/LyricsRepository$Stanza;-><init>(JLjava/util/List;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 162
    .end local v2    # "at":J
    .end local v4    # "group":Ljava/util/ArrayList;
    :cond_4
    move-object v2, v0

    check-cast v2, Ljava/util/List;

    return-object v2
.end method
