.class public final Lcom/multitrack/app/model/Project;
.super Ljava/lang/Object;
.source "Project.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/model/Project$ClipSeg;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nProject.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Project.kt\ncom/multitrack/app/model/Project\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,353:1\n81#2:354\n107#2,2:355\n1002#3,2:357\n1002#3,2:359\n766#3:361\n857#3,2:362\n1747#3,3:364\n288#3,2:367\n*S KotlinDebug\n*F\n+ 1 Project.kt\ncom/multitrack/app/model/Project\n*L\n19#1:354\n19#1:355,2\n94#1:357,2\n100#1:359,2\n147#1:361\n147#1:362,2\n212#1:364,3\n298#1:367,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0012\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001>B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J6\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0017J\u0008\u0010\u001c\u001a\u0004\u0018\u00010\tJ\u001a\u0010\u001d\u001a\u00020\u001e2\u0008\u0008\u0002\u0010\u001f\u001a\u00020\u00042\u0008\u0008\u0002\u0010 \u001a\u00020!J\u0006\u0010\"\u001a\u00020#J$\u0010$\u001a\u0008\u0012\u0004\u0012\u00020&0%2\u0006\u0010\u0015\u001a\u00020\t2\u0006\u0010\'\u001a\u00020\u00042\u0006\u0010(\u001a\u00020\u0004J\u001e\u0010)\u001a\u00020#2\u0006\u0010\u0015\u001a\u00020\t2\u0006\u0010\'\u001a\u00020\u00042\u0006\u0010(\u001a\u00020\u0004J\u0010\u0010*\u001a\u0004\u0018\u00010\t2\u0006\u0010+\u001a\u00020\u0014J\u0010\u0010,\u001a\u0004\u0018\u00010-2\u0006\u0010+\u001a\u00020\u0014J\u0016\u0010.\u001a\u00020#2\u0006\u0010+\u001a\u00020\u00142\u0006\u0010/\u001a\u00020\u0004J\u0016\u00100\u001a\u00020#2\u0006\u0010+\u001a\u00020\u00142\u0006\u00101\u001a\u00020\tJ\u0016\u00102\u001a\u00020#2\u0006\u00103\u001a\u00020\u00042\u0006\u00101\u001a\u00020\u0004J\u0006\u00104\u001a\u00020#J*\u00105\u001a\u0008\u0012\u0004\u0012\u00020\u00140%2\u0006\u0010\u0015\u001a\u00020\t2\u0006\u00106\u001a\u00020\u00042\u000c\u00107\u001a\u0008\u0012\u0004\u0012\u00020&0%J\u0006\u00108\u001a\u00020\u0004J\u000e\u00109\u001a\u00020#2\u0006\u0010+\u001a\u00020\u0014J\u0016\u0010:\u001a\u00020#2\u0006\u0010\u0015\u001a\u00020\t2\u0006\u0010+\u001a\u00020\u0014J\u000e\u0010;\u001a\u00020#2\u0006\u0010\u0015\u001a\u00020\tJ\u0018\u0010<\u001a\u0004\u0018\u00010-2\u0006\u0010\'\u001a\u00020\u00042\u0006\u0010(\u001a\u00020\u0004J \u0010=\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0015\u001a\u00020\t2\u0006\u0010+\u001a\u00020\u00142\u0006\u00106\u001a\u00020\u0004R\u0014\u0010\u0003\u001a\u00020\u0004X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0017\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR+\u0010\r\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\u00048F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000e\u0010\u0006\"\u0004\u0008\u000f\u0010\u0010\u00a8\u0006?"
    }
    d2 = {
        "Lcom/multitrack/app/model/Project;",
        "",
        "()V",
        "sampleRate",
        "",
        "getSampleRate",
        "()I",
        "tracks",
        "Landroidx/compose/runtime/snapshots/SnapshotStateList;",
        "Lcom/multitrack/app/model/Track;",
        "getTracks",
        "()Landroidx/compose/runtime/snapshots/SnapshotStateList;",
        "<set-?>",
        "version",
        "getVersion",
        "setVersion",
        "(I)V",
        "version$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "addClip",
        "Lcom/multitrack/app/model/Clip;",
        "track",
        "bufferId",
        "",
        "name",
        "frames",
        "timelineStart",
        "color",
        "addTrack",
        "buildOverview",
        "",
        "resolution",
        "respectMute",
        "",
        "clearAll",
        "",
        "copyRange",
        "",
        "Lcom/multitrack/app/model/Project$ClipSeg;",
        "startFrame",
        "endFrame",
        "deleteRange",
        "findTrackOf",
        "clip",
        "getClipPcm",
        "Lcom/multitrack/app/audio/PcmBuffer;",
        "moveClip",
        "newStart",
        "moveClipToTrack",
        "to",
        "moveTrack",
        "from",
        "notifyChanged",
        "pasteAt",
        "frame",
        "segs",
        "projectLength",
        "recomputePeaks",
        "removeClip",
        "removeTrack",
        "renderMixRange",
        "splitClipAt",
        "ClipSeg",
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

.field public static final INSTANCE:Lcom/multitrack/app/model/Project;

.field private static final sampleRate:I

.field private static final tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Lcom/multitrack/app/model/Track;",
            ">;"
        }
    .end annotation
