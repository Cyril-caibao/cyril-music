.class final Lcom/multitrack/app/player/AppContainer$scanSettings$2;
.super Lkotlin/jvm/internal/Lambda;
.source "CyrilApp.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/AppContainer;-><init>(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/multitrack/app/player/data/ScanSettingsStore;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lcom/multitrack/app/player/data/ScanSettingsStore;",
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
.field final synthetic this$0:Lcom/multitrack/app/player/AppContainer;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/player/AppContainer$scanSettings$2;->this$0:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/multitrack/app/player/data/ScanSettingsStore;
    .locals 2

    .line 88
    new-instance v0, Lcom/multitrack/app/player/data/ScanSettingsStore;

    iget-object v1, p0, Lcom/multitrack/app/player/AppContainer$scanSettings$2;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-static {v1}, Lcom/multitrack/app/player/AppContainer;->access$getApp$p(Lcom/multitrack/app/player/AppContainer;)Landroid/app/Application;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/data/ScanSettingsStore;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/multitrack/app/player/AppContainer$scanSettings$2;->invoke()Lcom/multitrack/app/player/data/ScanSettingsStore;

    move-result-object v0

    return-object v0
.end method
