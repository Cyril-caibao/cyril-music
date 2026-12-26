.class public final Lcom/multitrack/app/audio/AudioBufferStore;
.super Ljava/lang/Object;
.source "AudioBufferStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u001cB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0008\u001a\u00020\tJ\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\rJ\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u0010\u001a\u00020\u0005J\u000e\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0010\u001a\u00020\u0005J\u0016\u0010\u0013\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u000bJ\u000e\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0005J\u000e\u0010\u0016\u001a\u00020\u00122\u0006\u0010\u0010\u001a\u00020\u0005J\u000e\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u0005J\u000e\u0010\u0018\u001a\u00020\u00122\u0006\u0010\u0010\u001a\u00020\u0005J\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u001b0\u001aR*\u0010\u0003\u001a\u001e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004j\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0006`\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AudioBufferStore;",
        "",
        "()V",
        "map",
        "Ljava/util/HashMap;",
        "",
        "Lcom/multitrack/app/audio/AudioBufferStore$Entry;",
        "Lkotlin/collections/HashMap;",
        "clear",
        "",
        "createSilence",
        "Lcom/multitrack/app/audio/PcmBuffer;",
        "frames",
        "",
        "sampleRate",
        "get",
        "id",
        "has",
        "",
        "put",
        "buf",
        "refCount",
        "release",
        "remove",
        "retain",
        "stats",
        "Lkotlin/Pair;",
        "",
        "Entry",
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

.field public static final INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

.field private static final map:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/multitrack/app/audio/AudioBufferStore$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-direct {v0}, Lcom/multitrack/app/audio/AudioBufferStore;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/AudioBufferStore;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic createSilence$default(Lcom/multitrack/app/audio/AudioBufferStore;IIILjava/lang/Object;)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 0

    .line 82
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const p2, 0xac44

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/audio/AudioBufferStore;->createSilence(II)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized clear()V
    .locals 1

    monitor-enter p0

    .line 87
    :try_start_0
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    monitor-exit p0

    return-void

    .line 86
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final createSilence(II)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 10
    .param p1, "frames"    # I
    .param p2, "sampleRate"    # I

    .line 83
    new-instance v9, Lcom/multitrack/app/audio/PcmBuffer;

    new-array v3, p1, [F

    new-array v4, p1, [F

    const/16 v7, 0x20

    const/4 v8, 0x0

    const/4 v2, 0x2

    const/4 v6, 0x0

    move-object v0, v9

    move v1, p2

    move v5, p1

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v9
.end method

.method public final declared-synchronized get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->getBuf()Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return-object v0

    .line 34
    .end local p1    # "id":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized has(Ljava/lang/String;)Z
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 37
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    .end local p1    # "id":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "buf"    # Lcom/multitrack/app/audio/PcmBuffer;

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "buf"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/cyril/app/CyrFfmpeg;->onBufferPut(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    .line 30
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    check-cast v0, Ljava/util/Map;

    new-instance v1, Lcom/multitrack/app/audio/AudioBufferStore$Entry;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, p2, v4, v2, v3}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;-><init>(Lcom/multitrack/app/audio/PcmBuffer;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    monitor-exit p0

    return-void

    .line 29
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    .end local p1    # "id":Ljava/lang/String;
    .end local p2    # "buf":Lcom/multitrack/app/audio/PcmBuffer;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized refCount(Ljava/lang/String;)I
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->getRefs()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 60
    .end local p1    # "id":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized release(Ljava/lang/String;)Z
    .locals 3
    .param p1, "id"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 51
    .local v0, "e":Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->getRefs()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->setRefs(I)V

    .line 52
    invoke-virtual {v0}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->getRefs()I

    move-result v2

    if-gtz v2, :cond_1

    .line 53
    sget-object v1, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    monitor-exit p0

    const/4 v1, 0x1

    return v1

    .line 56
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    :cond_1
    monitor-exit p0

    return v1

    .line 49
    .end local v0    # "e":Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    .end local p1    # "id":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized remove(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    monitor-exit p0

    return-void

    .line 69
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    .end local p1    # "id":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized retain(Ljava/lang/String;)Z
    .locals 3
    .param p1, "id"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 43
    .local v0, "e":Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->getRefs()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->setRefs(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    monitor-exit p0

    return v2

    .line 41
    .end local v0    # "e":Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    .end local p1    # "id":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized stats()Lkotlin/Pair;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 76
    const-wide/16 v0, 0x0

    .line 77
    .local v0, "frames":J
    :try_start_0
    sget-object v2, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/multitrack/app/audio/AudioBufferStore$Entry;

    .local v3, "e":Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    invoke-virtual {v3}, Lcom/multitrack/app/audio/AudioBufferStore$Entry;->getBuf()Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v0, v4

    .end local v3    # "e":Lcom/multitrack/app/audio/AudioBufferStore$Entry;
    goto :goto_0

    .line 78
    .end local p0    # "this":Lcom/multitrack/app/audio/AudioBufferStore;
    :cond_0
    sget-object v2, Lcom/multitrack/app/audio/AudioBufferStore;->map:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v2

    .line 75
    .end local v0    # "frames":J
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
