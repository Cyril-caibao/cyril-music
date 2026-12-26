.class public final Lcom/multitrack/app/player/data/QueueRepository;
.super Ljava/lang/Object;
.source "QueueRepository.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/data/QueueRepository$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nQueueRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,222:1\n1549#2:223\n1620#2,3:224\n1549#2:227\n1620#2,3:228\n766#2:231\n857#2,2:232\n1549#2:234\n1620#2,3:235\n766#2:239\n857#2,2:240\n1855#2,2:242\n288#2,2:244\n1#3:238\n*S KotlinDebug\n*F\n+ 1 QueueRepository.kt\ncom/multitrack/app/player/data/QueueRepository\n*L\n62#1:223\n62#1:224,3\n67#1:227\n67#1:228,3\n72#1:231\n72#1:232,2\n72#1:234\n72#1:235,3\n164#1:239\n164#1:240,2\n165#1:242,2\n192#1:244,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0018\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0011\u0008\u0007\u0018\u0000 L2\u00020\u0001:\u0001LB!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\u0018\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u000eJ\u0010\u0010\u000f\u001a\u0004\u0018\u00010\rH\u0086@\u00a2\u0006\u0002\u0010\u0010J\u0010\u0010\u0011\u001a\u0004\u0018\u00010\rH\u0086@\u00a2\u0006\u0002\u0010\u0010J$\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0015H\u0086@\u00a2\u0006\u0002\u0010\u0016J$\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0015H\u0086@\u00a2\u0006\u0002\u0010\u0016J\u0016\u0010\u0018\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u000eJ\u0016\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u000eJ\u000e\u0010\u001b\u001a\u00020\u001cH\u0086@\u00a2\u0006\u0002\u0010\u0010J\u0018\u0010\u001d\u001a\u0004\u0018\u00010\r2\u0006\u0010\u001e\u001a\u00020\u001fH\u0086@\u00a2\u0006\u0002\u0010 J\u0018\u0010!\u001a\u0004\u0018\u00010\r2\u0006\u0010\"\u001a\u00020\u001fH\u0086@\u00a2\u0006\u0002\u0010 J \u0010#\u001a\u0004\u0018\u00010\r2\u0006\u0010$\u001a\u00020\r2\u0006\u0010%\u001a\u00020\u001fH\u0086@\u00a2\u0006\u0002\u0010&J.\u0010\'\u001a\u0004\u0018\u00010\r2\u0006\u0010(\u001a\u00020\r2\u0006\u0010%\u001a\u00020\u001f2\u000c\u0010)\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0015H\u0086@\u00a2\u0006\u0002\u0010*J6\u0010+\u001a\u0004\u0018\u00010\r2\u0006\u0010%\u001a\u00020\u001f2\u0006\u0010,\u001a\u00020\u001f2\u0006\u0010-\u001a\u00020\r2\u000c\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0015H\u0086@\u00a2\u0006\u0002\u0010/J\u001a\u00100\u001a\u0004\u0018\u00010\r2\u0008\u0008\u0002\u0010%\u001a\u00020\u001fH\u0086@\u00a2\u0006\u0002\u0010 J\u0016\u00101\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u000eJ$\u00102\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0015H\u0086@\u00a2\u0006\u0002\u0010\u0016J&\u00103\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u0006\u00104\u001a\u00020\u001c2\u0006\u00105\u001a\u00020\u001cH\u0086@\u00a2\u0006\u0002\u00106J\u000e\u00107\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u000b08J\u001a\u00109\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020:0\u0015082\u0006\u0010\u000c\u001a\u00020\rJ\u001a\u0010;\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020<0\u0015082\u0006\u0010\u000c\u001a\u00020\rJ\u0012\u0010=\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000b0\u001508J\u0018\u0010>\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u000eJ\u001e\u0010?\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010@\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010AJ\u001e\u0010B\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010%\u001a\u00020\u001fH\u0086@\u00a2\u0006\u0002\u0010&J\u001e\u0010C\u001a\u00020\u00132\u0006\u0010(\u001a\u00020\r2\u0006\u0010%\u001a\u00020\u001fH\u0086@\u00a2\u0006\u0002\u0010&J$\u0010D\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u000c\u0010E\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0015H\u0086@\u00a2\u0006\u0002\u0010\u0016J\u001e\u0010F\u001a\u0004\u0018\u00010\r2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0015H\u0086@\u00a2\u0006\u0002\u0010GJ&\u0010H\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010I\u001a\u00020\u001c2\u0006\u0010J\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010KJ\u001c\u0010.\u001a\u0008\u0012\u0004\u0012\u00020<0\u00152\u0006\u0010\u000c\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u000eR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006M"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/QueueRepository;",
        "",
        "db",
        "Lcom/multitrack/app/player/data/PlayerDb;",
        "queueDao",
        "Lcom/multitrack/app/player/data/QueueDao;",
        "songDao",
        "Lcom/multitrack/app/player/data/SongDao;",
        "(Lcom/multitrack/app/player/data/PlayerDb;Lcom/multitrack/app/player/data/QueueDao;Lcom/multitrack/app/player/data/SongDao;)V",
        "q",
        "activate",
        "Lcom/multitrack/app/player/data/QueueEntity;",
        "queueId",
        "",
        "(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "activeQueueIdOnce",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "anyQueueIdOnce",
        "append",
        "",
        "songIds",
        "",
        "(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "appendToQueueBySongIds",
        "clear",
        "clearOthers",
        "keepId",
        "count",
        "",
        "createFromAlbum",
        "album",
        "",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "createFromArtist",
        "artist",
        "createFromFolder",
        "folderId",
        "name",
        "(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "createFromPlaylist",
        "playlistId",
        "items",
        "(JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "createFromSongs",
        "sourceType",
        "sourceId",
        "songs",
        "(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "createManual",
        "delete",
        "insertAfterCursor",
        "moveItem",
        "from",
        "to",
        "(JIILkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "observeActive",
        "Lkotlinx/coroutines/flow/Flow;",
        "observeQueueEntries",
        "Lcom/multitrack/app/player/data/QueueEntry;",
        "observeQueueSongs",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "observeQueues",
        "queue",
        "removeSong",
        "songId",
        "(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "rename",
        "renameFromPlaylist",
        "reorderItems",
        "orderedItemIds",
        "replaceExternal",
        "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "saveCursor",
        "index",
        "posMs",
        "(JIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "Companion",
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
.field public static final $stable:I = 0x0

