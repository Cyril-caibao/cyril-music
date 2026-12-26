.class public final Lcom/multitrack/app/audio/Recorder;
.super Ljava/lang/Object;
.source "Recorder.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/Recorder$RecordResult;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0014\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\u0014B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0010\u001a\u00020\nJ\u000e\u0010\u0011\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\rJ\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013R\u001e\u0010\u0003\u001a\u0012\u0012\u0004\u0012\u00020\u00050\u0004j\u0008\u0012\u0004\u0012\u00020\u0005`\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u000b\u001a\u0012\u0012\u0004\u0012\u00020\u00050\u0004j\u0008\u0012\u0004\u0012\u00020\u0005`\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/multitrack/app/audio/Recorder;",
        "",
        "()V",
        "leftChunks",
        "Ljava/util/ArrayList;",
        "",
        "Lkotlin/collections/ArrayList;",
        "record",
        "Landroid/media/AudioRecord;",
        "recording",
        "",
        "rightChunks",
        "startFrame",
        "",
        "thread",
        "Ljava/lang/Thread;",
        "isRecording",
        "start",
        "stop",
        "Lcom/multitrack/app/audio/Recorder$RecordResult;",
        "RecordResult",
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
.field private final leftChunks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[F>;"
        }
    .end annotation
.end field

.field private volatile record:Landroid/media/AudioRecord;

.field private volatile recording:Z

.field private final rightChunks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[F>;"
        }
    .end annotation
.end field

.field private startFrame:I

