.class final Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;
.super Lkotlin/jvm/internal/Lambda;
.source "NowPlayingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/NowPlayingScreenKt;->LyricsPanel(Ljava/util/List;JLjava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nNowPlayingScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NowPlayingScreen.kt\ncom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,869:1\n174#2,12:870\n*S KotlinDebug\n*F\n+ 1 NowPlayingScreen.kt\ncom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4\n*L\n786#1:870,12\n*E\n"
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

    iput-object p1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;->$stanzas:Ljava/util/List;

    iput p2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;->$current:I

    iput-boolean p3, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;->$timed:Z

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 9

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;->$stanzas:Ljava/util/List;

    iget v1, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;->$current:I

    iget-boolean v2, p0, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4;->$timed:Z

    move-object v3, p1

    nop

    const/4 v4, 0x0

    nop

    nop

    const/4 v5, 0x0

    nop

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    nop

    new-instance v7, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4$invoke$$inlined$itemsIndexed$default$2;

    invoke-direct {v7, v0}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4$invoke$$inlined$itemsIndexed$default$2;-><init>(Ljava/util/List;)V

    check-cast v7, Lkotlin/jvm/functions/Function1;

    new-instance v8, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4$invoke$$inlined$itemsIndexed$default$3;

    invoke-direct {v8, v0, v1, v2}, Lcom/multitrack/app/player/ui/NowPlayingScreenKt$LyricsPanel$4$invoke$$inlined$itemsIndexed$default$3;-><init>(Ljava/util/List;IZ)V

    const v1, -0x410876af

    const/4 v2, 0x1

    invoke-static {v1, v2, v8}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function4;

    const/4 v2, 0x0

    invoke-interface {v3, v6, v2, v7, v1}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    return-void
.end method
