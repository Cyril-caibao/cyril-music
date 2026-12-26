.class public final Lcom/multitrack/app/player/data/QueueEntity;
.super Ljava/lang/Object;
.source "Entities.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u001f\u0008\u0087\u0008\u0018\u00002\u00020\u0001Bc\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010 \u001a\u00020\u0005H\u00c6\u0003J\t\u0010!\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\t\u0010#\u001a\u00020\tH\u00c6\u0003J\t\u0010$\u001a\u00020\u0003H\u00c6\u0003J\t\u0010%\u001a\u00020\tH\u00c6\u0003J\t\u0010&\u001a\u00020\tH\u00c6\u0003J\t\u0010\'\u001a\u00020\u000eH\u00c6\u0003Jm\u0010(\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\t2\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010)\u001a\u00020\u000e2\u0008\u0010*\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010+\u001a\u00020\tH\u00d6\u0001J\t\u0010,\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0016R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u000c\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0012R\u0011\u0010\u000b\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0014R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0018R\u0011\u0010\u000f\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0014\u00a8\u0006-"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/QueueEntity;",
        "",
        "id",
        "",
        "name",
        "",
        "sourceType",
        "sourceId",
        "cursorIndex",
        "",
        "cursorPositionMs",
        "shuffleMode",
        "repeatMode",
        "isActive",
        "",
        "updatedAt",
        "(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)V",
        "getCursorIndex",
        "()I",
        "getCursorPositionMs",
        "()J",
        "getId",
        "()Z",
        "getName",
        "()Ljava/lang/String;",
        "getRepeatMode",
        "getShuffleMode",
        "getSourceId",
        "getSourceType",
        "getUpdatedAt",
        "component1",
        "component10",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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
.field private final cursorIndex:I

.field private final cursorPositionMs:J

.field private final id:J

.field private final isActive:Z

.field private final name:Ljava/lang/String;

.field private final repeatMode:I

.field private final shuffleMode:I

.field private final sourceId:J

.field private final sourceType:Ljava/lang/String;

.field private final updatedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)V
    .locals 1
    .param p1, "id"    # J
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "sourceType"    # Ljava/lang/String;
    .param p5, "sourceId"    # J
    .param p7, "cursorIndex"    # I
    .param p8, "cursorPositionMs"    # J
    .param p10, "shuffleMode"    # I
    .param p11, "repeatMode"    # I
    .param p12, "isActive"    # Z
    .param p13, "updatedAt"    # J

    const-string v0, "name"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sourceType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-wide p1, p0, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    .line 61
    iput-object p3, p0, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    .line 62
    iput-object p4, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    .line 63
    iput-wide p5, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    .line 64
    iput p7, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    .line 65
    iput-wide p8, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    .line 66
    iput p10, p0, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    .line 67
    iput p11, p0, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    .line 68
    iput-boolean p12, p0, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    .line 69
    iput-wide p13, p0, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    .line 59
    return-void
.end method

