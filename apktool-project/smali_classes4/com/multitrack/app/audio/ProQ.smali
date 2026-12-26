.class public final Lcom/multitrack/app/audio/ProQ;
.super Ljava/lang/Object;
.source "ProQ.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nProQ.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ProQ.kt\ncom/multitrack/app/audio/ProQ\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,346:1\n81#2:347\n107#2,2:348\n81#2:350\n107#2,2:351\n81#2:353\n107#2,2:354\n81#2:356\n107#2,2:357\n81#2:359\n107#2,2:360\n81#2:362\n107#2,2:363\n819#3:365\n847#3,2:366\n1549#3:368\n1620#3,3:369\n1549#3:372\n1620#3,3:373\n*S KotlinDebug\n*F\n+ 1 ProQ.kt\ncom/multitrack/app/audio/ProQ\n*L\n152#1:347\n152#1:348,2\n159#1:350\n159#1:351,2\n160#1:353\n160#1:354,2\n161#1:356\n161#1:357,2\n162#1:359\n162#1:360,2\n163#1:362\n163#1:363,2\n176#1:365\n176#1:366,2\n181#1:368\n181#1:369,3\n185#1:372\n185#1:373,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\r\n\u0002\u0010\u0006\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J \u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\r2\u0006\u0010.\u001a\u00020,2\u0008\u0008\u0002\u0010/\u001a\u00020\u0019J\u0018\u00100\u001a\u00020,2\u0006\u0010.\u001a\u00020,2\u0008\u0008\u0002\u0010/\u001a\u00020\u0019J\u0018\u00101\u001a\u00020\r2\u0006\u0010.\u001a\u00020\u001e2\u0008\u0008\u0002\u00102\u001a\u00020\u001eJ\u000e\u00103\u001a\u0002042\u0006\u00105\u001a\u00020\u0019J\u0006\u00106\u001a\u000204J\u0006\u00107\u001a\u000204J\"\u00108\u001a\u0002042\u0006\u00105\u001a\u00020\u00192\u0012\u00109\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0:R+\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR7\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c2\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0013\u0010\u000b\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R+\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0017\u0010\u000b\u001a\u0004\u0008\u0015\u0010\u0007\"\u0004\u0008\u0016\u0010\tR\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u001d\u0010\u000b\u001a\u0004\u0008\u001b\u0010\u0007\"\u0004\u0008\u001c\u0010\tR+\u0010\u001f\u001a\u00020\u001e2\u0006\u0010\u0003\u001a\u00020\u001e8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008$\u0010\u000b\u001a\u0004\u0008 \u0010!\"\u0004\u0008\"\u0010#R+\u0010%\u001a\u00020\u00192\u0006\u0010\u0003\u001a\u00020\u00198F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008*\u0010\u000b\u001a\u0004\u0008&\u0010\'\"\u0004\u0008(\u0010)\u00a8\u0006;"
    }
    d2 = {
        "Lcom/multitrack/app/audio/ProQ;",
        "",
        "()V",
        "<set-?>",
        "",
        "analyzerOn",
        "getAnalyzerOn",
        "()Z",
        "setAnalyzerOn",
        "(Z)V",
        "analyzerOn$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "",
        "Lcom/multitrack/app/audio/EqBand;",
        "bands",
        "getBands",
        "()Ljava/util/List;",
        "setBands",
        "(Ljava/util/List;)V",
        "bands$delegate",
        "bypass",
        "getBypass",
        "setBypass",
        "bypass$delegate",
        "nextId",
        "",
        "open",
        "getOpen",
        "setOpen",
        "open$delegate",
        "",
        "outputGainDb",
        "getOutputGainDb",
        "()F",
        "setOutputGainDb",
        "(F)V",
        "outputGainDb$delegate",
        "selectedId",
        "getSelectedId",
        "()I",
        "setSelectedId",
        "(I)V",
        "selectedId$delegate",
        "bandMagnitudeDb",
        "",
        "band",
        "freq",
        "sr",
        "magnitudeDb",
        "newBand",
        "gain",
        "removeBand",
        "",
        "id",
        "reset",
        "resetAll",
        "update",
        "block",
        "Lkotlin/Function1;",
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

.field public static final INSTANCE:Lcom/multitrack/app/audio/ProQ;

.field private static final analyzerOn$delegate:Landroidx/compose/runtime/MutableState;

.field private static final bands$delegate:Landroidx/compose/runtime/MutableState;

.field private static final bypass$delegate:Landroidx/compose/runtime/MutableState;

.field private static nextId:I

.field private static final open$delegate:Landroidx/compose/runtime/MutableState;

.field private static final outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

.field private static final selectedId$delegate:Landroidx/compose/runtime/MutableState;


# direct methods
.method static constructor <clinit>()V
    .locals 20

    new-instance v0, Lcom/multitrack/app/audio/ProQ;

    invoke-direct {v0}, Lcom/multitrack/app/audio/ProQ;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    .line 152
    nop

    .line 154
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/multitrack/app/audio/EqBand;

    new-instance v10, Lcom/multitrack/app/audio/EqBand;

    sget-object v3, Lcom/multitrack/app/audio/EqType;->LOW_SHELF:Lcom/multitrack/app/audio/EqType;

    const/16 v8, 0x20

    const/4 v9, 0x0

    const/4 v2, 0x1

    const/high16 v4, 0x42c80000    # 100.0f

    const/4 v5, 0x0

    const v6, 0x3f333333    # 0.7f

    const/4 v7, 0x0

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v1, 0x0

    .line 159
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 154
    aput-object v10, v0, v1

    .line 155
    new-instance v1, Lcom/multitrack/app/audio/EqBand;

    sget-object v13, Lcom/multitrack/app/audio/EqType;->BELL:Lcom/multitrack/app/audio/EqType;

    const/16 v18, 0x20

    const/16 v19, 0x0

    const/4 v12, 0x2

    const/high16 v14, 0x447a0000    # 1000.0f

    const/4 v15, 0x0

    const v16, 0x3f333333    # 0.7f

    const/16 v17, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v19}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 154
    nop

    .line 156
    new-instance v1, Lcom/multitrack/app/audio/EqBand;

    sget-object v6, Lcom/multitrack/app/audio/EqType;->HIGH_SHELF:Lcom/multitrack/app/audio/EqType;

    const/16 v11, 0x20

    const/4 v12, 0x0

    const/4 v5, 0x3

    const/high16 v7, 0x45fa0000    # 8000.0f

    const/4 v8, 0x0

    const v9, 0x3f333333    # 0.7f

    const/4 v10, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v12}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 154
    nop

    .line 153
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 152
    const/4 v1, 0x0

    invoke-static {v0, v1, v4, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/ProQ;->bands$delegate:Landroidx/compose/runtime/MutableState;

    .line 159
    invoke-static {v2, v1, v4, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/ProQ;->bypass$delegate:Landroidx/compose/runtime/MutableState;

    .line 160
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0, v1, v4, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/ProQ;->outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

    .line 161
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0, v1, v4, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/ProQ;->analyzerOn$delegate:Landroidx/compose/runtime/MutableState;

    .line 162
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v1, v4, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/ProQ;->selectedId$delegate:Landroidx/compose/runtime/MutableState;

    .line 163
    invoke-static {v2, v1, v4, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/ProQ;->open$delegate:Landroidx/compose/runtime/MutableState;

    .line 165
    const/4 v0, 0x4

    sput v0, Lcom/multitrack/app/audio/ProQ;->nextId:I

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/ProQ;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic bandMagnitudeDb$default(Lcom/multitrack/app/audio/ProQ;Lcom/multitrack/app/audio/EqBand;DIILjava/lang/Object;)D
    .locals 0

    .line 201
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const p4, 0xac44

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/multitrack/app/audio/ProQ;->bandMagnitudeDb(Lcom/multitrack/app/audio/EqBand;DI)D

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic magnitudeDb$default(Lcom/multitrack/app/audio/ProQ;DIILjava/lang/Object;)D
    .locals 0

    .line 206
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const p3, 0xac44

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/multitrack/app/audio/ProQ;->magnitudeDb(DI)D

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic newBand$default(Lcom/multitrack/app/audio/ProQ;FFILjava/lang/Object;)Lcom/multitrack/app/audio/EqBand;
    .locals 0

    .line 167
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/high16 p2, 0x40400000    # 3.0f

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/multitrack/app/audio/ProQ;->newBand(FF)Lcom/multitrack/app/audio/EqBand;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final bandMagnitudeDb(Lcom/multitrack/app/audio/EqBand;DI)D
    .locals 2
    .param p1, "band"    # Lcom/multitrack/app/audio/EqBand;
    .param p2, "freq"    # D
    .param p4, "sr"    # I

    const-string v0, "band"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    invoke-virtual {p1}, Lcom/multitrack/app/audio/EqBand;->getEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 203
    :cond_0
    sget-object v0, Lcom/multitrack/app/audio/BiquadCalc;->INSTANCE:Lcom/multitrack/app/audio/BiquadCalc;

    sget-object v1, Lcom/multitrack/app/audio/BiquadCalc;->INSTANCE:Lcom/multitrack/app/audio/BiquadCalc;

    invoke-virtual {v1, p1, p4}, Lcom/multitrack/app/audio/BiquadCalc;->compute(Lcom/multitrack/app/audio/EqBand;I)Lcom/multitrack/app/audio/Coefficients;

    move-result-object v1

    invoke-virtual {v0, v1, p2, p3, p4}, Lcom/multitrack/app/audio/BiquadCalc;->magnitudeDb(Lcom/multitrack/app/audio/Coefficients;DI)D

    move-result-wide v0

    return-wide v0
.end method

.method public final getAnalyzerOn()Z
    .locals 3

    .line 161
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->analyzerOn$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 356
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 161
    return v0
.end method

.method public final getBands()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/audio/EqBand;",
            ">;"
        }
    .end annotation

    .line 152
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->bands$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 347
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/util/List;

    .line 152
    return-object v0
.end method

.method public final getBypass()Z
    .locals 3

    .line 159
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->bypass$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 350
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 159
    return v0
.end method

.method public final getOpen()Z
    .locals 3

    .line 163
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->open$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 362
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 163
    return v0
.end method

.method public final getOutputGainDb()F
    .locals 3

    .line 160
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 353
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 160
    return v0
.end method

.method public final getSelectedId()I
    .locals 3

    .line 162
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->selectedId$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue$iv":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 359
    .local v2, "$i$f$getValue":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue$iv":Landroidx/compose/runtime/State;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue":I
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 162
    return v0
.end method

.method public final magnitudeDb(DI)D
    .locals 7
    .param p1, "freq"    # D
    .param p3, "sr"    # I

    .line 207
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getBypass()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 208
    :cond_0
    const-wide/16 v0, 0x0

    .line 209
    .local v0, "sum":D
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/multitrack/app/audio/EqBand;

    .line 210
    .local v3, "b":Lcom/multitrack/app/audio/EqBand;
    invoke-virtual {v3}, Lcom/multitrack/app/audio/EqBand;->getEnabled()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 211
    sget-object v4, Lcom/multitrack/app/audio/BiquadCalc;->INSTANCE:Lcom/multitrack/app/audio/BiquadCalc;

    invoke-virtual {v4, v3, p3}, Lcom/multitrack/app/audio/BiquadCalc;->compute(Lcom/multitrack/app/audio/EqBand;I)Lcom/multitrack/app/audio/Coefficients;

    move-result-object v4

    .line 212
    .local v4, "c":Lcom/multitrack/app/audio/Coefficients;
    sget-object v5, Lcom/multitrack/app/audio/BiquadCalc;->INSTANCE:Lcom/multitrack/app/audio/BiquadCalc;

    invoke-virtual {v5, v4, p1, p2, p3}, Lcom/multitrack/app/audio/BiquadCalc;->magnitudeDb(Lcom/multitrack/app/audio/Coefficients;DI)D

    move-result-wide v5

    add-double/2addr v0, v5

    .end local v3    # "b":Lcom/multitrack/app/audio/EqBand;
    .end local v4    # "c":Lcom/multitrack/app/audio/Coefficients;
    goto :goto_0

    .line 214
    :cond_2
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getOutputGainDb()F

    move-result v2

    float-to-double v2, v2

    add-double/2addr v2, v0

    return-wide v2
.end method

.method public final newBand(FF)Lcom/multitrack/app/audio/EqBand;
    .locals 10
    .param p1, "freq"    # F
    .param p2, "gain"    # F

    .line 168
    new-instance v9, Lcom/multitrack/app/audio/EqBand;

    sget v1, Lcom/multitrack/app/audio/ProQ;->nextId:I

    add-int/lit8 v0, v1, 0x1

    sput v0, Lcom/multitrack/app/audio/ProQ;->nextId:I

    sget-object v2, Lcom/multitrack/app/audio/EqType;->BELL:Lcom/multitrack/app/audio/EqType;

    const/16 v7, 0x20

    const/4 v8, 0x0

    const v5, 0x3f333333    # 0.7f

    const/4 v6, 0x0

    move-object v0, v9

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 169
    .local v0, "b":Lcom/multitrack/app/audio/EqBand;
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/multitrack/app/audio/ProQ;->setBands(Ljava/util/List;)V

    .line 170
    invoke-virtual {v0}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/multitrack/app/audio/ProQ;->setSelectedId(I)V

    .line 171
    return-object v0
.end method

.method public final removeBand(I)V
    .locals 11
    .param p1, "id"    # I

    .line 175
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    return-void

    .line 176
    :cond_0
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 365
    .local v2, "$i$f$filterNot":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 366
    .local v5, "$i$f$filterNotTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/multitrack/app/audio/EqBand;

    .local v8, "it":Lcom/multitrack/app/audio/EqBand;
    const/4 v9, 0x0

    .line 176
    .local v9, "$i$a$-filterNot-ProQ$removeBand$1":I
    invoke-virtual {v8}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v10

    if-ne v10, p1, :cond_2

    move v10, v1

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    .line 366
    .end local v8    # "it":Lcom/multitrack/app/audio/EqBand;
    .end local v9    # "$i$a$-filterNot-ProQ$removeBand$1":I
    :goto_1
    if-nez v10, :cond_1

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 367
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterNotTo":I
    move-object v1, v3

    check-cast v1, Ljava/util/List;

    .line 365
    nop

    .line 176
    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filterNot":I
    invoke-virtual {p0, v1}, Lcom/multitrack/app/audio/ProQ;->setBands(Ljava/util/List;)V

    .line 177
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getSelectedId()I

    move-result v0

    if-ne v0, p1, :cond_4

    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/audio/EqBand;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/audio/ProQ;->setSelectedId(I)V

    .line 178
    :cond_4
    return-void
.end method

.method public final reset()V
    .locals 21

    .line 189
    move-object/from16 v0, p0

    .line 190
    const/4 v1, 0x3

    new-array v1, v1, [Lcom/multitrack/app/audio/EqBand;

    new-instance v11, Lcom/multitrack/app/audio/EqBand;

    sget-object v4, Lcom/multitrack/app/audio/EqType;->LOW_SHELF:Lcom/multitrack/app/audio/EqType;

    const/16 v9, 0x20

    const/4 v10, 0x0

    const/4 v3, 0x1

    const/high16 v5, 0x42c80000    # 100.0f

    const/4 v6, 0x0

    const v7, 0x3f333333    # 0.7f

    const/4 v8, 0x0

    move-object v2, v11

    invoke-direct/range {v2 .. v10}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x0

    aput-object v11, v1, v2

    .line 191
    new-instance v3, Lcom/multitrack/app/audio/EqBand;

    sget-object v14, Lcom/multitrack/app/audio/EqType;->BELL:Lcom/multitrack/app/audio/EqType;

    const/16 v19, 0x20

    const/16 v20, 0x0

    const/4 v13, 0x2

    const/high16 v15, 0x447a0000    # 1000.0f

    const/16 v16, 0x0

    const v17, 0x3f333333    # 0.7f

    const/16 v18, 0x0

    move-object v12, v3

    invoke-direct/range {v12 .. v20}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v4, 0x1

    aput-object v3, v1, v4

    .line 190
    nop

    .line 192
    new-instance v3, Lcom/multitrack/app/audio/EqBand;

    sget-object v7, Lcom/multitrack/app/audio/EqType;->HIGH_SHELF:Lcom/multitrack/app/audio/EqType;

    const/16 v12, 0x20

    const/4 v13, 0x0

    const/4 v6, 0x3

    const/high16 v8, 0x45fa0000    # 8000.0f

    const/4 v9, 0x0

    const v10, 0x3f333333    # 0.7f

    const/4 v11, 0x0

    move-object v5, v3

    invoke-direct/range {v5 .. v13}, Lcom/multitrack/app/audio/EqBand;-><init>(ILcom/multitrack/app/audio/EqType;FFFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v4, 0x2

    aput-object v3, v1, v4

    .line 190
    nop

    .line 189
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/ProQ;->setBands(Ljava/util/List;)V

    .line 194
    invoke-virtual {v0, v2}, Lcom/multitrack/app/audio/ProQ;->setBypass(Z)V

    .line 195
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/multitrack/app/audio/ProQ;->setOutputGainDb(F)V

    .line 196
    invoke-virtual {v0, v4}, Lcom/multitrack/app/audio/ProQ;->setSelectedId(I)V

    .line 197
    const/4 v1, 0x4

    sput v1, Lcom/multitrack/app/audio/ProQ;->nextId:I

    .line 198
    return-void
.end method

.method public final resetAll()V
    .locals 18

    .line 185
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 372
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 373
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 374
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v6

    check-cast v16, Lcom/multitrack/app/audio/EqBand;

    .local v16, "it":Lcom/multitrack/app/audio/EqBand;
    const/16 v17, 0x0

    .line 185
    .local v17, "$i$a$-map-ProQ$resetAll$1":I
    const/16 v14, 0x27

    const/4 v15, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v12, 0x3f333333    # 0.7f

    const/4 v13, 0x0

    move-object/from16 v7, v16

    invoke-static/range {v7 .. v15}, Lcom/multitrack/app/audio/EqBand;->copy$default(Lcom/multitrack/app/audio/EqBand;ILcom/multitrack/app/audio/EqType;FFFZILjava/lang/Object;)Lcom/multitrack/app/audio/EqBand;

    move-result-object v7

    .line 374
    .end local v16    # "it":Lcom/multitrack/app/audio/EqBand;
    .end local v17    # "$i$a$-map-ProQ$resetAll$1":I
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 375
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 372
    nop

    .line 185
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/multitrack/app/audio/ProQ;->setBands(Ljava/util/List;)V

    .line 186
    return-void
.end method

.method public final setAnalyzerOn(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 161
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->analyzerOn$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 357
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 358
    nop

    .line 161
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setBands(Ljava/util/List;)V
    .locals 3
    .param p1, "<set-?>"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/audio/EqBand;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->bands$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 348
    .local v2, "$i$f$setValue":I
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 349
    nop

    .line 152
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$setValue":I
    return-void
.end method

.method public final setBypass(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 159
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->bypass$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 351
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 352
    nop

    .line 159
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setOpen(Z)V
    .locals 4
    .param p1, "<set-?>"    # Z

    .line 163
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->open$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 363
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 364
    nop

    .line 163
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setOutputGainDb(F)V
    .locals 4
    .param p1, "<set-?>"    # F

    .line 160
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->outputGainDb$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 354
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 355
    nop

    .line 160
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final setSelectedId(I)V
    .locals 4
    .param p1, "<set-?>"    # I

    .line 162
    sget-object v0, Lcom/multitrack/app/audio/ProQ;->selectedId$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property$iv":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .local v2, "value$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 360
    .local v3, "$i$f$setValue":I
    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 361
    nop

    .line 162
    .end local v0    # "$this$setValue$iv":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property$iv":Lkotlin/reflect/KProperty;
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$f$setValue":I
    return-void
.end method

.method public final update(ILkotlin/jvm/functions/Function1;)V
    .locals 10
    .param p1, "id"    # I
    .param p2, "block"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/multitrack/app/audio/EqBand;",
            "Lcom/multitrack/app/audio/EqBand;",
            ">;)V"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 181
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 368
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 369
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 370
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/multitrack/app/audio/EqBand;

    .local v7, "it":Lcom/multitrack/app/audio/EqBand;
    const/4 v8, 0x0

    .line 181
    .local v8, "$i$a$-map-ProQ$update$1":I
    invoke-virtual {v7}, Lcom/multitrack/app/audio/EqBand;->getId()I

    move-result v9

    if-ne v9, p1, :cond_0

    invoke-interface {p2, v7}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/multitrack/app/audio/EqBand;

    move-object v7, v9

    .line 370
    .end local v7    # "it":Lcom/multitrack/app/audio/EqBand;
    .end local v8    # "$i$a$-map-ProQ$update$1":I
    :cond_0
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 371
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 368
    nop

    .line 181
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    invoke-virtual {p0, v2}, Lcom/multitrack/app/audio/ProQ;->setBands(Ljava/util/List;)V

    .line 182
    return-void
.end method