.field private volatile thread:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$uv2UBC4bl_u5-P_5j2QNl1plBbI(Lcom/multitrack/app/audio/Recorder;Landroid/media/AudioRecord;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/multitrack/app/audio/Recorder;->start$lambda$2(Lcom/multitrack/app/audio/Recorder;Landroid/media/AudioRecord;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/Recorder;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/multitrack/app/audio/Recorder;->leftChunks:Ljava/util/ArrayList;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/multitrack/app/audio/Recorder;->rightChunks:Ljava/util/ArrayList;

    .line 12
    return-void
.end method

.method private static final start$lambda$2(Lcom/multitrack/app/audio/Recorder;Landroid/media/AudioRecord;)V
    .locals 7
    .param p0, "this$0"    # Lcom/multitrack/app/audio/Recorder;
    .param p1, "$ar"    # Landroid/media/AudioRecord;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$ar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    const/16 v0, 0x400

    new-array v0, v0, [S

    .line 54
    .local v0, "buf":[S
    :cond_0
    :goto_0
    iget-boolean v1, p0, Lcom/multitrack/app/audio/Recorder;->recording:Z

    if-eqz v1, :cond_2

    .line 55
    const/4 v1, 0x0

    array-length v2, v0

    invoke-virtual {p1, v0, v1, v2}, Landroid/media/AudioRecord;->read([SII)I

    move-result v1

    .line 56
    .local v1, "n":I
    if-lez v1, :cond_0

    .line 57
    new-array v2, v1, [F

    .line 58
    .local v2, "l":[F
    new-array v3, v1, [F

    .line 59
    .local v3, "r":[F
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-ge v4, v1, :cond_1

    .line 60
    aget-short v5, v0, v4

    int-to-float v5, v5

    const/high16 v6, 0x47000000    # 32768.0f

    div-float/2addr v5, v6

    .line 61
    .local v5, "v":F
    aput v5, v2, v4

    aput v5, v3, v4

    .line 59
    .end local v5    # "v":F
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 63
    .end local v4    # "i":I
    :cond_1
    iget-object v4, p0, Lcom/multitrack/app/audio/Recorder;->leftChunks:Ljava/util/ArrayList;

    monitor-enter v4

    const/4 v5, 0x0

    .line 64
    .local v5, "$i$a$-synchronized-Recorder$start$t$1$1":I
    :try_start_0
    iget-object v6, p0, Lcom/multitrack/app/audio/Recorder;->leftChunks:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, p0, Lcom/multitrack/app/audio/Recorder;->rightChunks:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    .end local v5    # "$i$a$-synchronized-Recorder$start$t$1$1":I
    monitor-exit v4

    goto :goto_0

    :catchall_0
    move-exception v5

    monitor-exit v4

    throw v5

    .line 67
    .end local v1    # "n":I
    .end local v2    # "l":[F
    .end local v3    # "r":[F
    :cond_2
    return-void
.end method


# virtual methods
.method public final isRecording()Z
    .locals 1

    .line 21
    iget-boolean v0, p0, Lcom/multitrack/app/audio/Recorder;->recording:Z

    return v0
.end method

.method public final start(I)Z
    .locals 9
    .param p1, "startFrame"    # I

    .line 24
    iget-boolean v0, p0, Lcom/multitrack/app/audio/Recorder;->recording:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 25
    :cond_0
    iget-object v0, p0, Lcom/multitrack/app/audio/Recorder;->leftChunks:Ljava/util/ArrayList;

    monitor-enter v0

    const/4 v2, 0x0

    .line 26
    .local v2, "$i$a$-synchronized-Recorder$start$1":I
    :try_start_0
    iget-object v3, p0, Lcom/multitrack/app/audio/Recorder;->leftChunks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 27
    iget-object v3, p0, Lcom/multitrack/app/audio/Recorder;->rightChunks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 28
    nop

    .end local v2    # "$i$a$-synchronized-Recorder$start$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    monitor-exit v0

    .line 29
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/multitrack/app/audio/Recorder;->startFrame:I

    .line 32
    nop

    .line 33
    nop

    .line 34
    nop

    .line 31
    const v0, 0xac44

    const/16 v2, 0x10

    const/4 v3, 0x2

    invoke-static {v0, v2, v3}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    .line 37
    .local v0, "minBuf":I
    new-instance v8, Landroid/media/AudioRecord;

    .line 38
    nop

    .line 39
    nop

    .line 40
    nop

    .line 41
    nop

    .line 42
    const/16 v2, 0x1000

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 37
    const/4 v3, 0x1

    const v4, 0xac44

    const/16 v5, 0x10

    const/4 v6, 0x2

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    .line 44
    .local v2, "ar":Landroid/media/AudioRecord;
    invoke-virtual {v2}, Landroid/media/AudioRecord;->getState()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    .line 45
    invoke-virtual {v2}, Landroid/media/AudioRecord;->release()V

    .line 46
    return v1

    .line 48
    :cond_1
    iput-object v2, p0, Lcom/multitrack/app/audio/Recorder;->record:Landroid/media/AudioRecord;

    .line 49
    iput-boolean v4, p0, Lcom/multitrack/app/audio/Recorder;->recording:Z

    .line 50
    invoke-virtual {v2}, Landroid/media/AudioRecord;->startRecording()V

    .line 52
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/multitrack/app/audio/Recorder$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v2}, Lcom/multitrack/app/audio/Recorder$$ExternalSyntheticLambda0;-><init>(Lcom/multitrack/app/audio/Recorder;Landroid/media/AudioRecord;)V

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 68
    .local v1, "t":Ljava/lang/Thread;
    invoke-virtual {v1, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 69
    iput-object v1, p0, Lcom/multitrack/app/audio/Recorder;->thread:Ljava/lang/Thread;

    .line 70
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 71
    return v4

    .line 25
    .end local v0    # "minBuf":I
    .end local v1    # "t":Ljava/lang/Thread;
    .end local v2    # "ar":Landroid/media/AudioRecord;
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final stop()Lcom/multitrack/app/audio/Recorder$RecordResult;
    .locals 22

    .line 76
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/multitrack/app/audio/Recorder;->recording:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iget-object v0, v1, Lcom/multitrack/app/audio/Recorder;->record:Landroid/media/AudioRecord;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 77
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/multitrack/app/audio/Recorder;->recording:Z

    .line 78
    iget-object v3, v1, Lcom/multitrack/app/audio/Recorder;->record:Landroid/media/AudioRecord;

    .line 79
    .local v3, "ar":Landroid/media/AudioRecord;
    nop

    .line 80
    if-eqz v3, :cond_1

    :try_start_0
    invoke-virtual {v3}, Landroid/media/AudioRecord;->stop()V

    goto :goto_0

    .line 82
    :catch_0
    move-exception v0

    goto :goto_1

    .line 81
    :cond_1
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/media/AudioRecord;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 85
    :cond_2
    :goto_1
    iput-object v2, v1, Lcom/multitrack/app/audio/Recorder;->record:Landroid/media/AudioRecord;

    .line 86
    iput-object v2, v1, Lcom/multitrack/app/audio/Recorder;->thread:Ljava/lang/Thread;

    .line 88
    iget-object v2, v1, Lcom/multitrack/app/audio/Recorder;->leftChunks:Ljava/util/ArrayList;

    monitor-enter v2

    const/4 v0, 0x0

    .line 89
    .local v0, "$i$a$-synchronized-Recorder$stop$1":I
    :try_start_1
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v1, Lcom/multitrack/app/audio/Recorder;->leftChunks:Ljava/util/ArrayList;

    check-cast v5, Ljava/util/Collection;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, v1, Lcom/multitrack/app/audio/Recorder;->rightChunks:Ljava/util/ArrayList;

    check-cast v6, Ljava/util/Collection;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    .end local v0    # "$i$a$-synchronized-Recorder$stop$1":I
    monitor-exit v2

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .local v0, "lList":Ljava/util/ArrayList;
    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 91
    .local v2, "rList":Ljava/util/ArrayList;
    const/4 v4, 0x0

    .line 92
    .local v4, "total":I
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .local v6, "c":[F
    array-length v7, v6

    add-int/2addr v4, v7

    .end local v6    # "c":[F
    goto :goto_2

    .line 93
    :cond_3
    new-array v5, v4, [F

    .line 94
    .local v5, "left":[F
    new-array v15, v4, [F

    .line 95
    .local v15, "right":[F
    const/4 v6, 0x0

    .line 96
    .local v6, "off":I
    const/4 v7, 0x0

    .local v7, "i":I
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v13

    move/from16 v16, v6

    move v14, v7

    .end local v6    # "off":I
    .end local v7    # "i":I
    .local v14, "i":I
    .local v16, "off":I
    :goto_3
    if-ge v14, v13, :cond_4

    .line 97
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "get(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, [F

    const/16 v11, 0xc

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v7, v5

    move/from16 v8, v16

    invoke-static/range {v6 .. v12}, Lkotlin/collections/ArraysKt;->copyInto$default([F[FIIIILjava/lang/Object;)[F

    .line 98
    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "get(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, [F

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lkotlin/collections/ArraysKt;->copyInto$default([F[FIIIILjava/lang/Object;)[F

    .line 99
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    array-length v6, v6

    add-int v16, v16, v6

    .line 96
    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    .line 102
    .end local v14    # "i":I
    :cond_4
    const-string v6, "rec"

    invoke-static {v6}, Lcom/multitrack/app/audio/ConstantsKt;->genId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 103
    .local v14, "bufferId":Ljava/lang/String;
    sget-object v13, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    .line 104
    nop

    .line 105
    new-instance v12, Lcom/multitrack/app/audio/PcmBuffer;

    const/16 v17, 0x20

    const/16 v18, 0x0

    const v7, 0xac44

    const/4 v8, 0x2

    const/16 v19, 0x0

    move-object v6, v12

    move-object v9, v5

    move-object v10, v15

    move v11, v4

    move-object/from16 v20, v12

    move-object/from16 v12, v19

    move-object/from16 v21, v13

    move/from16 v13, v17

    move-object/from16 v17, v0

    move-object v0, v14

    .end local v14    # "bufferId":Ljava/lang/String;
    .local v0, "bufferId":Ljava/lang/String;
    .local v17, "lList":Ljava/util/ArrayList;
    move-object/from16 v14, v18

    invoke-direct/range {v6 .. v14}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 103
    move-object/from16 v7, v20

    move-object/from16 v6, v21

    invoke-virtual {v6, v0, v7}, Lcom/multitrack/app/audio/AudioBufferStore;->put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    .line 107
    new-instance v6, Lcom/multitrack/app/audio/Recorder$RecordResult;

    const-string v7, "\u5f55\u97f3"

    iget v8, v1, Lcom/multitrack/app/audio/Recorder;->startFrame:I

    invoke-direct {v6, v0, v7, v4, v8}, Lcom/multitrack/app/audio/Recorder$RecordResult;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    return-object v6

    .line 88
    .end local v0    # "bufferId":Ljava/lang/String;
    .end local v2    # "rList":Ljava/util/ArrayList;
    .end local v4    # "total":I
    .end local v5    # "left":[F
    .end local v15    # "right":[F
    .end local v16    # "off":I
    .end local v17    # "lList":Ljava/util/ArrayList;
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    .line 76
    .end local v3    # "ar":Landroid/media/AudioRecord;
    :cond_5
    :goto_4
    return-object v2
.end method
