.class public final Lcom/multitrack/app/audio/Biquad$Companion;
.super Ljava/lang/Object;
.source "Dsp.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/Biquad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J&\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u0008J&\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u0008J0\u0010\u000c\u001a\u00020\u00042\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u0008H\u0002J&\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u0008\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/multitrack/app/audio/Biquad$Companion;",
        "",
        "()V",
        "highShelf",
        "Lcom/multitrack/app/audio/Biquad;",
        "fs",
        "",
        "f0",
        "",
        "q",
        "gainDb",
        "lowShelf",
        "make",
        "type",
        "",
        "peaking",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/multitrack/app/audio/Biquad$Companion;-><init>()V

    return-void
.end method

.method private final make(Ljava/lang/String;IDDD)Lcom/multitrack/app/audio/Biquad;
    .locals 37
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "fs"    # I
    .param p3, "f0"    # D
    .param p5, "q"    # D
    .param p7, "gainDb"    # D

    .line 191
    move-object/from16 v0, p1

    new-instance v1, Lcom/multitrack/app/audio/Biquad;

    invoke-direct {v1}, Lcom/multitrack/app/audio/Biquad;-><init>()V

    .line 192
    .local v1, "b":Lcom/multitrack/app/audio/Biquad;
    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    div-double v2, p7, v2

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    .line 193
    .local v2, "A":D
    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v4, v4, p3

    move/from16 v6, p2

    int-to-double v7, v6

    div-double/2addr v4, v7

    .line 194
    .local v4, "w0":D
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    .local v7, "cw":D
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    .line 195
    .local v9, "sw":D
    const/4 v11, 0x2

    int-to-double v11, v11

    mul-double v13, v11, p5

    div-double v13, v9, v13

    .line 196
    .local v13, "alpha":D
    const-wide/16 v15, 0x0

    .local v15, "b0":D
    const-wide/16 v17, 0x0

    .local v17, "b1":D
    const-wide/16 v19, 0x0

    .line 197
    .local v19, "b2":D
    const-wide/16 v21, 0x0

    .local v21, "a0":D
    const-wide/16 v23, 0x0

    .local v23, "a1":D
    const-wide/16 v25, 0x0

    .line 198
    .local v25, "a2":D
    nop

    .line 199
    move-wide/from16 v27, v4

    .end local v4    # "w0":D
    .local v27, "w0":D
    const-string v4, "lowshelf"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    .line 200
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v29

    mul-double v29, v29, v11

    mul-double v29, v29, v13

    .line 201
    .local v29, "t":D
    int-to-double v4, v5

    add-double v31, v2, v4

    sub-double v33, v2, v4

    mul-double v33, v33, v7

    sub-double v31, v31, v33

    add-double v31, v31, v29

    mul-double v31, v31, v2

    .line 202
    .end local v15    # "b0":D
    .local v31, "b0":D
    mul-double/2addr v11, v2

    sub-double v15, v2, v4

    add-double v33, v2, v4

    mul-double v33, v33, v7

    sub-double v15, v15, v33

    mul-double/2addr v11, v15

    .line 203
    .end local v17    # "b1":D
    .local v11, "b1":D
    add-double v15, v2, v4

    sub-double v17, v2, v4

    mul-double v17, v17, v7

    sub-double v15, v15, v17

    sub-double v15, v15, v29

    mul-double/2addr v15, v2

    .line 204
    .end local v19    # "b2":D
    .local v15, "b2":D
    add-double v17, v2, v4

    sub-double v19, v2, v4

    mul-double v19, v19, v7

    add-double v17, v17, v19

    add-double v17, v17, v29

    .line 205
    .end local v21    # "a0":D
    .local v17, "a0":D
    move-wide/from16 v33, v9

    const/4 v6, -0x2

    .end local v9    # "sw":D
    .local v33, "sw":D
    int-to-double v9, v6

    sub-double v19, v2, v4

    add-double v21, v2, v4

    mul-double v21, v21, v7

    add-double v19, v19, v21

    mul-double v9, v9, v19

    .line 206
    .end local v23    # "a1":D
    .local v9, "a1":D
    add-double v19, v2, v4

    sub-double v4, v2, v4

    mul-double/2addr v4, v7

    add-double v19, v19, v4

    sub-double v19, v19, v29

    move-object/from16 v29, v1

    .end local v25    # "a2":D
    .end local v29    # "t":D
    .local v19, "a2":D
    goto :goto_0

    .line 208
    .end local v11    # "b1":D
    .end local v31    # "b0":D
    .end local v33    # "sw":D
    .local v9, "sw":D
    .local v15, "b0":D
    .local v17, "b1":D
    .local v19, "b2":D
    .restart local v21    # "a0":D
    .restart local v23    # "a1":D
    .restart local v25    # "a2":D
    :cond_0
    move-wide/from16 v33, v9

    .end local v9    # "sw":D
    .restart local v33    # "sw":D
    const-string v4, "highshelf"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 209
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    mul-double/2addr v9, v11

    mul-double/2addr v9, v13

    .line 210
    .local v9, "t":D
    int-to-double v4, v5

    add-double v29, v2, v4

    sub-double v31, v2, v4

    mul-double v31, v31, v7

    add-double v29, v29, v31

    add-double v29, v29, v9

    mul-double v31, v2, v29

    .line 211
    .end local v15    # "b0":D
    .restart local v31    # "b0":D
    move-object/from16 v29, v1

    const/4 v6, -0x2

    .end local v1    # "b":Lcom/multitrack/app/audio/Biquad;
    .local v29, "b":Lcom/multitrack/app/audio/Biquad;
    int-to-double v0, v6

    mul-double/2addr v0, v2

    sub-double v15, v2, v4

    add-double v35, v2, v4

    mul-double v35, v35, v7

    add-double v15, v15, v35

    mul-double/2addr v0, v15

    .line 212
    .end local v17    # "b1":D
    .local v0, "b1":D
    add-double v15, v2, v4

    sub-double v17, v2, v4

    mul-double v17, v17, v7

    add-double v15, v15, v17

    sub-double/2addr v15, v9

    mul-double/2addr v15, v2

    .line 213
    .end local v19    # "b2":D
    .local v15, "b2":D
    add-double v17, v2, v4

    sub-double v19, v2, v4

    mul-double v19, v19, v7

    sub-double v17, v17, v19

    add-double v17, v17, v9

    .line 214
    .end local v21    # "a0":D
    .local v17, "a0":D
    sub-double v19, v2, v4

    add-double v21, v2, v4

    mul-double v21, v21, v7

    sub-double v19, v19, v21

    mul-double v11, v11, v19

    .line 215
    .end local v23    # "a1":D
    .local v11, "a1":D
    add-double v19, v2, v4

    sub-double v4, v2, v4

    mul-double/2addr v4, v7

    sub-double v19, v19, v4

    sub-double v19, v19, v9

    move-wide v9, v11

    move-wide v11, v0

    .end local v9    # "t":D
    .end local v25    # "a2":D
    .local v19, "a2":D
    goto :goto_0

    .line 218
    .end local v0    # "b1":D
    .end local v11    # "a1":D
    .end local v29    # "b":Lcom/multitrack/app/audio/Biquad;
    .end local v31    # "b0":D
    .restart local v1    # "b":Lcom/multitrack/app/audio/Biquad;
    .local v15, "b0":D
    .local v17, "b1":D
    .local v19, "b2":D
    .restart local v21    # "a0":D
    .restart local v23    # "a1":D
    .restart local v25    # "a2":D
    :cond_1
    move-object/from16 v29, v1

    .end local v1    # "b":Lcom/multitrack/app/audio/Biquad;
    .restart local v29    # "b":Lcom/multitrack/app/audio/Biquad;
    int-to-double v0, v5

    mul-double v4, v13, v2

    add-double v31, v0, v4

    .line 219
    .end local v15    # "b0":D
    .restart local v31    # "b0":D
    const/4 v4, -0x2

    int-to-double v4, v4

    mul-double v11, v4, v7

    .line 220
    .end local v17    # "b1":D
    .local v11, "b1":D
    mul-double v9, v13, v2

    sub-double v15, v0, v9

    .line 221
    .end local v19    # "b2":D
    .local v15, "b2":D
    div-double v9, v13, v2

    add-double v17, v0, v9

    .line 222
    .end local v21    # "a0":D
    .local v17, "a0":D
    mul-double v9, v4, v7

    .line 223
    .end local v23    # "a1":D
    .local v9, "a1":D
    div-double v4, v13, v2

    sub-double v19, v0, v4

    .line 226
    .end local v25    # "a2":D
    .local v19, "a2":D
    :goto_0
    div-double v0, v31, v17

    move-object/from16 v4, v29

    .end local v29    # "b":Lcom/multitrack/app/audio/Biquad;
    .local v4, "b":Lcom/multitrack/app/audio/Biquad;
    invoke-static {v4, v0, v1}, Lcom/multitrack/app/audio/Biquad;->access$setB0$p(Lcom/multitrack/app/audio/Biquad;D)V

    div-double v0, v11, v17

    invoke-static {v4, v0, v1}, Lcom/multitrack/app/audio/Biquad;->access$setB1$p(Lcom/multitrack/app/audio/Biquad;D)V

    div-double v0, v15, v17

    invoke-static {v4, v0, v1}, Lcom/multitrack/app/audio/Biquad;->access$setB2$p(Lcom/multitrack/app/audio/Biquad;D)V

    .line 227
    div-double v0, v9, v17

    invoke-static {v4, v0, v1}, Lcom/multitrack/app/audio/Biquad;->access$setA1$p(Lcom/multitrack/app/audio/Biquad;D)V

    div-double v0, v19, v17

    invoke-static {v4, v0, v1}, Lcom/multitrack/app/audio/Biquad;->access$setA2$p(Lcom/multitrack/app/audio/Biquad;D)V

    .line 228
    return-object v4
