.class public final Lcom/multitrack/app/player/playback/AudioFx;
.super Ljava/lang/Object;
.source "AudioFx.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAudioFx.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AudioFx.kt\ncom/multitrack/app/player/playback/AudioFx\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,381:1\n81#2:382\n107#2,2:383\n81#2:385\n107#2,2:386\n81#2:388\n107#2,2:389\n81#2:391\n107#2,2:392\n81#2:394\n107#2,2:395\n81#2:397\n107#2,2:398\n81#2:400\n107#2,2:401\n81#2:403\n107#2,2:404\n81#2:406\n107#2,2:407\n81#2:409\n107#2,2:410\n81#2:412\n107#2,2:413\n81#2:415\n107#2,2:416\n81#2:418\n107#2,2:419\n81#2:421\n107#2,2:422\n1#3:424\n*S KotlinDebug\n*F\n+ 1 AudioFx.kt\ncom/multitrack/app/player/playback/AudioFx\n*L\n35#1:382\n35#1:383,2\n37#1:385\n37#1:386,2\n43#1:388\n43#1:389,2\n44#1:391\n44#1:392,2\n45#1:394\n45#1:395,2\n46#1:397\n46#1:398,2\n47#1:400\n47#1:401,2\n49#1:403\n49#1:404,2\n55#1:406\n55#1:407,2\n58#1:409\n58#1:410,2\n62#1:412\n62#1:413,2\n66#1:415\n66#1:416,2\n70#1:418\n70#1:419,2\n77#1:421\n77#1:422,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u001a\n\u0002\u0010\u0007\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u001d\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0002\u0085\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010h\u001a\u00020iH\u0002J\u000e\u0010j\u001a\u00020i2\u0006\u0010k\u001a\u00020\u000eJ\u000e\u0010l\u001a\u00020\u00082\u0006\u0010m\u001a\u00020\u000eJ\u000e\u0010n\u001a\u00020i2\u0006\u0010o\u001a\u00020\u0019J\u0008\u0010p\u001a\u00020iH\u0002J\u0008\u0010q\u001a\u00020iH\u0002J\u0006\u0010r\u001a\u00020iJ\u0006\u0010s\u001a\u00020iJ\u000e\u0010t\u001a\u00020i2\u0006\u0010o\u001a\u00020\u0019J\u000e\u0010u\u001a\u00020i2\u0006\u0010v\u001a\u00020\nJ\u000e\u0010w\u001a\u00020i2\u0006\u0010v\u001a\u00020\nJ\u000e\u0010x\u001a\u00020i2\u0006\u0010v\u001a\u00020\nJ\u0016\u0010y\u001a\u00020i2\u0006\u0010m\u001a\u00020\u000e2\u0006\u0010z\u001a\u00020\u000eJ\u000e\u0010{\u001a\u00020i2\u0006\u0010|\u001a\u00020\u000eJ\u000e\u0010}\u001a\u00020i2\u0006\u0010v\u001a\u00020\nJ\u000e\u0010~\u001a\u00020i2\u0006\u0010v\u001a\u00020\nJ\u000f\u0010\u007f\u001a\u00020i2\u0007\u0010\u0080\u0001\u001a\u00020>J\u000f\u0010\u0081\u0001\u001a\u00020i2\u0006\u0010|\u001a\u00020\u000eJ\u000f\u0010\u0082\u0001\u001a\u00020i2\u0006\u0010|\u001a\u00020\u000eJ\u000f\u0010\u0083\u0001\u001a\u00020i2\u0006\u0010|\u001a\u00020\u000eJ\u000f\u0010\u0084\u0001\u001a\u00020i2\u0006\u0010|\u001a\u00020\u000eR\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\u000e8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0010R+\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0016\u0010\u0017\u001a\u0004\u0008\u0013\u0010\u000c\"\u0004\u0008\u0014\u0010\u0015R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010\u001a\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u001d\u0010\u0017\u001a\u0004\u0008\u001b\u0010\u000c\"\u0004\u0008\u001c\u0010\u0015R+\u0010\u001e\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008!\u0010\u0017\u001a\u0004\u0008\u001f\u0010\u000c\"\u0004\u0008 \u0010\u0015R\u0017\u0010\"\u001a\u0008\u0012\u0004\u0012\u00020\u000e0#\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%R+\u0010&\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008*\u0010\u0017\u001a\u0004\u0008\'\u0010\u0010\"\u0004\u0008(\u0010)R+\u0010+\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008.\u0010\u0017\u001a\u0004\u0008,\u0010\u000c\"\u0004\u0008-\u0010\u0015R+\u0010/\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u00082\u0010\u0017\u001a\u0004\u00080\u0010\u000c\"\u0004\u00081\u0010\u0015R\u0011\u00103\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u00084\u0010\u000cR\u0011\u00105\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u00086\u0010\u000cR+\u00107\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008:\u0010\u0017\u001a\u0004\u00088\u0010\u000c\"\u0004\u00089\u0010\u0015R\u0011\u0010;\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008<\u0010\u000cR\u000e\u0010=\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010?\u001a\u00020>2\u0006\u0010\u0011\u001a\u00020>8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008D\u0010\u0017\u001a\u0004\u0008@\u0010A\"\u0004\u0008B\u0010CR+\u0010E\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008H\u0010\u0017\u001a\u0004\u0008F\u0010\u000c\"\u0004\u0008G\u0010\u0015R\u0010\u0010I\u001a\u0004\u0018\u00010JX\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010K\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008N\u0010\u0017\u001a\u0004\u0008L\u0010\u0010\"\u0004\u0008M\u0010)R+\u0010O\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008R\u0010\u0017\u001a\u0004\u0008P\u0010\u0010\"\u0004\u0008Q\u0010)R+\u0010S\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008V\u0010\u0017\u001a\u0004\u0008T\u0010\u0010\"\u0004\u0008U\u0010)R\u000e\u0010W\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010X\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010Y\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010Z\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010[\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008^\u0010\u0017\u001a\u0004\u0008\\\u0010\u0010\"\u0004\u0008]\u0010)R\u001e\u0010`\u001a\u00020_2\u0006\u0010\u0011\u001a\u00020_@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008a\u0010bR+\u0010c\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008f\u0010\u0017\u001a\u0004\u0008d\u0010\u0010\"\u0004\u0008e\u0010)R\u000e\u0010g\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0086\u0001"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/AudioFx;",
        "",
        "()V",
        "BAND_HZ",
        "",
        "getBAND_HZ",
        "()[F",
        "PREFS",
        "",
        "aiAnyEnabled",
        "",
        "getAiAnyEnabled",
        "()Z",
        "aiEnabledCount",
        "",
        "getAiEnabledCount",
        "()I",
        "<set-?>",
        "aiTrebleEnabled",
        "getAiTrebleEnabled",
        "setAiTrebleEnabled",
        "(Z)V",
        "aiTrebleEnabled$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "appContext",
        "Landroid/content/Context;",
        "autoEqEnabled",
        "getAutoEqEnabled",
        "setAutoEqEnabled",
        "autoEqEnabled$delegate",
        "autoSpatialEnabled",
        "getAutoSpatialEnabled",
        "setAutoSpatialEnabled",
        "autoSpatialEnabled$delegate",
        "bands",
        "Landroidx/compose/runtime/snapshots/SnapshotStateList;",
        "getBands",
        "()Landroidx/compose/runtime/snapshots/SnapshotStateList;",
        "bassStrength",
        "getBassStrength",
        "setBassStrength",
        "(I)V",
        "bassStrength$delegate",
        "denoiseEnabled",
        "getDenoiseEnabled",
        "setDenoiseEnabled",
        "denoiseEnabled$delegate",
        "extremeMode",
        "getExtremeMode",
        "setExtremeMode",
        "extremeMode$delegate",
        "hasBass",
        "getHasBass",
        "hasEq",
        "getHasEq",
        "hasRev",
        "getHasRev",
        "setHasRev",
        "hasRev$delegate",
        "hasVirt",
        "getHasVirt",
        "limiterOn",
        "",
        "outputGainDb",
        "getOutputGainDb",
        "()F",
        "setOutputGainDb",
        "(F)V",
        "outputGainDb$delegate",
        "ready",
        "getReady",
        "setReady",
        "ready$delegate",
        "rev",
        "Landroid/media/audiofx/EnvironmentalReverb;",
        "reverbDiffusionValue",
        "getReverbDiffusionValue",
        "setReverbDiffusionValue",
        "reverbDiffusionValue$delegate",
        "reverbRoomSize",
        "getReverbRoomSize",
        "setReverbRoomSize",
        "reverbRoomSize$delegate",
        "reverbWetLevel",
        "getReverbWetLevel",
        "setReverbWetLevel",
        "reverbWetLevel$delegate",
        "savedBass",
        "savedGain",
        "savedVolume",
        "savedWidth",
        "sessionId",
        "getSessionId",
        "setSessionId",
        "sessionId$delegate",
        "Lcom/multitrack/app/player/playback/AudioFx$Snapshot;",
        "snapshot",
        "getSnapshot",
        "()Lcom/multitrack/app/player/playback/AudioFx$Snapshot;",
        "spatialWidth",
        "getSpatialWidth",
        "setSpatialWidth",
        "spatialWidth$delegate",
        "version",
        "applyReverbLocked",
        "",
        "attach",
        "id",
        "bandCenterLabel",
        "i",
        "bindContext",
        "c",
        "bump",
        "persist",
        "release",
        "resetAll",
        "restore",
        "setAiTreble",
        "on",
        "setAutoEq",
        "setAutoSpatial",
        "setBand",
        "level",
        "setBass",
        "v",
        "setDenoise",
        "setExtreme",
        "setOutputGain",
        "db",
        "setReverbDiffusion",
        "setReverbRoom",
        "setReverbWet",
        "setSpatial",
        "Snapshot",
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

