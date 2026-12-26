.class final Lcom/multitrack/app/player/AppContainer$db$2;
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
        "Lcom/multitrack/app/player/data/PlayerDb;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lcom/multitrack/app/player/data/PlayerDb;",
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

    iput-object p1, p0, Lcom/multitrack/app/player/AppContainer$db$2;->this$0:Lcom/multitrack/app/player/AppContainer;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/multitrack/app/player/data/PlayerDb;
    .locals 3

    .line 74
    iget-object v0, p0, Lcom/multitrack/app/player/AppContainer$db$2;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-static {v0}, Lcom/multitrack/app/player/AppContainer;->access$getApp$p(Lcom/multitrack/app/player/AppContainer;)Landroid/app/Application;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-class v1, Lcom/multitrack/app/player/data/PlayerDb;

    const-string v2, "cyril_player.db"

    invoke-static {v0, v1, v2}, Landroidx/room/Room;->databaseBuilder(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Landroidx/room/RoomDatabase$Builder;->fallbackToDestructiveMigration()Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    .line 76
    invoke-virtual {v0}, Landroidx/room/RoomDatabase$Builder;->build()Landroidx/room/RoomDatabase;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/data/PlayerDb;

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/multitrack/app/player/AppContainer$db$2;->invoke()Lcom/multitrack/app/player/data/PlayerDb;

    move-result-object v0

    return-object v0
.end method
