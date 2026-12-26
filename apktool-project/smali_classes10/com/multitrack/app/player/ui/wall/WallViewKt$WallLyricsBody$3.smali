.class final Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;
.super Lkotlin/jvm/internal/Lambda;
.source "WallView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/wall/WallViewKt;->WallLyricsBody(Ljava/util/List;JLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nWallView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,953:1\n174#2,12:954\n*S KotlinDebug\n*F\n+ 1 WallView.kt\ncom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3\n*L\n780#1:954,12\n*E\n"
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
.field final synthetic $current:I

.field final synthetic $stanzas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Stanza;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $timed:Z


# direct methods
.method constructor <init>(Ljava/util/List;IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/LyricsRepository$Stanza;",
            ">;IZ)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;->$stanzas:Ljava/util/List;

    iput p2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;->$current:I

    iput-boolean p3, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;->$timed:Z

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 775
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 9
    .param p1, "$this$LazyColumn"    # Landroidx/compose/foundation/lazy/LazyListScope;

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 780
    iget-object v0, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;->$stanzas:Ljava/util/List;

    .local v0, "items$iv":Ljava/util/List;
    iget v1, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;->$current:I

    iget-boolean v2, p0, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3;->$timed:Z

    move-object v3, p1

    .line 954
    .local v3, "$this$itemsIndexed_u24default$iv":Landroidx/compose/foundation/lazy/LazyListScope;
    nop

    .line 956
    const/4 v4, 0x0

    .line 954
    .local v4, "key$iv":Lkotlin/jvm/functions/Function2;
    nop

    .line 957
    nop

    .line 954
    const/4 v5, 0x0

    .line 959
    .local v5, "$i$f$itemsIndexed":I
    nop

    .line 960
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    .line 961
    nop

    .line 959
    new-instance v7, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3$invoke$$inlined$itemsIndexed$default$2;

    invoke-direct {v7, v0}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3$invoke$$inlined$itemsIndexed$default$2;-><init>(Ljava/util/List;)V

    check-cast v7, Lkotlin/jvm/functions/Function1;

    .line 963
    new-instance v8, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3$invoke$$inlined$itemsIndexed$default$3;

    invoke-direct {v8, v0, v1, v2}, Lcom/multitrack/app/player/ui/wall/WallViewKt$WallLyricsBody$3$invoke$$inlined$itemsIndexed$default$3;-><init>(Ljava/util/List;IZ)V

    const v1, -0x410876af

    const/4 v2, 0x1

    invoke-static {v1, v2, v8}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function4;

    .line 959
    const/4 v2, 0x0

    invoke-interface {v3, v6, v2, v7, v1}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    .line 965
    nop

    .line 814
    .end local v0    # "items$iv":Ljava/util/List;
    .end local v3    # "$this$itemsIndexed_u24default$iv":Landroidx/compose/foundation/lazy/LazyListScope;
    .end local v4    # "key$iv":Lkotlin/jvm/functions/Function2;
    .end local v5    # "$i$f$itemsIndexed":I
    return-void
.end method
