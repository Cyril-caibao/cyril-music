.class public final Lcom/multitrack/app/audio/ProQProcessor;
.super Ljava/lang/Object;
.source "ProQ.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nProQ.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ProQ.kt\ncom/multitrack/app/audio/ProQProcessor\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,346:1\n13309#2,2:347\n13309#2,2:349\n*S KotlinDebug\n*F\n+ 1 ProQ.kt\ncom/multitrack/app/audio/ProQProcessor\n*L\n224#1:347,2\n225#1:349,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J.\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000eJ\u001e\u0010\u0011\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u000eJ\u0006\u0010\u0012\u001a\u00020\tR\u0016\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0006R\u0016\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0006\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/multitrack/app/audio/ProQProcessor;",
        "",
        "()V",
        "lStates",
        "",
        "Lcom/multitrack/app/audio/BiquadState;",
        "[Lcom/multitrack/app/audio/BiquadState;",
        "rStates",
        "process",
        "",
        "left",
        "",
        "right",
        "offset",
        "",
        "count",
        "sr",
        "processBuffer",
        "reset",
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
.field private final lStates:[Lcom/multitrack/app/audio/BiquadState;

.field private final rStates:[Lcom/multitrack/app/audio/BiquadState;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/ProQProcessor;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    const/16 v0, 0x8

    new-array v1, v0, [Lcom/multitrack/app/audio/BiquadState;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    new-instance v4, Lcom/multitrack/app/audio/BiquadState;

    invoke-direct {v4}, Lcom/multitrack/app/audio/BiquadState;-><init>()V

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iput-object v1, p0, Lcom/multitrack/app/audio/ProQProcessor;->lStates:[Lcom/multitrack/app/audio/BiquadState;

    .line 221
    new-array v1, v0, [Lcom/multitrack/app/audio/BiquadState;

    :goto_1
    if-ge v2, v0, :cond_1

    new-instance v3, Lcom/multitrack/app/audio/BiquadState;

    invoke-direct {v3}, Lcom/multitrack/app/audio/BiquadState;-><init>()V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    iput-object v1, p0, Lcom/multitrack/app/audio/ProQProcessor;->rStates:[Lcom/multitrack/app/audio/BiquadState;

    .line 219
    return-void
.end method


# virtual methods
.method public final process([F[FIII)V
    .locals 18
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "offset"    # I
    .param p4, "count"    # I
    .param p5, "sr"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "left"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "right"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 230
    sget-object v3, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v3}, Lcom/multitrack/app/audio/ProQ;->getBypass()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 231
    :cond_0
    sget-object v3, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v3}, Lcom/multitrack/app/audio/ProQ;->getBands()Ljava/util/List;

    move-result-object v3

    .line 232
    .local v3, "bands":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x8

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    new-array v6, v4, [Lcom/multitrack/app/audio/Coefficients;

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v4, :cond_1

    sget-object v9, Lcom/multitrack/app/audio/BiquadCalc;->INSTANCE:Lcom/multitrack/app/audio/BiquadCalc;

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/multitrack/app/audio/EqBand;

    move/from16 v11, p5

    invoke-virtual {v9, v10, v11}, Lcom/multitrack/app/audio/BiquadCalc;->compute(Lcom/multitrack/app/audio/EqBand;I)Lcom/multitrack/app/audio/Coefficients;

    move-result-object v9

    aput-object v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    move/from16 v11, p5

    move-object v4, v6

    .line 233
    .local v4, "coeffs":[Lcom/multitrack/app/audio/Coefficients;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    new-array v6, v5, [Ljava/lang/Boolean;

    :goto_1
    if-ge v7, v5, :cond_2

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/multitrack/app/audio/EqBand;

    invoke-virtual {v8}, Lcom/multitrack/app/audio/EqBand;->getEnabled()Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    move-object v5, v6

    .line 234
    .local v5, "active":[Ljava/lang/Boolean;
    sget-object v6, Lcom/multitrack/app/audio/ProQ;->INSTANCE:Lcom/multitrack/app/audio/ProQ;

    invoke-virtual {v6}, Lcom/multitrack/app/audio/ProQ;->getOutputGainDb()F

    move-result v6

    float-to-double v6, v6

    const-wide/high16 v8, 0x4034000000000000L    # 20.0

    div-double/2addr v6, v8

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 235
    .local v6, "outGain":F
    move/from16 v7, p3

    .local v7, "i":I
    add-int v8, p3, p4

    :goto_2
    if-ge v7, v8, :cond_5

    .line 236
    aget v9, v1, v7

    float-to-double v9, v9

    .line 237
    .local v9, "l":D
    aget v12, v2, v7

    float-to-double v12, v12

    .line 238
    .local v12, "r":D
    const/4 v14, 0x0

    .local v14, "k":I
    array-length v15, v4

    :goto_3
    if-ge v14, v15, :cond_4

    .line 239
    aget-object v16, v5, v14

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    if-eqz v16, :cond_3

    .line 240
    move-object/from16 v16, v3

    .end local v3    # "bands":Ljava/util/List;
    .local v16, "bands":Ljava/util/List;
    iget-object v3, v0, Lcom/multitrack/app/audio/ProQProcessor;->lStates:[Lcom/multitrack/app/audio/BiquadState;

    aget-object v3, v3, v14

    move-object/from16 v17, v5

    .end local v5    # "active":[Ljava/lang/Boolean;
    .local v17, "active":[Ljava/lang/Boolean;
    aget-object v5, v4, v14

    invoke-virtual {v3, v5, v9, v10}, Lcom/multitrack/app/audio/BiquadState;->process(Lcom/multitrack/app/audio/Coefficients;D)D

    move-result-wide v9

    .line 241
    iget-object v3, v0, Lcom/multitrack/app/audio/ProQProcessor;->rStates:[Lcom/multitrack/app/audio/BiquadState;

    aget-object v3, v3, v14

    aget-object v5, v4, v14

    invoke-virtual {v3, v5, v12, v13}, Lcom/multitrack/app/audio/BiquadState;->process(Lcom/multitrack/app/audio/Coefficients;D)D

    move-result-wide v12

    goto :goto_4

    .line 239
    .end local v16    # "bands":Ljava/util/List;
    .end local v17    # "active":[Ljava/lang/Boolean;
    .restart local v3    # "bands":Ljava/util/List;
    .restart local v5    # "active":[Ljava/lang/Boolean;
    :cond_3
    move-object/from16 v16, v3

    move-object/from16 v17, v5

    .line 238
    .end local v3    # "bands":Ljava/util/List;
    .end local v5    # "active":[Ljava/lang/Boolean;
    .restart local v16    # "bands":Ljava/util/List;
    .restart local v17    # "active":[Ljava/lang/Boolean;
    :goto_4
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, v16

    move-object/from16 v5, v17

    goto :goto_3

    .end local v16    # "bands":Ljava/util/List;
    .end local v17    # "active":[Ljava/lang/Boolean;
    .restart local v3    # "bands":Ljava/util/List;
    .restart local v5    # "active":[Ljava/lang/Boolean;
    :cond_4
    move-object/from16 v16, v3

    move-object/from16 v17, v5

    .line 243
    .end local v3    # "bands":Ljava/util/List;
    .end local v5    # "active":[Ljava/lang/Boolean;
    .end local v14    # "k":I
    .restart local v16    # "bands":Ljava/util/List;
    .restart local v17    # "active":[Ljava/lang/Boolean;
    float-to-double v14, v6

    mul-double/2addr v14, v9

    double-to-float v3, v14

    aput v3, v1, v7

    .line 244
    float-to-double v14, v6

    mul-double/2addr v14, v12

    double-to-float v3, v14

    aput v3, v2, v7

    .line 235
    .end local v9    # "l":D
    .end local v12    # "r":D
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, v16

    goto :goto_2

    .line 246
    .end local v7    # "i":I
    .end local v16    # "bands":Ljava/util/List;
    .end local v17    # "active":[Ljava/lang/Boolean;
    .restart local v3    # "bands":Ljava/util/List;
    .restart local v5    # "active":[Ljava/lang/Boolean;
    :cond_5
    return-void
.end method

.method public final processBuffer([F[FI)V
    .locals 7
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "sr"    # I

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    invoke-virtual {p0}, Lcom/multitrack/app/audio/ProQProcessor;->reset()V

    .line 251
    const/4 v4, 0x0

    array-length v5, p1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lcom/multitrack/app/audio/ProQProcessor;->process([F[FIII)V

    .line 252
    return-void
.end method

.method public final reset()V
    .locals 8

    .line 224
    iget-object v0, p0, Lcom/multitrack/app/audio/ProQProcessor;->lStates:[Lcom/multitrack/app/audio/BiquadState;

    .local v0, "$this$forEach$iv":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 347
    .local v1, "$i$f$forEach":I
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v0, v4

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    .local v6, "it":Lcom/multitrack/app/audio/BiquadState;
    const/4 v7, 0x0

    .line 224
    .local v7, "$i$a$-forEach-ProQProcessor$reset$1":I
    invoke-virtual {v6}, Lcom/multitrack/app/audio/BiquadState;->reset()V

    .line 347
    .end local v6    # "it":Lcom/multitrack/app/audio/BiquadState;
    .end local v7    # "$i$a$-forEach-ProQProcessor$reset$1":I
    nop

    .end local v5    # "element$iv":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 348
    :cond_0
    nop

    .line 225
    .end local v0    # "$this$forEach$iv":[Ljava/lang/Object;
    .end local v1    # "$i$f$forEach":I
    iget-object v0, p0, Lcom/multitrack/app/audio/ProQProcessor;->rStates:[Lcom/multitrack/app/audio/BiquadState;

    .restart local v0    # "$this$forEach$iv":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 349
    .restart local v1    # "$i$f$forEach":I
    array-length v2, v0

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    .local v5, "it":Lcom/multitrack/app/audio/BiquadState;
    const/4 v6, 0x0

    .line 225
    .local v6, "$i$a$-forEach-ProQProcessor$reset$2":I
    invoke-virtual {v5}, Lcom/multitrack/app/audio/BiquadState;->reset()V

    .line 349
    .end local v5    # "it":Lcom/multitrack/app/audio/BiquadState;
    .end local v6    # "$i$a$-forEach-ProQProcessor$reset$2":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 350
    :cond_1
    nop

    .line 226
    .end local v0    # "$this$forEach$iv":[Ljava/lang/Object;
    .end local v1    # "$i$f$forEach":I
    return-void
.end method