.method public synthetic constructor <init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 19

    .line 59
    move/from16 v0, p15

    and-int/lit8 v1, v0, 0x1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    .line 60
    move-wide v5, v2

    goto :goto_0

    .line 59
    :cond_0
    move-wide/from16 v5, p1

    :goto_0
    and-int/lit8 v1, v0, 0x10

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 64
    move v11, v4

    goto :goto_1

    .line 59
    :cond_1
    move/from16 v11, p7

    :goto_1
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_2

    .line 65
    move-wide v12, v2

    goto :goto_2

    .line 59
    :cond_2
    move-wide/from16 v12, p8

    :goto_2
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_3

    .line 66
    move v14, v4

    goto :goto_3

    .line 59
    :cond_3
    move/from16 v14, p10

    :goto_3
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_4

    .line 67
    const/4 v1, 0x1

    move v15, v1

    goto :goto_4

    .line 59
    :cond_4
    move/from16 v15, p11

    :goto_4
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_5

    .line 68
    move/from16 v16, v4

    goto :goto_5

    .line 59
    :cond_5
    move/from16 v16, p12

    :goto_5
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_6

    .line 69
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    move-wide/from16 v17, v0

    goto :goto_6

    .line 59
    :cond_6
    move-wide/from16 v17, p13

    :goto_6
    move-object/from16 v4, p0

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-wide/from16 v9, p5

    invoke-direct/range {v4 .. v18}, Lcom/multitrack/app/player/data/QueueEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)V

    .line 70
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/data/QueueEntity;JLjava/lang/String;Ljava/lang/String;JIJIIZJILjava/lang/Object;)Lcom/multitrack/app/player/data/QueueEntity;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p15

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget-object v4, v0, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object/from16 v4, p3

    :goto_1
    and-int/lit8 v5, v1, 0x4

    if-eqz v5, :cond_2

    iget-object v5, v0, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object/from16 v5, p4

    :goto_2
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    iget-wide v6, v0, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    goto :goto_3

    :cond_3
    move-wide/from16 v6, p5

    :goto_3
    and-int/lit8 v8, v1, 0x10

    if-eqz v8, :cond_4

    iget v8, v0, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    goto :goto_4

    :cond_4
    move/from16 v8, p7

    :goto_4
    and-int/lit8 v9, v1, 0x20

    if-eqz v9, :cond_5

    iget-wide v9, v0, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    goto :goto_5

    :cond_5
    move-wide/from16 v9, p8

    :goto_5
    and-int/lit8 v11, v1, 0x40

    if-eqz v11, :cond_6

    iget v11, v0, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    goto :goto_6

    :cond_6
    move/from16 v11, p10

    :goto_6
    and-int/lit16 v12, v1, 0x80

    if-eqz v12, :cond_7

    iget v12, v0, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    goto :goto_7

    :cond_7
    move/from16 v12, p11

    :goto_7
    and-int/lit16 v13, v1, 0x100

    if-eqz v13, :cond_8

    iget-boolean v13, v0, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    goto :goto_8

    :cond_8
    move/from16 v13, p12

    :goto_8
    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_9

    iget-wide v14, v0, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    goto :goto_9

    :cond_9
    move-wide/from16 v14, p13

    :goto_9
    move-wide/from16 p1, v2

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-wide/from16 p5, v6

    move/from16 p7, v8

    move-wide/from16 p8, v9

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v13

    move-wide/from16 p13, v14

    invoke-virtual/range {p0 .. p14}, Lcom/multitrack/app/player/data/QueueEntity;->copy(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)Lcom/multitrack/app/player/data/QueueEntity;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    return-wide v0
.end method

.method public final component10()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    return-wide v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    return-wide v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    return v0
.end method

.method public final component6()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    return-wide v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    return v0
.end method

.method public final component9()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    return v0
.end method

.method public final copy(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)Lcom/multitrack/app/player/data/QueueEntity;
    .locals 16

    const-string v0, "name"

    move-object/from16 v14, p3

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sourceType"

    move-object/from16 v15, p4

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/player/data/QueueEntity;

    move-object v1, v0

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move-wide/from16 v9, p8

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move-wide/from16 v14, p13

    invoke-direct/range {v1 .. v15}, Lcom/multitrack/app/player/data/QueueEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JIJIIZJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/data/QueueEntity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/data/QueueEntity;

    iget-wide v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    iget v4, v1, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    iget v4, v1, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    iget v4, v1, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget-boolean v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    iget-boolean v4, v1, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget-wide v3, p0, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final getCursorIndex()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    return v0
.end method

.method public final getCursorPositionMs()J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    return-wide v0
.end method

.method public final getId()J
    .locals 2

    .line 60
    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    return-wide v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getRepeatMode()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    return v0
.end method

.method public final getShuffleMode()I
    .locals 1

    .line 66
    iget v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    return v0
.end method

.method public final getSourceId()J
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    return-wide v0
.end method

.method public final getSourceType()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    return-object v0
.end method

.method public final getUpdatedAt()J
    .locals 2

    .line 69
    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final isActive()Z
    .locals 1

    .line 68
    iget-boolean v0, p0, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/multitrack/app/player/data/QueueEntity;->id:J

    iget-object v3, v0, Lcom/multitrack/app/player/data/QueueEntity;->name:Ljava/lang/String;

    iget-object v4, v0, Lcom/multitrack/app/player/data/QueueEntity;->sourceType:Ljava/lang/String;

    iget-wide v5, v0, Lcom/multitrack/app/player/data/QueueEntity;->sourceId:J

    iget v7, v0, Lcom/multitrack/app/player/data/QueueEntity;->cursorIndex:I

    iget-wide v8, v0, Lcom/multitrack/app/player/data/QueueEntity;->cursorPositionMs:J

    iget v10, v0, Lcom/multitrack/app/player/data/QueueEntity;->shuffleMode:I

    iget v11, v0, Lcom/multitrack/app/player/data/QueueEntity;->repeatMode:I

    iget-boolean v12, v0, Lcom/multitrack/app/player/data/QueueEntity;->isActive:Z

    iget-wide v13, v0, Lcom/multitrack/app/player/data/QueueEntity;->updatedAt:J

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "QueueEntity(id="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sourceType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sourceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cursorIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cursorPositionMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", shuffleMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", repeatMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isActive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", updatedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
