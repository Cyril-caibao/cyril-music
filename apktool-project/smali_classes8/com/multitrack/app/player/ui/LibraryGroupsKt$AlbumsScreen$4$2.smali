.class final Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;
.super Lkotlin/jvm/internal/Lambda;
.source "LibraryGroups.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/LibraryGroupsKt;->AlbumsScreen(Lcom/multitrack/app/player/AppContainer;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLibraryGroups.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LibraryGroups.kt\ncom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,437:1\n139#2,12:438\n*S KotlinDebug\n*F\n+ 1 LibraryGroups.kt\ncom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2\n*L\n217#1:438,12\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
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
.field final synthetic $all$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $container:Lcom/multitrack/app/player/AppContainer;

.field final synthetic $opened$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/AlbumGroup;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $shown:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/AlbumGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/AlbumGroup;",
            ">;",
            "Lcom/multitrack/app/player/AppContainer;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/multitrack/app/player/ui/AlbumGroup;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$shown:Ljava/util/List;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$opened$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$all$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 11

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$shown:Ljava/util/List;

    sget-object v1, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$1;->INSTANCE:Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$1;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$container:Lcom/multitrack/app/player/AppContainer;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$opened$delegate:Landroidx/compose/runtime/MutableState;

    move-object v4, p1

    nop

    sget-object v5, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$1;

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/4 v6, 0x0

    nop

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-eqz v1, :cond_0

    new-instance v8, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$2;

    invoke-direct {v8, v1, v0}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v8, Lkotlin/jvm/functions/Function1;

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    new-instance v9, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$3;

    invoke-direct {v9, v5, v0}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v9, Lkotlin/jvm/functions/Function1;

    new-instance v10, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$4;

    invoke-direct {v10, v0, v2, v3}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Lcom/multitrack/app/player/AppContainer;Landroidx/compose/runtime/MutableState;)V

    const v2, -0x25b7f321

    const/4 v3, 0x1

    invoke-static {v2, v3, v10}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function4;

    invoke-interface {v4, v7, v8, v9, v2}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    iget-object v0, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$3;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2;->$all$delegate:Landroidx/compose/runtime/State;

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/ui/LibraryGroupsKt$AlbumsScreen$4$2$3;-><init>(Landroidx/compose/runtime/State;)V

    const v1, 0x752a9f06

    invoke-static {v1, v3, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    :cond_1
    return-void
.end method
