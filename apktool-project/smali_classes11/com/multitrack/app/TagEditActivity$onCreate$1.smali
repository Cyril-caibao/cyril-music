.class final Lcom/multitrack/app/TagEditActivity$onCreate$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TagEditActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/TagEditActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTagEditActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TagEditActivity.kt\ncom/multitrack/app/TagEditActivity$onCreate$1\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,122:1\n1116#2,6:123\n*S KotlinDebug\n*F\n+ 1 TagEditActivity.kt\ncom/multitrack/app/TagEditActivity$onCreate$1\n*L\n62#1:123,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001H\u000b\u00a2\u0006\u0004\u0008\u0002\u0010\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke",
        "(Landroidx/compose/runtime/Composer;I)V"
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

.field final synthetic $incoming:Landroid/net/Uri;

.field final synthetic this$0:Lcom/multitrack/app/TagEditActivity;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Landroid/net/Uri;Lcom/multitrack/app/TagEditActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/TagEditActivity$onCreate$1;->$container:Lcom/multitrack/app/player/AppContainer;

    iput-object p2, p0, Lcom/multitrack/app/TagEditActivity$onCreate$1;->$incoming:Landroid/net/Uri;

    iput-object p3, p0, Lcom/multitrack/app/TagEditActivity$onCreate$1;->this$0:Lcom/multitrack/app/TagEditActivity;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 58
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/multitrack/app/TagEditActivity$onCreate$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 10
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    const-string v0, "C61@2392L12,58@2278L140:TagEditActivity.kt#v37boy"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 59
    and-int/lit8 v0, p2, 0xb

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_3

    .line 59
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    const-string v1, "com.multitrack.app.TagEditActivity.onCreate.<anonymous> (TagEditActivity.kt:58)"

    const v2, -0x50da426e

    invoke-static {v2, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 60
    :cond_2
    iget-object v0, p0, Lcom/multitrack/app/TagEditActivity$onCreate$1;->$container:Lcom/multitrack/app/player/AppContainer;

    .line 61
    iget-object v1, p0, Lcom/multitrack/app/TagEditActivity$onCreate$1;->$incoming:Landroid/net/Uri;

    const v2, -0x2dd21683

    invoke-interface {p1, v2}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v2, "CC(remember):TagEditActivity.kt#9igjgp"

    invoke-static {p1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/multitrack/app/TagEditActivity$onCreate$1;->this$0:Lcom/multitrack/app/TagEditActivity;

    invoke-interface {p1, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    .line 62
    iget-object v3, p0, Lcom/multitrack/app/TagEditActivity$onCreate$1;->this$0:Lcom/multitrack/app/TagEditActivity;

    move-object v4, p1

    .local v2, "invalid$iv":Z
    .local v4, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 123
    .local v5, "$i$f$cache":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    .local v6, "it$iv":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 124
    .local v7, "$i$a$-let-ComposerKt$cache$1$iv":I
    if-nez v2, :cond_4

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_3

    goto :goto_1

    .line 128
    :cond_3
    move-object v3, v6

    goto :goto_2

    .line 125
    :cond_4
    :goto_1
    const/4 v8, 0x0

    .line 62
    .local v8, "$i$a$-cache-TagEditActivity$onCreate$1$1":I
    new-instance v9, Lcom/multitrack/app/TagEditActivity$onCreate$1$1$1;

    invoke-direct {v9, v3}, Lcom/multitrack/app/TagEditActivity$onCreate$1$1$1;-><init>(Lcom/multitrack/app/TagEditActivity;)V

    check-cast v9, Lkotlin/jvm/functions/Function0;

    .line 125
    .end local v8    # "$i$a$-cache-TagEditActivity$onCreate$1$1":I
    move-object v3, v9

    .line 126
    .local v3, "value$iv":Ljava/lang/Object;
    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 127
    nop

    .line 124
    .end local v3    # "value$iv":Ljava/lang/Object;
    :goto_2
    nop

    .line 123
    .end local v6    # "it$iv":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-ComposerKt$cache$1$iv":I
    nop

    .line 62
    .end local v2    # "invalid$iv":Z
    .end local v4    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache":I
    check-cast v3, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    .line 59
    const/16 v2, 0x48

    invoke-static {v0, v1, v3, p1, v2}, Lcom/multitrack/app/TagEditActivityKt;->access$TagEditHost(Lcom/multitrack/app/player/AppContainer;Landroid/net/Uri;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 64
    :cond_5
    :goto_3
    return-void
.end method