.end field

.field private static final version$delegate:Landroidx/compose/runtime/MutableState;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/multitrack/app/model/Project;

    invoke-direct {v0}, Lcom/multitrack/app/model/Project;-><init>()V

    sput-object v0, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-static {}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateListOf()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    const v0, 0xac44

    sput v0, Lcom/multitrack/app/model/Project;->sampleRate:I

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/model/Project;->version$delegate:Landroidx/compose/runtime/MutableState;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic buildOverview$default(Lcom/multitrack/app/model/Project;IZILjava/lang/Object;)[F
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    const/16 p1, 0x800

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/model/Project;->buildOverview(IZ)[F

    move-result-object p0

    return-object p0
.end method

.method private final setVersion(I)V
    .locals 4

    sget-object v0, Lcom/multitrack/app/model/Project;->version$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method


# virtual methods
.method public final addClip(Lcom/multitrack/app/model/Track;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Lcom/multitrack/app/model/Clip;
    .locals 7

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    const-string v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bufferId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "color"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/model/Clip;

    invoke-direct {v0}, Lcom/multitrack/app/model/Clip;-><init>()V

    move-object v1, v0

    const/4 v2, 0x0

    invoke-virtual {v1, p2}, Lcom/multitrack/app/model/Clip;->setBufferId(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/multitrack/app/model/Clip;->setName(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Lcom/multitrack/app/model/Clip;->setLength(I)V

    const/4 v3, 0x0

    invoke-static {v3, p5}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/multitrack/app/model/Clip;->setTimelineStart(I)V

    invoke-virtual {v1, p6}, Lcom/multitrack/app/model/Clip;->setColor(Ljava/lang/String;)V

    nop

    nop

    sget-object v1, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v1, p2}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v1}, Lcom/multitrack/app/audio/PcmBuffer;->getPeaks()Lkotlin/Triple;

    move-result-object v4

    if-nez v4, :cond_0

    sget-object v4, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v4, v1, v3, v5, v6}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllParallel$default(Lcom/multitrack/app/audio/PeakExtractor;Lcom/multitrack/app/audio/PcmBuffer;IILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v4

    :cond_0
    move-object v3, v4

    invoke-virtual {v3}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    invoke-virtual {v0, v4}, Lcom/multitrack/app/model/Clip;->setPeaks([F)V

    invoke-virtual {v3}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    invoke-virtual {v0, v4}, Lcom/multitrack/app/model/Clip;->setPeaksR([F)V

    nop

    nop

    :cond_1
    sget-object v1, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v1, p2}, Lcom/multitrack/app/audio/AudioBufferStore;->retain(Ljava/lang/String;)Z

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/model/Clip;

    invoke-virtual {v2}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v2

    invoke-virtual {v0}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v3

    if-ge v2, v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-object v0
.end method

.method public final addTrack()Lcom/multitrack/app/model/Track;
    .locals 3

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v0

    const/16 v1, 0x14

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    sget-object v2, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v0

    new-instance v1, Lcom/multitrack/app/model/Track;

    invoke-direct {v1, v0}, Lcom/multitrack/app/model/Track;-><init>(I)V

    invoke-virtual {v2, v0, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-object v1
.end method

.method public final buildOverview(IZ)[F
    .locals 17

    move/from16 v0, p1

    new-array v1, v0, [F

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/model/Project;->projectLength()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    sget-object v4, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v4}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/model/Track;

    if-eqz p2, :cond_1

    invoke-virtual {v5}, Lcom/multitrack/app/model/Track;->getMute()Z

    move-result v6

    if-nez v6, :cond_0

    :cond_1
    invoke-virtual {v5}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/multitrack/app/model/Clip;

    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getPeaks()[F

    move-result-object v8

    array-length v8, v8

    const/4 v9, 0x0

    if-nez v8, :cond_3

    move v8, v3

    goto :goto_1

    :cond_3
    move v8, v9

    :goto_1
    if-nez v8, :cond_2

    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v8

    if-gtz v8, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v8

    int-to-double v10, v8

    int-to-double v12, v2

    div-double/2addr v10, v12

    int-to-double v12, v0

    mul-double/2addr v10, v12

    double-to-int v8, v10

    add-int/lit8 v10, v0, -0x1

    invoke-static {v8, v9, v10}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v8

    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v9

    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v10

    add-int/2addr v9, v10

    int-to-double v9, v9

    int-to-double v11, v2

    div-double/2addr v9, v11

    int-to-double v11, v0

    mul-double/2addr v9, v11

    double-to-int v9, v9

    add-int/lit8 v10, v8, 0x1

    invoke-static {v9, v10, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v9

    sub-int v15, v9, v8

    sget-object v10, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getPeaks()[F

    move-result-object v11

    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v7}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v14

    move/from16 v16, v15

    invoke-virtual/range {v10 .. v15}, Lcom/multitrack/app/audio/PeakExtractor;->aggregatePeaks([FIIII)[F

    move-result-object v10

    const/4 v11, 0x0

    :goto_2
    move/from16 v12, v16

    if-ge v11, v12, :cond_2

    add-int v13, v8, v11

    if-ge v13, v0, :cond_2

    mul-int/lit8 v14, v11, 0x2

    aget v14, v10, v14

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    mul-int/lit8 v15, v11, 0x2

    add-int/2addr v15, v3

    aget v15, v10, v15

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    invoke-static {v14, v15}, Ljava/lang/Math;->max(FF)F

    move-result v14

    if-eqz p2, :cond_5

    aget v15, v1, v13

    add-float/2addr v15, v14

    aput v15, v1, v13

    goto :goto_3

    :cond_5
    aget v15, v1, v13

    cmpl-float v15, v14, v15

    if-lez v15, :cond_6

    aput v14, v1, v13

    :cond_6
    :goto_3
    add-int/lit8 v11, v11, 0x1

    move/from16 v16, v12

    goto :goto_2

    :cond_7
    if-eqz p2, :cond_9

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->maxOrNull([F)Ljava/lang/Float;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    goto :goto_4

    :cond_8
    const/4 v3, 0x0

    :goto_4
    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_9

    const/4 v4, 0x0

    array-length v5, v1

    :goto_5
    if-ge v4, v5, :cond_9

    aget v6, v1, v4

    div-float/2addr v6, v3

    aput v6, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_9
    return-object v1
.end method

.method public final clearAll()V
    .locals 6

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/multitrack/app/model/Track;

    invoke-virtual {v1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/multitrack/app/model/Clip;

    sget-object v4, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v3}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/multitrack/app/audio/AudioBufferStore;->release(Ljava/lang/String;)Z

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->clear()V

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method

.method public final copyRange(Lcom/multitrack/app/model/Track;II)Ljava/util/List;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/model/Track;",
            "II)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/model/Project$ClipSeg;",
            ">;"
        }
    .end annotation

    const-string v0, "track"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-gt v2, v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/model/Clip;

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getEndFrame()I

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-le v7, v6, :cond_3

    sget-object v8, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v8

    if-nez v8, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v9

    sub-int v9, v6, v9

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v10

    sub-int v10, v7, v10

    sub-int v20, v10, v9

    if-lez v20, :cond_2

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v11

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "_cp"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    sget-object v14, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    new-instance v13, Lcom/multitrack/app/audio/PcmBuffer;

    invoke-virtual {v8}, Lcom/multitrack/app/audio/PcmBuffer;->getSampleRate()I

    move-result v12

    invoke-virtual {v8}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v11

    invoke-static {v11, v9, v10}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v16

    invoke-virtual {v8}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v11

    invoke-static {v11, v9, v10}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v17

    nop

    const/16 v18, 0x20

    const/16 v19, 0x0

    const/16 v21, 0x2

    const/16 v22, 0x0

    move-object v11, v13

    move-object v1, v13

    move/from16 v13, v21

    move-object/from16 v23, v14

    move-object/from16 v14, v16

    move-object/from16 v24, v15

    move-object/from16 v15, v17

    move/from16 v16, v20

    move-object/from16 v17, v22

    invoke-direct/range {v11 .. v19}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v11, v23

    move-object/from16 v15, v24

    invoke-virtual {v11, v15, v1}, Lcom/multitrack/app/audio/AudioBufferStore;->put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    new-instance v1, Lcom/multitrack/app/model/Project$ClipSeg;

    sub-int v13, v6, v0

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getName()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getColor()Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v18

    invoke-virtual {v5}, Lcom/multitrack/app/model/Clip;->getPan()F

    move-result v19

    move-object v11, v1

    move-object v12, v15

    move/from16 v14, v20

    move-object/from16 v21, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    invoke-direct/range {v11 .. v18}, Lcom/multitrack/app/model/Project$ClipSeg;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;FF)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_2
    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_3
    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_4
    move-object v1, v3

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public final deleteRange(Lcom/multitrack/app/model/Track;II)V
    .locals 27

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    const-string v0, "track"

    move-object/from16 v8, p1

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(II)I

    move-result v9

    if-gt v9, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    const/4 v2, 0x0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    move-object v4, v1

    const/4 v5, 0x0

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v11, 0x0

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v12, v7

    check-cast v12, Lcom/multitrack/app/model/Clip;

    const/4 v13, 0x0

    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v14

    if-ge v14, v9, :cond_2

    invoke-virtual {v12}, Lcom/multitrack/app/model/Clip;->getEndFrame()I

    move-result v14

    if-le v14, v0, :cond_2

    const/4 v10, 0x1

    goto :goto_1

    :cond_2
    move v10, v11

    :goto_1
    if-eqz v10, :cond_1

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    nop

    check-cast v3, Ljava/util/List;

    nop

    move-object v12, v3

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/multitrack/app/model/Clip;

    sget-object v1, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v1

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    move-object v15, v1

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v1

    sub-int v1, v0, v1

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v2

    invoke-static {v1, v11, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v1

    sub-int v1, v9, v1

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v2

    invoke-static {v1, v11, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    if-lez v7, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    move v1, v11

    :goto_3
    move/from16 v25, v1

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v1

    if-ge v6, v1, :cond_6

    const/4 v1, 0x1

    goto :goto_4

    :cond_6
    move v1, v11

    :goto_4
    move/from16 v26, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v25, :cond_7

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, "_kl"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    new-instance v4, Lcom/multitrack/app/audio/PcmBuffer;

    invoke-virtual {v15}, Lcom/multitrack/app/audio/PcmBuffer;->getSampleRate()I

    move-result v17

    invoke-virtual {v15}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v5

    invoke-static {v5, v11, v7}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v19

    invoke-virtual {v15}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v5

    invoke-static {v5, v11, v7}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v20

    const/16 v23, 0x20

    const/16 v24, 0x0

    const/16 v18, 0x2

    const/16 v22, 0x0

    move-object/from16 v16, v4

    move/from16 v21, v7

    invoke-direct/range {v16 .. v24}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v3, v1, v4}, Lcom/multitrack/app/audio/AudioBufferStore;->put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    move-object v10, v1

    goto :goto_5

    :cond_7
    const/4 v1, 0x0

    move-object v10, v1

    :goto_5
    if-eqz v26, :cond_8

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "_kr"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    new-instance v3, Lcom/multitrack/app/audio/PcmBuffer;

    invoke-virtual {v15}, Lcom/multitrack/app/audio/PcmBuffer;->getSampleRate()I

    move-result v17

    invoke-virtual {v15}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v4

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v5

    invoke-static {v4, v6, v5}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v19

    invoke-virtual {v15}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v4

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v5

    invoke-static {v4, v6, v5}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v20

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v4

    sub-int v21, v4, v6

    const/16 v23, 0x20

    const/16 v24, 0x0

    const/16 v18, 0x2

    const/16 v22, 0x0

    move-object/from16 v16, v3

    invoke-direct/range {v16 .. v24}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v2, v1, v3}, Lcom/multitrack/app/audio/AudioBufferStore;->put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    move-object/from16 v16, v1

    goto :goto_6

    :cond_8
    const/4 v1, 0x0

    move-object/from16 v16, v1

    :goto_6
    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getName()Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getColor()Ljava/lang/String;

    move-result-object v18

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v5

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getPan()F

    move-result v4

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v19

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v1

    invoke-virtual {v1, v14}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->remove(Ljava/lang/Object;)Z

    sget-object v1, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/multitrack/app/audio/AudioBufferStore;->release(Ljava/lang/String;)Z

    if-eqz v10, :cond_9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v10

    move v11, v4

    move-object/from16 v4, v17

    move/from16 v21, v0

    move v0, v5

    move v5, v7

    move/from16 v22, v6

    move/from16 v6, v19

    move/from16 v23, v7

    move-object/from16 v7, v18

    invoke-virtual/range {v1 .. v7}, Lcom/multitrack/app/model/Project;->addClip(Lcom/multitrack/app/model/Track;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Lcom/multitrack/app/model/Clip;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/multitrack/app/model/Clip;->setGain(F)V

    invoke-virtual {v1, v11}, Lcom/multitrack/app/model/Clip;->setPan(F)V

    goto :goto_7

    :cond_9
    move/from16 v21, v0

    move v11, v4

    move v0, v5

    move/from16 v22, v6

    move/from16 v23, v7

    :goto_7
    if-eqz v16, :cond_a

    invoke-virtual {v14}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v1

    sub-int v5, v1, v22

    add-int v6, v19, v22

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object/from16 v7, v18

    invoke-virtual/range {v1 .. v7}, Lcom/multitrack/app/model/Project;->addClip(Lcom/multitrack/app/model/Track;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Lcom/multitrack/app/model/Clip;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/multitrack/app/model/Clip;->setGain(F)V

    invoke-virtual {v1, v11}, Lcom/multitrack/app/model/Clip;->setPan(F)V

    move/from16 v0, v21

    const/4 v11, 0x0

    goto/16 :goto_2

    :cond_a
    move/from16 v0, v21

    const/4 v11, 0x0

    goto/16 :goto_2

    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method

.method public final findTrackOf(Lcom/multitrack/app/model/Clip;)Lcom/multitrack/app/model/Track;
    .locals 7

    const-string v0, "clip"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    check-cast v0, Ljava/lang/Iterable;

    const/4 v1, 0x0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/multitrack/app/model/Track;

    const/4 v5, 0x0

    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v6

    invoke-virtual {v6, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    check-cast v3, Lcom/multitrack/app/model/Track;

    return-object v3
.end method

.method public final getClipPcm(Lcom/multitrack/app/model/Clip;)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 2

    const-string v0, "clip"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {p1}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final getSampleRate()I
    .locals 1

    sget v0, Lcom/multitrack/app/model/Project;->sampleRate:I

    return v0
.end method

.method public final getTracks()Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Lcom/multitrack/app/model/Track;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    return-object v0
.end method

.method public final getVersion()I
    .locals 3

    sget-object v0, Lcom/multitrack/app/model/Project;->version$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public final moveClip(Lcom/multitrack/app/model/Clip;I)V
    .locals 4

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    const-string v0, "clip"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/cyril/app/CyrUndo;->resolveClip(Lcom/multitrack/app/model/Clip;)Lcom/multitrack/app/model/Clip;
    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/multitrack/app/model/Clip;->setTimelineStart(I)V

    invoke-virtual {p0, p1}, Lcom/multitrack/app/model/Project;->findTrackOf(Lcom/multitrack/app/model/Clip;)Lcom/multitrack/app/model/Track;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    new-instance v2, Lcom/multitrack/app/model/Project$moveClip$$inlined$sortBy$1;

    invoke-direct {v2}, Lcom/multitrack/app/model/Project$moveClip$$inlined$sortBy$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_0
    nop

    :cond_1
    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method

.method public final moveClipToTrack(Lcom/multitrack/app/model/Clip;Lcom/multitrack/app/model/Track;)V
    .locals 5

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    const-string v0, "clip"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "to"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/cyril/app/CyrUndo;->resolveClip(Lcom/multitrack/app/model/Clip;)Lcom/multitrack/app/model/Clip;
    move-result-object p1

    invoke-static {p2}, Lcom/cyril/app/CyrUndo;->resolveTrack(Lcom/multitrack/app/model/Track;)Lcom/multitrack/app/model/Track;
    move-result-object p2

    invoke-virtual {p0, p1}, Lcom/multitrack/app/model/Project;->findTrackOf(Lcom/multitrack/app/model/Clip;)Lcom/multitrack/app/model/Track;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-ne v0, p2, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_2

    new-instance v3, Lcom/multitrack/app/model/Project$moveClipToTrack$$inlined$sortBy$1;

    invoke-direct {v3}, Lcom/multitrack/app/model/Project$moveClipToTrack$$inlined$sortBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_2
    nop

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method

.method public final moveTrack(II)V
    .locals 4

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz p1, :cond_1

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v3

    if-ge p1, v3, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    if-eqz v3, :cond_4

    if-ltz p2, :cond_2

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->size()I

    move-result v3

    if-ge p2, v3, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v0, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/multitrack/app/model/Track;

    invoke-virtual {v0, p2, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method public final notifyChanged()V
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->getVersion()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/multitrack/app/model/Project;->setVersion(I)V

    return-void
.end method

.method public final pasteAt(Lcom/multitrack/app/model/Track;ILjava/util/List;)Ljava/util/List;
    .locals 10

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/model/Track;",
            "I",
            "Ljava/util/List<",
            "Lcom/multitrack/app/model/Project$ClipSeg;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/model/Clip;",
            ">;"
        }
    .end annotation

    const-string v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "segs"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/model/Project$ClipSeg;

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project$ClipSeg;->getBufferId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project$ClipSeg;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project$ClipSeg;->getLength()I

    move-result v7

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project$ClipSeg;->getOffset()I

    move-result v3

    add-int v8, p2, v3

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project$ClipSeg;->getColor()Ljava/lang/String;

    move-result-object v9

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v3 .. v9}, Lcom/multitrack/app/model/Project;->addClip(Lcom/multitrack/app/model/Track;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Lcom/multitrack/app/model/Clip;

    move-result-object v3

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project$ClipSeg;->getGain()F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/multitrack/app/model/Clip;->setGain(F)V

    invoke-virtual {v2}, Lcom/multitrack/app/model/Project$ClipSeg;->getPan()F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/multitrack/app/model/Clip;->setPan(F)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    move-object v1, v0

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public final projectLength()I
    .locals 6

    const/4 v0, 0x0

    sget-object v1, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/model/Track;

    invoke-virtual {v2}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/model/Clip;

    invoke-virtual {v4}, Lcom/multitrack/app/model/Clip;->getEndFrame()I

    move-result v5

    if-le v5, v0, :cond_1

    invoke-virtual {v4}, Lcom/multitrack/app/model/Clip;->getEndFrame()I

    move-result v0

    goto :goto_0

    :cond_2
    return v0
.end method

.method public final recomputePeaks(Lcom/multitrack/app/model/Clip;)V
    .locals 6

    const-string v0, "clip"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {p1}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    sget-object v2, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v2, v0, v5, v3, v4}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllParallel$default(Lcom/multitrack/app/audio/PeakExtractor;Lcom/multitrack/app/audio/PcmBuffer;IILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    invoke-virtual {p1, v3}, Lcom/multitrack/app/model/Clip;->setPeaks([F)V

    invoke-virtual {v2}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    invoke-virtual {p1, v3}, Lcom/multitrack/app/model/Clip;->setPeaksR([F)V

    nop

    nop

    :cond_0
    return-void
.end method

.method public final removeClip(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/model/Clip;)V
    .locals 2

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    const-string v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clip"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->remove(Ljava/lang/Object;)Z

    sget-object v0, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {p2}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/AudioBufferStore;->release(Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method

.method public final removeTrack(Lcom/multitrack/app/model/Track;)V
    .locals 4

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    const-string v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v0, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/multitrack/app/model/Clip;

    sget-object v2, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v1}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/multitrack/app/audio/AudioBufferStore;->release(Ljava/lang/String;)Z

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v0, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method

.method public final renderMixRange(II)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 23

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-gt v2, v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    :cond_0
    sub-int v12, v2, v0

    new-array v13, v12, [F

    new-array v14, v12, [F

    sget-object v3, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    check-cast v3, Ljava/lang/Iterable;

    const/4 v4, 0x0

    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_1

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/multitrack/app/model/Track;

    const/4 v8, 0x0

    invoke-virtual {v7}, Lcom/multitrack/app/model/Track;->getSolo()Z

    move-result v7

    if-eqz v7, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    nop

    :goto_0
    nop

    sget-object v3, Lcom/multitrack/app/model/Project;->tracks:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v3}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/model/Track;

    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getMute()Z

    move-result v5

    if-nez v5, :cond_e

    if-eqz v1, :cond_4

    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getSolo()Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/multitrack/app/model/Clip;

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v7

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getEndFrame()I

    move-result v8

    invoke-static {v2, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-le v8, v7, :cond_c

    sget-object v9, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v9

    if-nez v9, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getPan()F

    move-result v10

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getPan()F

    move-result v11

    add-float/2addr v10, v11

    const/high16 v11, -0x40800000    # -1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v10, v11, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v10

    invoke-static {v10}, Lcom/multitrack/app/audio/DspKt;->panBalance(F)Lcom/multitrack/app/audio/PanGain;

    move-result-object v10

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v11

    move v15, v7

    :goto_3
    if-ge v15, v8, :cond_b

    move/from16 v16, v1

    sub-int v1, v15, v11

    if-ltz v1, :cond_a

    move/from16 v17, v2

    invoke-virtual {v9}, Lcom/multitrack/app/audio/PcmBuffer;->getFrames()I

    move-result v2

    if-lt v1, v2, :cond_6

    move-object/from16 v18, v3

    move-object/from16 v19, v5

    goto/16 :goto_6

    :cond_6
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getFadeIn()I

    move-result v18

    if-lez v18, :cond_7

    move-object/from16 v18, v3

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getFadeIn()I

    move-result v3

    if-ge v1, v3, :cond_8

    int-to-float v3, v1

    move-object/from16 v19, v5

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getFadeIn()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    mul-float/2addr v2, v3

    goto :goto_4

    :cond_7
    move-object/from16 v18, v3

    :cond_8
    move-object/from16 v19, v5

    :goto_4
    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getFadeOut()I

    move-result v5

    if-lez v5, :cond_9

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getFadeOut()I

    move-result v5

    if-ge v3, v5, :cond_9

    int-to-float v5, v3

    move/from16 v20, v3

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getFadeOut()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v5, v3

    mul-float/2addr v2, v5

    goto :goto_5

    :cond_9
    move/from16 v20, v3

    :goto_5
    invoke-virtual {v9}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v3

    aget v3, v3, v1

    mul-float/2addr v3, v2

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v5

    mul-float/2addr v3, v5

    invoke-virtual {v10}, Lcom/multitrack/app/audio/PanGain;->getL()F

    move-result v5

    mul-float/2addr v3, v5

    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getVolume()F

    move-result v5

    mul-float/2addr v3, v5

    invoke-virtual {v9}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v5

    aget v5, v5, v1

    mul-float/2addr v5, v2

    invoke-virtual {v6}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v21

    mul-float v5, v5, v21

    invoke-virtual {v10}, Lcom/multitrack/app/audio/PanGain;->getR()F

    move-result v21

    mul-float v5, v5, v21

    invoke-virtual {v4}, Lcom/multitrack/app/model/Track;->getVolume()F

    move-result v21

    mul-float v5, v5, v21

    sub-int v21, v15, v0

    aget v22, v13, v21

    add-float v22, v22, v3

    aput v22, v13, v21

    sub-int v21, v15, v0

    aget v22, v14, v21

    add-float v22, v22, v5

    aput v22, v14, v21

    goto :goto_6

    :cond_a
    move/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v5

    :goto_6
    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v16

    move/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v5, v19

    goto/16 :goto_3

    :cond_b
    move/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v5

    goto/16 :goto_2

    :cond_c
    move/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v5

    goto/16 :goto_2

    :cond_d
    move/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v18, v3

    goto/16 :goto_1

    :cond_e
    move/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v18, v3

    goto/16 :goto_1

    :cond_f
    move/from16 v16, v1

    new-instance v1, Lcom/multitrack/app/audio/PcmBuffer;

    const/16 v10, 0x20

    const/4 v11, 0x0

    const v4, 0xac44

    const/4 v5, 0x2

    const/4 v9, 0x0

    move-object v3, v1

    move-object v6, v13

    move-object v7, v14

    move v8, v12

    invoke-direct/range {v3 .. v11}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public final splitClipAt(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/model/Clip;I)Lcom/multitrack/app/model/Clip;
    .locals 26

    invoke-static {}, Lcom/cyril/app/CyrUndo;->beforeChange()V

    move-object/from16 v0, p2

    move/from16 v1, p3

    const-string v2, "track"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "clip"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v2

    const/4 v4, 0x0

    if-le v1, v2, :cond_2

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getEndFrame()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto/16 :goto_0

    :cond_0
    sget-object v2, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/multitrack/app/audio/AudioBufferStore;->get(Ljava/lang/String;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v4

    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v5

    sub-int v5, v1, v5

    move v15, v5

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v6

    sub-int v14, v6, v5

    new-instance v16, Lcom/multitrack/app/audio/PcmBuffer;

    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getSampleRate()I

    move-result v7

    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v6

    const/4 v13, 0x0

    invoke-static {v6, v13, v15}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v9

    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v6

    invoke-static {v6, v13, v15}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v10

    nop

    const/16 v17, 0x20

    const/16 v18, 0x0

    const/4 v8, 0x2

    const/4 v12, 0x0

    move-object/from16 v6, v16

    move v11, v15

    move/from16 v13, v17

    move/from16 v25, v14

    move-object/from16 v14, v18

    invoke-direct/range {v6 .. v14}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    new-instance v7, Lcom/multitrack/app/audio/PcmBuffer;

    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getSampleRate()I

    move-result v17

    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getLeft()[F

    move-result-object v8

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v9

    invoke-static {v8, v5, v9}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v19

    invoke-virtual {v2}, Lcom/multitrack/app/audio/PcmBuffer;->getRight()[F

    move-result-object v8

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getLength()I

    move-result v9

    invoke-static {v8, v5, v9}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v20

    nop

    const/16 v23, 0x20

    const/16 v24, 0x0

    const/16 v18, 0x2

    const/16 v22, 0x0

    move-object/from16 v16, v7

    move/from16 v21, v25

    invoke-direct/range {v16 .. v24}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "_L"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "_R"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v12, v10, v6}, Lcom/multitrack/app/audio/AudioBufferStore;->put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    sget-object v12, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v12, v11, v7}, Lcom/multitrack/app/audio/AudioBufferStore;->put(Ljava/lang/String;Lcom/multitrack/app/audio/PcmBuffer;)V

    sget-object v12, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static {v12, v6, v14, v13, v4}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllParallel$default(Lcom/multitrack/app/audio/PeakExtractor;Lcom/multitrack/app/audio/PcmBuffer;IILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v12

    move-object/from16 v16, v2

    sget-object v2, Lcom/multitrack/app/audio/PeakExtractor;->INSTANCE:Lcom/multitrack/app/audio/PeakExtractor;

    invoke-static {v2, v7, v14, v13, v4}, Lcom/multitrack/app/audio/PeakExtractor;->computeAllParallel$default(Lcom/multitrack/app/audio/PeakExtractor;Lcom/multitrack/app/audio/PcmBuffer;IILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v2

    new-instance v4, Lcom/multitrack/app/model/Clip;

    invoke-direct {v4}, Lcom/multitrack/app/model/Clip;-><init>()V

    move-object v13, v4

    const/16 v17, 0x0

    invoke-virtual {v13, v10}, Lcom/multitrack/app/model/Clip;->setBufferId(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setName(Ljava/lang/String;)V

    invoke-virtual {v13, v15}, Lcom/multitrack/app/model/Clip;->setLength(I)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getTimelineStart()I

    move-result v14

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setTimelineStart(I)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getFadeIn()I

    move-result v14

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setFadeIn(I)V

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setFadeOut(I)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v14

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setGain(F)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getPan()F

    move-result v14

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setPan(F)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getColor()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setColor(Ljava/lang/String;)V

    invoke-virtual {v12}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [F

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setPeaks([F)V

    invoke-virtual {v12}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [F

    invoke-virtual {v13, v14}, Lcom/multitrack/app/model/Clip;->setPeaksR([F)V

    nop

    nop

    new-instance v13, Lcom/multitrack/app/model/Clip;

    invoke-direct {v13}, Lcom/multitrack/app/model/Clip;-><init>()V

    move-object v14, v13

    const/16 v17, 0x0

    invoke-virtual {v14, v11}, Lcom/multitrack/app/model/Clip;->setBufferId(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Lcom/multitrack/app/model/Clip;->setName(Ljava/lang/String;)V

    move/from16 v3, v25

    invoke-virtual {v14, v3}, Lcom/multitrack/app/model/Clip;->setLength(I)V

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setTimelineStart(I)V

    const/4 v1, 0x0

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setFadeIn(I)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getFadeOut()I

    move-result v1

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setFadeOut(I)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getGain()F

    move-result v1

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setGain(F)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getPan()F

    move-result v1

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setPan(F)V

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getColor()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setColor(Ljava/lang/String;)V

    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setPeaks([F)V

    invoke-virtual {v2}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    invoke-virtual {v14, v1}, Lcom/multitrack/app/model/Clip;->setPeaksR([F)V

    nop

    move-object v1, v13

    sget-object v13, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v13, v10}, Lcom/multitrack/app/audio/AudioBufferStore;->retain(Ljava/lang/String;)Z

    sget-object v13, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual {v13, v11}, Lcom/multitrack/app/audio/AudioBufferStore;->retain(Ljava/lang/String;)Z

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v13

    invoke-virtual {v13, v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->indexOf(Ljava/lang/Object;)I

    move-result v13

    sget-object v14, Lcom/multitrack/app/audio/AudioBufferStore;->INSTANCE:Lcom/multitrack/app/audio/AudioBufferStore;

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/model/Clip;->getBufferId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/multitrack/app/audio/AudioBufferStore;->release(Ljava/lang/String;)Z

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    invoke-virtual {v0, v13, v4}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/model/Track;->getClips()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    add-int/lit8 v14, v13, 0x1

    invoke-virtual {v0, v14, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(ILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-object v1

    :cond_2
    :goto_0
    return-object v4
.end method
