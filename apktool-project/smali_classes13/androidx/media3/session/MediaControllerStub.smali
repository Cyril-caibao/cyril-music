.class Landroidx/media3/session/MediaControllerStub;
.super Landroidx/media3/session/IMediaController$Stub;
.source "MediaControllerStub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/session/MediaControllerStub$ControllerTask;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MediaControllerStub"

.field public static final VERSION_INT:I = 0x6


# instance fields
.field private final controller:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/media3/session/MediaControllerImplBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 1
    .param p1, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 46
    invoke-direct {p0}, Landroidx/media3/session/IMediaController$Stub;-><init>()V

    .line 47
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/media3/session/MediaControllerStub;->controller:Ljava/lang/ref/WeakReference;

    .line 48
    return-void
.end method

.method private dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/media3/session/MediaControllerImplBase;",
            ">(",
            "Landroidx/media3/session/MediaControllerStub$ControllerTask<",
            "TT;>;)V"
        }
    .end annotation

    .line 359
    .local p1, "task":Landroidx/media3/session/MediaControllerStub$ControllerTask;, "Landroidx/media3/session/MediaControllerStub$ControllerTask<TT;>;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 361
    .local v0, "token":J
    :try_start_0
    iget-object v2, p0, Landroidx/media3/session/MediaControllerStub;->controller:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/session/MediaControllerImplBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    .local v2, "controller":Landroidx/media3/session/MediaControllerImplBase;
    if-nez v2, :cond_0

    .line 377
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 363
    return-void

    .line 365
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Landroidx/media3/session/MediaControllerImplBase;->getInstance()Landroidx/media3/session/MediaController;

    move-result-object v3

    iget-object v3, v3, Landroidx/media3/session/MediaController;->applicationHandler:Landroid/os/Handler;

    .line 366
    .local v3, "handler":Landroid/os/Handler;
    new-instance v4, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda6;

    invoke-direct {v4, v2, p1}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/session/MediaControllerImplBase;Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    invoke-static {v3, v4}, Landroidx/media3/common/util/Util;->postOrRun(Landroid/os/Handler;Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 377
    nop

    .end local v2    # "controller":Landroidx/media3/session/MediaControllerImplBase;
    .end local v3    # "handler":Landroid/os/Handler;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 378
    nop

    .line 379
    return-void

    .line 377
    :catchall_0
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 378
    throw v2
.end method

.method private getSessionInterfaceVersion()I
    .locals 3

    .line 383
    iget-object v0, p0, Landroidx/media3/session/MediaControllerStub;->controller:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaControllerImplBase;

    .line 384
    .local v0, "controller":Landroidx/media3/session/MediaControllerImplBase;
    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 385
    return v1

    .line 387
    :cond_0
    invoke-virtual {v0}, Landroidx/media3/session/MediaControllerImplBase;->getConnectedToken()Landroidx/media3/session/SessionToken;

    move-result-object v2

    .line 388
    .local v2, "connectedToken":Landroidx/media3/session/SessionToken;
    if-nez v2, :cond_1

    .line 390
    return v1

    .line 392
    :cond_1
    invoke-virtual {v2}, Landroidx/media3/session/SessionToken;->getInterfaceVersion()I

    move-result v1

    return v1
.end method

.method static synthetic lambda$dispatchControllerTaskOnHandler$14(Landroidx/media3/session/MediaControllerImplBase;Landroidx/media3/session/MediaControllerStub$ControllerTask;)V
    .locals 1
    .param p0, "controller"    # Landroidx/media3/session/MediaControllerImplBase;
    .param p1, "task"    # Landroidx/media3/session/MediaControllerStub$ControllerTask;

    .line 369
    invoke-virtual {p0}, Landroidx/media3/session/MediaControllerImplBase;->isReleased()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 370
    return-void

    .line 373
    :cond_0
    move-object v0, p0

    .line 374
    .local v0, "castedController":Landroidx/media3/session/MediaControllerImplBase;, "TT;"
    invoke-interface {p1, v0}, Landroidx/media3/session/MediaControllerStub$ControllerTask;->run(Landroidx/media3/session/MediaControllerImplBase;)V

    .line 375
    return-void
.end method

.method static synthetic lambda$onAvailableCommandsChangedFromPlayer$5(Landroidx/media3/common/Player$Commands;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "commandsFromPlayer"    # Landroidx/media3/common/Player$Commands;
    .param p1, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 170
    invoke-virtual {p1, p0}, Landroidx/media3/session/MediaControllerImplBase;->onAvailableCommandsChangedFromPlayer(Landroidx/media3/common/Player$Commands;)V

    return-void
.end method

.method static synthetic lambda$onAvailableCommandsChangedFromSession$4(Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "sessionCommands"    # Landroidx/media3/session/SessionCommands;
    .param p1, "playerCommands"    # Landroidx/media3/common/Player$Commands;
    .param p2, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 154
    invoke-virtual {p2, p0, p1}, Landroidx/media3/session/MediaControllerImplBase;->onAvailableCommandsChangedFromSession(Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)V

    return-void
.end method

.method static synthetic lambda$onChildrenChanged$13(Ljava/lang/String;ILandroidx/media3/session/MediaLibraryService$LibraryParams;Landroidx/media3/session/MediaBrowserImplBase;)V
    .locals 0
    .param p0, "parentId"    # Ljava/lang/String;
    .param p1, "itemCount"    # I
    .param p2, "libraryParams"    # Landroidx/media3/session/MediaLibraryService$LibraryParams;
    .param p3, "browser"    # Landroidx/media3/session/MediaBrowserImplBase;

    .line 336
    invoke-virtual {p3, p0, p1, p2}, Landroidx/media3/session/MediaBrowserImplBase;->notifyChildrenChanged(Ljava/lang/String;ILandroidx/media3/session/MediaLibraryService$LibraryParams;)V

    return-void
.end method

.method static synthetic lambda$onConnected$0(Landroidx/media3/session/ConnectionState;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "connectionState"    # Landroidx/media3/session/ConnectionState;
    .param p1, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 99
    invoke-virtual {p1, p0}, Landroidx/media3/session/MediaControllerImplBase;->onConnected(Landroidx/media3/session/ConnectionState;)V

    return-void
.end method

.method static synthetic lambda$onCustomCommand$6(ILandroidx/media3/session/SessionCommand;Landroid/os/Bundle;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "seq"    # I
    .param p1, "command"    # Landroidx/media3/session/SessionCommand;
    .param p2, "args"    # Landroid/os/Bundle;
    .param p3, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 186
    invoke-virtual {p3, p0, p1, p2}, Landroidx/media3/session/MediaControllerImplBase;->onCustomCommand(ILandroidx/media3/session/SessionCommand;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic lambda$onDisconnected$1(Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 3
    .param p0, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 106
    invoke-virtual {p0}, Landroidx/media3/session/MediaControllerImplBase;->getInstance()Landroidx/media3/session/MediaController;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/media3/session/MediaControllerImplBase;->getInstance()Landroidx/media3/session/MediaController;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroidx/media3/session/MediaControllerImplBase$$ExternalSyntheticLambda42;

    invoke-direct {v2, v1}, Landroidx/media3/session/MediaControllerImplBase$$ExternalSyntheticLambda42;-><init>(Landroidx/media3/session/MediaController;)V

    invoke-virtual {v0, v2}, Landroidx/media3/session/MediaController;->runOnApplicationLooper(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$onError$11(ILandroidx/media3/session/SessionError;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "seq"    # I
    .param p1, "error"    # Landroidx/media3/session/SessionError;
    .param p2, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 279
    invoke-virtual {p2, p0, p1}, Landroidx/media3/session/MediaControllerImplBase;->onError(ILandroidx/media3/session/SessionError;)V

    return-void
.end method

.method static synthetic lambda$onExtrasChanged$10(Landroid/os/Bundle;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "extras"    # Landroid/os/Bundle;
    .param p1, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 267
    invoke-virtual {p1, p0}, Landroidx/media3/session/MediaControllerImplBase;->onExtrasChanged(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic lambda$onPeriodicSessionPositionInfoChanged$8(Landroidx/media3/session/SessionPositionInfo;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "sessionPositionInfo"    # Landroidx/media3/session/SessionPositionInfo;
    .param p1, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 214
    invoke-virtual {p1, p0}, Landroidx/media3/session/MediaControllerImplBase;->notifyPeriodicSessionPositionInfoChanged(Landroidx/media3/session/SessionPositionInfo;)V

    return-void
.end method

.method static synthetic lambda$onPlayerInfoChangedWithExclusions$9(Landroidx/media3/session/PlayerInfo;Landroidx/media3/session/PlayerInfo$BundlingExclusions;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "playerInfo"    # Landroidx/media3/session/PlayerInfo;
    .param p1, "bundlingExclusions"    # Landroidx/media3/session/PlayerInfo$BundlingExclusions;
    .param p2, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 258
    invoke-virtual {p2, p0, p1}, Landroidx/media3/session/MediaControllerImplBase;->onPlayerInfoChanged(Landroidx/media3/session/PlayerInfo;Landroidx/media3/session/PlayerInfo$BundlingExclusions;)V

    return-void
.end method

.method static synthetic lambda$onSearchResultChanged$12(Ljava/lang/String;ILandroidx/media3/session/MediaLibraryService$LibraryParams;Landroidx/media3/session/MediaBrowserImplBase;)V
    .locals 0
    .param p0, "query"    # Ljava/lang/String;
    .param p1, "itemCount"    # I
    .param p2, "libraryParams"    # Landroidx/media3/session/MediaLibraryService$LibraryParams;
    .param p3, "browser"    # Landroidx/media3/session/MediaBrowserImplBase;

    .line 312
    invoke-virtual {p3, p0, p1, p2}, Landroidx/media3/session/MediaBrowserImplBase;->notifySearchResultChanged(Ljava/lang/String;ILandroidx/media3/session/MediaLibraryService$LibraryParams;)V

    return-void
.end method

.method static synthetic lambda$onSessionActivityChanged$7(ILandroid/app/PendingIntent;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "seq"    # I
    .param p1, "sessionActivity"    # Landroid/app/PendingIntent;
    .param p2, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 197
    invoke-virtual {p2, p0, p1}, Landroidx/media3/session/MediaControllerImplBase;->onSetSessionActivity(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic lambda$onSetCustomLayout$2(ILandroid/os/Bundle;)Landroidx/media3/session/CommandButton;
    .locals 1
    .param p0, "sessionInterfaceVersion"    # I
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 123
    invoke-static {p1, p0}, Landroidx/media3/session/CommandButton;->fromBundle(Landroid/os/Bundle;I)Landroidx/media3/session/CommandButton;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$onSetCustomLayout$3(ILjava/util/List;Landroidx/media3/session/MediaControllerImplBase;)V
    .locals 0
    .param p0, "seq"    # I
    .param p1, "layout"    # Ljava/util/List;
    .param p2, "controller"    # Landroidx/media3/session/MediaControllerImplBase;

    .line 129
    invoke-virtual {p2, p0, p1}, Landroidx/media3/session/MediaControllerImplBase;->onSetCustomLayout(ILjava/util/List;)V

    return-void
.end method

.method private setControllerFutureResult(ILjava/lang/Object;)V
    .locals 3
    .param p1, "sequenceNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(ITT;)V"
        }
    .end annotation

    .line 345
    .local p2, "futureResult":Ljava/lang/Object;, "TT;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 347
    .local v0, "token":J
    :try_start_0
    iget-object v2, p0, Landroidx/media3/session/MediaControllerStub;->controller:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/session/MediaControllerImplBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 348
    .local v2, "controller":Landroidx/media3/session/MediaControllerImplBase;
    if-nez v2, :cond_0

    .line 353
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 349
    return-void

    .line 351
    :cond_0
    :try_start_1
    invoke-virtual {v2, p1, p2}, Landroidx/media3/session/MediaControllerImplBase;->setFutureResult(ILjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 353
    .end local v2    # "controller":Landroidx/media3/session/MediaControllerImplBase;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 354
    nop

    .line 355
    return-void

    .line 353
    :catchall_0
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 354
    throw v2
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 340
    iget-object v0, p0, Landroidx/media3/session/MediaControllerStub;->controller:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 341
    return-void
.end method

.method public onAvailableCommandsChangedFromPlayer(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "seq"    # I
    .param p2, "commandsBundle"    # Landroid/os/Bundle;

    .line 159
    if-nez p2, :cond_0

    .line 160
    return-void

    .line 164
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroidx/media3/common/Player$Commands;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/common/Player$Commands;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 168
    .local v0, "commandsFromPlayer":Landroidx/media3/common/Player$Commands;
    nop

    .line 169
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/common/Player$Commands;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 171
    return-void

    .line 165
    .end local v0    # "commandsFromPlayer":Landroidx/media3/common/Player$Commands;
    :catch_0
    move-exception v0

    .line 166
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaControllerStub"

    const-string v2, "Ignoring malformed Bundle for Commands"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 167
    return-void
.end method

.method public onAvailableCommandsChangedFromSession(ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .locals 4
    .param p1, "seq"    # I
    .param p2, "sessionCommandsBundle"    # Landroid/os/Bundle;
    .param p3, "playerCommandsBundle"    # Landroid/os/Bundle;

    .line 135
    const-string v0, "MediaControllerStub"

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 140
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroidx/media3/session/SessionCommands;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/SessionCommands;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 144
    .local v1, "sessionCommands":Landroidx/media3/session/SessionCommands;
    nop

    .line 147
    :try_start_1
    invoke-static {p3}, Landroidx/media3/common/Player$Commands;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/common/Player$Commands;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 151
    .local v0, "playerCommands":Landroidx/media3/common/Player$Commands;
    nop

    .line 152
    new-instance v2, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda8;

    invoke-direct {v2, v1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda8;-><init>(Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)V

    invoke-direct {p0, v2}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 155
    return-void

    .line 148
    .end local v0    # "playerCommands":Landroidx/media3/common/Player$Commands;
    :catch_0
    move-exception v2

    .line 149
    .local v2, "e":Ljava/lang/RuntimeException;
    const-string v3, "Ignoring malformed Bundle for Commands"

    invoke-static {v0, v3, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 150
    return-void

    .line 141
    .end local v1    # "sessionCommands":Landroidx/media3/session/SessionCommands;
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :catch_1
    move-exception v1

    .line 142
    .local v1, "e":Ljava/lang/RuntimeException;
    const-string v2, "Ignoring malformed Bundle for SessionCommands"

    invoke-static {v0, v2, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 143
    return-void

    .line 136
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :cond_1
    :goto_0
    return-void
.end method

.method public onChildrenChanged(ILjava/lang/String;ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "seq"    # I
    .param p2, "parentId"    # Ljava/lang/String;
    .param p3, "itemCount"    # I
    .param p4, "libraryParamsBundle"    # Landroid/os/Bundle;

    .line 318
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "MediaControllerStub"

    if-eqz v0, :cond_0

    .line 319
    const-string/jumbo v0, "onChildrenChanged(): Ignoring empty parentId"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    return-void

    .line 322
    :cond_0
    if-gez p3, :cond_1

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onChildrenChanged(): Ignoring negative itemCount: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    return-void

    .line 329
    :cond_1
    if-nez p4, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    :try_start_0
    invoke-static {p4}, Landroidx/media3/session/MediaLibraryService$LibraryParams;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/MediaLibraryService$LibraryParams;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 333
    .local v0, "libraryParams":Landroidx/media3/session/MediaLibraryService$LibraryParams;
    :goto_0
    nop

    .line 334
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda10;

    invoke-direct {v1, p2, p3, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda10;-><init>(Ljava/lang/String;ILandroidx/media3/session/MediaLibraryService$LibraryParams;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 337
    return-void

    .line 330
    .end local v0    # "libraryParams":Landroidx/media3/session/MediaLibraryService$LibraryParams;
    :catch_0
    move-exception v0

    .line 331
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v2, "Ignoring malformed Bundle for LibraryParams"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 332
    return-void
.end method

.method public onConnected(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "seq"    # I
    .param p2, "connectionResultBundle"    # Landroid/os/Bundle;

    .line 88
    if-nez p2, :cond_0

    .line 89
    return-void

    .line 93
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroidx/media3/session/ConnectionState;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/ConnectionState;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    .local v0, "connectionState":Landroidx/media3/session/ConnectionState;
    nop

    .line 99
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda14;

    invoke-direct {v1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda14;-><init>(Landroidx/media3/session/ConnectionState;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 100
    return-void

    .line 94
    .end local v0    # "connectionState":Landroidx/media3/session/ConnectionState;
    :catch_0
    move-exception v0

    .line 95
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaControllerStub"

    const-string v2, "Malformed Bundle for ConnectionResult. Disconnected from the session."

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 96
    invoke-virtual {p0, p1}, Landroidx/media3/session/MediaControllerStub;->onDisconnected(I)V

    .line 97
    return-void
.end method

.method public onCustomCommand(ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .locals 3
    .param p1, "seq"    # I
    .param p2, "commandBundle"    # Landroid/os/Bundle;
    .param p3, "args"    # Landroid/os/Bundle;

    .line 175
    const-string v0, "MediaControllerStub"

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroidx/media3/session/SessionCommand;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/SessionCommand;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 185
    .local v0, "command":Landroidx/media3/session/SessionCommand;
    nop

    .line 186
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1, v0, p3}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda12;-><init>(ILandroidx/media3/session/SessionCommand;Landroid/os/Bundle;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 187
    return-void

    .line 182
    .end local v0    # "command":Landroidx/media3/session/SessionCommand;
    :catch_0
    move-exception v1

    .line 183
    .local v1, "e":Ljava/lang/RuntimeException;
    const-string v2, "Ignoring malformed Bundle for SessionCommand"

    invoke-static {v0, v2, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 184
    return-void

    .line 176
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :cond_1
    :goto_0
    const-string v1, "Ignoring custom command with null args."

    invoke-static {v0, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    return-void
.end method

.method public onDisconnected(I)V
    .locals 1
    .param p1, "seq"    # I

    .line 104
    new-instance v0, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda9;-><init>()V

    invoke-direct {p0, v0}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 107
    return-void
.end method

.method public onError(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "seq"    # I
    .param p2, "sessionError"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 274
    :try_start_0
    invoke-static {p2}, Landroidx/media3/session/SessionError;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/SessionError;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    .local v0, "error":Landroidx/media3/session/SessionError;
    nop

    .line 279
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda0;-><init>(ILandroidx/media3/session/SessionError;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 280
    return-void

    .line 275
    .end local v0    # "error":Landroidx/media3/session/SessionError;
    :catch_0
    move-exception v0

    .line 276
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaControllerStub"

    const-string v2, "Ignoring malformed Bundle for SessionError"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 277
    return-void
.end method

.method public onExtrasChanged(ILandroid/os/Bundle;)V
    .locals 2
    .param p1, "seq"    # I
    .param p2, "extras"    # Landroid/os/Bundle;

    .line 263
    if-nez p2, :cond_0

    .line 264
    const-string v0, "MediaControllerStub"

    const-string v1, "Ignoring null Bundle for extras"

    invoke-static {v0, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    return-void

    .line 267
    :cond_0
    new-instance v0, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda13;

    invoke-direct {v0, p2}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda13;-><init>(Landroid/os/Bundle;)V

    invoke-direct {p0, v0}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 268
    return-void
.end method

.method public onLibraryResult(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "sequenceNum"    # I
    .param p2, "libraryResultBundle"    # Landroid/os/Bundle;

    .line 70
    if-nez p2, :cond_0

    .line 71
    return-void

    .line 75
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroidx/media3/session/LibraryResult;->fromUnknownBundle(Landroid/os/Bundle;)Landroidx/media3/session/LibraryResult;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    .local v0, "result":Landroidx/media3/session/LibraryResult;, "Landroidx/media3/session/LibraryResult<*>;"
    nop

    .line 83
    invoke-direct {p0, p1, v0}, Landroidx/media3/session/MediaControllerStub;->setControllerFutureResult(ILjava/lang/Object;)V

    .line 84
    return-void

    .line 76
    .end local v0    # "result":Landroidx/media3/session/LibraryResult;, "Landroidx/media3/session/LibraryResult<*>;"
    :catch_0
    move-exception v0

    .line 77
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaControllerStub"

    const-string v2, "Ignoring malformed Bundle for LibraryResult"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 78
    return-void
.end method

.method public onPeriodicSessionPositionInfoChanged(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "seq"    # I
    .param p2, "sessionPositionInfoBundle"    # Landroid/os/Bundle;

    .line 203
    if-nez p2, :cond_0

    .line 204
    return-void

    .line 208
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroidx/media3/session/SessionPositionInfo;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/SessionPositionInfo;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 212
    .local v0, "sessionPositionInfo":Landroidx/media3/session/SessionPositionInfo;
    nop

    .line 213
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda15;

    invoke-direct {v1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda15;-><init>(Landroidx/media3/session/SessionPositionInfo;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 215
    return-void

    .line 209
    .end local v0    # "sessionPositionInfo":Landroidx/media3/session/SessionPositionInfo;
    :catch_0
    move-exception v0

    .line 210
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaControllerStub"

    const-string v2, "Ignoring malformed Bundle for SessionPositionInfo"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 211
    return-void
.end method

.method public onPlayerInfoChanged(ILandroid/os/Bundle;Z)V
    .locals 2
    .param p1, "seq"    # I
    .param p2, "playerInfoBundle"    # Landroid/os/Bundle;
    .param p3, "isTimelineExcluded"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 224
    new-instance v0, Landroidx/media3/session/PlayerInfo$BundlingExclusions;

    const/4 v1, 0x1

    invoke-direct {v0, p3, v1}, Landroidx/media3/session/PlayerInfo$BundlingExclusions;-><init>(ZZ)V

    .line 228
    invoke-virtual {v0}, Landroidx/media3/session/PlayerInfo$BundlingExclusions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 224
    invoke-virtual {p0, p1, p2, v0}, Landroidx/media3/session/MediaControllerStub;->onPlayerInfoChangedWithExclusions(ILandroid/os/Bundle;Landroid/os/Bundle;)V

    .line 229
    return-void
.end method

.method public onPlayerInfoChangedWithExclusions(ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .locals 4
    .param p1, "seq"    # I
    .param p2, "playerInfoBundle"    # Landroid/os/Bundle;
    .param p3, "playerInfoExclusions"    # Landroid/os/Bundle;

    .line 235
    const-string v0, "MediaControllerStub"

    if-eqz p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 240
    :cond_0
    :try_start_0
    invoke-direct {p0}, Landroidx/media3/session/MediaControllerStub;->getSessionInterfaceVersion()I

    move-result v1

    .line 241
    .local v1, "sessionInterfaceVersion":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    .line 243
    return-void

    .line 245
    :cond_1
    invoke-static {p2, v1}, Landroidx/media3/session/PlayerInfo;->fromBundle(Landroid/os/Bundle;I)Landroidx/media3/session/PlayerInfo;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v1, v2

    .line 249
    .local v1, "playerInfo":Landroidx/media3/session/PlayerInfo;
    nop

    .line 252
    :try_start_1
    invoke-static {p3}, Landroidx/media3/session/PlayerInfo$BundlingExclusions;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/PlayerInfo$BundlingExclusions;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 256
    .local v0, "bundlingExclusions":Landroidx/media3/session/PlayerInfo$BundlingExclusions;
    nop

    .line 257
    new-instance v2, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/session/PlayerInfo;Landroidx/media3/session/PlayerInfo$BundlingExclusions;)V

    invoke-direct {p0, v2}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 259
    return-void

    .line 253
    .end local v0    # "bundlingExclusions":Landroidx/media3/session/PlayerInfo$BundlingExclusions;
    :catch_0
    move-exception v2

    .line 254
    .local v2, "e":Ljava/lang/RuntimeException;
    const-string v3, "Ignoring malformed Bundle for BundlingExclusions"

    invoke-static {v0, v3, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 255
    return-void

    .line 246
    .end local v1    # "playerInfo":Landroidx/media3/session/PlayerInfo;
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :catch_1
    move-exception v1

    .line 247
    .local v1, "e":Ljava/lang/RuntimeException;
    const-string v2, "Ignoring malformed Bundle for PlayerInfo"

    invoke-static {v0, v2, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 248
    return-void

    .line 236
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :cond_2
    :goto_0
    return-void
.end method

.method public onRenderedFirstFrame(I)V
    .locals 1
    .param p1, "seq"    # I

    .line 284
    new-instance v0, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda7;-><init>()V

    invoke-direct {p0, v0}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 285
    return-void
.end method

.method public onSearchResultChanged(ILjava/lang/String;ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "seq"    # I
    .param p2, "query"    # Ljava/lang/String;
    .param p3, "itemCount"    # I
    .param p4, "libraryParamsBundle"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 294
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "MediaControllerStub"

    if-eqz v0, :cond_0

    .line 295
    const-string/jumbo v0, "onSearchResultChanged(): Ignoring empty query"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    return-void

    .line 298
    :cond_0
    if-gez p3, :cond_1

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSearchResultChanged(): Ignoring negative itemCount: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    return-void

    .line 305
    :cond_1
    if-nez p4, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    :try_start_0
    invoke-static {p4}, Landroidx/media3/session/MediaLibraryService$LibraryParams;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/MediaLibraryService$LibraryParams;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 309
    .local v0, "libraryParams":Landroidx/media3/session/MediaLibraryService$LibraryParams;
    :goto_0
    nop

    .line 310
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda3;

    invoke-direct {v1, p2, p3, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;ILandroidx/media3/session/MediaLibraryService$LibraryParams;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 313
    return-void

    .line 306
    .end local v0    # "libraryParams":Landroidx/media3/session/MediaLibraryService$LibraryParams;
    :catch_0
    move-exception v0

    .line 307
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v2, "Ignoring malformed Bundle for LibraryParams"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 308
    return-void
.end method

.method public onSessionActivityChanged(ILandroid/app/PendingIntent;)V
    .locals 2
    .param p1, "seq"    # I
    .param p2, "sessionActivity"    # Landroid/app/PendingIntent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 192
    if-nez p2, :cond_0

    .line 193
    const-string v0, "MediaControllerStub"

    const-string v1, "Ignoring null session activity intent"

    invoke-static {v0, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    return-void

    .line 196
    :cond_0
    new-instance v0, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1, p2}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda11;-><init>(ILandroid/app/PendingIntent;)V

    invoke-direct {p0, v0}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 198
    return-void
.end method

.method public onSessionResult(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "sequenceNum"    # I
    .param p2, "sessionResultBundle"    # Landroid/os/Bundle;

    .line 52
    if-nez p2, :cond_0

    .line 53
    return-void

    .line 57
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroidx/media3/session/SessionResult;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/SessionResult;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    .local v0, "result":Landroidx/media3/session/SessionResult;
    nop

    .line 65
    invoke-direct {p0, p1, v0}, Landroidx/media3/session/MediaControllerStub;->setControllerFutureResult(ILjava/lang/Object;)V

    .line 66
    return-void

    .line 58
    .end local v0    # "result":Landroidx/media3/session/SessionResult;
    :catch_0
    move-exception v0

    .line 59
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaControllerStub"

    const-string v2, "Ignoring malformed Bundle for SessionResult"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 60
    return-void
.end method

.method public onSetCustomLayout(ILjava/util/List;)V
    .locals 3
    .param p1, "seq"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;)V"
        }
    .end annotation

    .line 111
    .local p2, "commandButtonBundleList":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    if-nez p2, :cond_0

    .line 112
    return-void

    .line 116
    :cond_0
    :try_start_0
    invoke-direct {p0}, Landroidx/media3/session/MediaControllerStub;->getSessionInterfaceVersion()I

    move-result v0

    .line 117
    .local v0, "sessionInterfaceVersion":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 119
    return-void

    .line 121
    :cond_1
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda1;-><init>(I)V

    .line 122
    invoke-static {v1, p2}, Landroidx/media3/common/util/BundleCollectionUtil;->fromBundleList(Lcom/google/common/base/Function;Ljava/util/List;)Lcom/google/common/collect/ImmutableList;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 128
    .local v0, "layout":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/session/CommandButton;>;"
    nop

    .line 129
    new-instance v1, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, v0}, Landroidx/media3/session/MediaControllerStub$$ExternalSyntheticLambda2;-><init>(ILjava/util/List;)V

    invoke-direct {p0, v1}, Landroidx/media3/session/MediaControllerStub;->dispatchControllerTaskOnHandler(Landroidx/media3/session/MediaControllerStub$ControllerTask;)V

    .line 130
    return-void

    .line 125
    .end local v0    # "layout":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/session/CommandButton;>;"
    :catch_0
    move-exception v0

    .line 126
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaControllerStub"

    const-string v2, "Ignoring malformed Bundle for CommandButton"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 127
    return-void
.end method