.field public static final Companion:Lcom/multitrack/app/player/data/QueueRepository$Companion;

.field public static final MAX_QUEUES:I = 0x14

.field public static final T_ALBUM:Ljava/lang/String; = "album"

.field public static final T_ARTIST:Ljava/lang/String; = "artist"

.field public static final T_EXTERNAL:Ljava/lang/String; = "external"

.field public static final T_FOLDER:Ljava/lang/String; = "folder"

.field public static final T_MANUAL:Ljava/lang/String; = "manual"

.field public static final T_PLAYLIST:Ljava/lang/String; = "playlist"


# instance fields
.field private final db:Lcom/multitrack/app/player/data/PlayerDb;

.field private final q:Lcom/multitrack/app/player/data/QueueDao;

.field private final queueDao:Lcom/multitrack/app/player/data/QueueDao;

.field private final songDao:Lcom/multitrack/app/player/data/SongDao;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/player/data/QueueRepository$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/player/data/QueueRepository;->Companion:Lcom/multitrack/app/player/data/QueueRepository$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/multitrack/app/player/data/PlayerDb;Lcom/multitrack/app/player/data/QueueDao;Lcom/multitrack/app/player/data/SongDao;)V
    .locals 1
    .param p1, "db"    # Lcom/multitrack/app/player/data/PlayerDb;
    .param p2, "queueDao"    # Lcom/multitrack/app/player/data/QueueDao;
    .param p3, "songDao"    # Lcom/multitrack/app/player/data/SongDao;

    const-string v0, "db"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "queueDao"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "songDao"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    .line 13
    iput-object p2, p0, Lcom/multitrack/app/player/data/QueueRepository;->queueDao:Lcom/multitrack/app/player/data/QueueDao;

    .line 14
    iput-object p3, p0, Lcom/multitrack/app/player/data/QueueRepository;->songDao:Lcom/multitrack/app/player/data/SongDao;

    .line 29
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    invoke-virtual {v0}, Lcom/multitrack/app/player/data/PlayerDb;->queueDao()Lcom/multitrack/app/player/data/QueueDao;

    move-result-object v0

    iput-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    .line 11
    return-void
.end method

