.class final Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ScanSettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->FolderListPage(Lcom/multitrack/app/player/AppContainer;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nScanSettingsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ScanSettingsScreen.kt\ncom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1\n+ 2 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,429:1\n139#2,12:430\n*S KotlinDebug\n*F\n+ 1 ScanSettingsScreen.kt\ncom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1\n*L\n211#1:430,12\n*E\n"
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
.field final synthetic $addOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $current:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $emptyHint:Ljava/lang/String;

.field final synthetic $onChange:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$current:Ljava/util/Set;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$emptyHint:Ljava/lang/String;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$onChange:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$addOpen$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 11

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$current:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    new-instance v0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$1;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$emptyHint:Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$1;-><init>(Ljava/lang/String;)V

    const v2, -0x7ac96526

    invoke-static {v2, v1, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function3;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$current:Ljava/util/Set;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    iget-object v2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$onChange:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$current:Ljava/util/Set;

    move-object v4, p1

    nop

    const/4 v5, 0x0

    nop

    sget-object v6, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$invoke$$inlined$items$default$1;

    check-cast v6, Lkotlin/jvm/functions/Function1;

    const/4 v7, 0x0

    nop

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    nop

    new-instance v9, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$invoke$$inlined$items$default$3;

    invoke-direct {v9, v6, v0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v9, Lkotlin/jvm/functions/Function1;

    new-instance v10, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$invoke$$inlined$items$default$4;

    invoke-direct {v10, v0, v2, v3}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Ljava/util/Set;)V

    const v2, -0x25b7f321

    invoke-static {v2, v1, v10}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function4;

    const/4 v3, 0x0

    invoke-interface {v4, v8, v3, v9, v2}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    new-instance v0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$3;

    iget-object v2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1;->$addOpen$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v0, v2}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$FolderListPage$1$1$3;-><init>(Landroidx/compose/runtime/MutableState;)V

    const v2, 0x22b20315

    invoke-static {v2, v1, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    return-void
.end method
