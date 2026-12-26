.class public final Lcom/multitrack/app/player/ui/wall/WallInstanceStore;
.super Ljava/lang/Object;
.source "WallView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010\u0008\u001a\u00020\t2\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u000b2\u0006\u0010\u000c\u001a\u00020\rJ\u001a\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u000b2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u000bJ\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u000bR*\u0010\u0003\u001a\u001e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004j\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0006`\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/wall/WallInstanceStore;",
        "",
        "()V",
        "live",
        "Ljava/util/LinkedHashMap;",
        "",
        "Lcom/multitrack/app/player/ui/wall/WallInstance;",
        "Lkotlin/collections/LinkedHashMap;",
        "merge",
        "",
        "fresh",
        "",
        "keep",
        "Lcom/multitrack/app/player/ui/wall/WallBounds;",
        "seed",
        "initial",
        "snapshot",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final live:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 394
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 395
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->live:Ljava/util/LinkedHashMap;

    .line 394
    return-void
.end method


# virtual methods
.method public final merge(Ljava/util/List;Lcom/multitrack/app/player/ui/wall/WallBounds;)Z
    .locals 5
    .param p1, "fresh"    # Ljava/util/List;
    .param p2, "keep"    # Lcom/multitrack/app/player/ui/wall/WallBounds;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;",
            "Lcom/multitrack/app/player/ui/wall/WallBounds;",
            ")Z"
        }
    .end annotation

    const-string v0, "fresh"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keep"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 405
    const/4 v0, 0x0

    .line 406
    .local v0, "changed":Z
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/ui/wall/WallInstance;

    .line 407
    .local v2, "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    iget-object v3, p0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->live:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    const/4 v0, 0x1

    .end local v2    # "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    goto :goto_0

    .line 409
    :cond_1
    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->live:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-le v1, v2, :cond_3

    .line 410
    iget-object v1, p0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->live:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 411
    .local v1, "it":Ljava/util/Iterator;
    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 412
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/ui/wall/WallInstance;

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRect()Lcom/multitrack/app/player/ui/wall/WallRect;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/multitrack/app/player/ui/wall/WallBounds;->intersects(Lcom/multitrack/app/player/ui/wall/WallRect;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 413
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 414
    const/4 v0, 0x1

    goto :goto_1

    .line 418
    .end local v1    # "it":Ljava/util/Iterator;
    :cond_3
    return v0
.end method

.method public final seed(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .param p1, "initial"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;"
        }
    .end annotation

    const-string v0, "initial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 398
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->live:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 399
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/multitrack/app/player/ui/wall/WallInstance;

    .local v1, "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    iget-object v2, p0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->live:Ljava/util/LinkedHashMap;

    check-cast v2, Ljava/util/Map;

    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 400
    .end local v1    # "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    :cond_0
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->snapshot()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final snapshot()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;"
        }
    .end annotation

    .line 421
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallInstanceStore;->live:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
