.class public final Lcom/multitrack/app/player/CyrilApp;
.super Landroid/app/Application;
.source "CyrilApp.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCyrilApp.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CyrilApp.kt\ncom/multitrack/app/player/CyrilApp\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,162:1\n1#2:163\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0008\u001a\u00020\tH\u0016R\u001e\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0004@BX\u0086.\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/multitrack/app/player/CyrilApp;",
        "Landroid/app/Application;",
        "()V",
        "<set-?>",
        "Lcom/multitrack/app/player/AppContainer;",
        "container",
        "getContainer",
        "()Lcom/multitrack/app/player/AppContainer;",
        "onCreate",
        "",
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


# instance fields
.field private container:Lcom/multitrack/app/player/AppContainer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/CyrilApp;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public final getContainer()Lcom/multitrack/app/player/AppContainer;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/multitrack/app/player/CyrilApp;->container:Lcom/multitrack/app/player/AppContainer;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "container"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    .line 30
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 4

    .line 33
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    invoke-static {}, Lcom/cyril/app/CyrCrashGuard;->install()V

    # 4.0.74：启动时若模型已下载则恢复/继续后台歌词解析
    invoke-static {p0}, Lcom/cyril/app/CyrLyricsAiEngine;->ensureStarted(Landroid/content/Context;)V

    .line 38
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/player/CyrilApp;

    .line 163
    .local v0, "$this$onCreate_u24lambda_u240":Lcom/multitrack/app/player/CyrilApp;
    const/4 v1, 0x0

    .line 38
    .local v1, "$i$a$-runCatching-CyrilApp$onCreate$1":I
    invoke-static {}, Lorg/jaudiotagger/tag/TagOptionSingleton;->getInstance()Lorg/jaudiotagger/tag/TagOptionSingleton;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/jaudiotagger/tag/TagOptionSingleton;->setAndroid(Z)V

    .end local v0    # "$this$onCreate_u24lambda_u240":Lcom/multitrack/app/player/CyrilApp;
    .end local v1    # "$i$a$-runCatching-CyrilApp$onCreate$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    :goto_0
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3Assets;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;->install(Landroid/content/Context;)V

    .line 42
    sget-object v0, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->INSTANCE:Lcom/multitrack/app/audio/lavasr/LavaSrModels;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/lavasr/LavaSrModels;->install(Landroid/content/Context;)V

    .line 45
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/playback/AudioFx;->restore(Landroid/content/Context;)V

    .line 46
    new-instance v0, Lcom/multitrack/app/player/AppContainer;

    move-object v1, p0

    check-cast v1, Landroid/app/Application;

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/AppContainer;-><init>(Landroid/app/Application;)V

    iput-object v0, p0, Lcom/multitrack/app/player/CyrilApp;->container:Lcom/multitrack/app/player/AppContainer;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/cyril/app/CyrQueueCleanup;->ensure(Landroid/content/Context;)V

    .line 47
    return-void
.end method