.field private static final BAND_HZ:[F

.field public static final INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

.field private static final PREFS:Ljava/lang/String; = "audio_fx_v1"

.field private static final aiTrebleEnabled$delegate:Landroidx/compose/runtime/MutableState;

.field private static appContext:Landroid/content/Context;

.field private static final autoEqEnabled$delegate:Landroidx/compose/runtime/MutableState;

.field private static final autoSpatialEnabled$delegate:Landroidx/compose/runtime/MutableState;

.field private static final bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final bassStrength$delegate:Landroidx/compose/runtime/MutableState;

.field private static final denoiseEnabled$delegate:Landroidx/compose/runtime/MutableState;

.field private static final extremeMode$delegate:Landroidx/compose/runtime/MutableState;

.field private static final hasRev$delegate:Landroidx/compose/runtime/MutableState;

.field private static limiterOn:Z

.field private static final outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

.field private static final ready$delegate:Landroidx/compose/runtime/MutableState;

.field private static rev:Landroid/media/audiofx/EnvironmentalReverb;

.field private static final reverbDiffusionValue$delegate:Landroidx/compose/runtime/MutableState;

.field private static final reverbRoomSize$delegate:Landroidx/compose/runtime/MutableState;

.field private static final reverbWetLevel$delegate:Landroidx/compose/runtime/MutableState;

.field private static savedBass:I

.field private static savedGain:F

.field private static savedVolume:I

.field private static savedWidth:I

.field private static final sessionId$delegate:Landroidx/compose/runtime/MutableState;

.field private static volatile snapshot:Lcom/multitrack/app/player/playback/AudioFx$Snapshot;

.field private static final spatialWidth$delegate:Landroidx/compose/runtime/MutableState;

.field private static version:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/multitrack/app/player/playback/AudioFx;

    invoke-direct {v0}, Lcom/multitrack/app/player/playback/AudioFx;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    .line 31
    const/16 v0, 0xa

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->BAND_HZ:[F

    .line 35
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 37
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 35
    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v2, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v6

    sput-object v6, Lcom/multitrack/app/player/playback/AudioFx;->sessionId$delegate:Landroidx/compose/runtime/MutableState;

    .line 37
    invoke-static {v3, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v6

    sput-object v6, Lcom/multitrack/app/player/playback/AudioFx;->ready$delegate:Landroidx/compose/runtime/MutableState;

    .line 41
    invoke-static {}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateListOf()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v6

    move-object v7, v6

    .line 424
    .local v7, "$this$bands_u24lambda_u241":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    const/4 v8, 0x0

    .line 41
    .local v8, "$i$a$-apply-AudioFx$bands$1":I
    nop

    :goto_0
    if-ge v1, v0, :cond_0

    move v9, v1

    .line 424
    .local v9, "it":I
    const/4 v10, 0x0

    .line 41
    .local v10, "$i$a$-repeat-AudioFx$bands$1$1":I
    invoke-virtual {v7, v2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(Ljava/lang/Object;)Z

    .end local v9    # "it":I
    .end local v10    # "$i$a$-repeat-AudioFx$bands$1$1":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .end local v7    # "$this$bands_u24lambda_u241":Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .end local v8    # "$i$a$-apply-AudioFx$bands$1":I
    :cond_0
    sput-object v6, Lcom/multitrack/app/player/playback/AudioFx;->bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    .line 43
    invoke-static {v2, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->bassStrength$delegate:Landroidx/compose/runtime/MutableState;

    .line 44
    invoke-static {v2, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->spatialWidth$delegate:Landroidx/compose/runtime/MutableState;

    .line 45
    invoke-static {v2, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->reverbWetLevel$delegate:Landroidx/compose/runtime/MutableState;

    .line 46
    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v2

    sput-object v2, Lcom/multitrack/app/player/playback/AudioFx;->reverbRoomSize$delegate:Landroidx/compose/runtime/MutableState;

    .line 47
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->reverbDiffusionValue$delegate:Landroidx/compose/runtime/MutableState;

    .line 49
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

    .line 55
    invoke-static {v3, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->hasRev$delegate:Landroidx/compose/runtime/MutableState;

    .line 58
    invoke-static {v3, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->extremeMode$delegate:Landroidx/compose/runtime/MutableState;

    .line 62
    invoke-static {v3, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->autoEqEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .line 66
    invoke-static {v3, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->autoSpatialEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .line 70
    invoke-static {v3, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->aiTrebleEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .line 77
    invoke-static {v3, v4, v5, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->denoiseEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .line 82
    const/4 v1, -0x1

    sput v1, Lcom/multitrack/app/player/playback/AudioFx;->savedVolume:I

    .line 113
    new-instance v1, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;

    new-array v4, v0, [F

    const/16 v14, 0x7e0

    const/4 v15, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v15}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;-><init>(I[FFFFZFZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Lcom/multitrack/app/player/playback/AudioFx;->snapshot:Lcom/multitrack/app/player/playback/AudioFx$Snapshot;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/player/playback/AudioFx;->$stable:I

    return-void

    :array_0
    .array-data 4
        0x41fc0000    # 31.5f
        0x427c0000    # 63.0f
        0x42fa0000    # 125.0f
        0x437a0000    # 250.0f
        0x43fa0000    # 500.0f
        0x447a0000    # 1000.0f
        0x44fa0000    # 2000.0f
        0x457a0000    # 4000.0f
        0x45fa0000    # 8000.0f
        0x467a0000    # 16000.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final applyReverbLocked()V
    .locals 4

    .line 241
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->rev:Landroid/media/audiofx/EnvironmentalReverb;

    if-nez v0, :cond_0

    return-void

    .line 242
    .local v0, "r":Landroid/media/audiofx/EnvironmentalReverb;
    :cond_0
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/AudioFx;

    .local v1, "$this$applyReverbLocked_u24lambda_u245":Lcom/multitrack/app/player/playback/AudioFx;
    const/4 v2, 0x0

    .line 243
    .local v2, "$i$a$-runCatching-AudioFx$applyReverbLocked$1":I
    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbWetLevel()I

    move-result v3

    add-int/lit16 v3, v3, -0x1f4

    mul-int/lit8 v3, v3, 0x28

    int-to-short v3, v3

    invoke-virtual {v0, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    .line 244
    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbRoomSize()I

    move-result v3

    mul-int/lit8 v3, v3, 0x5

    add-int/lit16 v3, v3, 0x12c

    invoke-virtual {v0, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    .line 245
    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbDiffusionValue()I

    move-result v3

    mul-int/lit8 v3, v3, 0xa

    int-to-short v3, v3

    invoke-virtual {v0, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    .line 246
    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbRoomSize()I

    move-result v3

    add-int/lit16 v3, v3, -0x1f4

    mul-int/lit8 v3, v3, 0x14

    int-to-short v3, v3

    invoke-virtual {v0, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 247
    nop

    .end local v1    # "$this$applyReverbLocked_u24lambda_u245":Lcom/multitrack/app/player/playback/AudioFx;
    .end local v2    # "$i$a$-runCatching-AudioFx$applyReverbLocked$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 242
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    :goto_0
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/AudioFx;

    .line 424
    .local v1, "$this$applyReverbLocked_u24lambda_u246":Lcom/multitrack/app/player/playback/AudioFx;
    const/4 v2, 0x0

    .line 248
    .local v2, "$i$a$-runCatching-AudioFx$applyReverbLocked$2":I
    invoke-virtual {v1}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbWetLevel()I

    move-result v3

    if-lez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v1    # "$this$applyReverbLocked_u24lambda_u246":Lcom/multitrack/app/player/playback/AudioFx;
    .end local v2    # "$i$a$-runCatching-AudioFx$applyReverbLocked$2":I
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    :goto_2
    return-void
.end method

.method private final bump()V
    .locals 14

    .line 119
    sget v0, Lcom/multitrack/app/player/playback/AudioFx;->version:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/multitrack/app/player/playback/AudioFx;->version:I

    .line 120
    const/16 v0, 0xa

    new-array v3, v0, [F

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    sget-object v2, Lcom/multitrack/app/player/playback/AudioFx;->bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v2, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    aput v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 121
    .local v3, "eq":[F
    :cond_0
    new-instance v0, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;

    .line 122
    sget v2, Lcom/multitrack/app/player/playback/AudioFx;->version:I

    .line 123
    nop

    .line 124
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getBassStrength()I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v1, v4

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, v1

    .line 125
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getSpatialWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v6, v1, v4

    .line 126
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getOutputGainDb()F

    move-result v7

    .line 127
    sget-boolean v8, Lcom/multitrack/app/player/playback/AudioFx;->limiterOn:Z

    .line 128
    nop

    .line 129
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoEqEnabled()Z

    move-result v9

    .line 130
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoSpatialEnabled()Z

    move-result v10

    .line 131
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAiTrebleEnabled()Z

    move-result v11

    .line 132
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getDenoiseEnabled()Z

    move-result v12

    .line 121
    const/high16 v13, -0x40800000    # -1.0f

    move-object v1, v0

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move v8, v13

    invoke-direct/range {v1 .. v12}, Lcom/multitrack/app/player/playback/AudioFx$Snapshot;-><init>(I[FFFFZFZZZZ)V

    sput-object v0, Lcom/multitrack/app/player/playback/AudioFx;->snapshot:Lcom/multitrack/app/player/playback/AudioFx$Snapshot;

    .line 134
    return-void
.end method

.method private final persist()V
    .locals 5

    .line 358
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->appContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 359
    .local v0, "c":Landroid/content/Context;
    :cond_0
    const-string v1, "audio_fx_v1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 360
    .local v1, "e":Landroid/content/SharedPreferences$Editor;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "band"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/multitrack/app/player/playback/AudioFx;->bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v4, v2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 361
    .end local v2    # "i":I
    :cond_1
    const-string v2, "bass"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getBassStrength()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 362
    const-string v2, "width"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getSpatialWidth()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 363
    const-string v2, "gain"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getOutputGainDb()F

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 364
    const-string v2, "rev_wet"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbWetLevel()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 365
    const-string v2, "rev_room"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbRoomSize()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 366
    const-string v2, "rev_diff"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbDiffusionValue()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 367
    const-string v2, "auto_eq"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoEqEnabled()Z

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 368
    const-string v2, "auto_spatial"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoSpatialEnabled()Z

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 369
    const-string v2, "ai_treble"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAiTrebleEnabled()Z

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 370
    const-string v2, "denoise"

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getDenoiseEnabled()Z

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 371
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v0

    .line 372
    return-void
.end method

.method private final setAiTrebleEnabled(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 70
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->aiTrebleEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 419
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 420
    nop

    .line 70
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final setAutoEqEnabled(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 62
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->autoEqEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 413
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 414
    nop

    .line 62
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final setAutoSpatialEnabled(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 66
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->autoSpatialEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 416
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 417
    nop

    .line 66
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final setDenoiseEnabled(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 77
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->denoiseEnabled$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 422
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 423
    nop

    .line 77
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final setExtremeMode(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 58
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->extremeMode$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 410
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 411
    nop

    .line 58
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final setHasRev(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 55
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->hasRev$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 407
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 408
    nop

    .line 55
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final setReady(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 37
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->ready$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 386
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 387
    nop

    .line 37
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method private final setSessionId(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 35
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->sessionId$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 383
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 384
    nop

    .line 35
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method


# virtual methods
.method public final attach(I)V
    .locals 8
    .param p1, "id"    # I

    .line 140
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getSessionId()I

    move-result v0

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getReady()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 141
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/AudioFx;

    .line 424
    .local v1, "$this$attach_u24lambda_u242":Lcom/multitrack/app/player/playback/AudioFx;
    const/4 v2, 0x0

    .line 141
    .local v2, "$i$a$-runCatching-AudioFx$attach$1":I
    sget-object v3, Lcom/multitrack/app/player/playback/AudioFx;->rev:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_1
    move-object v3, v0

    .end local v1    # "$this$attach_u24lambda_u242":Lcom/multitrack/app/player/playback/AudioFx;
    .end local v2    # "$i$a$-runCatching-AudioFx$attach$1":I
    :goto_0
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    :goto_1
    sput-object v0, Lcom/multitrack/app/player/playback/AudioFx;->rev:Landroid/media/audiofx/EnvironmentalReverb;

    .line 143
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setHasRev(Z)V

    .line 144
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/AudioFx;->setSessionId(I)V

    .line 145
    invoke-direct {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setReady(Z)V

    .line 146
    if-nez p1, :cond_2

    return-void

    .line 147
    :cond_2
    const/4 v1, 0x1

    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/multitrack/app/player/playback/AudioFx;

    .local v2, "$this$attach_u24lambda_u244":Lcom/multitrack/app/player/playback/AudioFx;
    const/4 v3, 0x0

    .line 148
    .local v3, "$i$a$-runCatching-AudioFx$attach$2":I
    new-instance v4, Landroid/media/audiofx/EnvironmentalReverb;

    invoke-direct {v4, v0, p1}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    move-object v5, v4

    .local v5, "r":Landroid/media/audiofx/EnvironmentalReverb;
    const/4 v6, 0x0

    .line 149
    .local v6, "$i$a$-also-AudioFx$attach$2$1":I
    invoke-virtual {v2}, Lcom/multitrack/app/player/playback/AudioFx;->getReverbWetLevel()I

    move-result v7

    if-lez v7, :cond_3

    move v0, v1

    :cond_3
    invoke-virtual {v5, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 150
    invoke-direct {v2}, Lcom/multitrack/app/player/playback/AudioFx;->applyReverbLocked()V

    .line 151
    nop

    .line 148
    .end local v5    # "r":Landroid/media/audiofx/EnvironmentalReverb;
    .end local v6    # "$i$a$-also-AudioFx$attach$2$1":I
    sput-object v4, Lcom/multitrack/app/player/playback/AudioFx;->rev:Landroid/media/audiofx/EnvironmentalReverb;

    .line 152
    invoke-direct {v2, v1}, Lcom/multitrack/app/player/playback/AudioFx;->setHasRev(Z)V

    .line 153
    nop

    .end local v2    # "$this$attach_u24lambda_u244":Lcom/multitrack/app/player/playback/AudioFx;
    .end local v3    # "$i$a$-runCatching-AudioFx$attach$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 147
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    :goto_2
    invoke-direct {p0, v1}, Lcom/multitrack/app/player/playback/AudioFx;->setReady(Z)V

    .line 158
    return-void
.end method

.method public final bandCenterLabel(I)Ljava/lang/String;
    .locals 3
    .param p1, "i"    # I

    .line 161
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->BAND_HZ:[F

    const/4 v1, 0x0

    const/16 v2, 0x9

    invoke-static {p1, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    aget v0, v0, v1

    .line 162
    .local v0, "c":F
    const/high16 v1, 0x447a0000    # 1000.0f

    cmpl-float v2, v0, v1

    if-ltz v2, :cond_0

    div-float v1, v0, v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "k"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    float-to-int v1, v0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public final bindContext(Landroid/content/Context;)V
    .locals 1
    .param p1, "c"    # Landroid/content/Context;

    const-string v0, "c"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/playback/AudioFx;->appContext:Landroid/content/Context;

    return-void
.end method

.method public final getAiAnyEnabled()Z
    .locals 1

    .line 228
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAiTrebleEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getDenoiseEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoEqEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoSpatialEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final getAiEnabledCount()I
    .locals 2

    .line 232
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAiTrebleEnabled()Z

    move-result v0

    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getDenoiseEnabled()Z

    move-result v1

    add-int/2addr v0, v1

    .line 233
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoEqEnabled()Z

    move-result v1

    .line 232
    add-int/2addr v0, v1

    .line 233
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getAutoSpatialEnabled()Z

    move-result v1

    .line 232
    add-int/2addr v0, v1

    .line 233
    return v0
.end method

.method public final getAiTrebleEnabled()Z
    .locals 3

    .line 70
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->aiTrebleEnabled$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 418
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 70
    return v0
.end method

.method public final getAutoEqEnabled()Z
    .locals 3

    .line 62
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->autoEqEnabled$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 412
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 62
    return v0
.end method

.method public final getAutoSpatialEnabled()Z
    .locals 3

    .line 66
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->autoSpatialEnabled$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 415
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 66
    return v0
.end method

.method public final getBAND_HZ()[F
    .locals 1

    .line 31
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->BAND_HZ:[F

    return-object v0
.end method

.method public final getBands()Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 41
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    return-object v0
.end method

.method public final getBassStrength()I
    .locals 3

    .line 43
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->bassStrength$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 388
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 43
    return v0
.end method

.method public final getDenoiseEnabled()Z
    .locals 3

    .line 77
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->denoiseEnabled$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 421
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 77
    return v0
.end method

.method public final getExtremeMode()Z
    .locals 3

    .line 58
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->extremeMode$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 409
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 58
    return v0
.end method

.method public final getHasBass()Z
    .locals 1

    .line 53
    const/4 v0, 0x1

    return v0
.end method

.method public final getHasEq()Z
    .locals 1

    .line 52
    const/4 v0, 0x1

    return v0
.end method

.method public final getHasRev()Z
    .locals 3

    .line 55
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->hasRev$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 406
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 55
    return v0
.end method

.method public final getHasVirt()Z
    .locals 1

    .line 54
    const/4 v0, 0x1

    return v0
.end method

.method public final getOutputGainDb()F
    .locals 3

    .line 49
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 403
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 49
    return v0
.end method

.method public final getReady()Z
    .locals 3

    .line 37
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->ready$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 385
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 37
    return v0
.end method

.method public final getReverbDiffusionValue()I
    .locals 3

    .line 47
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->reverbDiffusionValue$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 400
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 47
    return v0
.end method

.method public final getReverbRoomSize()I
    .locals 3

    .line 46
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->reverbRoomSize$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 397
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 46
    return v0
.end method

.method public final getReverbWetLevel()I
    .locals 3

    .line 45
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->reverbWetLevel$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 394
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 45
    return v0
.end method

.method public final getSessionId()I
    .locals 3

    .line 35
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->sessionId$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 382
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 35
    return v0
.end method

.method public final getSnapshot()Lcom/multitrack/app/player/playback/AudioFx$Snapshot;
    .locals 1

    .line 113
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->snapshot:Lcom/multitrack/app/player/playback/AudioFx$Snapshot;

    return-object v0
.end method

.method public final getSpatialWidth()I
    .locals 3

    .line 44
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->spatialWidth$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 391
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 44
    return v0
.end method

.method public final release()V
    .locals 4

    .line 375
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/multitrack/app/player/playback/AudioFx;

    .line 424
    .local v1, "$this$release_u24lambda_u2411":Lcom/multitrack/app/player/playback/AudioFx;
    const/4 v2, 0x0

    .line 375
    .local v2, "$i$a$-runCatching-AudioFx$release$1":I
    sget-object v3, Lcom/multitrack/app/player/playback/AudioFx;->rev:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_0
    move-object v3, v0

    .end local v1    # "$this$release_u24lambda_u2411":Lcom/multitrack/app/player/playback/AudioFx;
    .end local v2    # "$i$a$-runCatching-AudioFx$release$1":I
    :goto_0
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    :goto_1
    sput-object v0, Lcom/multitrack/app/player/playback/AudioFx;->rev:Landroid/media/audiofx/EnvironmentalReverb;

    .line 377
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setReady(Z)V

    .line 378
    invoke-direct {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setHasRev(Z)V

    .line 379
    return-void
.end method

.method public final resetAll()V
    .locals 3

    .line 253
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0xa

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 254
    .end local v0    # "i":I
    :cond_0
    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setBassStrength(I)V

    .line 255
    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setSpatialWidth(I)V

    .line 256
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setOutputGainDb(F)V

    .line 257
    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbWetLevel(I)V

    .line 258
    const/16 v0, 0x1f4

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbRoomSize(I)V

    .line 259
    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbDiffusionValue(I)V

    .line 260
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getExtremeMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 262
    sput-boolean v2, Lcom/multitrack/app/player/playback/AudioFx;->limiterOn:Z

    .line 263
    invoke-direct {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setExtremeMode(Z)V

    .line 265
    :cond_1
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 266
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->applyReverbLocked()V

    .line 267
    return-void
.end method

.method public final restore(Landroid/content/Context;)V
    .locals 7
    .param p1, "c"    # Landroid/content/Context;

    const-string v0, "c"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 338
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/playback/AudioFx;->appContext:Landroid/content/Context;

    .line 339
    const-string v0, "audio_fx_v1"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 340
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v2, "ai_treble"
    # 4.3.1：只要保存过任意键就逐项恢复（缺省键用默认值），不再因缺少 ai_treble 直接跳过
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 341
    :cond_0
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/16 v4, 0xa

    if-ge v3, v4, :cond_1

    sget-object v4, Lcom/multitrack/app/player/playback/AudioFx;->bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "band"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 342
    .end local v3    # "i":I
    :cond_1
    const-string v3, "bass"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setBassStrength(I)V

    .line 343
    const-string v3, "width"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setSpatialWidth(I)V

    .line 344
    const-string v3, "gain"

    const/4 v4, 0x0

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    invoke-virtual {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setOutputGainDb(F)V

    .line 345
    const-string v3, "rev_wet"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbWetLevel(I)V

    .line 346
    const-string v3, "rev_room"

    const/16 v4, 0x1f4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbRoomSize(I)V

    .line 347
    const-string v3, "rev_diff"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbDiffusionValue(I)V

    .line 348
    const-string v3, "auto_eq"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setAutoEqEnabled(Z)V

    .line 349
    const-string v3, "auto_spatial"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/multitrack/app/player/playback/AudioFx;->setAutoSpatialEnabled(Z)V

    .line 350
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setAiTrebleEnabled(Z)V

    .line 351
    const-string v2, "denoise"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {p0, v1}, Lcom/multitrack/app/player/playback/AudioFx;->setDenoiseEnabled(Z)V

    .line 353
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->applyReverbLocked()V

    .line 354
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 355
    return-void
.end method

.method public final setAiTreble(Z)V
    .locals 0
    .param p1, "on"    # Z

    .line 211
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/AudioFx;->setAiTrebleEnabled(Z)V

    .line 212
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 213
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 214
    return-void
.end method

.method public final setAutoEq(Z)V
    .locals 0
    .param p1, "on"    # Z

    .line 194
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/AudioFx;->setAutoEqEnabled(Z)V

    .line 195
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 196
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 197
    return-void
.end method

.method public final setAutoSpatial(Z)V
    .locals 0
    .param p1, "on"    # Z

    .line 201
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/AudioFx;->setAutoSpatialEnabled(Z)V

    .line 202
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 203
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 204
    return-void
.end method

.method public final setBand(II)V
    .locals 3
    .param p1, "i"    # I
    .param p2, "level"    # I

    .line 166
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->bands:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    const/16 v1, -0x4b0

    const/16 v2, 0x4b0

    invoke-static {p2, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 167
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 168
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 169
    return-void
.end method

.method public final setBass(I)V
    .locals 2
    .param p1, "v"    # I

    .line 172
    const/4 v0, 0x0

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setBassStrength(I)V

    .line 173
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 174
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 175
    return-void
.end method

.method public final setBassStrength(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 43
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->bassStrength$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 389
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 390
    nop

    .line 43
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setDenoise(Z)V
    .locals 0
    .param p1, "on"    # Z

    .line 221
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/AudioFx;->setDenoiseEnabled(Z)V

    .line 222
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 223
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 224
    return-void
.end method

.method public final setExtreme(Z)V
    .locals 11
    .param p1, "on"    # Z

    .line 278
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getExtremeMode()Z

    move-result v0

    .line 279
    .local v0, "was":Z
    invoke-direct {p0, p1}, Lcom/multitrack/app/player/playback/AudioFx;->setExtremeMode(Z)V

    .line 280
    sget-object v1, Lcom/multitrack/app/player/playback/AudioFx;->appContext:Landroid/content/Context;

    .line 281
    .local v1, "ctx":Landroid/content/Context;
    const-string v2, "null cannot be cast to non-null type android.media.AudioManager"

    const-string v3, "audio"

    const/4 v4, 0x3

    const/4 v5, 0x0

    if-eqz p1, :cond_3

    .line 282
    if-eqz v1, :cond_1

    move-object v6, v1

    .local v6, "c":Landroid/content/Context;
    const/4 v7, 0x0

    .line 283
    .local v7, "$i$a$-let-AudioFx$setExtreme$1":I
    sget-object v8, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    :try_start_0
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .local v8, "$this$setExtreme_u24lambda_u248_u24lambda_u247":Lcom/multitrack/app/player/playback/AudioFx;
    const/4 v9, 0x0

    .line 284
    .local v9, "$i$a$-runCatching-AudioFx$setExtreme$1$1":I
    invoke-virtual {v6, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/media/AudioManager;

    move-object v2, v3

    .line 285
    .local v2, "am":Landroid/media/AudioManager;
    sget v3, Lcom/multitrack/app/player/playback/AudioFx;->savedVolume:I

    if-gez v3, :cond_0

    invoke-virtual {v2, v4}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    sput v3, Lcom/multitrack/app/player/playback/AudioFx;->savedVolume:I

    .line 286
    :cond_0
    nop

    .line 287
    nop

    .line 288
    invoke-virtual {v2, v4}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v3

    .line 289
    nop

    .line 286
    invoke-virtual {v2, v4, v3, v5}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 291
    nop

    .end local v2    # "am":Landroid/media/AudioManager;
    .end local v8    # "$this$setExtreme_u24lambda_u248_u24lambda_u247":Lcom/multitrack/app/player/playback/AudioFx;
    .end local v9    # "$i$a$-runCatching-AudioFx$setExtreme$1$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 283
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .end local v6    # "c":Landroid/content/Context;
    .end local v7    # "$i$a$-let-AudioFx$setExtreme$1":I
    :goto_0
    invoke-static {v2}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 282
    nop

    .line 294
    :cond_1
    if-nez v0, :cond_2

    .line 295
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getOutputGainDb()F

    move-result v2

    sput v2, Lcom/multitrack/app/player/playback/AudioFx;->savedGain:F

    .line 296
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getBassStrength()I

    move-result v2

    sput v2, Lcom/multitrack/app/player/playback/AudioFx;->savedBass:I

    .line 297
    invoke-virtual {p0}, Lcom/multitrack/app/player/playback/AudioFx;->getSpatialWidth()I

    move-result v2

    sput v2, Lcom/multitrack/app/player/playback/AudioFx;->savedWidth:I

    .line 299
    :cond_2
    const/4 v2, 0x1

    sput-boolean v2, Lcom/multitrack/app/player/playback/AudioFx;->limiterOn:Z

    .line 300
    const/16 v2, 0x168

    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setBass(I)V

    .line 301
    const/16 v2, 0x208

    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setSpatial(I)V

    .line 302
    const/16 v2, 0xb4

    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbWet(I)V

    .line 303
    const/16 v2, 0x258

    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbRoom(I)V

    .line 304
    const/16 v2, 0x28a

    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbDiffusion(I)V

    .line 305
    sget v2, Lcom/multitrack/app/player/playback/AudioFx;->savedGain:F

    const/high16 v3, 0x41100000    # 9.0f

    add-float/2addr v2, v3

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v2

    invoke-virtual {p0, v2}, Lcom/multitrack/app/player/playback/AudioFx;->setOutputGain(F)V

    goto :goto_2

    .line 307
    :cond_3
    sput-boolean v5, Lcom/multitrack/app/player/playback/AudioFx;->limiterOn:Z

    .line 308
    sget v6, Lcom/multitrack/app/player/playback/AudioFx;->savedGain:F

    invoke-virtual {p0, v6}, Lcom/multitrack/app/player/playback/AudioFx;->setOutputGain(F)V

    .line 309
    sget v6, Lcom/multitrack/app/player/playback/AudioFx;->savedBass:I

    invoke-virtual {p0, v6}, Lcom/multitrack/app/player/playback/AudioFx;->setBass(I)V

    .line 310
    sget v6, Lcom/multitrack/app/player/playback/AudioFx;->savedWidth:I

    invoke-virtual {p0, v6}, Lcom/multitrack/app/player/playback/AudioFx;->setSpatial(I)V

    .line 311
    invoke-virtual {p0, v5}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbWet(I)V

    .line 312
    if-eqz v1, :cond_5

    move-object v6, v1

    .restart local v6    # "c":Landroid/content/Context;
    const/4 v7, 0x0

    .line 313
    .local v7, "$i$a$-let-AudioFx$setExtreme$2":I
    sget-object v8, Lcom/multitrack/app/player/playback/AudioFx;->INSTANCE:Lcom/multitrack/app/player/playback/AudioFx;

    :try_start_1
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .local v8, "$this$setExtreme_u24lambda_u2410_u24lambda_u249":Lcom/multitrack/app/player/playback/AudioFx;
    const/4 v9, 0x0

    .line 314
    .local v9, "$i$a$-runCatching-AudioFx$setExtreme$2$1":I
    sget v10, Lcom/multitrack/app/player/playback/AudioFx;->savedVolume:I

    if-ltz v10, :cond_4

    .line 315
    invoke-virtual {v6, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/media/AudioManager;

    move-object v2, v3

    .line 316
    .restart local v2    # "am":Landroid/media/AudioManager;
    sget v3, Lcom/multitrack/app/player/playback/AudioFx;->savedVolume:I

    invoke-virtual {v2, v4, v3, v5}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 318
    .end local v2    # "am":Landroid/media/AudioManager;
    :cond_4
    nop

    .end local v8    # "$this$setExtreme_u24lambda_u2410_u24lambda_u249":Lcom/multitrack/app/player/playback/AudioFx;
    .end local v9    # "$i$a$-runCatching-AudioFx$setExtreme$2$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 313
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .end local v6    # "c":Landroid/content/Context;
    .end local v7    # "$i$a$-let-AudioFx$setExtreme$2":I
    :goto_1
    invoke-static {v2}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 312
    nop

    .line 320
    :cond_5
    const/4 v2, -0x1

    sput v2, Lcom/multitrack/app/player/playback/AudioFx;->savedVolume:I

    .line 322
    :goto_2
    return-void
.end method

.method public final setOutputGain(F)V
    .locals 2
    .param p1, "db"    # F

    .line 184
    const/high16 v0, -0x3ec00000    # -12.0f

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setOutputGainDb(F)V

    .line 185
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 186
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 187
    return-void
.end method

.method public final setOutputGainDb(F)V
    .locals 4
    .param p1, "<set-?>"    # F

    .line 49
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 404
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 405
    nop

    .line 49
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setReverbDiffusion(I)V
    .locals 2
    .param p1, "v"    # I

    .line 237
    const/4 v0, 0x0

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbDiffusionValue(I)V

    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->applyReverbLocked()V

    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    return-void
.end method

.method public final setReverbDiffusionValue(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 47
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->reverbDiffusionValue$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 401
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 402
    nop

    .line 47
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setReverbRoom(I)V
    .locals 2
    .param p1, "v"    # I

    .line 236
    const/4 v0, 0x0

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbRoomSize(I)V

    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->applyReverbLocked()V

    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    return-void
.end method

.method public final setReverbRoomSize(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 46
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->reverbRoomSize$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 398
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 399
    nop

    .line 46
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setReverbWet(I)V
    .locals 2
    .param p1, "v"    # I

    .line 235
    const/4 v0, 0x0

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setReverbWetLevel(I)V

    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->applyReverbLocked()V

    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    return-void
.end method

.method public final setReverbWetLevel(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 45
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->reverbWetLevel$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 395
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 396
    nop

    .line 45
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setSpatial(I)V
    .locals 2
    .param p1, "v"    # I

    .line 178
    const/4 v0, 0x0

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/playback/AudioFx;->setSpatialWidth(I)V

    .line 179
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->bump()V

    .line 180
    invoke-direct {p0}, Lcom/multitrack/app/player/playback/AudioFx;->persist()V

    .line 181
    return-void
.end method

.method public final setSpatialWidth(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 44
    sget-object v0, Lcom/multitrack/app/player/playback/AudioFx;->spatialWidth$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 392
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 393
    nop

    .line 44
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method
