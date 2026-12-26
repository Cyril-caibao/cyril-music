.class final Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "LibraryGroups.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $onPlayed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $song:Lcom/multitrack/app/player/data/SongEntity;

.field final synthetic $songs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $sourceType:Ljava/lang/String;

.field final synthetic $title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/data/SongEntity;Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/data/SongEntity;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$title:Ljava/lang/String;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$sourceType:Ljava/lang/String;

    iput-object p6, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$songs:Ljava/util/List;

    iput-object p7, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 8

    iget-object v0, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$title:Ljava/lang/String;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$sourceType:Ljava/lang/String;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$songs:Ljava/util/List;

    iget-object v5, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$onPlayed:Lkotlin/jvm/functions/Function0;

    iget-object v6, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$GroupSongsPane$1$4$2$1;->$song:Lcom/multitrack/app/player/data/SongEntity;

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static/range {v0 .. v6}, Lcom/multitrack/app/player/ui/LibraryGroupsKt;->access$GroupSongsPane$playFrom(Lkotlinx/coroutines/CoroutineScope;Lcom/multitrack/app/player/AppContainer;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function0;Ljava/lang/Long;)V

    return-void
.end method
