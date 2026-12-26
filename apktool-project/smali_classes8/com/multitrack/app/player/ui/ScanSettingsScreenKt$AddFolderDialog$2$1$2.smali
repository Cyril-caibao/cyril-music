.class final Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ScanSettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2;->invoke(Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nScanSettingsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ScanSettingsScreen.kt\ncom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt\n*L\n1#1,429:1\n2624#2,3:430\n139#3,12:433\n*S KotlinDebug\n*F\n+ 1 ScanSettingsScreen.kt\ncom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2\n*L\n277#1:430,3\n286#1:433,12\n*E\n"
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
.field final synthetic $candidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $existing:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $folders$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $onAdd:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $query$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Set;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/FolderEntity;",
            ">;>;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$existing:Ljava/util/Set;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$candidates:Ljava/util/List;

    iput-object p3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$query$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$folders$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$onAdd:Lkotlin/jvm/functions/Function1;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 12

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/multitrack/app/player/data/ScanFilter;->INSTANCE:Lcom/multitrack/app/player/data/ScanFilter;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$query$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$AddFolderDialog$lambda$42(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/ScanFilter;->normalizeDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$folders$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt;->access$AddFolderDialog$lambda$44(Landroidx/compose/runtime/State;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    const/4 v3, 0x0

    instance-of v4, v1, Ljava/util/Collection;

    if-eqz v4, :cond_0

    move-object v4, v1

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/multitrack/app/player/data/FolderEntity;

    const/4 v7, 0x0

    invoke-virtual {v6}, Lcom/multitrack/app/player/data/FolderEntity;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v4, 0x0

    goto :goto_0

    :cond_2
    move v4, v2

    :goto_0
    if-eqz v4, :cond_3

    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$existing:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$2;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$onAdd:Lkotlin/jvm/functions/Function1;

    invoke-direct {v1, v0, v3}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$2;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    const v3, 0x10fba4a1

    invoke-static {v3, v2, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function3;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    :cond_3
    iget-object v1, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$candidates:Ljava/util/List;

    iget-object v3, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$existing:Ljava/util/Set;

    iget-object v4, p0, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2;->$onAdd:Lkotlin/jvm/functions/Function1;

    move-object v5, p1

    nop

    const/4 v6, 0x0

    nop

    sget-object v7, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$invoke$$inlined$items$default$1;->INSTANCE:Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$invoke$$inlined$items$default$1;

    check-cast v7, Lkotlin/jvm/functions/Function1;

    const/4 v8, 0x0

    nop

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    nop

    new-instance v10, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$invoke$$inlined$items$default$3;

    invoke-direct {v10, v7, v1}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$invoke$$inlined$items$default$3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V

    check-cast v10, Lkotlin/jvm/functions/Function1;

    new-instance v11, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$invoke$$inlined$items$default$4;

    invoke-direct {v11, v1, v3, v4}, Lcom/multitrack/app/player/ui/ScanSettingsScreenKt$AddFolderDialog$2$1$2$invoke$$inlined$items$default$4;-><init>(Ljava/util/List;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)V

    const v3, -0x25b7f321

    invoke-static {v3, v2, v11}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function4;

    const/4 v3, 0x0

    invoke-interface {v5, v9, v3, v10, v2}, Landroidx/compose/foundation/lazy/LazyListScope;->items(ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V

    nop

    return-void
.end method
