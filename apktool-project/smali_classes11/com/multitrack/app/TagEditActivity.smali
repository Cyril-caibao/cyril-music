.class public final Lcom/multitrack/app/TagEditActivity;
.super Landroidx/activity/ComponentActivity;
.source "TagEditActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTagEditActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TagEditActivity.kt\ncom/multitrack/app/TagEditActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,122:1\n1#2:123\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/multitrack/app/TagEditActivity;",
        "Landroidx/activity/ComponentActivity;",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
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


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 48
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    .line 50
    sget-object v1, Landroidx/activity/SystemBarStyle;->Companion:Landroidx/activity/SystemBarStyle$Companion;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/activity/SystemBarStyle$Companion;->dark(I)Landroidx/activity/SystemBarStyle;

    move-result-object v1

    .line 51
    sget-object v3, Landroidx/activity/SystemBarStyle;->Companion:Landroidx/activity/SystemBarStyle$Companion;

    invoke-virtual {v3, v2}, Landroidx/activity/SystemBarStyle$Companion;->dark(I)Landroidx/activity/SystemBarStyle;

    move-result-object v2

    .line 49
    invoke-static {v0, v1, v2}, Landroidx/activity/EdgeToEdge;->enable(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;)V

    .line 53
    invoke-virtual {p0}, Lcom/multitrack/app/TagEditActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.multitrack.app.player.CyrilApp"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/multitrack/app/player/CyrilApp;

    invoke-virtual {v0}, Lcom/multitrack/app/player/CyrilApp;->getContainer()Lcom/multitrack/app/player/AppContainer;

    move-result-object v0

    .line 55
    .local v0, "container":Lcom/multitrack/app/player/AppContainer;
    nop

    .line 54
    invoke-virtual {p0}, Lcom/multitrack/app/TagEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 55
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 54
    nop

    .line 55
    move-object v3, v1

    .line 123
    .local v3, "it":Landroid/content/Intent;
    const/4 v4, 0x0

    .line 55
    .local v4, "$i$a$-takeIf-TagEditActivity$onCreate$incoming$1":I
    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    const-string v6, "android.intent.action.VIEW"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    .end local v3    # "it":Landroid/content/Intent;
    .end local v4    # "$i$a$-takeIf-TagEditActivity$onCreate$incoming$1":I
    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 56
    :goto_0
    if-eqz v1, :cond_1

    .line 55
    nop

    .line 56
    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    goto :goto_1

    .line 55
    :cond_1
    move-object v1, v2

    .line 54
    :goto_1
    nop

    .line 58
    .local v1, "incoming":Landroid/net/Uri;
    move-object v3, p0

    check-cast v3, Landroidx/activity/ComponentActivity;

    new-instance v4, Lcom/multitrack/app/TagEditActivity$onCreate$1;

    invoke-direct {v4, v0, v1, p0}, Lcom/multitrack/app/TagEditActivity$onCreate$1;-><init>(Lcom/multitrack/app/player/AppContainer;Landroid/net/Uri;Lcom/multitrack/app/TagEditActivity;)V

    const v5, -0x50da426e

    const/4 v6, 0x1

    invoke-static {v5, v6, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v4

    check-cast v4, Lkotlin/jvm/functions/Function2;

    invoke-static {v3, v2, v4, v6, v2}, Landroidx/activity/compose/ComponentActivityKt;->setContent$default(Landroidx/activity/ComponentActivity;Landroidx/compose/runtime/CompositionContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V

    .line 65
    return-void
.end method