.end method


# virtual methods
.method public final highShelf(IDDD)Lcom/multitrack/app/audio/Biquad;
    .locals 9
    .param p1, "fs"    # I
    .param p2, "f0"    # D
    .param p4, "q"    # D
    .param p6, "gainDb"    # D

    .line 187
    const-string v1, "highshelf"

    move-object v0, p0

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/audio/Biquad$Companion;->make(Ljava/lang/String;IDDD)Lcom/multitrack/app/audio/Biquad;

    move-result-object v0

    return-object v0
.end method

.method public final lowShelf(IDDD)Lcom/multitrack/app/audio/Biquad;
    .locals 9
    .param p1, "fs"    # I
    .param p2, "f0"    # D
    .param p4, "q"    # D
    .param p6, "gainDb"    # D

    .line 186
    const-string v1, "lowshelf"

    move-object v0, p0

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/audio/Biquad$Companion;->make(Ljava/lang/String;IDDD)Lcom/multitrack/app/audio/Biquad;

    move-result-object v0

    return-object v0
.end method

.method public final peaking(IDDD)Lcom/multitrack/app/audio/Biquad;
    .locals 9
    .param p1, "fs"    # I
    .param p2, "f0"    # D
    .param p4, "q"    # D
    .param p6, "gainDb"    # D

    .line 188
    const-string v1, "peaking"

    move-object v0, p0

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/multitrack/app/audio/Biquad$Companion;->make(Ljava/lang/String;IDDD)Lcom/multitrack/app/audio/Biquad;

    move-result-object v0

    return-object v0
.end method