.method public synthetic constructor <init>(Lcom/multitrack/app/player/data/PlayerDb;Lcom/multitrack/app/player/data/QueueDao;Lcom/multitrack/app/player/data/SongDao;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 11
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    .line 13
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/PlayerDb;->queueDao()Lcom/multitrack/app/player/data/QueueDao;

    move-result-object p2

    .line 11
    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    .line 14
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/PlayerDb;->songDao()Lcom/multitrack/app/player/data/SongDao;

    move-result-object p3

    .line 11
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/multitrack/app/player/data/QueueRepository;-><init>(Lcom/multitrack/app/player/data/PlayerDb;Lcom/multitrack/app/player/data/QueueDao;Lcom/multitrack/app/player/data/SongDao;)V

    .line 221
    return-void
.end method

.method public static final synthetic access$getQ$p(Lcom/multitrack/app/player/data/QueueRepository;)Lcom/multitrack/app/player/data/QueueDao;
    .locals 1
    .param p0, "$this"    # Lcom/multitrack/app/player/data/QueueRepository;

    .line 11
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    return-object v0
.end method

.method public static synthetic createManual$default(Lcom/multitrack/app/player/data/QueueRepository;Ljava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 46
    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-string p1, "\u65b0\u5efa\u961f\u5217"

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/player/data/QueueRepository;->createManual(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final activate(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "queueId"    # J
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$activate$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/multitrack/app/player/data/QueueRepository$activate$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, p3}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 184
    return-object v0
.end method

.method public final activeQueueIdOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;

    iget v1, v0, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p1, v0, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;->label:I

    sub-int/2addr p1, v2

    iput p1, v0, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p1, v0

    .local p1, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p1, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 41
    iget v2, p1, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p1    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p1    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository;
    iget-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    const/4 v4, 0x1

    iput v4, p1, Lcom/multitrack/app/player/data/QueueRepository$activeQueueIdOnce$1;->label:I

    invoke-interface {v3, p1}, Lcom/multitrack/app/player/data/QueueDao;->activeQueue(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    if-ne v2, v1, :cond_1

    return-object v1

    :cond_1
    :goto_1
    check-cast v2, Lcom/multitrack/app/player/data/QueueEntity;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final anyQueueIdOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;

    iget v1, v0, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p1, v0, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;->label:I

    sub-int/2addr p1, v2

    iput p1, v0, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;

    invoke-direct {v0, p0, p1}, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p1, v0

    .local p1, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p1, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 42
    iget v2, p1, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p1    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p1    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository;
    iget-object v3, v2, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    const/4 v4, 0x1

    iput v4, p1, Lcom/multitrack/app/player/data/QueueRepository$anyQueueIdOnce$1;->label:I

    invoke-interface {v3, p1}, Lcom/multitrack/app/player/data/QueueDao;->queuesOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    if-ne v2, v1, :cond_1

    return-object v1

    :cond_1
    :goto_1
    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/multitrack/app/player/data/QueueEntity;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final append(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p1, "queueId"    # J
    .param p3, "songIds"    # Ljava/util/List;
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v7, Lcom/multitrack/app/player/data/QueueRepository$append$2;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/data/QueueRepository$append$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v7, p4}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 84
    return-object v0
.end method

.method public final appendToQueueBySongIds(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .param p1, "queueId"    # J
    .param p3, "songIds"    # Ljava/util/List;
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 220
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/player/data/QueueRepository;->append(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final clear(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "queueId"    # J
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$clear$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/multitrack/app/player/data/QueueRepository$clear$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, p3}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 152
    return-object v0
.end method

.method public final clearOthers(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "keepId"    # J
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/multitrack/app/player/data/QueueRepository$clearOthers$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, p3}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 178
    return-object v0
.end method

.method public final count(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-interface {v0, p1}, Lcom/multitrack/app/player/data/QueueDao;->queueCount(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final createFromAlbum(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;

    iget v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;

    invoke-direct {v0, p0, p2}, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    .local p2, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v7, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->result:Ljava/lang/Object;

    .local v7, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    .line 61
    iget v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->label:I

    packed-switch v0, :pswitch_data_0

    .end local v7    # "$result":Ljava/lang/Object;
    .end local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v7    # "$result":Ljava/lang/Object;
    .restart local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v7

    goto/16 :goto_3

    :pswitch_1
    iget-object p1, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .local p1, "album":Ljava/lang/String;
    iget-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository;

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v0

    move-object v1, v7

    goto :goto_1

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local p1    # "album":Ljava/lang/String;
    :pswitch_2
    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    .line 62
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .restart local p1    # "album":Ljava/lang/String;
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository;->songDao:Lcom/multitrack/app/player/data/SongDao;

    iput-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->L$0:Ljava/lang/Object;

    iput-object p1, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->label:I

    invoke-interface {v1, p1, p2}, Lcom/multitrack/app/player/data/SongDao;->byAlbum(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v8, :cond_1

    .line 61
    return-object v8

    .line 62
    :cond_1
    move-object v9, v0

    .line 61
    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .local v9, "this":Lcom/multitrack/app/player/data/QueueRepository;
    :goto_1
    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 223
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v0, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v2, "destination$iv$iv":Ljava/util/Collection;
    const/4 v3, 0x0

    .line 224
    .local v3, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .end local v0    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 225
    .local v0, "item$iv$iv":Ljava/lang/Object;
    move-object v5, v0

    check-cast v5, Lcom/multitrack/app/player/data/SongEntity;

    .local v5, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v6, 0x0

    .line 62
    .local v6, "$i$a$-map-QueueRepository$createFromAlbum$songs$1":I
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v5

    .end local v5    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v6    # "$i$a$-map-QueueRepository$createFromAlbum$songs$1":I
    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v5

    .line 225
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 226
    .end local v0    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$i$f$mapTo":I
    move-object v5, v2

    check-cast v5, Ljava/util/List;

    .line 223
    nop

    .line 62
    .end local v1    # "$i$f$map":I
    nop

    .line 63
    .local v5, "songs":Ljava/util/List;
    sget-object v0, Lcom/multitrack/app/player/data/MediaScanner;->Companion:Lcom/multitrack/app/player/data/MediaScanner$Companion;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "album:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/MediaScanner$Companion;->folderIdOf(Ljava/lang/String;)J

    move-result-wide v3

    const/4 v0, 0x0

    iput-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->L$0:Ljava/lang/Object;

    iput-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->L$1:Ljava/lang/Object;

    const/4 v0, 0x2

    iput v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromAlbum$1;->label:I

    const-string v2, "album"

    move-object v0, v9

    move-object v1, p1

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/multitrack/app/player/data/QueueRepository;->createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v5    # "songs":Ljava/util/List;
    .end local v9    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local p1    # "album":Ljava/lang/String;
    if-ne p1, v8, :cond_3

    .line 61
    return-object v8

    .line 63
    :cond_3
    :goto_3
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final createFromArtist(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;

    iget v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;

    invoke-direct {v0, p0, p2}, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    .local p2, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v7, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->result:Ljava/lang/Object;

    .local v7, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    .line 66
    iget v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->label:I

    packed-switch v0, :pswitch_data_0

    .end local v7    # "$result":Ljava/lang/Object;
    .end local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v7    # "$result":Ljava/lang/Object;
    .restart local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v7

    goto/16 :goto_3

    :pswitch_1
    iget-object p1, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .local p1, "artist":Ljava/lang/String;
    iget-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository;

    .local v0, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v0

    move-object v1, v7

    goto :goto_1

    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local p1    # "artist":Ljava/lang/String;
    :pswitch_2
    invoke-static {v7}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p0

    .line 67
    .restart local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .restart local p1    # "artist":Ljava/lang/String;
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository;->songDao:Lcom/multitrack/app/player/data/SongDao;

    iput-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->L$0:Ljava/lang/Object;

    iput-object p1, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->label:I

    invoke-interface {v1, p1, p2}, Lcom/multitrack/app/player/data/SongDao;->byArtist(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v8, :cond_1

    .line 66
    return-object v8

    .line 67
    :cond_1
    move-object v9, v0

    .line 66
    .end local v0    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .local v9, "this":Lcom/multitrack/app/player/data/QueueRepository;
    :goto_1
    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 227
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v0, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v2, "destination$iv$iv":Ljava/util/Collection;
    const/4 v3, 0x0

    .line 228
    .local v3, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .end local v0    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 229
    .local v0, "item$iv$iv":Ljava/lang/Object;
    move-object v5, v0

    check-cast v5, Lcom/multitrack/app/player/data/SongEntity;

    .local v5, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v6, 0x0

    .line 67
    .local v6, "$i$a$-map-QueueRepository$createFromArtist$songs$1":I
    invoke-virtual {v5}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v5

    .end local v5    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v6    # "$i$a$-map-QueueRepository$createFromArtist$songs$1":I
    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v5

    .line 229
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 230
    .end local v0    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$i$f$mapTo":I
    move-object v5, v2

    check-cast v5, Ljava/util/List;

    .line 227
    nop

    .line 67
    .end local v1    # "$i$f$map":I
    nop

    .line 68
    .local v5, "songs":Ljava/util/List;
    sget-object v0, Lcom/multitrack/app/player/data/MediaScanner;->Companion:Lcom/multitrack/app/player/data/MediaScanner$Companion;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "artist:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/player/data/MediaScanner$Companion;->folderIdOf(Ljava/lang/String;)J

    move-result-wide v3

    const/4 v0, 0x0

    iput-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->L$0:Ljava/lang/Object;

    iput-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->L$1:Ljava/lang/Object;

    const/4 v0, 0x2

    iput v0, p2, Lcom/multitrack/app/player/data/QueueRepository$createFromArtist$1;->label:I

    const-string v2, "artist"

    move-object v0, v9

    move-object v1, p1

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/multitrack/app/player/data/QueueRepository;->createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v5    # "songs":Ljava/util/List;
    .end local v9    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local p1    # "artist":Ljava/lang/String;
    if-ne p1, v8, :cond_3

    .line 66
    return-object v8

    .line 68
    :cond_3
    :goto_3
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final createFromFolder(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p4

    instance-of v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v10

    .line 71
    iget v3, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->label:I

    const/4 v4, 0x1

    packed-switch v3, :pswitch_data_0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v1

    goto/16 :goto_5

    :pswitch_1
    iget-wide v5, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->J$0:J

    .local v5, "folderId":J
    iget-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .local v3, "name":Ljava/lang/String;
    iget-object v7, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/multitrack/app/player/data/QueueRepository;

    .local v7, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v1

    move-object v11, v3

    move-wide v12, v5

    move-object v14, v7

    goto :goto_1

    .end local v3    # "name":Ljava/lang/String;
    .end local v5    # "folderId":J
    .end local v7    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :pswitch_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v7, p0

    .restart local v7    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    move-wide/from16 v5, p1

    .restart local v5    # "folderId":J
    move-object/from16 v3, p3

    .line 72
    .restart local v3    # "name":Ljava/lang/String;
    iget-object v8, v7, Lcom/multitrack/app/player/data/QueueRepository;->songDao:Lcom/multitrack/app/player/data/SongDao;

    iput-object v7, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->L$1:Ljava/lang/Object;

    iput-wide v5, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->J$0:J

    iput v4, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->label:I

    invoke-interface {v8, v0}, Lcom/multitrack/app/player/data/SongDao;->allOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v10, :cond_1

    .line 71
    return-object v10

    .line 72
    :cond_1
    move-object v11, v3

    move-wide v12, v5

    move-object v14, v7

    .line 71
    .end local v3    # "name":Ljava/lang/String;
    .end local v5    # "folderId":J
    .end local v7    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .local v11, "name":Ljava/lang/String;
    .local v12, "folderId":J
    .local v14, "this":Lcom/multitrack/app/player/data/QueueRepository;
    :goto_1
    move-object v3, v8

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 231
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v6, "destination$iv$iv":Ljava/util/Collection;
    const/4 v7, 0x0

    .line 232
    .local v7, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_2
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v3

    check-cast v9, Lcom/multitrack/app/player/data/SongEntity;

    .local v9, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v15, 0x0

    .line 72
    .local v15, "$i$a$-filter-QueueRepository$createFromFolder$songs$1":I
    invoke-virtual {v9}, Lcom/multitrack/app/player/data/SongEntity;->getFolderId()J

    move-result-wide v16

    cmp-long v16, v16, v12

    if-nez v16, :cond_3

    move v9, v4

    goto :goto_3

    .end local v9    # "it":Lcom/multitrack/app/player/data/SongEntity;
    :cond_3
    const/4 v9, 0x0

    .line 232
    .end local v15    # "$i$a$-filter-QueueRepository$createFromFolder$songs$1":I
    :goto_3
    if-eqz v9, :cond_2

    invoke-interface {v6, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 233
    .end local v3    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$i$f$filterTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 231
    nop

    .end local v5    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 72
    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 234
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v5, "destination$iv$iv":Ljava/util/Collection;
    const/4 v6, 0x0

    .line 235
    .local v6, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 236
    .local v3, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v3

    check-cast v8, Lcom/multitrack/app/player/data/SongEntity;

    .local v8, "it":Lcom/multitrack/app/player/data/SongEntity;
    const/4 v9, 0x0

    .line 72
    .local v9, "$i$a$-map-QueueRepository$createFromFolder$songs$2":I
    invoke-virtual {v8}, Lcom/multitrack/app/player/data/SongEntity;->getId()J

    move-result-wide v8

    .end local v8    # "it":Lcom/multitrack/app/player/data/SongEntity;
    .end local v9    # "$i$a$-map-QueueRepository$createFromFolder$songs$2":I
    invoke-static {v8, v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v8

    .line 236
    invoke-interface {v5, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 237
    .end local v3    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$i$f$mapTo":I
    move-object v8, v5

    check-cast v8, Ljava/util/List;

    .line 234
    nop

    .line 72
    .end local v4    # "$i$f$map":I
    nop

    .line 73
    .local v8, "songs":Ljava/util/List;
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->L$1:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromFolder$1;->label:I

    const-string v5, "folder"

    move-object v3, v14

    move-object v4, v11

    move-wide v6, v12

    move-object v9, v0

    invoke-virtual/range {v3 .. v9}, Lcom/multitrack/app/player/data/QueueRepository;->createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .end local v8    # "songs":Ljava/util/List;
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "folderId":J
    .end local v14    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    if-ne v3, v10, :cond_6

    .line 71
    return-object v10

    .line 73
    :cond_6
    :goto_5
    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final createFromPlaylist(JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p1, "playlistId"    # J
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "items"    # Ljava/util/List;
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 77
    const-string v2, "playlist"

    move-object v0, p0

    move-object v1, p3

    move-wide v3, p1

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/multitrack/app/player/data/QueueRepository;->createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final createFromSongs(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p6

    instance-of v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 51
    iget v4, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->label:I

    packed-switch v4, :pswitch_data_0

    move-object/from16 p6, v1

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 p6, v1

    goto/16 :goto_2

    :pswitch_1
    iget-wide v4, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->J$0:J

    .local v4, "sourceId":J
    iget-object v6, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$3:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    .local v6, "songs":Ljava/util/List;
    iget-object v7, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    .local v7, "sourceType":Ljava/lang/String;
    iget-object v8, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    .local v8, "name":Ljava/lang/String;
    iget-object v9, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/multitrack/app/player/data/QueueRepository;

    .local v9, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v1

    goto :goto_1

    .end local v4    # "sourceId":J
    .end local v6    # "songs":Ljava/util/List;
    .end local v7    # "sourceType":Ljava/lang/String;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :pswitch_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v9, p0

    .restart local v9    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    move-object/from16 v7, p2

    .restart local v7    # "sourceType":Ljava/lang/String;
    move-object/from16 v8, p1

    .restart local v8    # "name":Ljava/lang/String;
    move-wide/from16 v4, p3

    .restart local v4    # "sourceId":J
    move-object/from16 v6, p5

    .line 52
    .restart local v6    # "songs":Ljava/util/List;
    iget-object v10, v9, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    iput-object v9, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$1:Ljava/lang/Object;

    iput-object v7, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$2:Ljava/lang/Object;

    iput-object v6, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$3:Ljava/lang/Object;

    iput-wide v4, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->J$0:J

    const/4 v11, 0x1

    iput v11, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->label:I

    invoke-interface {v10, v0}, Lcom/multitrack/app/player/data/QueueDao;->queueCount(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v3, :cond_1

    .line 51
    return-object v3

    .line 52
    :cond_1
    :goto_1
    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    const/16 v11, 0x14

    const/4 v15, 0x0

    if-lt v10, v11, :cond_2

    return-object v15

    .line 53
    :cond_2
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_3

    return-object v15

    .line 54
    :cond_3
    iget-object v10, v9, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v10, Landroidx/room/RoomDatabase;

    new-instance v19, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;

    const/16 v18, 0x0

    move-object/from16 v11, v19

    move-object v12, v9

    move-object v13, v8

    move-object v14, v7

    move-object/from16 p6, v1

    move-object v1, v15

    .end local v1    # "$result":Ljava/lang/Object;
    .local p6, "$result":Ljava/lang/Object;
    move-wide v15, v4

    move-object/from16 v17, v6

    invoke-direct/range {v11 .. v18}, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v11, v19

    check-cast v11, Lkotlin/jvm/functions/Function1;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$0:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$1:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$2:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->L$3:Ljava/lang/Object;

    const/4 v1, 0x2

    iput v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createFromSongs$1;->label:I

    invoke-static {v10, v11, v0}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v4    # "sourceId":J
    .end local v6    # "songs":Ljava/util/List;
    .end local v7    # "sourceType":Ljava/lang/String;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    if-ne v1, v3, :cond_4

    .line 51
    return-object v3

    .line 54
    :cond_4
    :goto_2
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final createManual(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 46
    iget v4, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->label:I

    packed-switch v4, :pswitch_data_0

    move-object/from16 p2, v1

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 p2, v1

    goto :goto_2

    :pswitch_1
    iget-object v4, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    .local v4, "name":Ljava/lang/String;
    iget-object v5, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/QueueRepository;

    .local v5, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v1

    goto :goto_1

    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :pswitch_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v5, p0

    .restart local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    move-object/from16 v4, p1

    .line 47
    .restart local v4    # "name":Ljava/lang/String;
    iget-object v6, v5, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    iput-object v5, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->L$0:Ljava/lang/Object;

    iput-object v4, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->L$1:Ljava/lang/Object;

    const/4 v7, 0x1

    iput v7, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->label:I

    invoke-interface {v6, v0}, Lcom/multitrack/app/player/data/QueueDao;->queueCount(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_1

    .line 46
    return-object v3

    .line 47
    :cond_1
    :goto_1
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/16 v7, 0x14

    const/4 v10, 0x0

    if-lt v6, v7, :cond_2

    move-object/from16 p2, v1

    goto :goto_3

    :cond_2
    iget-object v5, v5, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    .line 48
    .end local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    new-instance v6, Lcom/multitrack/app/player/data/QueueEntity;

    move-object v7, v6

    const/16 v22, 0x3f1

    const/16 v23, 0x0

    const-wide/16 v8, 0x0

    const-string v11, "manual"

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    move-object/from16 p2, v1

    move-object v1, v10

    .end local v1    # "$result":Ljava/lang/Object;
    .local p2, "$result":Ljava/lang/Object;
    move-object v10, v4

    invoke-direct/range {v7 .. v23}, Lcom/multitrack/app/player/data/QueueEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 47
    .end local v4    # "name":Ljava/lang/String;
    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->L$0:Ljava/lang/Object;

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->L$1:Ljava/lang/Object;

    const/4 v1, 0x2

    iput v1, v0, Lcom/multitrack/app/player/data/QueueRepository$createManual$1;->label:I

    invoke-interface {v5, v6, v0}, Lcom/multitrack/app/player/data/QueueDao;->insertQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_3

    .line 46
    return-object v3

    :cond_3
    :goto_2
    move-object v10, v1

    check-cast v10, Ljava/lang/Long;

    .line 49
    :goto_3
    return-object v10

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final delete(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "queueId"    # J
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$delete$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/multitrack/app/player/data/QueueRepository$delete$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, p3}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 171
    return-object v0
.end method

.method public final insertAfterCursor(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p1, "queueId"    # J
    .param p3, "songIds"    # Ljava/util/List;
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v7, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/data/QueueRepository$insertAfterCursor$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v7, p4}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 95
    return-object v0
.end method

.method public final moveItem(JIILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .param p1, "queueId"    # J
    .param p3, "from"    # I
    .param p4, "to"    # I
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JII",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v8, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;

    const/4 v7, 0x0

    move-object v1, v8

    move-object v2, p0

    move-wide v3, p1

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/player/data/QueueRepository$moveItem$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JIILkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v8, p5}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 123
    return-object v0
.end method

.method public final observeActive()Lkotlinx/coroutines/flow/Flow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-interface {v0}, Lcom/multitrack/app/player/data/QueueDao;->observeActive()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    return-object v0
.end method

.method public final observeQueueEntries(J)Lkotlinx/coroutines/flow/Flow;
    .locals 1
    .param p1, "queueId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntry;",
            ">;>;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-interface {v0, p1, p2}, Lcom/multitrack/app/player/data/QueueDao;->observeEntries(J)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    return-object v0
.end method

.method public final observeQueueSongs(J)Lkotlinx/coroutines/flow/Flow;
    .locals 1
    .param p1, "queueId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-interface {v0, p1, p2}, Lcom/multitrack/app/player/data/QueueDao;->observeSongs(J)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    return-object v0
.end method

.method public final observeQueues()Lkotlinx/coroutines/flow/Flow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;>;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-interface {v0}, Lcom/multitrack/app/player/data/QueueDao;->observeQueues()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    return-object v0
.end method

.method public final queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p1, "queueId"    # J
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/data/QueueEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-interface {v0, p1, p2, p3}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final removeSong(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .param p1, "queueId"    # J
    .param p3, "songId"    # J
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v8, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;

    const/4 v7, 0x0

    move-object v1, v8

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/player/data/QueueRepository$removeSong$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JJLkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v8, p5}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 113
    return-object v0
.end method

.method public final rename(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p4

    instance-of v1, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/multitrack/app/player/data/QueueRepository$rename$1;

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$rename$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/multitrack/app/player/data/QueueRepository$rename$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 154
    iget v4, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->label:I

    packed-switch v4, :pswitch_data_0

    move-object/from16 p4, v1

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    const/4 v3, 0x0

    .local v3, "$i$a$-let-QueueRepository$rename$2":I
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 p4, v1

    goto :goto_2

    .end local v3    # "$i$a$-let-QueueRepository$rename$2":I
    :pswitch_1
    iget-object v4, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    .local v4, "name":Ljava/lang/String;
    iget-object v5, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/multitrack/app/player/data/QueueRepository;

    .local v5, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v1

    goto :goto_1

    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :pswitch_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v5, p0

    .restart local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    move-wide/from16 v6, p1

    .local v6, "queueId":J
    move-object/from16 v4, p3

    .line 155
    .restart local v4    # "name":Ljava/lang/String;
    iget-object v8, v5, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    iput-object v5, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->L$0:Ljava/lang/Object;

    iput-object v4, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->L$1:Ljava/lang/Object;

    const/4 v9, 0x1

    iput v9, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->label:I

    invoke-interface {v8, v6, v7, v0}, Lcom/multitrack/app/player/data/QueueDao;->queue(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    .end local v6    # "queueId":J
    if-ne v6, v3, :cond_1

    .line 154
    return-object v3

    .line 155
    :cond_1
    :goto_1
    move-object v7, v6

    check-cast v7, Lcom/multitrack/app/player/data/QueueEntity;

    if-eqz v7, :cond_3

    .line 238
    .local v7, "it":Lcom/multitrack/app/player/data/QueueEntity;
    const/4 v6, 0x0

    .line 155
    .local v6, "$i$a$-let-QueueRepository$rename$2":I
    iget-object v10, v5, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    const/16 v22, 0x1fd

    const/16 v23, 0x0

    const-wide/16 v8, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 p4, v1

    move-object v1, v10

    .end local v1    # "$result":Ljava/lang/Object;
    .local p4, "$result":Ljava/lang/Object;
    move-object v10, v4

    invoke-static/range {v7 .. v23}, Lcom/multitrack/app/player/data/QueueEntity;->copy$default(Lcom/multitrack/app/player/data/QueueEntity;JLjava/lang/String;Ljava/lang/String;JIJIIZJILjava/lang/Object;)Lcom/multitrack/app/player/data/QueueEntity;

    move-result-object v8

    const/4 v9, 0x0

    iput-object v9, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->L$0:Ljava/lang/Object;

    iput-object v9, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->L$1:Ljava/lang/Object;

    const/4 v9, 0x2

    iput v9, v0, Lcom/multitrack/app/player/data/QueueRepository$rename$1;->label:I

    invoke-interface {v1, v8, v0}, Lcom/multitrack/app/player/data/QueueDao;->updateQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local v7    # "it":Lcom/multitrack/app/player/data/QueueEntity;
    if-ne v1, v3, :cond_2

    .line 154
    return-object v3

    .line 155
    :cond_2
    move v3, v6

    .end local v6    # "$i$a$-let-QueueRepository$rename$2":I
    .restart local v3    # "$i$a$-let-QueueRepository$rename$2":I
    :goto_2
    nop

    .end local v3    # "$i$a$-let-QueueRepository$rename$2":I
    goto :goto_3

    .end local p4    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local v4    # "name":Ljava/lang/String;
    .restart local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :cond_3
    move-object/from16 p4, v1

    .line 156
    .end local v1    # "$result":Ljava/lang/Object;
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .restart local p4    # "$result":Ljava/lang/Object;
    :goto_3
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final renameFromPlaylist(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p4

    instance-of v1, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;

    iget v2, v1, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 162
    iget v4, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->label:I

    const/4 v5, 0x1

    packed-switch v4, :pswitch_data_0

    move-object/from16 v16, v0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    const/4 v4, 0x0

    .local v4, "$i$f$forEach":I
    const/4 v5, 0x0

    .local v5, "$i$a$-forEach-QueueRepository$renameFromPlaylist$3":I
    iget-object v6, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/util/Iterator;

    iget-object v7, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    .local v7, "name":Ljava/lang/String;
    iget-object v8, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/multitrack/app/player/data/QueueRepository;

    .local v8, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v8

    goto/16 :goto_5

    .end local v4    # "$i$f$forEach":I
    .end local v5    # "$i$a$-forEach-QueueRepository$renameFromPlaylist$3":I
    .end local v7    # "name":Ljava/lang/String;
    .end local v8    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :pswitch_1
    iget-wide v6, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->J$0:J

    .local v6, "playlistId":J
    iget-object v4, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    .local v4, "name":Ljava/lang/String;
    iget-object v8, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/multitrack/app/player/data/QueueRepository;

    .restart local v8    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v1

    goto :goto_1

    .end local v4    # "name":Ljava/lang/String;
    .end local v6    # "playlistId":J
    .end local v8    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :pswitch_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v8, p0

    .restart local v8    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    move-wide/from16 v6, p1

    .restart local v6    # "playlistId":J
    move-object/from16 v4, p3

    .line 163
    .restart local v4    # "name":Ljava/lang/String;
    iget-object v9, v8, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    iput-object v8, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$0:Ljava/lang/Object;

    iput-object v4, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$1:Ljava/lang/Object;

    iput-wide v6, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->J$0:J

    iput v5, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->label:I

    invoke-interface {v9, v0}, Lcom/multitrack/app/player/data/QueueDao;->queuesOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_1

    .line 162
    return-object v3

    :cond_1
    :goto_1
    check-cast v9, Ljava/lang/Iterable;

    .line 164
    .local v9, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 239
    .local v10, "$i$f$filter":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .local v9, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v11, "destination$iv$iv":Ljava/util/Collection;
    const/4 v12, 0x0

    .line 240
    .local v12, "$i$f$filterTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v9    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v9

    check-cast v14, Lcom/multitrack/app/player/data/QueueEntity;

    .local v14, "it":Lcom/multitrack/app/player/data/QueueEntity;
    const/4 v15, 0x0

    .line 164
    .local v15, "$i$a$-filter-QueueRepository$renameFromPlaylist$2":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceType()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v16, v0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .local v16, "$continuation":Lkotlin/coroutines/Continuation;
    const-string v0, "playlist"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v14}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceId()J

    move-result-wide v17

    cmp-long v0, v17, v6

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_3

    .end local v14    # "it":Lcom/multitrack/app/player/data/QueueEntity;
    :cond_2
    const/4 v0, 0x0

    .line 240
    .end local v15    # "$i$a$-filter-QueueRepository$renameFromPlaylist$2":I
    :goto_3
    if-eqz v0, :cond_3

    invoke-interface {v11, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_3
    move-object/from16 v0, v16

    const/4 v5, 0x1

    goto :goto_2

    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    :cond_4
    move-object/from16 v16, v0

    .line 241
    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v6    # "playlistId":J
    .restart local v16    # "$continuation":Lkotlin/coroutines/Continuation;
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$i$f$filterTo":I
    move-object v0, v11

    check-cast v0, Ljava/util/List;

    .line 239
    nop

    .end local v10    # "$i$f$filter":I
    check-cast v0, Ljava/lang/Iterable;

    .line 165
    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 242
    .local v5, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v10, v8

    move-object/from16 v0, v16

    move/from16 v27, v5

    move-object v5, v4

    move/from16 v4, v27

    .end local v8    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local v16    # "$continuation":Lkotlin/coroutines/Continuation;
    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    .local v4, "$i$f$forEach":I
    .local v5, "name":Ljava/lang/String;
    .local v10, "this":Lcom/multitrack/app/player/data/QueueRepository;
    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object/from16 v24, v7

    check-cast v24, Lcom/multitrack/app/player/data/QueueEntity;

    .end local v7    # "element$iv":Ljava/lang/Object;
    .local v24, "it":Lcom/multitrack/app/player/data/QueueEntity;
    move-object/from16 v7, v24

    const/16 v25, 0x0

    .line 165
    .local v25, "$i$a$-forEach-QueueRepository$renameFromPlaylist$3":I
    iget-object v15, v10, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    const/16 v22, 0x1fd

    const/16 v23, 0x0

    const-wide/16 v8, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v26, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 p1, v1

    move-object v1, v10

    .end local v10    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .local v1, "this":Lcom/multitrack/app/player/data/QueueRepository;
    .local p1, "$result":Ljava/lang/Object;
    move-object v10, v5

    invoke-static/range {v7 .. v23}, Lcom/multitrack/app/player/data/QueueEntity;->copy$default(Lcom/multitrack/app/player/data/QueueEntity;JLjava/lang/String;Ljava/lang/String;JIJIIZJILjava/lang/Object;)Lcom/multitrack/app/player/data/QueueEntity;

    move-result-object v7

    iput-object v1, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$0:Ljava/lang/Object;

    iput-object v5, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$1:Ljava/lang/Object;

    iput-object v6, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->L$2:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, v0, Lcom/multitrack/app/player/data/QueueRepository$renameFromPlaylist$1;->label:I

    move-object/from16 v8, v26

    invoke-interface {v8, v7, v0}, Lcom/multitrack/app/player/data/QueueDao;->updateQueue(Lcom/multitrack/app/player/data/QueueEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    .end local v24    # "it":Lcom/multitrack/app/player/data/QueueEntity;
    if-ne v7, v3, :cond_5

    .line 162
    return-object v3

    .line 165
    :cond_5
    move-object v10, v1

    move-object v7, v5

    move/from16 v5, v25

    move-object/from16 v1, p1

    .end local v25    # "$i$a$-forEach-QueueRepository$renameFromPlaylist$3":I
    .end local p1    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    .local v5, "$i$a$-forEach-QueueRepository$renameFromPlaylist$3":I
    .local v7, "name":Ljava/lang/String;
    .restart local v10    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    :goto_5
    nop

    .line 242
    .end local v5    # "$i$a$-forEach-QueueRepository$renameFromPlaylist$3":I
    move-object v5, v7

    goto :goto_4

    .line 243
    .end local v7    # "name":Ljava/lang/String;
    .local v5, "name":Ljava/lang/String;
    :cond_6
    nop

    .line 166
    .end local v4    # "$i$f$forEach":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final reorderItems(JLjava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p1, "queueId"    # J
    .param p3, "orderedItemIds"    # Ljava/util/List;
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v0, Landroidx/room/RoomDatabase;

    new-instance v7, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/player/data/QueueRepository$reorderItems$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v7, p4}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 148
    return-object v0
.end method

.method public final replaceExternal(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;

    iget v1, v0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;

    invoke-direct {v0, p0, p2}, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    .local p2, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 190
    iget v2, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->label:I

    const/4 v3, 0x0

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    iget-object p1, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/multitrack/app/player/data/QueueEntity;

    .local p1, "existing":Lcom/multitrack/app/player/data/QueueEntity;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local p1    # "existing":Lcom/multitrack/app/player/data/QueueEntity;
    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_3

    :pswitch_2
    iget-object p1, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    .local p1, "songIds":Ljava/util/List;
    iget-object v2, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/multitrack/app/player/data/QueueRepository;

    .local v2, "this":Lcom/multitrack/app/player/data/QueueRepository;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v0

    goto :goto_1

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local p1    # "songIds":Ljava/util/List;
    :pswitch_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .line 191
    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .restart local p1    # "songIds":Ljava/util/List;
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    .line 192
    :cond_1
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    iput-object v2, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$0:Ljava/lang/Object;

    iput-object p1, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$1:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->label:I

    invoke-interface {v4, p2}, Lcom/multitrack/app/player/data/QueueDao;->queuesOnce(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_2

    .line 190
    return-object v1

    :cond_2
    :goto_1
    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 244
    .local v5, "$i$f$firstOrNull":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .end local v4    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v7, v4

    check-cast v7, Lcom/multitrack/app/player/data/QueueEntity;

    .local v7, "it":Lcom/multitrack/app/player/data/QueueEntity;
    const/4 v8, 0x0

    .line 192
    .local v8, "$i$a$-firstOrNull-QueueRepository$replaceExternal$existing$1":I
    invoke-virtual {v7}, Lcom/multitrack/app/player/data/QueueEntity;->getSourceType()Ljava/lang/String;

    move-result-object v9

    const-string v10, "external"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .line 244
    .end local v7    # "it":Lcom/multitrack/app/player/data/QueueEntity;
    .end local v8    # "$i$a$-firstOrNull-QueueRepository$replaceExternal$existing$1":I
    if-eqz v7, :cond_3

    goto :goto_2

    .line 245
    .end local v4    # "element$iv":Ljava/lang/Object;
    :cond_4
    move-object v4, v3

    .line 192
    .end local v5    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v4, Lcom/multitrack/app/player/data/QueueEntity;

    .line 193
    .local v4, "existing":Lcom/multitrack/app/player/data/QueueEntity;
    if-nez v4, :cond_6

    .line 195
    .end local v4    # "existing":Lcom/multitrack/app/player/data/QueueEntity;
    iget-object v4, v2, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v4, Landroidx/room/RoomDatabase;

    new-instance v5, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$2;

    invoke-direct {v5, v2, p1, v3}, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$2;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function1;

    iput-object v3, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$0:Ljava/lang/Object;

    iput-object v3, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$1:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->label:I

    invoke-static {v4, v5, p2}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local p1    # "songIds":Ljava/util/List;
    if-ne p1, v1, :cond_5

    .line 190
    return-object v1

    .line 201
    :cond_5
    :goto_3
    return-object p1

    .restart local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .restart local v4    # "existing":Lcom/multitrack/app/player/data/QueueEntity;
    .restart local p1    # "songIds":Ljava/util/List;
    :cond_6
    iget-object v5, v2, Lcom/multitrack/app/player/data/QueueRepository;->db:Lcom/multitrack/app/player/data/PlayerDb;

    check-cast v5, Landroidx/room/RoomDatabase;

    new-instance v6, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;

    invoke-direct {v6, v2, v4, p1, v3}, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$3;-><init>(Lcom/multitrack/app/player/data/QueueRepository;Lcom/multitrack/app/player/data/QueueEntity;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function1;

    iput-object v4, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$0:Ljava/lang/Object;

    iput-object v3, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->L$1:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, p2, Lcom/multitrack/app/player/data/QueueRepository$replaceExternal$1;->label:I

    invoke-static {v5, v6, p2}, Landroidx/room/RoomDatabaseKt;->withTransaction(Landroidx/room/RoomDatabase;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/multitrack/app/player/data/QueueRepository;
    .end local p1    # "songIds":Ljava/util/List;
    if-ne p1, v1, :cond_7

    .line 190
    return-object v1

    .line 201
    :cond_7
    move-object p1, v4

    .line 213
    .end local v4    # "existing":Lcom/multitrack/app/player/data/QueueEntity;
    .local p1, "existing":Lcom/multitrack/app/player/data/QueueEntity;
    :goto_4
    invoke-virtual {p1}, Lcom/multitrack/app/player/data/QueueEntity;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final saveCursor(JIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .param p1, "queueId"    # J
    .param p3, "index"    # I
    .param p4, "posMs"    # J
    .param p6, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JIJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-wide v1, p1

    move v3, p3

    move-wide v4, p4

    move-object v8, p6

    invoke-interface/range {v0 .. v8}, Lcom/multitrack/app/player/data/QueueDao;->saveCursor(JIJJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 218
    return-object v0
.end method

.method public final songs(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p1, "queueId"    # J
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueRepository;->q:Lcom/multitrack/app/player/data/QueueDao;

    invoke-interface {v0, p1, p2, p3}, Lcom/multitrack/app/player/data/QueueDao;->songs(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
