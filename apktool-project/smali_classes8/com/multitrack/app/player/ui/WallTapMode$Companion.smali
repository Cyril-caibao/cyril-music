.class public final Lcom/multitrack/app/player/ui/WallTapMode$Companion;
.super Ljava/lang/Object;
.source "CoverWallScreen.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/ui/WallTapMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCoverWallScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CoverWallScreen.kt\ncom/multitrack/app/player/ui/WallTapMode$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,251:1\n288#2,2:252\n*S KotlinDebug\n*F\n+ 1 CoverWallScreen.kt\ncom/multitrack/app/player/ui/WallTapMode$Companion\n*L\n52#1:252,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/WallTapMode$Companion;",
        "",
        "()V",
        "of",
        "Lcom/multitrack/app/player/ui/WallTapMode;",
        "value",
        "",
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

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/multitrack/app/player/ui/WallTapMode$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final of(Ljava/lang/String;)Lcom/multitrack/app/player/ui/WallTapMode;
    .locals 7

    invoke-static {}, Lcom/multitrack/app/player/ui/WallTapMode;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/4 v1, 0x0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/multitrack/app/player/ui/WallTapMode;

    const/4 v5, 0x0

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/WallTapMode;->getPref()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    check-cast v3, Lcom/multitrack/app/player/ui/WallTapMode;

    if-nez v3, :cond_2

    sget-object v3, Lcom/multitrack/app/player/ui/WallTapMode;->Lyrics:Lcom/multitrack/app/player/ui/WallTapMode;

    :cond_2
    return-object v3
.end method
